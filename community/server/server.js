// XVault Community server (Render free plan).
// Its only jobs: check shared vault zips before they go public, and say it's alive.
// Chat, suggestions and announcements go straight to Supabase, protected by Row Level Security.
//
// Environment variables (set them in Render -> your service -> Environment, NEVER in code):
//   SUPABASE_URL               https://YOUR-PROJECT.supabase.co
//   SUPABASE_SERVICE_ROLE_KEY  the service_role key (secret! server only)
//   ALLOWED_ORIGINS            optional, comma separated (default allows the XVault app)

import http from "node:http";
import crypto from "node:crypto";
import JSZip from "jszip";
import { createClient } from "@supabase/supabase-js";

const { SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY } = process.env;
if (!SUPABASE_URL || !SUPABASE_SERVICE_ROLE_KEY) {
  console.error("Set SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY in Render's Environment settings.");
  process.exit(1);
}
const admin = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, { auth: { persistSession: false } });

const MAX_ZIP = 10 * 1024 * 1024;
const MAX_UNZIPPED = 40 * 1024 * 1024;
const MAX_FILES = 3000;
const ALLOWED_EXT = new Set(["md", "canvas", "txt", "json", "png", "jpg", "jpeg", "gif", "webp"]);
const BLOCKED_DIRS = [".git/", ".obsidian/plugins/", ".obsidian/themes/", "node_modules/", "_XVault/SESSIONS/"];
const SECRET_PATTERNS = [
  /-----BEGIN [A-Z ]*PRIVATE KEY-----/,
  /sk-ant-[A-Za-z0-9_-]{10,}/,
  /sk-proj-[A-Za-z0-9_-]{10,}/,
  /gh[pousr]_[A-Za-z0-9]{20,}/,
  /github_pat_[A-Za-z0-9_]{20,}/,
  /AKIA[0-9A-Z]{16}/,
  /AIza[0-9A-Za-z_-]{30,}/,
  /xox[abp]-[A-Za-z0-9-]{10,}/,
  /_\|WARNING:-DO-NOT-SHARE-THIS/,
  /[A-Za-z0-9_-]{24,}\.[A-Za-z0-9_-]{6}\.[A-Za-z0-9_-]{27,}/, // Discord bot token
  /eyJhbGciOi[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}/, // JWTs (e.g. service keys)
];
const ORIGINS = (process.env.ALLOWED_ORIGINS || "http://tauri.localhost,https://tauri.localhost,tauri://localhost")
  .split(",")
  .map((s) => s.trim());

// Simple per-user limit on top of the database's own limits: 3 uploads a day.
const uploads = new Map();
function allowUpload(userId) {
  const day = 24 * 60 * 60 * 1000;
  const now = Date.now();
  const list = (uploads.get(userId) || []).filter((t) => now - t < day);
  if (list.length >= 3) return false;
  list.push(now);
  uploads.set(userId, list);
  return true;
}

function send(res, status, body, origin) {
  const headers = {
    "Content-Type": "application/json",
    "X-Content-Type-Options": "nosniff",
    "Cache-Control": "no-store",
  };
  if (origin && ORIGINS.includes(origin)) {
    headers["Access-Control-Allow-Origin"] = origin;
    headers["Access-Control-Allow-Headers"] = "Authorization, Content-Type, X-Vault-Name, X-Vault-Description, X-Vault-Builder";
    headers["Access-Control-Allow-Methods"] = "GET, POST, OPTIONS";
    headers["Vary"] = "Origin";
  }
  res.writeHead(status, headers);
  res.end(JSON.stringify(body));
}

function readBody(req, limit) {
  return new Promise((resolve, reject) => {
    const chunks = [];
    let size = 0;
    req.on("data", (c) => {
      size += c.length;
      if (size > limit) {
        reject(new Error("too big"));
        req.destroy();
      } else chunks.push(c);
    });
    req.on("end", () => resolve(Buffer.concat(chunks)));
    req.on("error", reject);
  });
}

function cleanText(s, max) {
  return decodeURIComponent(String(s || ""))
    .replace(/[\u0000-\u001f\u007f<>]/g, " ")
    .trim()
    .slice(0, max);
}

/** Checks every file in the zip. Returns { files } or throws a plain-language error. */
async function checkZip(buf) {
  const zip = await JSZip.loadAsync(buf);
  let files = 0;
  let total = 0;
  for (const [name, entry] of Object.entries(zip.files)) {
    if (entry.dir) continue;
    const path = name.replace(/\\/g, "/");
    if (path.startsWith("/") || path.split("/").some((p) => p === ".." || p === "") || /^[A-Za-z]:/.test(path)) {
      throw new Error(`Unsafe path in zip: ${path}`);
    }
    if (BLOCKED_DIRS.some((d) => path.startsWith(d) || path.includes("/" + d))) throw new Error(`Not allowed: ${path}`);
    const ext = path.includes(".") ? path.split(".").pop().toLowerCase() : "";
    if (!ALLOWED_EXT.has(ext)) throw new Error(`Only notes and pictures can be shared (found ${path}).`);
    if (++files > MAX_FILES) throw new Error("Too many files.");
    const data = await entry.async("nodebuffer");
    total += data.length;
    if (total > MAX_UNZIPPED) throw new Error("The vault is too big once unzipped.");
    if (["md", "canvas", "txt", "json"].includes(ext)) {
      const text = data.toString("utf8");
      if (SECRET_PATTERNS.some((r) => r.test(text))) throw new Error(`${path} looks like it has a password, key or token. Remove it and share again.`);
    }
  }
  if (files === 0) throw new Error("The zip has no notes.");
  return { files };
}

async function userFrom(req) {
  const auth = req.headers.authorization || "";
  const token = auth.startsWith("Bearer ") ? auth.slice(7) : "";
  if (!token) return null;
  const { data, error } = await admin.auth.getUser(token);
  if (error || !data?.user) return null;
  const { data: profile } = await admin.from("profiles").select("id, username, banned").eq("id", data.user.id).single();
  return profile && !profile.banned ? profile : null;
}

async function handleUpload(req, res, origin) {
  const user = await userFrom(req);
  if (!user) return send(res, 401, { error: "Sign in to Community first (and pick a username)." }, origin);
  if (!allowUpload(user.id)) return send(res, 429, { error: "Max 3 shared vaults a day." }, origin);
  const name = cleanText(req.headers["x-vault-name"], 60);
  const description = cleanText(req.headers["x-vault-description"], 500);
  const builder = req.headers["x-vault-builder"] === "code" ? "code" : "game";
  if (name.length < 3) return send(res, 400, { error: "Give the vault a name (3+ letters)." }, origin);
  let buf;
  try {
    buf = await readBody(req, MAX_ZIP);
  } catch {
    return send(res, 413, { error: "The zip is over 10 MB." }, origin);
  }
  if (buf.length < 22 || buf.readUInt32LE(0) !== 0x04034b50) return send(res, 400, { error: "That isn't a zip file." }, origin);
  let info;
  try {
    info = await checkZip(buf);
  } catch (e) {
    return send(res, 400, { error: e.message }, origin);
  }
  const path = `${user.id}/${crypto.randomUUID()}.zip`;
  const up = await admin.storage.from("vaults").upload(path, buf, { contentType: "application/zip", upsert: false });
  if (up.error) return send(res, 500, { error: "Couldn't store the vault. Try again later." }, origin);
  const row = await admin
    .from("shared_vaults")
    .insert({ user_id: user.id, name, description, builder, file_path: path, size_bytes: buf.length, files: info.files })
    .select("id")
    .single();
  if (row.error) {
    await admin.storage.from("vaults").remove([path]);
    return send(res, 500, { error: "Couldn't save the vault's details." }, origin);
  }
  console.log(`vault ${row.data.id} shared by ${user.username} (${info.files} files)`);
  return send(res, 200, { ok: true, id: row.data.id, files: info.files }, origin);
}

const server = http.createServer(async (req, res) => {
  const origin = req.headers.origin;
  try {
    if (req.method === "OPTIONS") return send(res, 204, {}, origin);
    const url = new URL(req.url, "http://x");
    if (req.method === "GET" && url.pathname === "/health") {
      // Touches the database so Supabase's free plan doesn't pause from inactivity.
      const { error } = await admin.from("announcements").select("id", { head: true, count: "exact" }).limit(1);
      return send(res, error ? 503 : 200, { ok: !error, time: new Date().toISOString() }, origin);
    }
    if (req.method === "POST" && url.pathname === "/vaults") return await handleUpload(req, res, origin);
    return send(res, 404, { error: "Not found" }, origin);
  } catch (e) {
    console.error(e);
    return send(res, 500, { error: "Server error" }, origin);
  }
});

const port = Number(process.env.PORT) || 10000;
server.listen(port, () => console.log(`XVault Community server on port ${port}`));

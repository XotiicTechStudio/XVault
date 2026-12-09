<div align="center">

# XVault

### Build anything with Claude: Roblox games, desktop apps, websites, Discord bots and scripts.
### Your notes, tools, prompts and progress in one app.

**Windows 10 / 11 · Free · by Xotiic Tech**

🎮 **Game Builder** for Roblox · 💻 **Code Builder** for apps, sites, bots and tools

[**⬇ Download XVault 0.6.0**](downloads/XVault_0.6.0_x64-setup.exe) · [**🗂 Free vault templates**](#free-vault-templates) · [**💬 Discord**](https://discord.gg/SVvZFnct37)

![XVault: the Knowledge Vault graph](docs/knowledge-vault.jpg)

</div>

---

## Contents

1. [What is XVault?](#what-is-xvault)
2. [Two builders: Game and Code](#two-builders-game-and-code)
3. [What you need](#what-you-need)
4. [Download and install](#download-and-install)
5. [Quick start](#quick-start)
6. [Your vault: notes, graph and templates](#your-vault-notes-graph-and-templates)
7. [Game Builder (Roblox)](#game-builder-roblox)
8. [Code Builder (apps, sites, bots, scripts)](#code-builder-apps-sites-bots-scripts)
9. [Prompts](#prompts)
10. [Plugins and saving tokens](#plugins-and-saving-tokens)
11. [Community](#community)
12. [Never lose progress](#never-lose-progress)
13. [Other AIs](#other-ais)
14. [Every page](#every-page)
15. [Safety and privacy](#safety-and-privacy)
16. [Troubleshooting](#troubleshooting)
17. [FAQ](#faq)
18. [Uninstall and support](#uninstall-and-support)

---

## What is XVault?

XVault is a free Windows app that helps you build things with **Claude Code**, Anthropic's AI coding assistant. You say what you want; Claude plans it with you, writes the code, tests it, and remembers where you left off.

It has **two builders**, picked when the app opens:

- 🎮 **Game Builder**: Roblox games. Claude works in Roblox Studio (and Blender for 3D models) through their official connections.
- 💻 **Code Builder**: desktop apps (like XVault itself), websites and web apps, Discord bots, scripts and tools.

Both builders give you the same things:

- **A vault**: a folder of plain notes (Markdown) that is Claude's memory. Plans, ideas, bugs, changelog, references and checkpoints. XVault has its **own note editor and graph**, so you don't need any other app.
- **A guided start**: describe your idea, and XVault makes the project folder, the planning notes and the rules for Claude, then hands it to Claude to plan with you before anything gets built.
- **Skills**: expert know-how Claude loads when it needs it (41 in total).
- **Ready-made prompts** you can copy, **token-saving plugins**, and a **Community** to chat, suggest features and share vaults.
- **Never lose progress**: checkpoints after every step, and a reminder that tells every new Claude chat where you stopped.

**You don't need to know how to code.** Claude asks before anything important.

---

## Two builders: Game and Code

| | 🎮 Game Builder | 💻 Code Builder |
|---|---|---|
| **Makes** | Roblox games | Desktop apps, websites and web apps, Discord bots, scripts and tools |
| **Tools it checks** | Claude Code, Roblox Studio, Blender, Git | Claude Code, Git, Node.js, Python, Rust, VS Code |
| **Start something new** | **New Game**: 12 genre templates, art direction, design kit, starter code | **New Project**: pick the type, describe it, get a plan kit and rules for that type |
| **Vault** | Its own vault with the Game Dev Guide | Its own vault with the Coding Guide |
| **Projects folder** | Its own, e.g. `D:\Roblox Games` | Its own, e.g. `D:\CODE` |
| **Skills** | 34 Roblox skills | 7 coding skills |

- Switch any time with **Game / Code** at the top of the sidebar. Each builder keeps its own folders, notes, graph and settings, so nothing gets mixed up.
- Tick **Remember my choice** on the start screen to skip the question. Change it later in **Settings → When XVault opens**.

---

## What you need

| | Needed? | Get it |
|---|---|---|
| **Windows 10 or 11** (64-bit) | ✅ Required | |
| **Claude Code** and a Claude plan (Pro or Max) | ✅ Required (or [another AI](#other-ais)) | [Official guide](https://docs.anthropic.com/en/docs/claude-code), or the [Claude desktop app](https://claude.ai/download) (Code tab) |
| **Git** | Recommended for both | [git-scm.com](https://git-scm.com/) |
| **Roblox Studio** | Game Builder | [create.roblox.com](https://create.roblox.com/) |
| **Blender** 5.1+ | Optional, 3D models | [blender.org](https://www.blender.org/) |
| **Node.js** (LTS) | Code Builder: desktop apps, websites, bots | [nodejs.org](https://nodejs.org/) |
| **Rust** | Code Builder: desktop apps made with Tauri | [rustup.rs](https://rustup.rs/) |
| **Python** | Code Builder: scripts (optional) | [python.org](https://www.python.org/) (tick *Add to PATH*) |
| **VS Code** | Optional, to read the code yourself | [code.visualstudio.com](https://code.visualstudio.com/) |
| **Obsidian** | Optional. XVault has its own editor now | [obsidian.md](https://obsidian.md/) |

The **Setup** page checks your PC and shows what's missing for the builder you're in.

---

## Download and install

1. Download **[XVault_0.6.0_x64-setup.exe](downloads/XVault_0.6.0_x64-setup.exe)**.
2. Double-click it. If Windows says **"Windows protected your PC"**, click **More info → Run anyway** (XVault isn't code-signed yet).
3. It installs for your Windows user only (no admin prompt) and adds Start menu and desktop shortcuts.

Already have XVault? Open **Updates → Install update**. Your settings, vaults and projects are kept. Older versions are in **Updates → Version history**.

**Check your download (optional).** In PowerShell: `Get-FileHash .\XVault_0.6.0_x64-setup.exe`

| File | SHA-256 |
|---|---|
| `XVault_0.6.0_x64-setup.exe` | `SHA256_PLACEHOLDER` |

---

## Quick start

1. **Open XVault and pick a builder** (Game or Code).
2. **Setup**: install anything marked missing, and sign in to Claude Code.
3. **Make your vault**: on Home (or Settings) press **Make my vault**, choose where, and XVault builds a ready-made vault and sets it up. Already have one? Choose it in **Settings**.
4. **Choose your projects folder** in Settings (one folder that holds all your games or projects).
5. **New Game / New Project**: name it, describe it in your own words, press **Start**. Claude asks you questions first and doesn't build anything until you agree to the plan.
6. Next time, press **Continue where I left off** on Home. Claude reads your checkpoint and carries on.

Already have a Roblox game? **Projects → Find my games** looks for Rojo projects and saved `.rbxl` places. Already have code projects? Anything in your Code Builder projects folder shows up on **Projects** by itself.

---

## Your vault: notes, graph and templates

The vault is a normal folder of Markdown notes. Claude reads it at the start of every chat, so it always knows your plans and where you left off.

### Notes (built-in editor)

XVault has its own note editor on the **Notes** page. You don't need Obsidian (it still works if you like it, since the notes are plain files).

- Folder tree, full-text search across every note, **Today's note** button.
- Edit, split view with live preview, or preview only.
- Type **`[[`** to link a note: suggestions pop up as you type. Clicking a link in the preview opens it, or offers to create it.
- **Backlinks** ("Linked from"), outgoing links and an outline of the note's headings.
- Saves by itself as you type (and on **Ctrl+S**). If Claude changed the same note meanwhile, XVault asks whether to reload theirs or keep yours, so nothing is silently overwritten.
- **Rename** updates every `[[link]]` to that note across the vault. **Delete** moves the note to the vault's `.trash` folder, never deletes it.

### Knowledge Vault (graph)

A live map of every note and link: notes are glowing dots, links are lines, bigger dots have more links. Hover or select a note to light up its connections (they flow toward it). It updates by itself when you or Claude change a note. Colour groups, filters, forces and labels are in **Graph settings**, saved per builder. Press **Edit** on any note to open it in the editor.

### What a vault has inside

| | |
|---|---|
| `CLAUDE.md` | Claude's rules for this vault |
| `HOME.md` | The start page with links to everything |
| `Inbox.md` | Quick ideas; Claude sorts them later |
| `GAME DEV GUIDE/` or `CODING GUIDE/` | How to plan, build, test and ship, in plain words |
| `WORKFLOWS/` | Proven step-by-step recipes (playtest loop, release, save tokens, and yours) |
| `TEMPLATES/` and `DAILY/` | Note templates (decision record, bug report, feature or mechanic spec...) and daily notes |
| `PROJECTS/<name>/` | One folder per game or project (see below) |
| `_XVault/SESSIONS/Active.md` | The checkpoint: what's done and the next exact step |

### Every new game or project gets a "00 Start Here" set

Based on the [Claude + Obsidian for Roblox](https://www.youtube.com/watch?v=mHcXNpLnU5I) method:

- **00 Start Here**: what it is, what's done, what's next, and the rules Claude follows every chat. Claude reads it first.
- **Game Idea** or **Project Idea**, **Bugs**, **Changelog**.
- Folders **Systems** or **Features**, **Scripts** or **Code Map**, and **References**.
- The rules: every reference you send (image, video or link) gets its own note in References, studied and broken down into how to build it, with sources and a "Takeaways for *your game*" section, linked to the related notes. Start Here, Changelog and Bugs are updated after every session.

### Free vault templates

Both starter vaults are free, with or without the app:

| Template | Download |
|---|---|
| **Game Vault** (Roblox) | [Game Vault.zip](https://github.com/XotiicTechStudio/XVault/raw/main/templates/Game%20Vault.zip) · [browse](templates/Game%20Vault) |
| **Code Vault** (apps, sites, bots, scripts) | [Code Vault.zip](https://github.com/XotiicTechStudio/XVault/raw/main/templates/Code%20Vault.zip) · [browse](templates/Code%20Vault) |

Unzip it where you want your vault, start Claude Code in that folder and say **continue**. (With the app, just press **Make my vault**.)

---

## Game Builder (Roblox)

1. **New Game**: pick a genre template (or start blank), describe your idea, add reference pictures. XVault makes the game folder with a design kit (`design/`), `references/`, starter code (theme, UI kit, effects, safe remotes, lighting) and a `CLAUDE.md` with Roblox rules.
2. Claude follows the **7 stages**: understand → visual direction → prepare → assets → vertical slice → playtest loop → save what works, and waits for your OK at each gate.
3. After the core loop works, the **polish pass** scores lighting, materials, VFX and UI from screenshots and fixes the weakest first.

**Connect Roblox Studio.** Studio has an official MCP server: open a place → **Assistant** panel → **⋯ → Manage MCP Servers** → turn on **Enable Studio as MCP server**. Then ask Claude *"Connect Claude Code to the Roblox Studio MCP server"* ([Roblox's guide](https://create.roblox.com/docs/studio/mcp)). The **Roblox Studio** page shows **Connected** when it works. Studio's MCP never publishes your game; publishing is always your click. Save your place first.

**Connect Blender.** On the **Blender** page press **Connect Blender for me**. XVault downloads Blender Lab's official MCP add-on (checked by SHA-256), installs it, backs up Claude Code's settings and tests the connection. The connection lets Claude run Python in Blender, so keep backups of your `.blend` files.

Roblox rules built into Claude's instructions: server-authoritative gameplay, every remote checked on the server, never trusting the client for prices, damage, rewards or inventory, safe player-data saving, no gore.

---

## Code Builder (apps, sites, bots, scripts)

1. **New Project**: pick **Desktop app**, **Website or web app**, **Discord bot** or **Script or tool**, name it and describe it.
2. XVault makes the project folder with `docs/` (brief, plan, architecture, roadmap, decisions, progress, test checklist), a `CLAUDE.md` for that type, and the vault notes (including **00 Start Here**).
3. Claude plans with you first (stack, must-have features), then builds a first working slice, tests it, and saves after every step.

Coding skills: new project, test loop, release, desktop apps (Tauri), websites, Discord bots, scripts.

Code rules built into Claude's instructions: secrets only in `.env` or the system keychain (never in code, Git or notes), every input validated, tested after every change, small commits, and asking before new dependencies, paid services, publishing or deleting.

---

## Prompts

The **Prompts** page has ready-made messages for Claude. Type your game or project name, press **Copy**, and paste into Claude.

- **Set up a Roblox game vault**: the original prompt from the [Claude + Obsidian for Roblox](https://www.youtube.com/watch?v=mHcXNpLnU5I) video.
- **Set up a Roblox game in my XVault vault** and **Set up a code project in my coding vault**: the same idea adapted to XVault, for each builder.
- **Study a reference**, **Pick up where I left off**, **Save before I stop**, **Work cheaply (save tokens)**.

---

## Plugins and saving tokens

The **Plugins** page installs Claude Code add-ons with one click, through Claude Code's own plugin system. Only this checked list, and only when you press **Install**:

| Plugin | What it does | Honest note |
|---|---|---|
| [**Ponytail**](https://github.com/DietrichGebert/ponytail) | Makes Claude write the smallest code that works | Independent tests: about 10% cheaper per task. Known Windows bug can pause messages a few seconds |
| [**context-mode**](https://github.com/mksglu/context-mode) | Keeps big command output out of Claude's context | Best for long sessions. Has an open bug that can use more usage, so watch it the first day |
| [**CodeBurn**](https://github.com/getagentseal/codeburn) | Shows where your tokens go | Doesn't save by itself; shows what to cut |
| [**RTK**](https://github.com/rtk-ai/rtk) | Shortens command output before Claude reads it | A separate program you download yourself; tests found little saving |

The biggest savings come from habits, and XVault builds them in: one task per chat, short checkpoints, `/compact` at break points, text checks instead of screenshots, and Claude reading only the notes a task needs.

---

## Community

The **Community** page connects XVault users:

- **Announcements** from Xotiic Tech.
- **Chat** with rooms (#general, #help, #showcase, #roblox, #code), live.
- **Suggestions**: post ideas and vote; see which are planned or done.
- **Vaults**:
  - **Shared by people**: download vaults others shared, into a new folder.
  - **Find on GitHub**: search public premade vaults and use one in a click.
  - **Share my vault**: makes a safe zip of your vault (private checkpoints, Git data, plugins and anything that looks like a password or key are left out), then shares it to Community if you want.

Joining needs only a username (no email). Be kind, and never post passwords, keys or personal info. Every message, suggestion and vault can be reported, and moderators can remove posts and ban.

Running your own copy? The server is free to host on **Supabase** and **Render**. Follow [community/COMMUNITY_SETUP.txt](community/COMMUNITY_SETUP.txt) (database SQL included).

---

## Never lose progress

- **Checkpoints**: after every finished step Claude updates `_XVault/SESSIONS/Active.md` with what's done and the **next exact action**. The **Sessions** page shows it and its history.
- **Continue where I left off** (Home) opens Claude in your vault and carries on from the checkpoint.
- **Remind Claude where you left off** (Setup): every new, resumed or compacted Claude chat is told your vault, your next step and to save as it goes. It picks the right vault for the folder Claude starts in.
- **Account Handoff**: save, sign in with another Claude account you own, and type **continue**.

If usage runs out mid-task, at most one step is lost.

---

## Other AIs

Claude Code is the main helper, but the **AI helpers** page also supports the **Claude desktop app**, **Codex** (OpenAI), **Gemini CLI** (Google) and **OpenCode** (any provider, or a free local model from Ollama or LM Studio). XVault installs them with npm after asking, can give them your Studio and Blender connections, and adds `AGENTS.md` / `GEMINI.md` next to `CLAUDE.md` so every AI follows the same rules and checkpoint. Each uses its own official login; XVault never stores API keys or pays for anything.

---

## Every page

| Page | What it does |
|---|---|
| **Home** | Your tools, vault and latest work at a glance. Continue where you left off, Make my vault |
| **Setup** | Checks your PC for the current builder; Remind Claude switch |
| **How to use** | Step-by-step guide for the current builder |
| **New Game / New Project** | Start something new from your idea |
| **Projects** | Every game or project: folder, vault notes, next step, Start Claude, Continue |
| **Claude Code** | Start Claude in the vault or a project; sign in |
| **AI helpers** | Other AIs and the Claude desktop app |
| **Roblox Studio, Blender, Ropilot** | Game Builder connections |
| **Notes** | The built-in note editor |
| **Skills** | Read, add or remove skills; approve skills Claude proposes |
| **Prompts** | Copy-ready prompts |
| **Plugins** | Token-saving Claude Code add-ons |
| **Community** | Announcements, chat, suggestions, shared and GitHub vaults |
| **Knowledge Vault** | The live graph of your notes |
| **Sessions** | Your checkpoint and its history |
| **Account Handoff** | Switch between your own Claude accounts safely |
| **Settings** | Folders per builder, startup choice, animations, theme |
| **Updates** | Install updates, version history |
| **Diagnostics** | Version, logs and recent activity for bug reports |

---

## Safety and privacy

- **No passwords, cookies, tokens or API keys** are stored by XVault. Sign-in always goes through each tool's official login.
- **Your notes and projects stay on your PC.** XVault goes online only to check for updates, when you press a link, search GitHub, install a plugin you chose, or use **Community**.
- **Community** is optional. It stores your username and what you post (chat, suggestions, shared vaults) on the Community server. Shared vaults are checked by the server, and only notes and pictures are allowed in. Downloaded vaults only ever bring notes and pictures into a new folder; nothing in them is run.
- **Claude asks first** before publishing, purchases, deleting files, big or irreversible changes, installs, settings changes or anything paid.
- **Nothing is overwritten.** New projects, templates and skills only add missing files. The note editor refuses to overwrite a note that changed elsewhere. Deleted notes go to `.trash`.
- **XVault only works in your folders**: its data folder, your vaults and projects folders, and folders you linked.
- **Plugins** install only from the fixed list, only when you press Install.

Settings and logs live in `%APPDATA%\com.xvault.desktop\`.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| **"Windows protected your PC"** | Click **More info → Run anyway**. Check the SHA-256 above if you want to be sure. |
| **"Choose your vault folder in Settings first"** | Press **Make my vault** right there, or choose your existing vault in Settings. |
| **My vault or projects disappeared** | You're in the other builder. Press **Game** or **Code** at the top of the sidebar. |
| **Claude Code: Not installed / Not signed in** | Install it from the [official guide](https://docs.anthropic.com/en/docs/claude-code), then **Claude Code → Sign in**. |
| **Roblox Studio: Not connected** | Studio must be open with a place, the MCP switch on, and Claude Code connected. See [Game Builder](#game-builder-roblox). |
| **Find my games doesn't list my game** | It needs `default.project.json`, `PROJECT_BRIEF.md` or a saved `.rbxl`. Or use **Link code folder**. |
| **Notes says "changed outside the editor"** | Claude (or another app) edited the note. Choose **Reload theirs** or **Keep mine**. |
| **Knowledge Vault shows 0 notes** | Settings → Vault folder must be the folder that *contains* your notes. |
| **A plugin install failed** | Update Claude Code, check your internet, try again. The Plugins page shows Claude Code's own message. |
| **Claude feels slow after installing Ponytail** | Its known Windows bug. **Plugins → Uninstall**. |
| **Community says it isn't set up** | The Community server isn't online yet, or GitHub's cache is catching up (wait 5 minutes). Vaults → Find on GitHub and Share my vault still work. |
| **Code Builder: Node.js / Rust / Python missing** | Install what your project type needs, restart XVault, **Check my PC**. Python from the Microsoft Store shortcut doesn't count. |
| **Animations feel heavy** | Settings → Animations → **Reduced** (also follows Windows' reduce-motion setting). |
| **Something else** | Copy what **Diagnostics** shows and ask in the [Discord](https://discord.gg/SVvZFnct37). |

---

## FAQ

**Do I need Obsidian?** No. XVault has its own note editor and graph. Your notes are plain Markdown, so Obsidian still works if you like it.

**Does XVault cost anything?** No. You need your own Claude plan for Claude Code. XVault never pays for anything or uses paid tools on its own.

**Can I use both builders?** Yes. Each has its own vault, projects folder, graph and settings. Switch at the top of the sidebar.

**Will Claude publish my game or app?** Never by itself. Publishing, pushing and releasing always need your OK.

**Can I share my vault?** Yes: **Community → Vaults → Share my vault**. Your private checkpoints and anything that looks like a secret are left out.

**Is my data used to train AI?** XVault sends nothing anywhere except what's listed under [Safety and privacy](#safety-and-privacy). What you send to Claude follows Anthropic's own terms.

---

## Uninstall and support

**Uninstall**: Settings → Apps → Installed apps → XVault → Uninstall. Your vaults, projects and skills are not removed. To remove everything, also delete `%APPDATA%\com.xvault.desktop\` and, if you want, the skills XVault added in `%USERPROFILE%\.claude\skills\` (each has a `.xvault-skill` file).

**Support**: 💬 [Discord](https://discord.gg/SVvZFnct37) for help, bugs, ideas and showing off what you made. With a bug, include your XVault version (bottom of the sidebar), what you clicked and what happened, and what **Diagnostics** shows. Or post it in **Community → Suggestions**.

<div align="center">

**XVault 0.6.0** · Made by Xotiic Tech

*Roblox, Blender, Obsidian, Claude, Claude Code, Discord, Supabase, Render, Tauri, Node.js, Python, Rust and VS Code are trademarks of their owners. XVault is an independent tool, not affiliated with or endorsed by any of them. See [third-party notices](third-party/THIRD_PARTY_NOTICES.md).*

</div>

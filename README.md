<div align="center">

# XVault

### Make Roblox games — and apps, websites, bots and tools — with Claude. Your tools, notes and progress, all in one place.

**Windows 10 / 11 · Free · by Xotiic Tech**

🎮 **Game Builder** for Roblox · 💻 **Code Builder** for everything else

[**⬇ Download the installer**](downloads/XVault_0.5.1_x64-setup.exe) · [**💬 Support Discord**](https://discord.gg/SVvZFnct37)

![XVault — Knowledge Vault graph](docs/knowledge-vault.jpg)

</div>

---

## Contents

1. [What is XVault?](#what-is-xvault)
2. [Game Builder and Code Builder](#game-builder-and-code-builder)
3. [What you need](#what-you-need)
4. [Download & install](#download--install)
5. [Free vault templates (no app needed)](#free-vault-templates-no-app-needed)
6. [First-time setup (5 minutes)](#first-time-setup-5-minutes): the two folders, what's in a vault, terminal or desktop app, [already have a game?](#already-have-a-game)
7. [Make your first game](#make-your-first-game)
8. [The XVault workflow (how Claude makes a game with you)](#the-xvault-workflow)
9. [Code Builder: apps, websites, bots and tools](#code-builder-apps-websites-bots-and-tools)
10. [Every page explained](#every-page-explained)
11. [Knowledge Vault graph](#knowledge-vault-graph)
12. [Skills](#skills)
13. [Connecting Roblox Studio](#connecting-roblox-studio)
14. [Connecting Blender](#connecting-blender)
15. [Other AIs: ChatGPT, Gemini, local models](#other-ais-chatgpt-gemini-local-models)
16. [Checkpoints, continue & switching accounts](#checkpoints-continue--switching-accounts) (and [never losing progress](#ran-out-of-usage-without-saving-nothing-is-lost))
17. [Things to say to Claude](#things-to-say-to-claude)
18. [Updates & themes](#updates--themes)
19. [Safety & privacy](#safety--privacy)
20. [Troubleshooting](#troubleshooting)
21. [FAQ](#faq)
22. [Uninstall](#uninstall)
23. [Support](#support)

---

## What is XVault?

XVault is a desktop control panel for building Roblox games with **Claude Code** (Anthropic's AI coding assistant).

- **Claude** writes the Luau code, plans the game and fixes bugs.
- **Roblox Studio** runs the game. Claude edits and playtests your place through Roblox's official Studio connection (MCP).
- **Blender** (optional) makes 3D models. Claude can model in it through Blender's official connection.
- **Your vault** (an Obsidian-style folder of Markdown notes) is the project memory: plans, to-dos, progress and checkpoints, so Claude always knows where you left off.

XVault ties these together. It checks that everything is set up, starts Claude in the right folder with the right instructions, and shows your notes as a live graph. It also gives Claude a pack of expert Roblox skills and keeps your progress so you can pick up any time.

**You don't need to know how to code.** Describe the game you want, press **Start project**, and Claude builds it with you step by step. It asks before anything important.

And it isn't only for Roblox: **Code Builder** does the same for desktop apps, websites, Discord bots and scripts.

---

## Game Builder and Code Builder

XVault has two builders in one app. When it opens, you pick one:

| | 🎮 Game Builder | 💻 Code Builder |
|---|---|---|
| **For** | Roblox games | Desktop apps (like XVault or CrimsonCheck), websites and web apps, Discord bots, scripts and tools |
| **Tools** | Roblox Studio, Blender, Ropilot | Git, Node.js, Python, Rust, VS Code |
| **New…** | **New Game**: 12 genre templates, art direction, design kit, starter kit | **New Project**: pick the type, describe it, get a plan kit and rules for that kind of project |
| **Knowledge vault** | Your Roblox vault and its graph: Game Dev Guide, game recipes | Its **own** coding vault and graph: Coding Guide, Test Loop and Release recipes |
| **Projects folder** | e.g. `D:\Roblox Games` | Its **own**, e.g. `D:\CODE` |
| **Skills** | 34 Roblox skills | 7 coding skills |
| **Checkpoint** | In the Roblox vault | In the coding vault |

- **Switch any time** with the **Game / Code** switch at the top of the sidebar. Each builder keeps its own folders, so nothing gets mixed up.
- **Remember my choice**: tick it on the start screen to skip the question next time. Change it in **Settings → When XVault opens**.
- Shared by both: Claude Code and the other AI helpers, Account Handoff, the Remind Claude switch, Updates, themes and Diagnostics.

---

## What you need

| | Needed? | Where to get it |
|---|---|---|
| **Windows 10 or 11** (64-bit) | ✅ Required | — |
| **Claude Code** + a Claude account (Pro / Max) | ✅ Required (or another AI, see [Other AIs](#other-ais-chatgpt-gemini-local-models)) | [Official guide](https://docs.anthropic.com/en/docs/claude-code), or use it inside the [Claude desktop app](https://claude.ai/download) |
| **Roblox Studio** | ✅ Required | [create.roblox.com](https://create.roblox.com/) |
| **Git** | Recommended | [git-scm.com](https://git-scm.com/) |
| **Obsidian** | Optional (to edit notes) | [obsidian.md](https://obsidian.md/) |
| **Blender** 5.1 or newer | Optional (3D models) | [blender.org](https://www.blender.org/) or the Microsoft Store |
| **Ropilot** | Optional, paid | Not needed for anything in XVault |

**For Code Builder** (only what your project type needs; the Setup page shows what's missing):

| | Needed for | Where to get it |
|---|---|---|
| **Git** | Every project (saves every version) | [git-scm.com](https://git-scm.com/) |
| **Node.js** (LTS) | Desktop apps, websites, Discord bots | [nodejs.org](https://nodejs.org/) |
| **Rust** | Desktop apps made with Tauri (like XVault) | [rustup.rs](https://rustup.rs/) (plus the Visual Studio C++ build tools it asks for) |
| **Python** | Scripts and tools (optional) | [python.org](https://www.python.org/) (tick *Add to PATH*) |
| **VS Code** | Optional, to read and change the code yourself | [code.visualstudio.com](https://code.visualstudio.com/) |

XVault itself doesn't need Node.js, Python or anything else. WebView2 is built into Windows 11, and the installer adds it on Windows 10 if it's missing.

---

## Download & install

There is one file: the installer. Only the newest version is kept here; older versions can still be installed from **Updates → Version history** inside XVault.

1. Download **[XVault_0.5.1_x64-setup.exe](downloads/XVault_0.5.1_x64-setup.exe)**.
2. Double-click it.
3. Windows may show **"Windows protected your PC"** because XVault isn't code-signed yet. Click **More info → Run anyway**.
4. It installs for your user only (no admin prompt) and adds a Start menu and desktop shortcut with the crimson ✖ icon.

### Check your download (optional)

In PowerShell: `Get-FileHash .\XVault_0.5.1_x64-setup.exe`

| File | SHA-256 |
|---|---|
| `XVault_0.5.1_x64-setup.exe` | `2D7ACC91C0F9D8AE76AAD27423FDFDB596A740B3D7053BB86E97C1C146B80F50` |

---

## Free vault templates (no app needed)

Both ready-made vaults are free to download and use, with or without the XVault app. Open the folder in [Obsidian](https://obsidian.md) and point Claude Code at it.

| Template | What's inside | Download |
|---|---|---|
| **Game Vault** (Roblox) | `CLAUDE.md` rules for Claude, `HOME.md`, the Game Dev Guide, proven workflows, note templates (Decision Record, Bug Report, Daily Note, Mechanic Spec, Playtest Notes, Asset Request), `DAILY/`, the `_XVault` checkpoint, `/continue`, `/save-checkpoint` and `/save-workflow` commands, Obsidian graph colours | [Game Vault.zip](https://github.com/XotiicTechStudio/XVault/raw/main/templates/Game%20Vault.zip) |
| **Code Vault** (apps, websites, bots, scripts) | `CLAUDE.md` rules, `HOME.md`, the Coding Guide (planning, structure, Git, testing, security, UI, desktop apps, websites, Discord bots, scripts, releases), workflows, note templates (Decision Record, Bug Report, Daily Note, Feature Spec, Release Notes, Project Overview), `DAILY/`, the checkpoint and commands, Obsidian graph colours | [Code Vault.zip](https://github.com/XotiicTechStudio/XVault/raw/main/templates/Code%20Vault.zip) |

You can also browse them first: [templates/](templates/).

**How to use one**
1. Download the zip and unzip it where you want your vault (for example `D:Code Vault`).
2. Open that folder in Obsidian (Open folder as vault). The graph colours, Templates and Daily notes are already set up.
3. Start Claude Code in that folder and say **continue**. Claude reads `CLAUDE.md` and `HOME.md` and follows the vault's rules.
4. Using the XVault app? Skip all this: press **Make my vault** and XVault does it for you.

---

## First-time setup (5 minutes)

This section sets up **Game Builder** (Roblox). For apps, sites, bots and tools, see [Code Builder](#code-builder-apps-websites-bots-and-tools): the steps are the same, with its own two folders.

### The two folders XVault needs

Each builder works with **two separate folders**. Getting these right is most of the setup.

| | Vault folder | Projects folder |
|---|---|---|
| **What it is** | Your **notes and knowledge**: plans, to-dos, progress, the game-dev guide and Claude's rules. | Your games' **code and files**, one folder per game. |
| **Example** | `Documents\XVault` or `D:\XVault` | `D:\Roblox Games` |
| **What's inside** | See the table below. | `D:\Roblox Games\MyObby\` with `PROJECT_BRIEF.md`, `design/`, `references/` and (Rojo games) `default.project.json` + `src/` |
| **Opened with** | XVault, and optionally Obsidian | Roblox Studio, Rojo / VS Code, Claude |
| **Brand new?** | Make an **empty folder**; XVault fills it in for you | Make an **empty folder**; New Game creates game folders in it |

> **Keep them apart.** Notes go in the vault, code goes in the Projects folder. Don't put the vault inside a game folder or a game folder inside the vault.

**What XVault looks for in your vault** (all created for you by *Set up this folder as my vault*):

| File / folder | What it's for |
|---|---|
| `CLAUDE.md` | The rules Claude follows in this vault (safe Roblox code, ask before big changes, read notes first). |
| `HOME.md` | The start page: your games, the guide and your recipes. |
| `GAME DEV GUIDE/` | 17 short notes on making better Roblox games (design, art, lighting, UI, game feel, performance, security, saving, money, growth). |
| `WORKFLOWS/` | Recipes that worked, so Claude repeats them the same way. Say "save this workflow" to add one. |
| `PROJECTS/<Game>/` | Each game's notes: Overview, Brief, TODO, Progress, Build Log, References. Made by New Game or Projects → *Add notes*. |
| `_XVault/SESSIONS/Active.md` | **The checkpoint**: where you left off. Claude updates it when you say *save checkpoint* and reads it when you say *continue*. |
| `.claude/commands/` | Shortcuts Claude understands: `/continue`, `/save-checkpoint`, `/save-workflow`. |
| `.obsidian/` | Only if you open the folder in Obsidian (optional). |

### Step by step

1. **Open XVault.** After a short crimson ✖ intro, XVault asks **"What are you building today?"**. Pick **Game Builder** (tick *Remember my choice* if you only make Roblox games). You land on **Home**.
2. **Settings → Vault folder.** Press **Browse…** and pick your notes folder.
   - Already use Obsidian? Pick that vault (the folder that *contains* `.obsidian`; picking `.obsidian` itself by mistake is fine too).
   - Starting fresh? Make an empty folder such as `Documents\XVault` and pick it.
3. **Settings → Projects folder.** Pick (or make) the folder for your games' code, e.g. `D:\Roblox Games`. Press **Save**.
4. **Home → Knowledge vault card.** If it says *No CLAUDE.md*, press **Set up this folder as my vault**. XVault adds the files above. It only creates missing files and never changes anything already there.
5. **Setup page.** Press **Check my PC**. Every row should be green or say *optional*; each red row says how to fix it. (Git found but not on PATH? The row tells you the one command to fix it.)
6. **Claude sign-in.** If Setup says *Not signed in*, press **Sign in**. Claude's own login opens; XVault never sees your password.
7. **Skills page.** Press **Add all**. Claude now has expert Roblox know-how in every project.
8. **Roblox Studio.** Open Studio with a place and turn on its MCP server ([how](#connecting-roblox-studio)).
9. **Blender (optional).** Blender page → **Connect Blender for me** ([details](#connecting-blender)).
10. **Setup → Get Claude ready** (do this once per Claude account). Claude opens in your vault with a starter message. It:
    - reads your vault's `CLAUDE.md`, `HOME.md` and checkpoint;
    - checks its tools (Roblox Studio, Blender, skills) and tells you what's missing and which XVault page fixes it;
    - **asks you**, then saves a short **XVault memory** in `~/.claude/CLAUDE.md` (your folders and rules), so it remembers them in every project;
    - asks whether you want to **start a new game** or **keep working on one you have**.

You're ready. Next: [already have a game](#already-have-a-game) or [start from scratch](#make-your-first-game).

### Claude in a terminal, or the Claude desktop app?

Both are the **same Claude Code**, with the same skills, Roblox Studio and Blender connections. Pick on **AI helpers**:

| | Claude Code (terminal) — default | Claude desktop app |
|---|---|---|
| What opens | Its own window, already in the right folder, with your first message typed in | The Claude app; your first message is **copied** |
| What you do | Just answer Claude | In the **Code** tab, choose the folder XVault names, press **Ctrl+V** and **Enter** |
| Good for | The fewest clicks | If you prefer the app's window, chat history and file view |

### Already have a game?

1. Finish the setup above (both folders, vault set up, Get Claude ready).
2. **Projects → Find my games.** XVault looks in your Projects folder, Documents, Desktop, Downloads, OneDrive and your drives for:
   - **Rojo projects** (a `default.project.json` file),
   - **XVault games** (`PROJECT_BRIEF.md` or `design/GAME_BRIEF.md`),
   - **saved places** (`.rbxl` / `.rbxlx` files).
   It only reads folder and file names and changes nothing. Press **Add** next to yours.
   Not found? It may be a place saved only on Roblox: in Studio use **File → Save to File As…** into a folder inside your Projects folder, then search again. Or press **Link code folder** on the game's card and pick its folder.
3. On the game's card, follow the **Next step** tip. Usually:
   - **Add notes**: creates `PROJECTS/<Game>/` in your vault (Overview, TODO, Progress).
   - **Add design kit**: adds a `design/` folder of planning docs (only missing files).
   - **Add CLAUDE.md**: rules for Claude inside the game folder.
4. Open the game in **Roblox Studio** and turn on the MCP server.
5. Press **Start Claude** on the card. Tell it what you want: *"Read my notes and tell me where this game stands"*, *"Make the models look better"*, *"Fix the bugs"*.
6. Before you stop: say **save checkpoint**. Next time press **Continue**.

---

## Make your first game

> **Already have a game?** Go to **Projects** and press **Find my games**. XVault looks in your Projects folder, Documents, Desktop, Downloads and your drives for Rojo projects and saved `.rbxl` / `.rbxlx` places, and lists them so you can add them with one click. It only reads folder names and changes nothing.

1. Go to **New Game**.
2. **Pick a starting point.** There are 12 ready-made genres: *Obby, Tycoon, Simulator, Tower Defense, Horror Escape, Adventure RPG, Racing, Arena Battle, Roleplay Town, Survival, Creature Collector, Puzzle Rooms*. You can also start from **My own idea**, or from a template you saved earlier.
3. **Describe it.** Every box is pre-filled by the template; change anything:
   - **Name**: also becomes the folder name.
   - **The idea in one line** and the **core gameplay loop** (what players do over and over).
   - **Must-have features**: one per line, as specific as you like.
   - **Art style**, look & feel, **how people play** (solo / co-op / competitive), players per server.
   - **Devices** (PC, mobile, console, VR), **save progress**, and **money** (none, game passes, developer products…).
4. **References.** Paste links (YouTube, Roblox games, images) and/or add files (sketches, images, models, docs). Files are copied into the project's `references` folder; your originals stay where they are.
5. **Where & how.**
   - New folder or an existing project.
   - Code setup (Studio only, or Rojo).
   - The first step: **Design with Claude first** (recommended: Claude asks questions and plans the game with you before building) or **Build first playable now** (a short design, then a playable slice).
   - Which tools Claude may use: Studio, skills, web search, Blender, Ropilot. Each switch shows whether that tool is ready.
6. **Check the brief.** The preview shows exactly what Claude will read. Press **Edit the text** to change it by hand.
7. Press **Start project**. XVault:
   - creates the folder and writes `PROJECT_BRIEF.md` into it (an existing brief is never overwritten);
   - copies your references;
   - adds the **design kit**: a `design/` folder (game brief, game design, gameplay loop, art direction, world, UI, technical architecture, asset list, roadmap, playtest checklist, decisions, progress) and `references/REFERENCES.md`;
   - adds notes to your vault under `PROJECTS/<name>/`: Brief, Overview, TODO and Progress;
   - opens **Claude Code** in the project, telling it to read the brief and start.
8. In the Claude window, Claude follows [the XVault workflow](#the-xvault-workflow): design first, then a small polished slice, tested in Studio as it goes. Answer its questions; it asks before publishing, buying, deleting or anything that can't be undone.

💡 **Save as my template** stores your current form, minus the links, so you can reuse it for your next game.

---

## The XVault workflow

Claude doesn't build your whole game in one go. The **xvault-new-game** skill works in 7 stages, and after each one it shows you a short summary and **waits for your OK**:

| # | Stage | What happens |
|---|---|---|
| 1 | **Understand the game** | Claude researches the genre and asks you short questions (audience, core loop, what makes it unique, progression, multiplayer, art style). Together you fill `GAME_BRIEF`, `GAME_DESIGN` and `GAMEPLAY_LOOP`. Nothing is built yet. |
| 2 | **Pick the look** | Claude studies your references and writes `ART_DIRECTION.md`: mood, palette, shapes, materials, lighting and scale (the **xvault-art-director** skill). |
| 3 | **Prepare** | It inspects your place or folder, plans the scripts and the server checks, lists the assets, and shows you what the first playable version will contain. |
| 4 | **Make the assets** | Custom models go through the **xvault-blender-pipeline** skill (templates for characters, creatures, props, buildings, environment pieces and rigs), or clean placeholders if Blender isn't connected. |
| 5 | **Build a vertical slice** | One small, complete, good-looking piece of the game: one area, the full loop, one menu flow. Then the game grows one roadmap stage at a time. |
| 6 | **Test and improve** | After every change the **xvault-playtest** skill runs the game in Studio, reads errors, plays the loop, takes screenshots and fixes problems. It checks functionality, visuals, multiplayer, security, performance, mobile and regressions, and never says "works" without testing. |
| 7 | **Save what works** | Progress, decisions and a checkpoint go to your vault. A technique that worked well can become a **skill proposal** (**xvault-workflow-memory**), which you approve or reject on the Skills page. Nothing is used until you approve it. |

**Not starting from scratch.** Every new game (and **Add design kit** on an older one) gets, besides the `design/` docs:

| Where | What |
|---|---|
| `CLAUDE.md` (game folder) | The game's own rules for Claude: what to read first, the quality bar, server checks, testing. |
| `starter/src/shared/Theme.luau` | Every colour, font, size and animation timing in one place (filled from your art direction). |
| `starter/src/client/UIKit.luau` | Styled buttons and panels with hover, press and open animations and sounds. |
| `starter/src/client/VFX.luau` | Effects from templates, hit flash and camera shake, with a limit that protects phones. |
| `starter/src/server/Net.luau` | Server remotes that check argument types and rate-limit spam before your code runs. |
| `starter/studio/ApplyLighting.luau` | 5 lighting + post-processing presets, applied in one go. |
| `PROJECTS/<Game>/` (vault) | Overview, Brief, TODO, Progress, **Playbook** (each stage with its skill and recipe), **Build Log** and **References**. |

Claude places the starter modules in Studio and tests them before building on them. Only missing files are created.

**Make it look high-end (Quality pack).** Once the loop works, say *"do a polish pass"*. The **xvault-polish-pass** skill plays the game, screenshots the same 6 views every time (spawn, play area, wide shot, the action, HUD, phone), scores lighting, materials, composition, assets, VFX, UI, audio and performance from 1 to 5, fixes the **lowest** area first with the matching skill, and shows you before/after. You have the final say on the look. The vault recipe is `WORKFLOWS/Polish Pass - High-End Look.md`.

Just say *"make me a survival game"* and Claude starts at stage 1. Older games get the same `design/` folder with **Add design kit** on the Projects page; it only adds missing files, so your own docs are kept.

---

## Code Builder: apps, websites, bots and tools

Code Builder is XVault for everything that isn't a Roblox game. It works like Game Builder: Claude plans with you first, builds in small tested steps, and saves progress to a vault so you can stop and continue any time.

### Set it up (once)

1. Pick **Code Builder** on the start screen (or press **Code** at the top of the sidebar).
2. **Settings → Code Builder folders.** These are separate from your Roblox ones:
   - **Vault folder**: your coding notes, e.g. `D:\code vault` (make an empty folder).
   - **Projects folder**: where your code projects live, e.g. `D:\CODE`.
   Press **Save**.
3. **Home → Set up this folder as my vault.** XVault fills the coding vault:

   | File / folder | What it's for |
   |---|---|
   | `CLAUDE.md` | Claude's rules for code: plan first, secrets only in `.env`, validate input, test after every change, Git from day one, save as you go. |
   | `HOME.md` | The start page: your projects, the guide, your recipes. |
   | `CODING GUIDE/` | 12 short notes: planning, project structure, Git and backups, testing and debugging, security and secrets, UI and UX, desktop apps, websites, Discord bots, scripts and tools, releases and updates. |
   | `WORKFLOWS/` | Recipes: **Test Loop**, **Release a Desktop App**, **Save Tokens and Never Lose Progress**, and yours (say "save this workflow"). |
   | `PROJECTS/<Project>/` | Each project's Overview, Brief, TODO, Progress, Build Log and **Playbook**. |
   | `_XVault/SESSIONS/Active.md` | The coding checkpoint. |
   | `.claude/commands/` | `/continue`, `/save-checkpoint`, `/save-workflow`. |

4. **Setup.** Shows Git, Claude Code, Node.js, Python, Rust and VS Code. Install what your kind of project needs (see [What you need](#what-you-need)). Then press **Get Claude ready**: Claude learns your coding vault, checks `git`, `node`, `python` and `cargo`, saves an *XVault Code Builder* memory (after asking) and asks what you want to build.
5. **Skills → Add all** to add the 7 coding skills.

### Start a project

1. **New Project.** Pick what you're building:

   | Type | Starts with | Example |
   |---|---|---|
   | **Desktop app** | Tauri 2 + React + TypeScript | A Windows app with its own window and installer, like XVault or CrimsonCheck |
   | **Website / web app** | Vite + React, or Next.js if it needs a server | A landing page for your game, a dashboard |
   | **Discord bot** | Node + discord.js | A bot that posts update notes and gives roles |
   | **Script / tool** | Python or Node | A tool that sorts screenshots into folders |

   Claude explains the choice and asks before using anything else.
2. **Describe it**: name, the idea, must-have features, look and feel, notes, and reference files (screenshots, mockups).
3. **How to start**: *Plan it with me first* (recommended) or *Start building* (a few quick questions, then the first working version).
4. Press **Start project**. XVault:
   - creates the folder in your Code Builder projects folder and writes `PROJECT_BRIEF.md`;
   - adds `CLAUDE.md` with the rules for that kind of project (for a bot: the token only in `.env`, least permissions, test server first);
   - adds a **plan kit** in `docs/`: BRIEF, PLAN, ARCHITECTURE, ROADMAP, DECISIONS, PROGRESS, TEST_CHECKLIST;
   - adds the project's notes to your coding vault, including a **Playbook**;
   - opens Claude Code, which reads everything and starts planning with you.

Already have a project (like XVault or CrimsonCheck)? Put it in your Code Builder projects folder, or use **Projects → Link code folder**, then **Add vault notes** and **Add CLAUDE.md** on its card.

### How Claude builds it with you

| # | Stage | What happens |
|---|---|---|
| 1 | **Understand** | Claude asks only what changes the build: who it's for, the 3–5 must-have features, where it runs, anything paid or public. Fills `docs/BRIEF.md`. |
| 2 | **Plan** | It proposes the stack, screens or commands, data and risks (`PLAN`, `ARCHITECTURE`, `ROADMAP`). **You approve the plan** before anything is installed. |
| 3 | **Set it up** | The project is made with the official starter (`npm create tauri-app`, `npm create vite`, …), plus Git, a `.gitignore` that keeps `.env` out, `.env.example` and a README. It runs once. |
| 4 | **First working slice** | The smallest version of the main feature, working end to end. You try it. |
| 5 | **Build out** | Small steps from the roadmap. After every change the **Test Loop**: type check, unit tests, run it, try it by hand (and a wrong input), read the last lines of the logs, fix, commit. |
| 6 | **Release** | When you want to ship: version bump, release notes, build, install and smoke-test, SHA-256 checksum, one installer, update manifest. **Publishing is always your OK.** |
| 7 | **Save what works** | Progress, the Build Log, the checkpoint, and recipes worth keeping. |

### The coding skills

| Skill | What it does |
|---|---|
| **xcode-new-project** | The 7 stages above, with gates and the plan kit. |
| **xcode-test-loop** | Test after every change, and report honestly what was and wasn't tested. |
| **xcode-release** | Versions, release notes, one installer, checksums, update manifest, announcement. |
| **xcode-desktop-app** | Tauri 2 + React + TypeScript: commands, security, app data, tests, building the installer. |
| **xcode-web-app** | Vite or Next.js, forms, secrets on the server, phones, accessibility, hosting choices. |
| **xcode-discord-bot** | discord.js slash commands, keeping the token secret, intents, admin checks, rate limits. |
| **xcode-scripts** | Python / Node tools with arguments, dry-run, backups, clear output and errors. |

---

## Every page explained

The **Game / Code** switch at the top of the sidebar changes builder. Pages work the same in both, using that builder's own vault and projects folder; Roblox Studio, Blender and Ropilot only appear in Game Builder.

### Overview
| Page | What it does |
|---|---|
| **Home** | Status of your tools at a glance (Game: Claude, Studio, Blender, Ropilot · Code: Claude, Git, Node.js, VS Code); your vault (with **Set up this folder as my vault** if it's new); recent activity; **Next up** from your checkpoint. Big buttons: *Start a new game / project*, *Open a game / project*, **Continue where I left off** (opens Claude in your vault and carries on from the checkpoint). |
| **Setup** | Checks this PC and explains anything missing in plain English. Game Builder: Git, Claude Code (and sign-in), Roblox Studio, the Studio connection, Blender, Obsidian, Ropilot. Code Builder: Git, Claude Code (and sign-in), Node.js, Python, Rust, VS Code, Obsidian. **Get Claude ready** opens Claude with a starter message so it learns your vault, checks its tools, saves an XVault memory (after asking) and asks what you want to make. **Remind Claude where you left off** turns the session reminder on or off ([details](#ran-out-of-usage-without-saving-nothing-is-lost)). |
| **How to use** | Inside-the-app guide for the builder you're in: step lists for an existing project and for starting from scratch, your folders explained, terminal vs desktop app, how Claude builds with you, and saving tokens. |

### Build
| Page | What it does |
|---|---|
| **New Game** (Game Builder) | Templates, the game form, references, brief preview and **Start project** ([details](#make-your-first-game)). |
| **New Project** (Code Builder) | Pick desktop app, website, Discord bot or script; describe it; **Start project** ([details](#start-a-project)). |
| **Projects** | Every game (or code project, in Code Builder) in one card: its code folder and its vault notes together, with TODO progress and a plain-English **Next step**. **Find my games** looks for the Roblox games already on your PC. **Start Claude**, **Continue**, open the folder, or open the notes in Obsidian. Setup buttons add missing pieces (link a code folder elsewhere on your PC, add vault notes, add a `CLAUDE.md`, add the design kit). They never replace files that already exist. |
| **Claude Code** | Version, account and plan; start Claude in the vault or any project; continue from the last checkpoint. |
| **Roblox Studio** | Whether Studio is open and whether Claude can reach it, plus how to connect. |
| **AI helpers** | Use Claude Code in a terminal or the **Claude desktop app**, **Codex (ChatGPT)**, **Gemini CLI** or **OpenCode** (almost any AI, including free local models through Ollama or LM Studio). Install, pick your main helper, and give it Roblox Studio + Blender ([details](#other-ais-chatgpt-gemini-local-models)). |
| **Blender** | Whether Blender is installed and connected, a one-click **Connect Blender for me** button, an asset checklist (Blender → Roblox), and ideas to ask Claude. |
| **Ropilot** | Optional paid helper. Shows what it overlaps with. XVault never starts it or spends its credits. |

### Knowledge
| Page | What it does |
|---|---|
| **Skills** | Search the Roblox skill pack (Game Builder) or the coding skills (Code Builder); read, add, update or remove skills; approve or reject skills Claude proposed ([details](#skills)). |
| **Knowledge Vault** | A live graph of every note and link in the current builder's vault, like Obsidian's graph view ([details](#knowledge-vault-graph)). |
| **Sessions** | Your latest checkpoint (`_XVault/SESSIONS/Active.md`), **Continue in Claude**, and all earlier checkpoints to read. |

### System
| Page | What it does |
|---|---|
| **Account Handoff** | Save a checkpoint, switch to another Claude account you own, continue. |
| **Settings** | The current builder's vault folder and projects folder, **When XVault opens** (ask Game or Code every time, or open the last one), animations (Full / Reduced) and the colour **theme**. |
| **Updates** | Check GitHub for a new XVault, download it (checked against its SHA-256), choose automatic updates, and browse the **version history**: read what each version added or go back to an older one ([details](#updates--themes)). |
| **Diagnostics** | App version, data and log locations, recent activity, for troubleshooting. |

---

## Knowledge Vault graph

Each builder has its **own** knowledge vault and graph: Game Builder shows your Roblox vault, Code Builder shows your coding vault, and each remembers its own graph settings (colour groups, filters, forces).

**No vault yet?** When a page says "Choose your vault folder", use **Make my vault** right there: press **Choose where…**, give it a name and press **Make my vault**. XVault creates the folder, fills it with a ready-made vault for that builder (rules for Claude, the Game Dev Guide or Coding Guide, proven recipes, a `TEMPLATES/` folder with note templates such as Decision Record, Bug Report and Daily Note, a `DAILY/` folder, the checkpoint and Obsidian graph colours) and sets it in Settings. If you have no projects folder yet, one is made next to it. It never fills a folder that already has files in it.

Every Markdown note in your vault is a dot. Every `[[link]]` or `[text](note.md)` between notes is a line. Bigger dots have more links. It reads the same files Obsidian does and **updates by itself within a few seconds** when you, Obsidian or Claude change a note.

**Mouse**
- **Scroll** to zoom. **Drag the background** to pan. **Drag a dot** to move it; the others follow.
- **Hover** a dot to highlight it and its neighbours.
- **Click** a dot to open the side panel: the note's text (links inside it are clickable), its tags, *Links to* and *Linked from*.
- **Double-click** a dot, or press **Open in Obsidian**, to edit it in Obsidian.
- **⤢ Fit** brings everything back into view.
- **Only nearby notes** (in the side panel) shows just the notes 1–4 steps away from the selected one.

**Search box** (top left) shows only matching notes:

| Type | Finds |
|---|---|
| `dragon` | Notes whose name or path contains "dragon" |
| `path:PROJECTS/BioSphere` | Notes in that folder |
| `file:todo` | Notes whose file name contains "todo" |
| `tag:#combat` | Notes with that tag (also `#combat/melee`) |
| `"two words"` | An exact phrase |
| `-path:TEMPLATES` | Leaves those out |

You can combine them; every term has to match.

**Graph settings** (right panel, ✕ hides it, ⚙ brings it back)
- **Filters**:
  - **Tags** shows tags as their own dots.
  - **Attachments** shows linked images and files.
  - **Existing notes only** hides links to notes that don't exist yet.
  - **Orphans** shows notes with no links.
- **Groups**: colour dots by any search, e.g. `path:PROJECTS` in red. **By folder** makes one group per top folder. If your vault has Obsidian graph colour groups, XVault uses them at first, and **Obsidian's** puts them back.
- **Display**: arrows, text fade threshold (how far you zoom before names appear), node size, link thickness, **Animate** (replays the layout).
- **Forces**: center, repel, link force and link distance, to shape the layout the way you like.

Your graph settings are remembered.

---

## Skills

Skills are expert guides that Claude Code loads only when a task needs them. XVault comes with **41**: 34 for Game Builder (below) and 7 for Code Builder ([the coding skills](#the-coding-skills)). The Skills page shows the set for the builder you're in.

- **XVault's own (12)**:
  - **xvault-new-game**: the 7-stage design-first workflow ([details](#the-xvault-workflow)).
  - **xvault-art-director**: writes and enforces each game's art direction.
  - **xvault-blender-pipeline**: plan → model → UV → materials → rig → animate → export → check, with asset templates.
  - **xvault-playtest**: the Studio test loop and the 7 checklists.
  - **xvault-workflow-memory**: turns techniques that worked into skill proposals for you to approve.
  - **xvault-checkpoint** saves your progress to the vault.
  - **xvault-blender-to-roblox** covers export → import → check.
  - **Quality pack (5)**, for a polished, high-end look:
    - **xvault-lighting-look**: lighting, sky, atmosphere and post-processing presets per style (bright stylized, golden hour, moody, night neon, fantasy), applied and checked in Studio.
    - **xvault-materials-textures**: no more plain plastic. MaterialVariants, SurfaceAppearance PBR, Studio's AI texture and material tools, texture sizes for phones.
    - **xvault-vfx-kit**: hit sparks, pickups, level-ups, dust, trails, screen shake and hit-stop, as one reusable client effect module with phone budgets. No gore.
    - **xvault-ui-polish**: one theme and button/panel kit with hover and press animations, sounds, phone safe areas and a UI checklist.
    - **xvault-polish-pass**: the screenshot review loop that scores the game and fixes the weakest part first.
- **gamedev-skills (8, Apache-2.0)**: Luau, the Studio workflow, DataStores, networking and anti-exploit, UI, physics, characters, simulator economy.
- **roblox-brain (14, MIT)**: building, monetization, NPC AI, animation and VFX, audio, camera, input, debugging, performance, security, a publish checklist, Studio MCP, Open Cloud and growth.

Every bundled file was read before it was included: no hidden commands, no requests for passwords or keys, and links only to Roblox's docs, the DevForum and GitHub. Skills are copied from inside XVault, so nothing is downloaded when you add them.

- **Add / Add all** puts them in `%USERPROFILE%\.claude\skills\`, so Claude uses them in every project.
- **Update** replaces a skill with XVault's version. The old copy is backed up first.
- **Remove** moves the skill to a backup folder; nothing is deleted.
- XVault **only touches skills it added**. Your own skills with the same name are left alone.
- **Search** filters every list as you type ("ui", "datastore", "blender"…).
- **Proposed by Claude**: skills Claude wrote in `_XVault/SKILL_PROPOSALS/` after something worked. Read them, then **Approve** (installs it) or **Reject** (moves it to `_rejected`; nothing is deleted). XVault refuses proposals that contain scripts or programs, files over 100 KB, or anything that looks like a password, cookie or key.

Licences and sources: see [`third-party/`](third-party/).

---

## Connecting Roblox Studio

Roblox Studio has an official MCP server built in. Turning it on lets Claude read and edit scripts, inspect the game tree, run playtests and read the output in the place you have open.

1. Open Roblox Studio with a place.
2. Open the **Assistant** panel → **⋯** menu → **Manage MCP Servers** → turn on **Enable Studio as MCP server**.
3. Add it to Claude Code once. Ask Claude: *"Connect Claude Code to the Roblox Studio MCP server"*. Or follow [Roblox's official guide](https://create.roblox.com/docs/studio/mcp).
4. In XVault press **Check again** on the Roblox Studio page. It should say **Connected**.

Keep Studio open with your place loaded while Claude works. Save your place first; not every change can be undone. Studio's MCP **never publishes** your game. Publishing is always your own click.

*(Menu names as of December 2026; Roblox may move them.)*

---

## Connecting Blender

1. Install Blender 5.1 or newer (blender.org or the Microsoft Store).
2. In XVault open **Blender** and press **Connect Blender for me**, then **Yes, connect it**.
3. XVault does the rest:
   - downloads Blender Lab's official MCP add-on and helper (version 1.0.3) from projects.blender.org and checks each file's SHA-256 fingerprint;
   - adds the add-on to Blender and turns it on (if Blender is open, it asks you to close it first);
   - installs the helper with **uv** (if you don't have uv, press **Install uv**: it's free, from astral.sh);
   - backs up Claude Code's settings and adds `blender` to them;
   - opens Blender and checks that Claude can reach it.
4. If something goes wrong, the page says what to do next, or press **Ask Claude to help**.

⚠️ The connection lets Claude run Python inside Blender. Save your `.blend` files and keep backups. Use only one Blender connection at a time.

---

## Other AIs: ChatGPT, Gemini, local models

Claude Code is XVault's main helper, but you can use others on the **AI helpers** page:

| Helper | Made by | Signs in with |
|---|---|---|
| **Claude Code (terminal)** | Anthropic | Your Claude account |
| **Claude desktop app** | Anthropic | Your Claude account (use the **Code** tab) |
| **Codex** | OpenAI | "Sign in with ChatGPT" |
| **Gemini CLI** | Google | "Login with Google" (has a free tier) |
| **OpenCode** | Open source | Any provider (OpenAI, Google, xAI, DeepSeek, OpenRouter...) or a **local model** from Ollama or LM Studio |

- **Install** installs the official package with npm (needs [Node.js](https://nodejs.org)). XVault asks first.
- **Use this one** makes it your main helper: XVault's Start and Continue buttons open it.
- **Give it Roblox Studio + Blender** copies the connections Claude Code has into that AI's settings (backed up first).
- Every AI follows the same rules: XVault adds `AGENTS.md` and `GEMINI.md` next to `CLAUDE.md` (never overwriting yours), and they all share the same vault checkpoint, so you can switch any time.
- Each AI uses its own official login and your own plan. **XVault never stores API keys and never pays for anything.**
- Local models are free and private but slower and weaker for big builds. Skills and Studio playtesting work best with Claude Code.

---

## Checkpoints, continue & switching accounts

Claude keeps a **checkpoint** in your vault at `_XVault/SESSIONS/Active.md`. It records the task, what's done, which files changed, decisions, problems, tests and the **next exact action**.

- **Continue**: on Home, Sessions or Projects press **Continue**, or type `continue` in Claude. Claude reads the checkpoint and carries on.
- **Earlier checkpoints** are kept in `_XVault/SESSIONS/Archive` and listed on the Sessions page.

**Running low on usage?** Use **Account Handoff**:
1. **Save checkpoint with Claude**, *before* you run out. Claude reopens your latest conversation and writes the checkpoint.
2. **Switch account**. Claude Code's own sign-in window opens; sign in with another account **you own**.
3. **Continue in Claude**.

Only your *work context* moves. Credits, plans and usage limits belong to each account and are never shared, combined or bypassed. XVault never switches accounts by itself.

### Ran out of usage without saving? Nothing is lost
- **Remind Claude where you left off** (Setup page): turn it on once. Every time Claude starts, resumes or compacts, an official Claude Code hook tells it your vault, the **next step from your checkpoint**, to **save after every step**, and to keep token use low (about 200 tokens per session). It picks the right vault by itself: the **coding vault** when Claude starts in your coding vault or a Code Builder project, the **Roblox vault** otherwise. Your other Claude settings are kept and backed up first; turn it off any time.
- Claude's rules (`CLAUDE.md`) say **save as you go**: after every finished step it updates the checkpoint and the Progress / Build Log, and commits. A sudden stop loses at most one step.
- Close XVault, come back tomorrow, press **Continue where I left off** on Home: Claude opens in your vault and carries on.

### Save tokens
Your vault has a recipe, **Save Tokens and Never Lose Progress**, and the Guide page has the short version. Based on the [official Claude Code docs](https://code.claude.com/docs/en/costs): one task per session, `/compact` at break points, name the files Claude should read, text checks over screenshots, turn off tools you aren't using (`/mcp`), Sonnet for small jobs, and `/context` / `/usage` to see where tokens go.

---

## Things to say to Claude

- *"Read PROJECT_BRIEF.md and make a plan before writing code."*
- *"Build the core loop first and playtest it in Studio."*
- *"Add a shop with 3 items. Validate every purchase on the server."*
- *"Make the UI work on phones."*
- *"Something's wrong: read the Studio output and fix it."*
- *"Use the roblox-security skill to review my remotes."*
- *"Model a low-poly crystal in Blender and bring it into Studio."*
- *"Do a polish pass on the main area."*
- *"Apply the golden hour lighting preset and show me before and after."*
- *"Replace the plastic with stone and wood MaterialVariants that match the art direction."*
- *"Add juice to the attack: hit sparks, a small shake and a sound."*
- *"Make a UI kit from the art direction and restyle the shop with it."*
- *"Save a checkpoint."*
- *"continue"*

**In Code Builder:**
- *"Plan it with me first: what stack would you use and why?"*
- *"Build the first working version of the main screen, then run the tests."*
- *"Something's broken: read the last lines of the error and fix it, then add a test for it."*
- *"Add a /status slash command to the bot. Only admins can use it."*
- *"Check that no secrets are in the code or Git."*
- *"Get it ready to release: bump the version, build the installer and write the release notes."*

---

## Updates & themes

**Updates.** Open **Updates** and press **Check now**. XVault downloads a small file, [`latest.json`](latest.json), from this repository and compares versions. If there's a new one:

1. Press **Download update**. XVault downloads the installer from this repository only and checks its SHA-256 fingerprint. If it doesn't match, the file is deleted and nothing is installed.
2. Press **Restart and install**. XVault closes and the installer opens. Your settings, vault and projects are kept.

**Version history.** The Updates page lists every XVault version, newest first.
- Press a version to read **what was added** in it.
- Press **Go back to this version** to install an older one (or **Install this version** to reinstall). It's downloaded and checked the same way as an update, and your settings, vault and projects are kept. Windows may ask to remove the newer version first; say yes.

Choose how automatic it is:

- **Just tell me** (default): checks when XVault opens and shows **New** next to Updates in the sidebar.
- **Download automatically**: also downloads it in the background and shows **Ready**. You still press **Restart and install** yourself, so nothing changes while you're working.
- **Never check**: XVault never contacts GitHub unless you press Check now.

> **Keeping your data.** Updates never delete your data. Only **uninstalling** with *Delete app data* ticked removes XVault's own settings (`%APPDATA%\com.xvault.desktop\`). Your vault, game folders, skills and Claude/Blender/Studio connections are never touched. If it happens, just choose your two folders again in Settings and re-add your games on Projects.

**Themes.** **Settings → Theme**: Crimson (default), Ocean, Emerald, Violet, Sunset or Graphite. It changes straight away and is remembered on this PC.

---

## Safety & privacy

- **No passwords, cookies, tokens or API keys** are ever stored by XVault. Sign-in always goes through each AI's own official login.
- **Everything stays on your PC.** XVault has no servers, no accounts and no tracking. It only contacts the internet when *you* press a link, and then only to official sites (Blender, Roblox, Obsidian, GitHub, Anthropic, OpenAI, OpenCode, Ollama, LM Studio, Node.js).
- **Claude asks first** before publishing, purchases, deleting files, big or irreversible changes, installs, settings changes or anything paid.
- **Nothing is overwritten.** New Game, Projects and Skills only create files that are missing; replaced skills are backed up.
- **XVault only works in your folders**: its own data folder, your vault, your Projects folder, and game folders you linked yourself.
- **Paid tools are never used silently.** Ropilot's credits are never spent by XVault.
- Game rules baked into Claude's instructions:
  - server-authoritative gameplay;
  - every remote validated;
  - never trusting the client for prices, damage, rewards or inventory;
  - safe saving of player data;
  - no gore (creatures faint).
- Code rules baked into Code Builder's instructions:
  - secrets (tokens, keys, passwords) only in `.env` or the OS keychain, never in code, Git or notes;
  - every input validated, errors handled clearly;
  - tested after every change, committed in small working steps;
  - asking before new dependencies, paid services, publishing or deleting.

Your settings are stored in `%APPDATA%\com.xvault.desktop\`, together with the log file and skill backups.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| **"Windows protected your PC"** | XVault isn't code-signed yet. Click **More info → Run anyway**. Check the SHA-256 above if you want to be sure. |
| **"No CLAUDE.md" on Home** | The vault folder isn't set up yet. Press **Set up this folder as my vault** on Home. |
| **My settings are empty after reinstalling** | You uninstalled with *Delete app data* ticked. Pick your two folders again in Settings, then Projects → **Find my games**. Your vault and games are untouched. |
| **Find my games doesn't list my game** | It needs a `default.project.json`, `PROJECT_BRIEF.md` or a saved `.rbxl`. Save the place to a file in Studio, or use **Link code folder**. |
| **Claude Code: Not installed** | Install it from the [official guide](https://docs.anthropic.com/en/docs/claude-code), then press **Check again**. |
| **Claude Code: Not signed in** | Claude Code page → **Sign in**. |
| **Roblox Studio: Not connected** | Studio must be open **with a place**, the MCP server switch must be on, and Claude Code must have it added. See [Connecting Roblox Studio](#connecting-roblox-studio). |
| **Knowledge Vault shows 0 notes** | Settings → Vault folder must be the folder that *contains* your notes. |
| **"XVault only works in its own folders…"** | Set your vault and Projects folder in Settings, or link the game's folder on the Projects page. |
| **Open in Obsidian does nothing** | Install Obsidian and open your vault in it once, so Windows knows about it. |
| **Start project is greyed out** | Give your game or project a name (and, in Code Builder, the idea) and choose a projects folder in Settings. |
| **My vault or games disappeared after switching** | You're in the other builder. Press **Game** or **Code** at the top of the sidebar; each has its own folders. |
| **The Game / Code question shows every time** | Tick *Remember my choice* on that screen, or untick **Settings → When XVault opens**. |
| **Code Builder: Node.js / Rust / Python not installed** | Install the ones your project type needs (see [What you need](#what-you-need)), restart XVault, then **Check my PC**. Python from the Microsoft Store shortcut doesn't count; install it from python.org. |
| **The Remind Claude message talks about the wrong vault** | It picks by the folder Claude starts in. Make sure your code projects are inside the Code Builder projects folder (Settings), then start a new Claude session. |
| **Graph is too spread out / bunched up** | Graph settings → Forces: raise *Center force* or lower *Repel force*. Press ⤢ to fit. |
| **Animations feel heavy** | Settings → Animations → **Reduced**. XVault also follows Windows' "reduce motion" setting. |
| **Something else** | Open **Diagnostics**, copy what it shows, and ask in the [Discord](https://discord.gg/SVvZFnct37). |

---

## FAQ

**Is XVault free?** Yes. You need your own Claude subscription for Claude Code. Roblox Studio, Blender and Obsidian are free.

**Does it work without Obsidian?** Yes. The vault is just a folder of `.md` files. Obsidian is only nicer for editing them.

**Can it publish my game?** No. Publishing is always done by you in Roblox Studio.

**Can I use it for things that aren't Roblox?** Yes: that's **Code Builder**. Desktop apps, websites, Discord bots and scripts, with its own vault, projects folder, skills and checkpoint.

**Will my Roblox notes and code notes get mixed?** No. Each builder has its own vault and projects folder. Switching builder just changes which ones XVault uses.

**Will it change my existing games?** Only when you ask Claude to. Setup buttons only *add* missing files, and Claude asks before big or irreversible changes.

**Mac or Linux?** Windows only for now.

**Does it use my Claude usage?** Only when Claude is working on something you started. XVault itself doesn't call any AI.

**Where's the source code?** XVault is distributed as an app only.

---

## Uninstall

**Settings → Apps → Installed apps → XVault → Uninstall**.

Your vault, games and skills are **not** removed. To remove everything, also delete `%APPDATA%\com.xvault.desktop\` and, if you want, the skills XVault added in `%USERPROFILE%\.claude\skills\` (each has a `.xvault-skill` file).

---

## Support

💬 **Discord: https://discord.gg/SVvZFnct37** — help, bug reports, ideas and showing off your games.

When reporting a bug, include:
- your XVault version (bottom of the sidebar);
- what you clicked and what happened;
- what the **Diagnostics** page says.

<div align="center">

**XVault 0.5.1** · Made by Xotiic Tech

*Roblox, Blender, Obsidian, Claude, Claude Code, Discord, Tauri, Node.js, Python, Rust and VS Code are trademarks of their owners. XVault is an independent tool and is not affiliated with or endorsed by any of them. See [third-party notices](third-party/THIRD_PARTY_NOTICES.md).*

</div>

---
tags: [workflow]
status: proven
---
# Save Tokens and Never Lose Progress

Claude usage runs out. Sessions crash. XVault gets closed. None of that should cost you work.

## Never lose progress
- **Save as you go.** After every finished step Claude updates `_XVault/SESSIONS/Active.md`
  (with a clear *Next exact action*), the game's Progress / Build Log, and commits if the game uses Git.
  A sudden stop should lose at most one step.
- **Turn on "Remind Claude where you left off"** (XVault → Setup). Every new, resumed or compacted
  Claude session is then told your vault, your next step, and these rules, automatically.
- **Pick up again:** press **Continue where I left off** on XVault's Home page, or type `continue`.
  On another Claude account, the same checkpoint works: it lives in your vault, not in Claude.
- **Back up the game folder** somewhere else too (a private GitHub repo or a copy on another drive).
  A Git history inside the game folder is lost if the folder is.

## Save tokens
- **One task per session.** Start a fresh session (or `/clear`) for an unrelated task; stale history
  is re-read on every message.
- **Compact at a break point** with `/compact` (optionally `/compact keep the build plan and errors`),
  not in the middle of a fix.
- **Point, don't paste.** Name the file or note Claude should read instead of letting it search the vault.
- **Text over pictures.** Console output and `execute_luau` checks cost far less than screenshots.
- **Trim long output.** Ask for the last lines of a log, not the whole thing.
- **Keep `CLAUDE.md` short** (under ~200 lines). Long how-tos belong in skills, which load only when used.
- **Turn off tools you aren't using** (`/mcp`): every connected tool adds to each message.
- **Simpler model for simple jobs.** Sonnet or lower effort for renames, notes and small fixes.
- **Check where tokens go** with `/context` and `/usage`.

Sources: Claude Code docs ("Manage costs effectively", "Best practices", "Hooks").

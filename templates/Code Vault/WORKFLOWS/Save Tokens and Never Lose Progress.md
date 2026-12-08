---
tags: [workflow]
status: proven
---
# Save Tokens and Never Lose Progress

## Never lose progress
- **Save as you go.** After every finished step Claude updates `_XVault/SESSIONS/Active.md`
  (with a clear *Next exact action*), the project's Progress / Build Log, and commits.
- **Turn on "Remind Claude where you left off"** (XVault → Setup).
- **Pick up again:** **Continue where I left off** on XVault's Home page, or type `continue`.
- **Back up** to a private GitHub repo or another drive.

## Save tokens
- One task per session; `/clear` or a new session for something unrelated.
- `/compact` at a break point, not in the middle of a fix.
- Name the files Claude should read instead of letting it search.
- Ask for the last lines of build and test output, not all of it.
- Keep `CLAUDE.md` short; long how-tos belong in skills.
- Turn off tools you aren't using (`/mcp`).
- Sonnet or lower effort for small jobs.
- Check `/context` and `/usage`.

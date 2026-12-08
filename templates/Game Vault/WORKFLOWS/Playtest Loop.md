---
tags: [workflow, testing]
status: to try
---
# Playtest Loop

Back to [[Workflow Library]] · Guide: [[Playtesting and Polish]]

**Use when:** after every change, before saying anything "works".

**Steps:**
1. Start a playtest in Studio (Claude uses the Studio connection).
2. Read the output; fix any new errors first.
3. Play the real loop, not just the spawn.
4. Take screenshots and compare them with the art direction.
5. Fix, then test again.
6. Write what was tested and the result in the game's `PROJECTS/<Game>/Build Log.md`.

**Check it worked:** no errors, the loop works start to finish, screenshots match the style.

**Don't:** run a playtest while Ropilot is working in Studio; mark something done without testing.

**Proven in:** not yet in your games. Mark it proven the first time it's followed end to end.

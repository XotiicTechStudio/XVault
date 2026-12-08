---
tags: [workflow]
status: proven
---
# Save a Workflow

Back to [[Workflow Library]]

## When
Claude built something, it was **tested**, and you like how it turned out. Untested work isn't saved as a workflow.

## How
Say **"save this workflow"** or type `/save-workflow`. Claude then:
1. Writes `WORKFLOWS/<Name>.md` using the format below (or updates the existing recipe).
2. Adds a dated entry to the game's `PROJECTS/<Game>/Build Log.md` linking the recipe.
3. Links the recipe from [[Workflow Library]] under Proven or To try.
4. If it's useful for every game, it may also propose a skill in XVault → Skills → Proposed by Claude. It's only used after you approve it.

## Recipe format (keep it under about 40 lines)
```markdown
---
tags: [workflow]
status: proven | to try
games: [MyGame]
---
# <Name>
Back to [[Workflow Library]]

**Use when:** one line.
**Steps:** numbered, concrete (files, tools, settings).
**Check it worked:** how it was tested.
**Don't:** mistakes to avoid.
**Proven in:** game, date, files.
```

## Rules
- Short and specific. Names of files, settings and tools, not essays.
- Never write passwords, cookies, tokens or API keys in a note.
- Update a recipe instead of making a near-copy.

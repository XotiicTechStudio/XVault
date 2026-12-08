---
tags: [guide, tech]
---
# Saving Player Data

Back to [[Guide Map]] · Related: [[Security and Anti-Exploit]]

Losing someone's progress is the fastest way to lose a player forever.

## Rules
- **Session locking:** only one server can own a player's data at a time, so joining a new server can't load old data or duplicate items. A proven profile system (ProfileStore-style) does this for you.
- **Load on join, save on leave, and autosave** every few minutes.
- **Save on shutdown:** game:BindToClose so data saves when servers close for updates.
- **UpdateAsync over SetAsync** when changing existing data.
- **Retry with pcall** when a save fails, and log it.
- **Version your data:** store a version number so old saves can be upgraded when you add new stats.
- **Don't let players play before their data loads.** Otherwise their progress gets overwritten.
- **Never trust client-sent values** to put into a save.

## Before changing the data layout
- Write a migration for old saves.
- Test with an old save, a new player, and a player who rejoins quickly into another server.

## Ask Claude
- "Check our saving for data loss: rejoining, server shutdown and failed saves."
- "Add a data version and a migration for the new stats."

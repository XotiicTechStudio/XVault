---
tags: [guide, testing]
---
# Playtesting and Polish

Back to [[Guide Map]] · Related: [[First Five Minutes]], [[Performance and Mobile]]

## Build in vertical slices
A **vertical slice** is a small piece of the game finished to final quality: one area, the full
core loop, one menu flow. It proves the game is fun and shows what "done" looks like. Then grow
the game one piece at a time.

## The test loop (after every change)
1. Play it in Studio and read the output for errors.
2. Play the actual loop, not just the start.
3. Take screenshots and compare them with the art direction.
4. Fix, then test again. Something isn't fixed until it's tested.

## Checklists
- **Works:** the full loop start to finish; rewards given once; data saves and loads after rejoining; no errors.
- **Looks right:** matches the [[Art Direction]], right scale, no gaps or flickering, readable text.
- **Multiplayer:** test with 2+ players (Studio's multi-client test): everyone sees the same thing; joining mid-game works.
- **Safe:** every remote checked on the server ([[Security and Anti-Exploit]]).
- **Fast:** no lag spikes or growing memory ([[Performance and Mobile]]).
- **Phone:** touch controls and UI work on small screens ([[UI and UX]]).
- **Nothing old broke:** re-test features that worked before.

## Polish pass before an update
- Sounds on every action, effects on every reward ([[Game Feel]]).
- Typos and long text fixed.
- Placeholder art replaced, or clearly planned.

## Ask Claude
- "Playtest the game, go through the checklists and tell me what fails."
- "Run a multiplayer test with 2 players and check what each one sees."

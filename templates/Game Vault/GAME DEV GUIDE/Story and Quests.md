---
tags: [guide, design, story]
---
# Story and Quests

Back to [[Guide Map]] · Related: [[Core Loops and Progression]], [[World and Level Design]]

## Story that players actually follow
- **Show, don't tell.** A burning village says more than a page of dialogue.
- **Short lines.** One or two sentences per bubble; players skip walls of text.
- **A clear villain or threat** and a clear reason the player matters.
- **The world changes because of the player.** Rebuilt buildings, rescued NPCs and new areas opening are the best rewards in a story game.
- **Chapters with an ending.** Each one finishes with a payoff (a boss, a cutscene, a celebration).

## Quests
- Every quest needs: **a reason** (story), **a clear target** (marker or arrow), **a reward**.
- Vary the type: fight, find, escort, build, talk, puzzle. Avoid ten "kill 10 X" in a row.
- Track progress on screen ("3 / 5 crystals").
- Keep quest data (text, targets, rewards) in data modules, not hard-coded in scripts, so you can add chapters quickly.
- The server checks quest progress and rewards; the client only displays them ([[Security and Anti-Exploit]]).

## Cutscenes
- Keep them short, hide the HUD while they play, and let players skip ones they've seen.
- In multiplayer, decide who sees it: only that player, or everyone nearby.

## Releasing story in acts
- Plan each act on paper first: story beats, new systems, new places, then art.
- Finish and test the systems and story before polishing the art.

## Ask Claude
- "Rewrite this dialogue shorter and punchier, keeping the meaning."
- "Plan the next act: story beats, quests, new mechanics and what's in the first playable piece."

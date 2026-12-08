---
tags: [guide, design]
---
# Core Loops and Progression

Back to [[Guide Map]] · Related: [[Game Design Basics]], [[Monetization Done Right]]

## Three loops
| Loop | Length | Example (adventure RPG) |
|---|---|---|
| **Moment** | seconds | swing, dodge, hit, loot pops out |
| **Session** | minutes | take a quest, clear an area, turn it in, level up |
| **Long term** | days to weeks | finish a chapter, unlock a world, collect a full set |

Each loop should feed the next: moments earn session rewards, sessions push long-term goals.

## Good progression
- **Always a next goal in view.** Show the next unlock, the next level, how far is left.
- **Mix of rewards:** power (stats), choice (new abilities, classes), looks (cosmetics), places (new areas).
- **Steady pace with spikes.** Small rewards often, a big one at the end of each chapter or world.
- **New mechanics over bigger numbers.** A new ability is more exciting than +10% damage.
- **Catch-up for returning players.** Make it easy to rejoin friends who are further along.

## Pacing numbers
- Keep all costs, rewards and timers in a **config module** so they can be tuned without touching code.
- Write down how long each step should take ("level 5 in about 15 minutes"), then playtest and compare.
- Grow costs steadily (each step a bit more than the last), but add new reward sources so it never feels like a wall.

## Warning signs
- Players repeat the same thing with no new goal: add a milestone.
- One strategy is always best: balance it or give other options a purpose.
- Players are stuck waiting for a timer: shorten it or let them do something else meanwhile.

## Ask Claude
- "Map out my moment, session and long-term loops and find the gaps."
- "Put every number in a config module and tell me how long each unlock takes."

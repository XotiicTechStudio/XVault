---
tags: [guide, art, design]
---
# Game Feel

Back to [[Guide Map]] · Related: [[Art Direction]], [[UI and UX]]

Game feel ("juice") is why hitting something in one game feels great and in another feels like
clicking a spreadsheet. It's made of small reactions to every action.

## Give every action a reaction
| Action | Add |
|---|---|
| Hit an enemy | impact sound, flash, small knockback, damage number |
| Pick up loot | pop-out bounce, sparkle, sound, item flies to the inventory |
| Level up | big sound, burst effect, short screen text |
| Buy or unlock | satisfying sound, button squash, the new thing shown off |
| Defeat a boss | a moment of slow motion, a big effect, a celebration |

## Tricks
- **Anticipation and follow-through:** wind-up before an attack, settle after.
- **Squash and stretch** on buttons and pickups (TweenService).
- **Small camera shake** for big hits only; let players turn it down.
- **Sound layering:** a hit = a thud + a crunch + a sparkle.
- **Particles** for impacts, trails for fast movement.
- Creatures faint or collapse when beaten: no gore.

## Keep it fair
- Effects run on the client for speed, but damage and rewards are decided by the server ([[Security and Anti-Exploit]]).
- Too much shake, flashing or noise is tiring; keep the strongest effects for the biggest moments.
- Check effects don't cost too much on phones ([[Performance and Mobile]]).

## Ask Claude
- "Add game feel to combat: sounds, hit flashes, damage numbers and a small knockback."
- "Make picking up loot feel satisfying."

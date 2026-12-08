---
tags: [guide, tech]
---
# Performance and Mobile

Back to [[Guide Map]] · Related: [[World and Level Design]], [[UI and UX]]

A large share of Roblox players are on phones. If it lags or crashes on a phone, they leave.

## Biggest wins
- **StreamingEnabled** for big maps: players only load what's near them.
- **Fewer, simpler parts.** Merge small decorations, reuse the same meshes, and avoid thousands of unanchored parts.
- **Simple collisions** on detailed meshes (box or hull), and no collisions on small decorations.
- **Texture sizes** only as big as needed.
- **Lights and shadows:** limit shadow-casting lights; check the lighting technology on phones.
- **Particles:** fewer particles with bigger textures beat thousands of tiny ones.

## Code
- Don't run heavy work every frame. Use events, timers or task.wait loops at sensible rates.
- Disconnect events and clean up objects when they're no longer needed (memory leaks build up over long sessions).
- Visual-only work (effects, UI animation) runs on the client; game rules on the server.
- Send fewer, smaller network messages; don't replicate every tiny change.

## Measure, don't guess
- **Developer Console (F9):** memory, errors, network.
- **MicroProfiler (Ctrl+F6):** what is slow each frame.
- Studio's device emulator for phone screens; then test on a real phone if you can.
- Leave the game running for 10+ minutes and check memory doesn't keep growing.

## Ask Claude
- "Profile the game and fix the three biggest performance problems."
- "Check this area on a phone-size screen and make it run smoothly."

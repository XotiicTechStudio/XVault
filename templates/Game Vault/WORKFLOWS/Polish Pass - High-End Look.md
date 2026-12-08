---
tags: [workflow]
status: to try
---
# Polish Pass: High-End Look

Make a working game look and feel more polished. Do this after the core loop works.

**Skills used:** `xvault-polish-pass` (the loop), `xvault-lighting-look`, `xvault-materials-textures`,
`xvault-vfx-kit`, `xvault-ui-polish`.

## Steps
1. **Bar:** read the game's `design/ART_DIRECTION.md` and its References. No reference images? Ask for 2–3.
2. **Lighting first:** apply the closest preset from `xvault-lighting-look`, tune by eye, save the numbers in ART_DIRECTION.
3. **Capture:** play in Studio and screenshot the 6 fixed views (spawn, play area, wide, action, HUD, phone).
4. **Score** lighting, materials, composition, assets, VFX & feel, UI, audio and performance 1–5.
5. **Fix the lowest 1–2 areas only**, with the matching skill.
6. **Re-capture** the same views, show before/after, ask the user if it's closer.
7. **Repeat** until the user is happy. Then log it in the game's Build Log.

## Order that usually gives the most for the least
Lighting → materials (no default plastic) → UI kit → VFX on the core action → assets → audio.

## Done when
- No view scores below 3, the user says it matches the look they want.
- It still runs smoothly on a phone (Device Simulator).

Back to [[Workflow Library]]

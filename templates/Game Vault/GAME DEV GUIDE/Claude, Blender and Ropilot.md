---
tags: [guide, tools]
---
# Claude, Blender and Ropilot

Back to [[Guide Map]] · Related: [[Art Direction]], [[Playtesting and Polish]]

Use each tool for what it does best.

| Job | Best tool | Why |
|---|---|---|
| Design, planning, story, quests | **Claude** | Asks questions, writes the design documents, plans the vertical slice. |
| Scripts and systems, saving, security | **Claude** + Roblox Studio | Writes and checks server-safe code. |
| Testing and bug fixing | **Claude** + Roblox Studio | Runs the game, reads errors, takes screenshots, fixes and retests. |
| Custom hero models: characters, monsters, bosses, weapons, a kit of house pieces | **Claude + Blender** | Real custom meshes with clean shapes, UVs, textures and rigs that make the game look unique. |
| Laying out the world: placing buildings, terrain, lighting, set dressing | **Ropilot** or **Claude** in Studio | Fastest done straight in Studio. |

## Rules
- **Only one AI works in Studio at a time.** Claude and Ropilot will undo each other's work.
- Ropilot uses its own credits; Claude uses your Claude plan.
- Every model follows the [[Art Direction]] and gets checked in the game under the real lighting.
- Blender models: right scale, simple collisions, sensible triangle count, pivot where it makes sense.

## Ask Claude
- "Connect Blender, then make one test asset so I can compare it with Ropilot's."
- "Which parts of my art list should be Blender models and which should be built in Studio?"

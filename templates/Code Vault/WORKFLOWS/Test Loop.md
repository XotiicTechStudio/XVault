---
tags: [workflow]
---
# Test Loop

After every change, until it really works:
1. **Type check / lint** (`tsc --noEmit`, `cargo check`, `ruff`…).
2. **Unit tests** (`vitest run`, `cargo test`, `pytest`). Read failures fully.
3. **Run it** (`npm run dev`, `npm run tauri dev`, `node bot.js`, `python tool.py --dry-run`).
4. **Try the change by hand** the way a user would, including a wrong input.
5. **Read the logs / console** (last lines only).
6. Fix → repeat. Then commit, update Progress / Build Log and the checkpoint.

Report honestly: what was tested, what wasn't.

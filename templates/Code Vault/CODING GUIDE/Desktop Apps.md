# Desktop Apps (Windows)

Default stack: **Tauri 2 + React + TypeScript + Vite**, Rust for the backend. Small installers,
native speed. Start with `npm create tauri-app@latest` (needs Node, Rust and the Visual Studio C++
build tools on Windows).

- UI in `src/`, Rust commands in `src-tauri/src/`. The UI calls Rust with `invoke`.
- Only expose the commands the UI needs; validate every argument in Rust.
- Store settings in the app data folder (SQLite or JSON), never next to the exe.
- Tests: `cargo test` for Rust, Vitest for the UI.
- Build: `npm run tauri build` → installer in `src-tauri/target/release/bundle/`.
- Unsigned apps trigger Windows SmartScreen ("More info → Run anyway") until code-signed.
- Shipping and auto-update: [[Releases and Updates]], [[Release a Desktop App]].

Back to [[Coding Guide Map]]

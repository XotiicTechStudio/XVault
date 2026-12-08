# Releases and Updates

- Version as `MAJOR.MINOR.PATCH`; bump it in every place it lives (package.json, Cargo.toml, tauri.conf.json…).
- Changelog: what's new, in plain words, per version.
- Run all tests and build from a clean state before releasing.
- Publish **one** installer per release plus its SHA-256 so users can check the download.
- Self-made update check: a small JSON manifest (version, notes, installer URL, sha256) the app
  reads; only install files whose hash matches.
- Publishing is the user's decision; ask first.
- Recipe: [[Release a Desktop App]].

Back to [[Coding Guide Map]]

---
tags: [workflow]
---
# Release a Desktop App

1. Bump the version everywhere it lives; write the release notes.
2. Run every test and a type check; fix anything red.
3. Build the installer (`npm run tauri build`).
4. Install it on this PC and smoke-test the main screens.
5. Compute the SHA-256 (`Get-FileHash <file>`).
6. Keep **one** installer in the downloads folder; link older versions by commit.
7. Update the update manifest (version, notes, installer URL, sha256) and the README.
8. Commit, then push (with the user's OK). Check the download link and size on GitHub.
9. Write the announcement for the user to post.

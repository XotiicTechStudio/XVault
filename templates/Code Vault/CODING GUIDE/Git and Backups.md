# Git and Backups

- `git init` on day one, with a `.gitignore` (node_modules, target, dist, .env, build output).
- Commit after every working step: "what changed and why", in one line.
- Never commit secrets. If one slips in, rotate the key: deleting the commit is not enough.
- Push to a **private** GitHub repo (GitHub Desktop works) so the work survives the PC.
- Before a big change: commit first, so it can be undone.
- A Git folder inside the project is lost if the project folder is. Keep a remote or a copy elsewhere.

Back to [[Coding Guide Map]]

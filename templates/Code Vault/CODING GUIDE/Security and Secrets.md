# Security and Secrets

- Keys and tokens: `.env` (git-ignored) or the OS keychain. Commit only `.env.example`.
- Never paste real keys into chat, notes, logs or screenshots.
- Validate every input: type, length, allowed values. Never build shell commands or SQL from raw input
  (use argument lists and parameterised queries).
- Open only trusted, `https` links; check where downloads come from.
- Desktop apps: only expose the commands the UI needs; check paths stay inside allowed folders.
- Web: escape output, use HTTPS, keep server secrets on the server.
- Bots: least permissions and intents; check who may run admin commands.
- Keep dependencies few and updated; read what a new package does before adding it.

Back to [[Coding Guide Map]]

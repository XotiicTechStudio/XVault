# Discord Bots

- Default: **Node + discord.js** with slash commands (or Python + discord.py).
- Create the app and bot in the Discord Developer Portal (the user does this and keeps the token).
- Token in `.env` as `DISCORD_TOKEN`; never commit, paste or log it. If it leaks, reset it.
- Ask only for the intents and permissions the bot needs.
- Register slash commands to one test server first (instant), globally later.
- Check who may run admin commands; rate-limit anything that posts.
- Keep it running: a small host or a PC that stays on. Choosing a paid host is the user's call.

Back to [[Coding Guide Map]]

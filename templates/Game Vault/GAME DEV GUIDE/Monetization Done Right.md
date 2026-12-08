---
tags: [guide, business]
---
# Monetization Done Right

Back to [[Guide Map]] · Related: [[Core Loops and Progression]], [[Security and Anti-Exploit]]

The best-earning games keep players happy first. Purchases should feel like a bonus, not a toll.

## The options
- **Game Passes:** bought once, kept forever (e.g. extra inventory, a cosmetic set, a VIP area).
- **Developer Products:** can be bought again (e.g. currency, a revive, a boost).
- **Subscriptions** and private servers, where they fit the game.
- **Premium Payouts:** Roblox pays based on time Premium members spend in your game, so a fun game earns even without purchases.

Rules, fees and features change, so check the current Roblox Creator docs before designing a shop.

## Fair design
- Sell **time-savers, convenience and looks**, not "win buttons" that ruin PvP.
- Free players must be able to enjoy the full game.
- No purchase prompts in the first session; let players fall in love first.
- Be clear what they get. Show the item before they buy.
- **Paid random items** (loot boxes, eggs) have Roblox policy rules, including showing the odds and regional limits. Check the current rules and PolicyService.
- Story games: sell cosmetics, extra content and convenience rather than story progress.

## Do it safely
- Products are granted in ProcessReceipt on the server, and only marked as done after the reward is saved.
- Never trust the client about what was bought.
- Test every purchase in Studio before going live.

## Ask Claude
- "Suggest fair passes and products that fit my game's loop."
- "Check our ProcessReceipt for lost or duplicated purchases."

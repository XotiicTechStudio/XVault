---
tags: [guide, ui]
---
# UI and UX

Back to [[Guide Map]] · Related: [[First Five Minutes]], [[Performance and Mobile]]

## Rules
- **Show only what matters now.** Health, the current goal and one or two key buttons. Everything else goes in menus.
- **Big touch targets.** Buttons a thumb can hit, away from the screen edges and Roblox's own buttons.
- **Scale, not pixels.** Size with scale (UDim2), keep shapes with UIAspectRatioConstraint, and test small phones and wide screens.
- **Safe areas:** keep UI out of notches and rounded corners.
- **Readable text:** big enough on a phone, with strong contrast against the background.
- **Consistent style:** the same colours, corners, fonts and button styles everywhere ([[Art Direction]]).
- **Every button responds:** hover, press and sound feedback ([[Game Feel]]).

## Menus
- One back/close button in the same place on every menu.
- The most-used action is the biggest button.
- Confirm before anything that can't be undone (selling, spending premium currency).
- Controller players need a selected button and can move between buttons.

## HUD checklist
- [ ] Nothing important hidden behind Roblox's top bar or chat.
- [ ] Works in portrait and landscape if the game allows both.
- [ ] UI doesn't reset when the character respawns, unless it should.
- [ ] Hidden during cutscenes.

## Ask Claude
- "Check every screen on a small phone, a tablet and a wide monitor and fix what's cut off."
- "Make all menus follow one style and add button feedback."

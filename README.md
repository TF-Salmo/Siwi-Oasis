# Siwa Oasis — Civilization VI Natural Wonder

Single-tile Natural Wonder. Oracle of Amun + desert caravans.
Found on the map like any other natural wonder — it cannot be built.

## Placement
- Placed by the map generator on a flat **Desert** tile (not coast, not river).
- At least 8 tiles from other natural wonders.
- Appears in the game-setup Natural Wonders list (can be excluded there).

## Effects
- Passable and workable. No city can be founded on it.
- Provides fresh water. Appeal +2.
- Wonder tile: +3 Food, +1 Gold, +2 Faith, +2 Culture.
- Every adjacent tile: +1 Food, +1 Gold.

## Install
1. Copy this folder to `Documents\My Games\Sid Meier's Civilization VI\Mods\SiwaOasis`.
2. Start Civ VI → Additional Content → Mods → enable **Siwa Oasis (Natural Wonder)**.
3. Start a **new** game (natural wonders are placed at map creation).

## Files
- `SiwaOasis.modinfo` — mod definition.
- `Data/SiwaOasis_Gameplay.sql` — feature, placement, yields.
- `Data/SiwaOasis_Config.sql` — game-setup Natural Wonders list entry.
- `Text/SiwaOasis_Text.xml` — English text.

## Art
- Map: reuses the base-game Oasis 3D landmark and strategic-view icon (`ArtDefs/Features.artdef`, `SiwaOasis.dep`).
- Discovery: standard single-hex natural wonder camera reveal (`NWON_SingleHex_Camera_Anim`).
- Icon: `ICON_FEATURE_SIWA_OASIS` points at the base Oasis icon (`Data/SiwaOasis_Icons.sql`).
- The `Art/` PNGs are source artwork only; using them in-game needs cooking in the Civ VI SDK.

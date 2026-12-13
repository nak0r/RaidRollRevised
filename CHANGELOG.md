# Changelog

All notable changes to RaidRollRevised compared with the original Raid Roll by Musou.

## [Unreleased]

### Added
- **Loot tracker rework** (`RaidRoll_LootTracker`)
  - One loot window per corpse, matched by the corpse's GUID where available, with nearby reports grouped together.
  - Minimum item quality dropdown in the loot window options.
  - Always-track list (Alchemist's Cache, Crusader Orb, Runed Orb, Primordial Saronite) and never-track list (gems, Abyss Crystal, all Emblems, matched by name as well as ID).
  - Tracking limited to WotLK raid zones, or any raid when the WotLK-only option is off.
  - "Received by" tracking from loot chat, shown in item tooltips, including "Looted by master looter".
  - MS / OS / Other announce buttons sized to fill the row; "Other" shown only when three messages are enabled.
  - Roll time setting (5–120 seconds, type a value or use the mouse wheel), shown alongside the announce buttons.
  - Items sorted by item level within each window.
  - Automatic purge of never-tracked items already saved (e.g. recorded while debug mode was on); windows left empty are removed.
  - Loot sharing between RaidRoll users via addon messages on RAID/PARTY, plus GUILD when enabled, using the new `RR3` format. The older `Beta_2` format is still accepted.
- Uniform dark backdrop for all RaidRoll frames (`RR_ApplyDarkBackdrop`).
- New localization strings: "Received by", "Looted by master looter", "Minimum item quality", "Roll time", loot window options tooltip.

### Changed
- Window and options titles no longer say "Musou's" ("Raid Roller", "Raid Roll - Options Menu").
- The loot list label is now "Items:" instead of "Loots:".
- "Use [item]" option label shortened.
- Roll frame has a fixed width (no extra rank width).

### Removed
- **EPGP support**: `RaidRoll_EPGP.lua`, the separate `RaidRoll_EPGP` addon, EPGP mode, PR values, thresholds, alt mode, `!bid` and `!epgp` tracking.
- **Guild rank features**: rank column, "Show Rank Beside Name", "Give Higher Ranks Priority", rank priority settings and "Add Rank Width".
- Related saved variables: `RR_Show_Ranks`, `RR_RankPriority`, `RR_ExtraWidth`.
- Unused images `Lich_King - Copy.tga` and `Teldrassil - Copy.tga`, plus the dead backdrop table that referenced them.

### Repository
- Added both addons to git, with a `.gitignore` excluding local `.zip` and `.tar.gz` backups.

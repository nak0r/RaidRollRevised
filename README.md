# RaidRollRevised

A reworked version of **Raid Roll**, the World of Warcraft addon by Musou for running and tracking raid rolls, updated for **Wrath of the Lich King 3.3.5a** (Interface 30300).

The rework strips out EPGP and guild-rank features, gives the windows a uniform dark look, and rebuilds the loot tracker so it follows boss loot reliably and shares it between RaidRoll users.

## Addons in this repo

| Folder | What it does |
| --- | --- |
| `RaidRoll/` | Core addon: raid rolls, the roll tracking window, options menu, LibDataBroker launcher, localization (en, de, fr, es, ru, cn, tw). |
| `RaidRoll_LootTracker/` | Optional add-on module (requires `RaidRoll`): a window listing boss loot, with buttons to announce items for rolls. |

## Installation

Copy `RaidRoll` and `RaidRoll_LootTracker` into your game's `Interface\AddOns` folder, e.g.

```
C:\Games\wow335hd\interface\addons\
```

then restart the game or `/reload`.

## Commands

**Raid rolling**
- `/rr` — Raid roll
- `/rr [Itemlink]` — Raid roll, including the item link when the winner is announced
- `/rr re` — Reroll
- `/rr re [Itemlink]` — Reroll with the item link

**Roll tracking**
- `/rr show` — Show the roll tracking window
- `/rr enable` / `/rr disable` — Turn roll tracking on or off
- `/rr mark [Name or RollerID]` — Mark a roller with `!`
- `/rr unmark [Name or RollerID]` — Remove the mark

RollerID is the number beside the roller's name in the tracking window.

## Loot tracker overview

- Tracks loot in WotLK raid zones (ToC, ICC, Naxx, Onyxia, EoE, OS, Ulduar, VoA, Ruby Sanctum), or in any raid instance if the WotLK-only option is off.
- Shows items at or above a chosen **minimum quality**. A few useful items are always tracked (e.g. Crusader Orb, Runed Orb, Primordial Saronite); gems, Abyss Crystals and Emblems are never tracked.
- Groups items into one window per corpse and sorts them by item level.
- Records who received each item (from loot chat) and shows it in the item tooltip, noting when the master looter took it.
- **MS / OS / Other** announce buttons on each item (Other appears when three messages are enabled), with a configurable **roll time** (5–120 s).
- Shares loot with other RaidRoll users over addon messages (RAID / PARTY, and optionally GUILD) using the `RR3` message format.

See [CHANGELOG.md](CHANGELOG.md) for everything changed from the original.

## Credits

Original addon by **Musou**. Bundled libraries: LibStub, CallbackHandler-1.0, LibDataBroker-1.1.

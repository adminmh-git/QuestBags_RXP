# Quest Bags for RestedXP (WoW Forever, Horde)

RestedXP guides for every quest that rewards a bag with **more than 16 slots** in World of Warcraft: Forever.
They show up in the RestedXP guide menu as their own category, **Quest Bags**.

| Guide | Bag | Slots | Quests | Requirements |
|---|---|---|---|---|
| 0) Overview | all big bags and where they come from | | | |
| 1) Hyjal Postal Satchel | Hyjal Postal Satchel (+ Hyjal Postal Clasp trinket) | 18 | Mending Communications → Unfrozen Deliveries → Top of the Post | level 56, no elites, no prerequisite |
| 2) Supply Bag | Supply Bag (choice reward) | 18 | Superior Armaments of Battle (one per Argent Dawn standing) | level 55, Argent Dawn Friendly+, 60/40/14/12 Insignia at Friendly/Honored/Revered/Exalted |
| 3) Demon Hide Sack (bonus) | Demon Hide Sack | 16 | Fallen Hero chain, 22 quests | level 45, 4 elite fights |

Each guide starts at the first quest giver and includes every prerequisite quest. Every guide opens with
what the bag is, how big it is and what you need.

## What is *not* in here, and why

- **Barkskin Satchel** (18, Mount Hyjal): no database knows its source yet; no quest rewards it.
- **Onyxia Hide Backpack** (18) and **Panther Hide Sack** (18): boss drops (Onyxia, High Priestess Arlokk).
- **Mooncloth Bag**, **Leather-Reinforced Runecloth Bag** (18), **Bottomless Bag** (20), **Crusader's Knapsack** (24),
  **Crimson Dawnwoven Bag** (30): crafted by tailors.
- **Ancient Sinew Wrapped Lamina** (Hunter quiver) and **Box of Souls** (Warlock soul bag): quest rewards, but they only
  hold ammo or soul shards.

## Why an addon and not an import string

The **Import Guides** window of RestedXP only accepts encoded strings that are locked to one Battle.net account
(the format RestedXP uses for its paid guides). A self-written guide can't go in there. Addons register their own
guides with `RXPGuides.RegisterGuide`, and that is what this addon does.

## Install

1. Unpack the zip into `World of Warcraft\_forever_\Interface\AddOns` (you get the folder `QuestBags_RXP`).
2. Restart the game completely (a `/reload` does not load a new addon folder).
3. RestedXP guide menu → **Quest Bags** → pick a guide.

Needs RestedXP (RXPGuides) and a Horde character.

## Data sources

- Bag sizes: client item data of build 1.60.1.71427 (`ItemSparse.ContainerSlots`, via wago.tools).
- Quest IDs, NPCs, coordinates, prerequisites: QuestieDB Forever 1.1.14.
- Which quest rewards which bag: QuestieDB `questRewards` plus the outof.games Forever database.

## Status

Not yet tested in game as a whole. The Hyjal Postal Satchel steps come from an earlier guide that was played through in
game. The Argent Dawn Insignia NPCs belong to the Naxxramas patch; whether they are live in Forever yet is unconfirmed,
so the Supply Bag guide begins with a check step.

## Build

`python -I install.py` builds the zip, installs it into the AddOns folder and writes a share zip.
`python -I install.py --release` also creates the GitHub release.

# Cornerstone

The shared base of [**The Ashes of Lordaeron**](https://github.com/sacristamortis/mod-ashes-of-lordaeron), [**Children of the Sun**](https://github.com/sacristamortis/mod-children-of-the-sun) and the campaigns that follow them, for AzerothCore (WoW 3.3.5a). Every one of these mods needs it, and it is installed once.

It has no quests of its own. It holds what several mods can't each bring along, because a client reads every table from one patch only:
- **one client patch**, `patch-X.MPQ`, with the rows of all mods in one set of tables, the reworked landscape of the Eastern Kingdoms and Kalimdor, and the reworked Undercity;
- **the server's half of it**, as SQL;
- a small module, which writes the installed version into the server's log and shows Acherus (see below).

## Installation
1. Put this folder into `modules/` of your AzerothCore source as `mod-cornerstone`, beside the mods that need it.
2. Run CMake again and build the server. The database updater applies the SQL by itself at the next start.
3. Every player puts `patch-X.MPQ` from the [**release**](https://github.com/sacristamortis/mod-cornerstone/releases) **with the same version number** into the `Data` folder of the client, and takes out the older patches of these mods (`patch-L.MPQ`). The game must be closed.
4. **New server maps are needed: yes** (compared with `patch-L.MPQ`, and also with Cornerstone 1.0.0). The landscape is changed, so `maps`, `vmaps` and `mmaps` have to be extracted from a client that has the patch. The extractors read numbered patches only: put a copy of the patch into `Data` as `patch-4.MPQ` (or another number that is free), extract, and delete the copy.

At the start the server's log says `Cornerstone 1.1.0`. Each mod says there as well whether it has found the core.

## Extracting Server Maps
Patch-X has several landscape changes (including elevation changes and object additions); extracting new server maps is **necessary!**

1. Make a copy of `patch-X.mpq` in your WoW Data folder, **and rename it to `patch-4.mpq` or `patch-5.mpq`; whichever number you have free** (the AzerothCore extraction tools read only data in patches that are numbered).
2. Follow the instructions here: https://www.azerothcore.org/wiki/windows-server-setup `(Option 2: Extract Files Yourself)` **IMPORTANT: If you didn't build the tools back in CMake, you need to revisit that step and make sure `TOOLS_BUILD` is set to `all`** (https://www.azerothcore.org/wiki/windows-core-installation)
3. Copy the new files from extraction into a new folder called `Data` - if you already have this folder, delete the files inside and copy over the newly extracted ones from the previous step.
4. Remove the patch-X copy you made (the **numbered one**: eg. `patch-4.mpq`, or `patch-5.mpq`, or `patch-8.mpq` - whatever number you gave it), keep only `patch-X.mpq`.
5. Play the game.

Whenever a new update has landscape changes, you need to repeat the same process again. **Each release has a table that explains if server maps are needed or not**. 

### Together with Individual Progression's client patches
Its optional patches S and V contain four tables that the core needs too: `Item`, `Spell`, `SkillLineAbility` and `SkillRaceClassInfo`. The client uses the table of the highest patch, so the plain build of the core hides theirs. `tools/build_client.py` builds the core on top of their tables, so that both stay in force (`--over`).

## What it changes without any other mod
- The landscape, the Undercity and the look of the maps.
- Character creation offers the **Forsaken Paladin**. The server refuses him unless a mod adds him (The Ashes of Lordaeron does).
- In the Eastern Plaguelands the counter of held towers appears only while its side holds a tower.
- Acherus isn't part of the map any more. The module shows it at the same place, to everybody. A mod can ask for it to appear later. Its furniture is missing.

## Removing it
Remove the mods that need it first. Then stop the server, take this folder out, build again and run `tools/remove-core.sql` on the world database. Players take `patch-X.MPQ` out, and the server gets its earlier maps back.

Licence of the code: see `LICENSE`.

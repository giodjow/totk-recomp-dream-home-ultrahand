# How it works

## Why existing mods did not work
The "Dream Home Limit++" mod relies on a WiiXLaunch `.wxlm` code module. The recomp translates the game's ARM64 code to PC code at install time and cannot load that module, so converting the `.tkcl` does not help. The EmperorRK fork had rewritten the feature natively, so it was ported instead.

## What was ported
- `dream_home.c`, `house_schema.c`, `house_flow.c`: extra room storage, larger save tables, higher shop limit.
- `recomp/patches-v121.txt` and `patches-v143.txt`: hooks in the game code and the Ultrahand limit.
- `romfs.c`: serves the modified game data at startup (the game's files are not changed on disk).
- `build_game.py`: compiles the new sources on the player's PC.

## Adaptations for 0.5.4
The original lacks some helper functions of the fork, so small versions were added inside `dream_home.c` (zstd repacking with the game's dictionaries, shop stock, CRC32). The features are on by default.

## Problems found along the way
1. **Patch ignored.** The setup keeps its own copy of the sources in `build-kit` and records finished steps in `totk-install.json`. With the same version number it reused the old build. `INSTALL.bat` renames `build-kit` and clears the `lift` and `compile` records.
2. **Crash with large houses.** Four logs showed the same SDK abort. The fork had just found that houses above 31 rooms break while building, so the limit is now 32. The pond room was never confirmed as a cause.

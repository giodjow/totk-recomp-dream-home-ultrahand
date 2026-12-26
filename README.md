# TotK Recomp: Bigger Dream Home (32 rooms) + Ultrahand 128

![Expanded Dream Home in Tarrey Town](docs/screenshot.png)

Unofficial add-on patch for [TotK PC Recomp](https://github.com/valentderah/totk-pc-recomp) **0.5.4**.

| Feature | Original | Patched |
|---|---|---|
| Dream Home rooms | 15 | 32 |
| Ultrahand connected parts | 21 | 128 |

## Compatibility
| Item | Version | Status |
|---|---|---|
| TotK PC Recomp | 0.5.4 | Required |
| Game 1.4.3 | build ID `277178b7...` | Tested on one Windows PC |
| Game 1.2.1 | | Included, **untested** |

## Installation
1. Copy your whole game folder somewhere safe and close the game.
2. Download the **full** TotK-Setup 0.5.4 (not the update package) from the [recomp releases](https://github.com/valentderah/totk-pc-recomp/releases) and extract it to `C:\TotK-Setup`, outside the game folder.
3. Download the zip from this repository's **Releases** page, extract it and run `INSTALL.bat`.
4. Select the TotK-Setup folder, then the game folder.
5. In the setup, choose the same game folder, click **Start** and wait. The game is rebuilt on your PC.

## Important
- With more than 15 rooms, **never load the save without the patch**: extra rooms are lost.
- The 32-room limit is intentional. Larger houses crash or lose rooms when you finish building.
- Do not use the in-game updater; it may remove the patch.
- Back up `profile\save` (the script also makes a backup).

## Uninstall
Only safe for a save with 15 rooms or fewer. Extract a clean TotK-Setup 0.5.4 to a new folder. In the game folder, rename `build-kit`, and in `totk-install.json` (back it up) remove the `lift` and `compile` entries under `steps`. Then run the clean setup on the game folder.

## Troubleshooting
- `logs\totk.log` should contain `dream_home on` and `ultrahand on`.
- If not, the setup log must not show the translate and compile steps as `skipped`. Run `INSTALL.bat` again.
- When reporting a bug, attach `totk.log` from the session that failed, before starting the game again (check it for personal paths first).

## Documentation
[How it works](docs/HOW-IT-WORKS.md) · [Changelog](CHANGELOG.md) · [Credits](CREDITS.md)

No game files are included. You need your own legally dumped copy of the game.
Not affiliated with Nintendo or with the authors of the upstream projects.

# Installing the vehicle pack

[Overview](../README.md) · [Supported vehicles](VEHICLES.md) · [Compatibility](COMPATIBILITY.md)

**v0.7 beta** was tested on PC with Cyberpunk 2077 2.51 and Phantom Liberty installed. The pack includes base-game vehicles. A game without the expansion still needs a separate test. Back up your save and use a separate mod profile for the beta.

## Requirements

1. Follow [CyanideX’s setup instructions](https://github.com/CyanideX/GarageWiki/wiki/#requirements) for RED4ext, redscript, Codeware, ArchiveXL, TweakXL and Input Loader.
2. Install [XUtils 2](https://www.nexusmods.com/cyberpunk2077/mods/30296) including its archive, [Vehicle Core 2](https://www.nexusmods.com/cyberpunk2077/mods/31684) and [Garage 2](https://www.nexusmods.com/cyberpunk2077/mods/30297).
3. If upgrading from a test build, disable the old Garage2-NCC adapter and its catalog override. Use a profile without standalone Night City Customs or separate VanillaSlots, BoltOns and Universal packages. The new pack includes its own copies of the required parts and slot data. Overlapping versions can supply the same resources.

## One add-on file

Install **GarageVehicles-0.7.2.zip** in Vortex and deploy. When upgrading, replace the old version and restart the game. Keep only one version enabled. For a manual install, extract the ZIP into the Cyberpunk 2077 folder containing `bin`, `archive` and `r6`. The game must be closed. There is no separate parts download, keybind or catalog conflict rule.

Leave **Aftermarket** enabled in Garage. Take an owned vehicle from the [list](VEHICLES.md) onto a service deck and open **Parts**. Try a choice, review the preview and cost, then buy it or back out. Use **Factory** to reset a slot. A kit can also supply a part, so check the kit slot if it stays on the vehicle.

If Parts is unavailable, check ownership, Aftermarket, the exact trim and the requirements above. This pack does not grant vehicles. Different appearances can expose different parts.

## Removal

Close the game. In Vortex, disable the pack and redeploy. For manual installs, remove only the files listed in the ZIP under `archive/pc/mod/GarageVanillaVehicles_*`, `r6/scripts/GarageVanillaVehicles/` and `r6/tweaks/GarageVanillaVehicles/`. Restore your pre-test profile and save for a full rollback.

## Building from source

Use the release/v0.7.2 checkout and Python 3.10 or later. Run these from the repository root.

```powershell
python Garage2-NCC-source/tools/check.py
python Garage2-NCC-source/tools/package.py
```

The build uses the checked-in assets. It needs no external catalog or second checkout. The installable ZIP appears beside this repository’s README. GitHub’s source download is for development.

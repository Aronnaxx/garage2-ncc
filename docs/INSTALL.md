# Installing the public build

[Back to the project](../README.md) · [Garage setup](https://github.com/CyanideX/GarageWiki#requirements) · [NCC source snapshot](https://github.com/Aronnaxx/night-city-customs/tree/790702d5568e972b951966bbd10e2e226adf7013)

Use a separate Vortex profile and a disposable save for this beta. Back up your saves first. The test configuration uses Cyberpunk 2077 2.51 on PC with Phantom Liberty. A base-game-only installation still needs its own test.

## Requirements

1. Install RED4ext 1.31+, redscript, Codeware 1.21+, TweakXL, ArchiveXL and Input Loader. Follow the version requirements for [Garage](https://github.com/CyanideX/GarageWiki#requirements) and [NCC](https://github.com/Aronnaxx/night-city-customs).
2. Install [XUtils 2](https://www.nexusmods.com/cyberpunk2077/mods/30296), including `xutils.archive`, [Vehicle Core 2](https://www.nexusmods.com/cyberpunk2077/mods/31684) and [Garage 2](https://www.nexusmods.com/cyberpunk2077/mods/30297). The test profile used XUtils 2.0.1, Vehicle Core 2.0.0 and Garage 2.0.0.
3. Install the four NCC packages built from the [pinned snapshot](https://github.com/Aronnaxx/night-city-customs/tree/790702d5568e972b951966bbd10e2e226adf7013). These are `NightCityCustoms-v2.99.17.zip`, `VanillaSlots-v0.11.zip`, `VanillaSlotsBoltOns-v0.6.zip` and `VanillaSlotsUniversal-v0.3.zip`. Check the Universal archive size. The tested version is **7,274,496 bytes** and includes 356 fitted meshes. Some earlier packages used the same version number with fewer meshes.
4. With the game closed, install `Garage2-NCC-Public-v0.6.zip` last. Set it to load **after Night City Customs** and deploy. One file should conflict, `r6/scripts/NightCityCustoms/NCC_VariantData.reds`. Let the expansion win that file. Its smaller lookup functions avoid a crash while building the Galena menu. The catalog entries stay in their original order.

Keep one version of the expansion enabled. Disable previous Garage2-NCC builds and remove their old camera folders through your mod manager. Use the public package only with the specified NCC build. NCC Lab and the public core are separate configurations. A second add-on that also replaces Aftermarket can conflict.

## In the garage

Enable Aftermarket in Garage. Bring an owned car or bike to a supported location, park on the deck and open **Parts**. Pick a category to see what fits your vehicle. Preview a part, then check out or cancel. Choosing **Factory** resets that slot. If a kit still supplies the part, check the kit slot too.

Use one customization menu per component. The expansion uses Vehicle Core's choices for Garage and leaves existing standalone NCC builds separate. It adds visual choices to existing vehicles. It does not add new cars or change driving physics.

## Troubleshooting

On the isolated profile, TweakXL reported ambiguous definitions from VanillaSlots for 340 absent vehicle records. None matched a record registered by the expansion. Check the specific record and file before attributing another error to this issue.

| Symptom | What to check |
| --- | --- |
| Parts unavailable | If Claim is available, Garage may require ownership first. Repair a damaged vehicle and check the Aftermarket setting. Confirm the core and its companion files are enabled. |
| The catalog is unavailable | Check the winning copy of `NCC_VariantData.reds` in Vortex. It should contain `Parts_25_Row0`. |
| A slot is missing | Some vehicle appearances lack the component. An unavailable donor mesh can also remove a choice. |
| The camera is different | Garage honors saved vehicle and shop-specific cameras before the shared set. Check your saved camera settings. |
| A rim looks wrong | Record the vehicle, appearance, kit, tire, rim, selection order and garage. Include an angled screenshot and the affected corner in an [issue](https://github.com/Aronnaxx/garage2-ncc/issues). |

## Removing the expansion

Close Cyberpunk. Disable the expansion in Vortex and deploy to restore NCC's original catalog file. Keep your original dependencies in place for saves that used them. For a clean rollback, return to the pre-test profile and save.

## Building from source

Use Python 3.10 or newer. In a directory containing neither checkout, run the following commands. The pinned NCC build script produces the four dependencies in its own repository. The expansion build verifies the exact catalog and all 356 fitted resources before creating the public ZIP.

```sh
git clone -c core.autocrlf=false https://github.com/Aronnaxx/night-city-customs.git
git -C night-city-customs checkout 790702d5568e972b951966bbd10e2e226adf7013
python night-city-customs/NightCityCustoms-source/tools/build_zip.py 2.99.17 0.6 0.11 0.3
git clone --branch release/v0.6 https://github.com/Aronnaxx/garage2-ncc.git
cd garage2-ncc
python Garage2-NCC-source/tools/check.py
python Garage2-NCC-source/tools/test_nexus.py ../night-city-customs
python Garage2-NCC-source/tools/nexus.py ../night-city-customs
```

Use the `Public` ZIP for this configuration. The development packager `package.py` has a separate purpose. It includes the older fitted archive for NCC Lab installations and leaves the Lab catalog alone.

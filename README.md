# Garage 2 × Night City Customs

Bring [Night City Customs (NCC)](https://github.com/Aronnaxx/night-city-customs) parts into **Garage → Parts** in Cyberpunk 2077. Preview a new set of wheels, fit a wing or change interior trim before checking out through Garage.

[Build and install](#build-and-install) · [Fitment and camera results](docs/TESTING.md) · [Vehicle list](Garage2-NCC-source/data/vehicles.json) · [NCC guide](https://aronnaxx.github.io/night-city-customs/)

![A Quadra Type-66 with a fitted rear wing at Scrap](docs/images/type-66.png)

> [!IMPORTANT]
> **v0.4 is an experimental add-on.** It requires [Garage 2](https://www.nexusmods.com/cyberpunk2077/mods/30297) and NCC. The in-game tests used **NCC Lab 2.99.26**. The [public NCC snapshot](https://github.com/Aronnaxx/night-city-customs/tree/790702d5568e972b951966bbd10e2e226adf7013) documents 2.99.17. Compatibility with that snapshot remains unverified.
>
> Missing dependencies can prevent REDscript from compiling. The bridge also uses [VehicleCore internals](https://github.com/CyanideX/GarageWiki/blob/main/VC-API.md#the-promise), which can change between 2.x versions.

## What you can change

- **Wheels** — Choose tires and rims in either order. On supported cars, the add-on seats each rim against the tire bead after the full selection renders. Motorcycles and unfamiliar meshes use NCC's own fitting rules.
- **Body and cabin** — Browse compatible kits, panels, wings, skirts, trim, steering wheels and colors. Available options depend on the actual components on your vehicle.
- **Camera views** — Garage selects the camera set. The add-on adjusts shared close-ups in memory and respects saved vehicle views and shop-specific cameras.

Garage handles the cart, prices, ownership and checkout. The add-on changes visible parts and leaves handling and tire physics alone.

| Mackinaw · v0.3 | Mackinaw · v0.4 |
| --- | --- |
| ![The rim and a second tread extend beyond the rear tire](docs/images/mackinaw-v03.png) | ![The rim sits inside a single rear tire](docs/images/mackinaw-v04.png) |

The same Cargo Mk.4 preview at Scrap. Across 77 matched Mackinaw previews, the largest outward rim offset dropped from **374.4 mm to 6.5 mm**. [See all eight comparisons](docs/TESTING.md#wheel-fit).

## Build and install

The tested profile used Cyberpunk 2077 2.51 with Phantom Liberty. Install the dependencies separately.

- Garage 2.0.0, Vehicle Core 2, XUtils 2 and the [Garage requirements](https://github.com/CyanideX/GarageWiki#requirements)
- NCC Lab 2.99.26, VanillaSlots 0.11, VanillaSlotsBoltOns, VanillaSlotsUniversal, the NCC paint and parts archives and their dependencies

This integration [subclasses Garage's Aftermarket service](https://github.com/CyanideX/GarageWiki/blob/main/GC-Services.md#replacing-a-built-in-addon). Use one replacement for that service at a time.

Run these commands with Git and Python 3.10 or newer. The build uses the Python standard library and the fitted mesh archive in this repository.

```sh
git clone --branch v0.4 https://github.com/Aronnaxx/garage2-ncc.git
cd garage2-ncc
python Garage2-NCC-source/tools/check.py
python Garage2-NCC-source/tools/package.py
```

1. Back up your save and close the game.
2. Install **`Garage2-NCC-v0.4.zip`** from the repository root through Vortex. Use the ZIP made by the packaging script. GitHub's source download also contains tests and development files.
3. Disable earlier versions of this add-on, including any v0.2 camera folders. Keep the dependencies enabled, deploy and enable **Aftermarket** in Garage.
4. Take an owned car or motorcycle to a Garage location. Open **Parts**, preview a change, then cancel or check out.

Choose **Factory** to reset a slot. If a part stays visible, check whether a kit also supplies it. Existing standalone NCC builds stay separate. Avoid applying changes from both menus to the same components.

## Project map

| Path | Contents |
| --- | --- |
| [Runtime scripts](Garage2-NCC-source/r6/scripts/Garage2NCC) | Garage integration, part selection, camera framing, wheel fitting and generated vehicle classes |
| [Fitted archive](Garage2-NCC-source/archive/pc/mod) | 356 NCC wing and skirt meshes for the matching vehicles |
| [Data](Garage2-NCC-source/data) | Registry, wheel dimensions, camera routes and measured results |
| [Tools](Garage2-NCC-source/tools) | Offline checks, table generators and the Vortex packager |
| [Testing notes](docs/TESTING.md) | Coverage, limits and instructions for checking a new build |

## Credits

- [Aronnaxx](https://github.com/Aronnaxx) — [Night City Customs](https://github.com/Aronnaxx/night-city-customs), VanillaSlots and this integration
- **theCyanideX** — Garage and Vehicle Core
- **CD PROJEKT RED** — Cyberpunk 2077 and Phantom Liberty

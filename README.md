# Garage 2 × Night City Customs

Bring [Night City Customs (NCC)](https://github.com/Aronnaxx/night-city-customs) parts into **Garage → Parts** in Cyberpunk 2077. Preview a new set of wheels, fit a wing or change interior trim before checking out through Garage.

[Install the beta](docs/INSTALL.md) · [Fitment and camera results](docs/TESTING.md) · [Vehicle list](Garage2-NCC-source/data/vehicles.json) · [NCC guide](https://aronnaxx.github.io/night-city-customs/)

![A Quadra Type-66 with a fitted rear wing at Scrap](docs/images/type-66-v05.png)

> [!IMPORTANT]
> **v0.6 is a public beta for testing on a separate profile and disposable save.** It targets [Garage 2](https://www.nexusmods.com/cyberpunk2077/mods/30297) and [public NCC 2.99.17](https://github.com/Aronnaxx/night-city-customs/tree/790702d5568e972b951966bbd10e2e226adf7013). Use the four NCC packages from that snapshot. Let the expansion win the **one** catalog file conflict in Vortex.
>
> This is an independent expansion for existing vehicles. Garage and Vehicle Core are separate downloads. The adapter uses [Vehicle Core internals](https://github.com/CyanideX/GarageWiki/blob/main/VC-API.md#the-promise) that can change between releases.

## Get started

1. Follow the [requirements and build instructions](docs/INSTALL.md). Use the `Garage2-NCC-Public-v0.6.zip` produced by `tools/nexus.py`. The GitHub source download contains development files.
2. Enable **Aftermarket** in Garage. Park an owned vehicle on the service deck and open **Parts**.
3. Preview a change and check the total before buying. Select **Factory** to reset a slot. If a kit supplies the same piece, check the kit slot too.

Existing standalone NCC builds stay separate. Avoid applying both menus to the same component.

## What you can change

- **Wheels** — Choose tires and rims in either order. On supported cars, the add-on seats each rim against the tire bead after the full selection renders. Motorcycles and unfamiliar meshes use NCC's own fitting rules.
- **Body and cabin** — Browse compatible kits, panels, wings, skirts, trim, steering wheels and colors. Available options depend on the actual components on your vehicle.
- **Camera views** — Garage selects the camera set. The add-on adjusts shared close-ups in memory and respects saved vehicle views and shop-specific cameras.

Garage handles the cart, prices, ownership and checkout. The add-on changes visible parts and leaves handling and tire physics alone.

| Mackinaw · v0.3 | Mackinaw · v0.4 |
| --- | --- |
| ![The rim and a second tread extend beyond the rear tire](docs/images/mackinaw-v03.png) | ![The rim sits inside a single rear tire](docs/images/mackinaw-v04.png) |

The same Cargo Mk.4 preview at Scrap. Across 77 matched Mackinaw previews, the largest outward rim offset dropped from **374.4 mm to 6.5 mm**. [See all eight comparisons](docs/TESTING.md#wheel-fit).

## What changed in v0.6

Saved parts now wait for the stock car to load. This fixed the returning Type-66 bumper and the rear wheel gap on the Galena in our [road tests](docs/TESTING.md#v06-public-beta).

## What changed in v0.5

- The add-on now recognizes the public NCC catalog. It splits large lookup functions without changing the ordered parts list, which fixes a crash opening the Thorton Galena.
- Vehicle Core registrations use real stock appearances. The adapter checks the vehicle record again before building the list, so two vehicles with a shared appearance cannot swap catalogs.
- Garage discovers a single replacement for its built-in Aftermarket service. The scripts stay inactive when the required modules are absent.
- The public package uses the 356 fitted wing and skirt meshes in the pinned VanillaSlotsUniversal archive. It ships no second set of meshes.

[Garage author guide and integration notes](docs/COMPATIBILITY.md) · [Test results and remaining checks](docs/TESTING.md)

## Project map

| Path | Contents |
| --- | --- |
| [Runtime scripts](Garage2-NCC-source/r6/scripts/Garage2NCC) | Garage integration, part selection, camera framing, wheel fitting and generated vehicle classes |
| [Fitted archive](Garage2-NCC-source/archive/pc/mod) | 356 NCC wing and skirt meshes for the matching vehicles |
| [Data](Garage2-NCC-source/data) | Registry, wheel dimensions, camera routes and measured results |
| [Tools](Garage2-NCC-source/tools) | Offline checks, generators and separate public and Lab packagers |
| [Testing notes](docs/TESTING.md) | Coverage, limits and instructions for checking a new build |

## Credits

- [Aronnaxx](https://github.com/Aronnaxx) — [Night City Customs](https://github.com/Aronnaxx/night-city-customs), VanillaSlots and this integration
- **theCyanideX** — Garage and Vehicle Core
- **CD PROJEKT RED** — Cyberpunk 2077 and Phantom Liberty

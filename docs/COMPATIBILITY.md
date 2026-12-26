# How the expansion fits Garage 2

[Installation](INSTALL.md) · [Test results](TESTING.md) · [Garage author guide](https://github.com/CyanideX/GarageWiki#building-for-garage)

## Vehicle Core discovery

The [generated classes](../Garage2-NCC-source/r6/scripts/Garage2NCC/Vehicles.reds) inherit from `VehicleCar` through `NccGarageCar`. Their `Build()` methods call `Car()` first with a stable ID, record and real appearance name, then supply the body dimensions. Vehicle Core discovers the classes. We reuse existing vehicles, entity templates and sounds. No new vehicle record, stock appearance archive or Garage location is needed.

The offline checker validates names against the [template data](../Garage2-NCC-source/data/base-looks.json) and [additional appearance evidence](../Garage2-NCC-source/data/additional-looks.csv). Multiple records can share a name. The bridge verifies the active record before it creates a menu.

Every runtime declaration and import under `Garage2NCC` has a [module guard](https://github.com/CyanideX/GarageWiki/blob/main/VC-Standalone.md). It checks Vehicle Core 2, Garage Services and Aftermarket, XUtils and NCC. The `NightCityCustoms.Coop` module ships inside the tested NCC core. It distinguishes the full core from a leftover catalog file. No extra co-op download is required.

## Where this differs from a standalone car

- **Categories depend on the spawned vehicle.** The [fitment code](../Garage2-NCC-source/r6/scripts/Garage2NCC/Fit.reds) creates a category only after finding a valid choice. Each category has a Factory default. It filters patches against the current components and uses NCC for the component changes. A fixed set of `Add*` calls would also list parts absent from some stock appearances.
- **The add-on replaces Aftermarket.** The [bridge](../Garage2-NCC-source/r6/scripts/Garage2NCC/Bridge.reds) uses Garage's [replacement hook](https://github.com/CyanideX/GarageWiki/blob/main/GC-Services.md#replacing-a-built-in-addon) to prepare the categories before the original service opens. The inherited service still runs the shop. Other vehicles go through its normal path. Avoid enabling two Aftermarket replacements.
- **Vehicle Core owns the choices.** The adapter remembers which records need a rebuild on attach. It uses `VehicleCore.Internal` to access the live instance and meshes. Those internals are outside the [compatibility guarantee](https://github.com/CyanideX/GarageWiki/blob/main/VC-API.md#the-promise). Retest after updates, even within 2.x.
- **Garage owns the cameras.** We map categories to Garage's existing points. Shared camera framing changes last for the visit. This build installs no camera data folders.
- **Only the public catalog changes.** [The build tool](../Garage2-NCC-source/tools/public_ncc.py) accepts a specific NCC 2.99.17 file and splits its large switches into smaller functions. It checks the input, output and ordered part entries. A missing split function disables the adapter's catalog path. This check cannot protect other code calling the original catalog directly.

## Checking a new build

Run the [offline checks](TESTING.md#reproduce-the-offline-checks) and the [public build](INSTALL.md#building-from-source). When the VehicleCore developer checkout is available, also run `node tools/car_check.js <path-to-Garage2-NCC-source/r6/scripts/Garage2NCC>` from it. The official tool is absent from the public wiki and was unavailable for this candidate.

In game, run `Game["VehicleCore.VehicleCoreBridge::Dump;"]()` from the CET console. Inspect the `nccg_` entries for warnings, then test actual Parts menus. Startup diagnostics alone cannot check choices built after a vehicle attaches. CET is a developer diagnostic here.

Check a second car pack, a bike, a shared appearance and a destroyed vehicle. On a disposable save, compare the price with the wallet change, then check recall, a cold reload, Factory reset and removal. For wheel changes, test the two selection orders, steering lock and suspension movement.

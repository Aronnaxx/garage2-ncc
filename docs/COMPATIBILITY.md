# How the pack works with Garage

[Installation](INSTALL.md) · [Player vehicles](VEHICLES.md) · [Test coverage](TESTING.md) · [Garage author guide](https://github.com/CyanideX/GarageWiki/wiki/#building-for-garage)

## Vehicle Core

Only the 86 supported player records are registered. Each one uses its own record to select a slotted template. The player Delamain gets its slots directly, leaving the NPC taxi alone. A matching appearance on another vehicle does not authorize a parts restore.

Each supported record has a [VehicleCar subclass](../Garage2-NCC-source/r6/scripts/Garage2NCC/Vehicles.reds). Its Build method calls Car first, with a stable ID, label, record and stock appearance. Vehicle Core discovers it automatically. Shared appearances also require an exact record match.

Unlike a fixed custom car, a stock model can appear with different panels, wheel mounts and trim. The [parts builder](../Garage2-NCC-source/r6/scripts/Garage2NCC/Fit.reds) inspects the attached vehicle and populates categories for that appearance. Each category has a Factory default. The pack uses Vehicle Core internals for live component access, so updates to Vehicle Core can require a retest. It goes beyond the minimal static car example.

## Garage

A [visit hook](../Garage2-NCC-source/r6/scripts/Garage2NCC/Bridge.reds) refreshes the available choices when you enter a shop. Garage’s built-in Aftermarket service owns the Parts screens, cart and checkout. Vehicle Core stores selections. Garage supplies the camera views. The pack adjusts shared framing for the duration of the visit and leaves saved and shop-specific cameras alone.

The script guards require Vehicle Core, Garage Services, Aftermarket and XUtils. Archive and TweakXL files load separately. If you remove Garage, disable the whole vehicle pack too.

## Compatibility and credits

The old module name and `nccg_` vehicle IDs stay in place for save continuity. Start from a backup when changing versions. Earlier purchases have not been verified across every upgrade path.

The bundled appearance code and assets are adapted from [Aronnaxx’s parts and VanillaSlots work](https://github.com/Aronnaxx/night-city-customs/tree/790702d5568e972b951966bbd10e2e226adf7013). The standalone shops, input bindings, ownership tools and map pins are outside this pack. The ZIP includes no files from Garage, Vehicle Core or XUtils. The parts library is in its own module. Some original part labels retain their maker’s initials.

Avoid duplicate definitions of these vehicles and mods that redirect the same entity templates. A successful script compilation alone cannot establish compatibility between two mods changing the same wheel or panel.

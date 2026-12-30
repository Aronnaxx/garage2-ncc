# Vehicle pack test results

## v0.7.2 traffic fix

[Nexus report #1205219](https://www.nexusmods.com/cyberpunk2077/mods/42300?tab=bugs#issue_1205219) · [GitHub issue #1](https://github.com/Aronnaxx/garage2-ncc/issues/1) · [Results and ZIP hashes](../Garage2-NCC-source/data/v072-traffic.json)

In v0.7.1 the pack redirected 886 records outside the supported player list. The game could select a burnt appearance for an intact, moving car. No Garage parts were bound to those cars. Removing the extra YAML entries fixed the traffic sample, but 29 other records still inherited player templates. The release uses direct assignments for all 86 player records. This includes the player Delamain, which previously inherited its parts from the NPC taxi. The empty YAML replaces the previous file on manual upgrades.

| In-game check | 0.7.1 | 0.7.2 |
| --- | ---: | ---: |
| Garage vehicle registrations from this pack | 1,198 | 86 |
| Non-player records with a stock template | 226 / 1,112 | 1,112 / 1,112 |
| Moving traffic with a burnt appearance | 24 / 582 | 0 / 618 |
| Vehicles reporting a destroyed state | 0 | 0 |

We used isolated installs with Phantom Liberty, Garage and its requirements, plus test instrumentation. We sampled daytime traffic near Corpo Plaza at speeds above 1 m/s, counting each entity ID and vehicle record pair once per run. All 12 previously affected records appeared in the new sample. Traffic varies between runs. This checks appearance names and game state, not every mesh at every distance. The reporter’s additional traffic mods were absent.

We also checked the Parts menus on all 86 player variants against v0.7.1 and ran three preview and reset checks per vehicle. The pack passed all 258. These checks do not imply that every combination of parts works together.

## v0.7.1 menu order

In an isolated game install, we spawned [all 86 supported variants](../Garage2-NCC-source/data/v071-menu.json) one at a time and read the categories in Garage’s first Parts section. Every vehicle returned **Body → 01 · Pro Builds** first. Each choice count matched the v0.7 catalog plus the Factory reset option. The two Archer Quartz menus now label the category containing Nomad Medium Sensor B as **Nomad Sensor**.

Only display labels changed in the installed scripts. The other 74 files match v0.7 byte for byte. This run checked the menu order and counts. The driving and clearance results below are from v0.7.

## v0.7 baseline

[Vehicle support by trim](VEHICLES.md) · [Results by appearance](../Garage2-NCC-source/data/v07-players.csv) · [Available categories](../Garage2-NCC-source/data/v07-choices.json)

## One-pack installation

On PC with Cyberpunk 2077 2.51 and Phantom Liberty, we installed the one vehicle ZIP on a separate copy of the game with Garage 2.0.0, XUtils 2.0.1, Vehicle Core 2.0.0 and their requirements. CET, a test harness and a save lock were used for measurement. All 75 installed files matched the ZIP. No standalone NCC or VanillaSlots package was installed.

Vehicle Core’s in-game dump listed 1,198 registrations. Garage reported 19 locations with zero broken locations and its own Aftermarket service active. TweakXL imported the 971 entity redirects without the 340 unrelated definition errors in the previous package.

## Parts and fitting

| Check | Result |
| --- | --- |
| Player vehicles | 71 cars and trucks, 15 bikes. Each had parts available on its tested appearance. |
| Coverage | 11,423 category slots, 12,076 preview and reset checks, 44,364 component patches. No component check failures. |
| Car wheels | 3,669 previews, 14,902 measured corners. Changed rim lips ranged from 6.0 mm inside to 9.9 mm outside the bead. No measured gaps, extra treads or offsets beyond the 12 mm test limit. |
| Selection order | 1,908 matched corner comparisons with no differences over 1 mm. Restoring the previous setup passed in all 409 batches. |

In the save-locked session, Garage listed all 86 player variants and recognized them as owned after a temporary grant. The pack never grants vehicles. We opened the Parts UI on the five [gallery vehicles](GALLERY.md) at Scrap.

The probe enumerated the choices Garage offered. It previewed at least one per category, options that touched previously untested components and every universal wing and skirt. It checked component state and restoration, including mesh references and transforms where applicable. It sampled wheel combinations in both orders, with deeper coverage for eight cars. These tests do not inspect every texture or every combination by eye.

## Driving and fresh spawns

The three [v0.7 road tests](../Garage2-NCC-source/data/v07-road.json) used in-session purchases, a fresh spawn and a short automated drive for each build. The measured wheel pairs stayed enabled and their rim-to-bead offsets were stable. Peak relative displacement off the wheel axis was 0.2 mm.

| Vehicle and selection | Distance | Peak steering | Vertical wheel travel |
| --- | ---: | ---: | ---: |
| Galena G240, Quadra Sport Mesh B and Yaiba Semimaru Sport A | 50.0 m | 12.9° | 77.9 mm |
| Mackinaw MTL1, Cargo Mk.4 | 57.2 m | 14.0° | 145.1 mm |
| Type-66 Jen Rowley, replacement front bumper | 64.7 m | 27.3° | 72.5 mm |

On three further Type-66 spawns, the selected bumper appeared after 1.21–1.24 seconds. The stock pieces stayed hidden across all 1,504 sampled frames after the replacement appeared. This was a same-session check with saving locked. It does not confirm a cold restart.

## Limits

**Open visual issue.** ArchiveXL wrote 16,445 repeated dynamic material errors over the full session. Of these, 15,983 referenced paint patches, 240 stitching, 183 trim and 39 vehicle paths. These are log entries, not a count of broken parts. The controlled Galena paint visit logged 104 errors even though gloss yellow and metallic red appeared on the body. A successful component change does not prove that every surface shaded correctly. Treat these options as experimental. Please report the vehicle, appearance, shop and exact selections with a screenshot.

The pack was tested with Phantom Liberty. Base-game-only installation, full steering lock, motorcycle wheel measurements, every third-party car pack and every upgrade path remain unverified.

## Cameras and prior testing

The [camera routing audit](../Garage2-NCC-source/data/native-routes.csv) covers 26 points at each of 19 shops. [Earlier on-deck checks](../Garage2-NCC-source/data/native-views.csv) cover 176 views across 32 body profiles. The offline test rechecks these snapshots. They are not a fresh visit to every garage in this build. [v0.6 road results](../Garage2-NCC-source/data/v06-road.json) and older CSV files are historical.

## Reproducing the checks

Follow [Building from source](INSTALL.md#building-from-source). The offline tests regenerate the roster and bounds in memory, compare them with the checked-in scripts, validate the support table and mesh hashes, and build the archive twice. They check recorded data. Running the game is a separate step.

The minimal script build and the diagnostic build compiled without warnings. Without Garage the add-on registered no vehicle classes. Removing Vehicle Core or XUtils while leaving Garage installed broke compilation in Garage, with identical errors in the control without this pack. Use the complete set of requirements.

For a live registry check, use `Game["VehicleCore.VehicleCoreBridge::Dump;"]()` in CET. The wiki’s separate `car_check.js` tool was unavailable for this build. The [diagnostic probe](../Garage2-NCC-source/test/r6/scripts/Garage2NCCQA/Probe.reds) is excluded from the ZIP.

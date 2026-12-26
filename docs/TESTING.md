# What was tested

[Back to the project](../README.md) · [Player vehicle results](../Garage2-NCC-source/data/wheel-players.csv) · [Wheel comparison](../Garage2-NCC-source/data/wheel-comparison.csv) · [Camera routes](../Garage2-NCC-source/data/native-routes.csv)

## v0.6 public beta

[Road and spawn measurements](../Garage2-NCC-source/data/v06-road.json) · [Installation](INSTALL.md)

**What changed.** A fresh car could report enabled panels before the game finished loading its wheel meshes. The add-on now waits half a second after attachment before restoring saved parts. A visit to a parked car still prepares the menu immediately. Garage's own previews, prices and saved choices remain in control.

**Isolated installation.** Cyberpunk 2077 2.51 with Phantom Liberty loaded the public ZIP, its pinned NCC packages and the Garage stack on a separate installation. CET, a local instrumentation harness and a save-lock probe were present for measurement. There was no Lab archive, extra car pack or QA code in the public ZIP. Vehicle Core registered all 1,198 records. Garage reported 19 garages and zero broken locations. TweakXL logged 340 unresolved definitions from VanillaSlots for absent records outside this roster.

**Type-66 bumper.** On v0.5, the two original front pieces reappeared for about 1.5 seconds on three consecutive spawns. On v0.6, five fresh spawns of Jen Rowley from the same purchase checkpoint showed the selected bumper at 1.20–1.28 seconds. Neither original reappeared in any sampled frame after that through 5.8 seconds. This measures component visibility from the first fitted frame. It does not guarantee an instant change from the factory appearance.

**Driving.** The game's autonomous driver ran with vehicle physics enabled on the road near Sunset Auto. We sampled the wheel transforms relative to the car body and checked the rim lips against the tire beads while steering and compressing the suspension. The first run for each fitted vehicle used a new spawn. All four corners stayed enabled on every run.

| Car and setup | Distance | Peak steering angle | Wheel travel relative to body | Rim lip offset |
| --- | ---: | ---: | ---: | ---: |
| Galena with R049 rims and U058 tires, two runs | 49.6 / 55.4 m | 16.2° | 77.4 mm | +2 mm |
| Mackinaw, factory | 58.0 m | 13.9° | 148.9 mm | +6 to +12 mm |
| Mackinaw, Cargo Mk.4 | 57.0 m | 13.8° | 141.8 mm | +2 to +12 mm |
| Type-66 with purchased bumper | 64.9 m | 14.5° | 73.2 mm | −5 to +6 mm |

The fitted Galena and Mackinaw kept their original tire widths and diameters. Rim and tire centers stayed within 0.21 mm of alignment perpendicular to the axle, and all measured beads retained positive radial overlap. These are sampled road runs, not a full-lock or full-travel collision test for every fender, kit, appearance and garage. The full player sweep below is from v0.5. Base-game-only play is unverified.

The public ZIP had SHA-256 `76ee79ed9c930964cdd836a885111687c602e23a7acc165bf9e11b338aa10c97`. All ten compiler profiles passed again. The isolated public compilation had zero warnings. The four populated configurations each had six unrelated warnings. All five missing-module builds stayed inactive. Reinstalling the ZIP and restoring the pinned dependencies reproduced the original files exactly.

## v0.5 public release candidate

[Per-vehicle results](../Garage2-NCC-source/data/v05-public.csv) · [Integration notes](COMPATIBILITY.md) · [Installation](INSTALL.md)

The public test used Cyberpunk 2077 2.51 with Phantom Liberty, Garage 2.0.0, Vehicle Core 2.0.0, XUtils 2.0.1, public NCC 2.99.17 and its matching VanillaSlots stack.

| Check | Result |
| --- | --- |
| Vehicle Core's live diagnostic dump | All 1,198 expansion classes registered alongside 25 other cars. No expansion diagnostics for missing components, meshes or invalid definitions. |
| Parts on stock player vehicles | 11,986 previews across 11,341 slots on 71 cars and 15 motorcycles. Zero preview failures. The adapter filtered 114 incompatible candidates before listing. |
| Wheel fit on cars | 3,671 previews, 14,910 corners measured, 1,908 opposite-order comparisons. No extra treads, negative radial overlap, order differences or undo failures. |
| Rim lip offset at changed corners | −6.0 to +9.9 mm relative to the tire bead, within the 12 mm test tolerance. |
| Ownership | All 547 stock expansion records present on the profile's Garage vehicle list appeared in the game's unlocked list. The ownership grant was confined to a save-locked test session after the manual checkpoint. |
| In-game summons | Three Yaiba Kusanagi variants, the Thorton Galena and the Type-66 were recalled through XUtils. All five had four Parts sections. The recalled Type-66 retained its purchased bumper. |
| Camera routing | 26 points at each of 19 garages matched the published table. The Galena hood and rim cameras were also opened at Sunset Auto and Dakota's Garage. |
| Other car pack | The Pagani Huayra BC opened its original five sections. It retained its own schema and no NCC fit object attached. |
| Checkout | The Type-66 front bumper cost €$2,935. Garage rejected an over-budget quote and a repeated purchase request. The wallet changed by the quoted amount once. |
| Persistence | Three repeat spawns, a new manual save, process exit, restart and a fresh spawn all retained the same purchased bumper. Two original pieces were still visible at the one-second check. They were hidden by 3.5 seconds and stayed hidden at 7 and 10 seconds. |

### Package and dependency checks

The public upload contains seven add-on scripts and one replacement NCC catalog. Its SHA-256 on the test machine was `e9dccc98225187db33ae1c6c2e1eb5da2a7a9eca4ce3c06fd109d5cb6fc90da0`. Installing twice and removing it in a temporary tree restored the four dependency packages byte for byte. The generated catalog preserves all 40,609 ordered entries.

Ten REDscript compilations passed. The minimal public profile had zero warnings. The populated public and Lab profiles, each with and without the QA probe, had six warnings from unrelated scripts. Five absent-module profiles produced no expansion vehicle classes or Aftermarket replacement. When a dependency also prevents Garage itself from loading, those tests omit Garage too.

The live runs used a populated profile with a save-lock probe. Its existing fitted archive duplicated resources already in the tested Universal package. The archive indexes and all 356 fitted resources matched. Only the public scripts are in the upload. The minimal profile was compiled offline.

### Limits

The player results cover one appearance per record. They do not cover every color, kit, tire and garage combination. The quest hologram APC offered parts on its red appearance and no options on another appearance. Four destroyed records were already ineligible in the earlier run. Stock registrations are not a count of purchasable cars.

The v0.6 section above covers subsequent driving tests on a minimal profile. The [official author checker](COMPATIBILITY.md#checking-a-new-build) was unavailable. Recheck the adapter after dependency updates.

## Earlier runs on NCC Lab

The runs below used Cyberpunk 2077 2.51 with Phantom Liberty, Garage 2.0.0 and NCC Lab 2.99.26. Each run covered a different change. The counts refer to stock vehicle records. Multiple records can share a body, model or appearance.

| Version | Test | Coverage |
| --- | --- | --- |
| v0.4 | Component previews at Scrap | 86 player records, including 71 cars and 15 bikes |
| v0.4 | Rim and tire measurements | 3,671 previews and 14,910 corner measurements on the 71 cars |
| v0.3 | Garage camera selection | 19 locations, 26 routes per location and 176 on-deck captures |
| v0.1 | Parts coverage at Sunset Auto | 1,194 records passed and Vehicle Core rejected four destroyed vehicles |

## Wheel fit

The add-on measures the original wheel at each corner before applying a kit. Once the selected parts render, it adjusts the rim diameter and barrel width separately. It also filters extra treads on occupied mounts. This fixed a Mackinaw kit that placed a second tire over the rear wheel.

The table shows the range of **rim lip offsets in millimeters** at corners that changed from stock. A positive number means the flange extends past the outer tire bead. A negative number means it sits inward. Radial gaps are measured separately where the rim falls short of the tire opening.

| Vehicle | Previews per build | v0.3 range (mm) | v0.4 range (mm) |
| --- | ---: | ---: | ---: |
| Thorton Galena | 305 | −58.1 to +261.3 | +1.7 to +3.7 |
| Galena GT | 380 | −111.5 to +173.5 | −1.5 to +2.0 |
| Galena Nomad | 227 | −78.5 to +181.5 | −5.1 to +2.3 |
| Quadra Type-66 | 210 | −335.1 to +12.0 | −5.4 to +6.3 |
| Quadra R7 | 210 | −12.0 to +64.5 | +1.9 to +7.4 |
| Rayfield Caliburn | 202 | −58.6 to +15.1 | +1.9 to +3.4 |
| Makigai MaiMai | 79 | −71.8 to +2.0 | −6.0 to +2.0 |
| Thorton Mackinaw | 77 | −206.2 to +374.4 | +2.0 to +6.5 |

Across these 1,690 matched previews per build, the count of changed corners protruding more than 12 mm fell from 1,665 to zero. Radial gaps fell from 450 to zero. The eight cars above are part of the full 71-car run.

For the eight comparison cars, the test previewed every identified individual wheel choice and paired each rim or tire with the first, middle and last available counterpart. The other cars used first, middle and last samples per group and their combinations in both orders where available.

- All 13,388 changed corner measurements on v0.4 were within ±12 mm and had no radial gap.
- All 1,908 paired corner checks agreed within 1 mm when the selection order reversed.
- All 400 batch cancellations restored the original wheel measurements.

Spokes, decorative caps, covers and sidewall bulges can still extend past the measured lip. A useful report includes the vehicle and appearance, kit, wheel choices, selection order, garage and a side or three-quarter view.

## Bodywork and components

![A fitted rear wing on the Thorton Galena at Scrap](images/galena.png)

The 86 player records supplied 11,986 previews across 11,341 categories. The probe checked 43,993 component states, including visibility, materials, meshes, masks and transform restoration, with zero reported failures. The add-on filtered 97 incompatible options before listing them.

The test selected all 501 wing and 53 skirt choices offered through the universal slots. Vehicle-specific meshes already contain their mounting transforms. The bridge fits them in the Base frame with no extra translation, rotation or scale. Other donor meshes keep their original transforms.

## Garage cameras

The Galena originally measured over three meters tall in Garage's automatic survey. Its Vehicle Core registration now describes a 1.44 m body. The [vehicle table](../Garage2-NCC-source/data/native-records.csv) lists both the generated dimensions and the active ones. Garage supplied its own dimensions for 52 records.

All 1,198 records registered across 32 body families. All 26 category routes resolved at each of the 19 garages. The standard Galena had an on-deck hood and front-wheel capture at every location. Sunset Auto also covered its 17 distinct views. The [capture log](../Garage2-NCC-source/data/native-views.csv) contains 176 on-deck views across 36 vehicles and eight displaced spawns excluded from that count.

Saved vehicle views take priority, followed by shop-specific sets and then shared defaults. El Cap's Garage supplied its own set on this profile. Shared views use the selected panel or mount to adjust framing. At Chop Shop the wheel view faces the open aisle to avoid a parked vehicle.

## Stock records and limits

The [original parts sweep](../Garage2-NCC-source/data/validation.csv) covered 1,083 car and 115 motorcycle records. The 86 player records and 211 records using EP1 entity paths overlap. The `status` field tracks the coverage run. The separate `exhaustive_status` field refers to additional runs on 12 records.

In the v0.1 checkout test, Garage charged the quoted €$2,935 for a Type-66 front bumper. Vehicle Core restored the bumper on respawn. Three additional spawns kept the fitted pieces visible and both stock pieces hidden through ten seconds of observation each. The session used a save lock, so this only establishes that the purchase survived respawning within that session.

The v0.4 results cover one observed appearance per player record. Visual inspections sampled specific combinations. No run covered every possible vehicle, part, appearance and garage combination. The v0.5 run above covers a saved-game reload.

## Reproduce the offline checks

Run from the repository root using Python 3.10 or newer.

```sh
python Garage2-NCC-source/tools/check.py
python Garage2-NCC-source/tools/test_nexus.py
```

Use the [public build instructions](INSTALL.md#building-from-source) for the additional test with the pinned NCC checkout. The checker compares the generated scripts with their inputs, matches the archive index to the [mesh manifest](../Garage2-NCC-source/data/fit-meshes.txt), checks the recorded results and builds the ZIP twice. These commands read the published snapshots and require no game installation. They do not launch Cyberpunk or compile REDscript.

The Windows v0.4 package contained seven scripts and one archive. Its SHA-256 was `5c345beba250d4f07138c878d1a17ce7dd24140a40503349ae6c35d7b9646cdc`. Compression libraries can produce different ZIP bytes.

To regenerate only the tables, run `python Garage2-NCC-source/tools/roster.py` and `python Garage2-NCC-source/tools/wheel_bounds.py`. The inputs are the stock vehicle snapshot, body dimensions in `cameras.py` and mesh extents for 300 wheels. The packager uses the checked-in fitted archive and refuses to replace a different ZIP.

The [development probe](../Garage2-NCC-source/test/r6/scripts/Garage2NCCQA/Probe.reds) requires an explicit NCC test save lock. Keep it outside a normal install. The packaging script excludes that entire test tree.

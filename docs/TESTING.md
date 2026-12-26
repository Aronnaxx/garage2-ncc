# What was tested

[Back to the project](../README.md) · [Player vehicle results](../Garage2-NCC-source/data/wheel-players.csv) · [Wheel comparison](../Garage2-NCC-source/data/wheel-comparison.csv) · [Camera routes](../Garage2-NCC-source/data/native-routes.csv)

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

The v0.4 results cover one observed appearance per player record. Visual inspections sampled specific combinations. No run covered every possible vehicle, part, appearance and garage combination. Driving clearance and saved-game reloads still need separate checks.

## Reproduce the offline checks

Run from the repository root using Python 3.10 or newer.

```sh
python Garage2-NCC-source/tools/check.py
python Garage2-NCC-source/tools/package.py
```

The checker compares the generated scripts with their inputs, matches the archive index to the [mesh manifest](../Garage2-NCC-source/data/fit-meshes.txt), checks the recorded results and builds the ZIP twice. These commands read the published snapshots and require no game installation. They do not launch Cyberpunk or compile REDscript.

The Windows v0.4 package contained seven scripts and one archive. Its SHA-256 was `5c345beba250d4f07138c878d1a17ce7dd24140a40503349ae6c35d7b9646cdc`. Compression libraries can produce different ZIP bytes.

To regenerate only the tables, run `python Garage2-NCC-source/tools/roster.py` and `python Garage2-NCC-source/tools/wheel_bounds.py`. The inputs are the stock vehicle snapshot, body dimensions in `cameras.py` and mesh extents for 300 wheels. The packager uses the checked-in fitted archive and refuses to replace a different ZIP.

The [development probe](../Garage2-NCC-source/test/r6/scripts/Garage2NCCQA/Probe.reds) uses NCC Lab's test environment and save locks. Keep it outside a normal install. The packaging script excludes that entire test tree.

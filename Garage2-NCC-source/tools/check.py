"""Check the published v0.4 snapshots, generated scripts and package offline."""
from collections import Counter
import csv
from hashlib import sha256
import json
import struct

import cameras
import package
from roster import DATA, OUT, SRC, classes, fnv, tdb
import wheel_bounds


def table(name):
    with (DATA / f"{name}.csv").open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def by_record(name, expected):
    rows = table(name)
    result = {r["record"]: r for r in rows}
    assert len(rows) == len(result) and result.keys() == set(expected), name
    return result


def registry():
    cars = json.loads((DATA / "vehicles.json").read_bytes())
    names = {car["record"] for car in cars}
    assert len(names) == len(cars) == len({car["key"] for car in cars}) == 1198
    assert not names.intersection(json.loads((DATA / "exclusions.json").read_bytes()))
    assert Counter(car["kind"] for car in cars) == {"Car": 1083, "Bike": 115}
    assert (OUT / "Vehicles.reds").read_bytes() == classes(cars)
    assert (OUT / "Bounds.reds").read_bytes() == wheel_bounds.generate()
    audit = by_record("validation", names)
    observed = by_record("native-records", names)
    assert sum(row["status"] == "destroyed" for row in audit.values()) == 4
    assert {cameras.profile(car) for car in cars} == set(cameras.sizes)
    for car in cars:
        record = car["record"]
        assert car["key"] == audit[record]["key"] == f"nccg_{tdb(record):010x}", record
        assert fnv(car["template"]) == int(car["hash"]), record
        assert car["player"] == (record.startswith("Vehicle.v_") and "_player" in record)
        assert audit[record]["status"] in {"pass", "pass (full retest)", "destroyed"}
        row = observed[record]
        assert row["body"] == cameras.profile(car), record
        assert row["template"] == car["template"], record
        size = cameras.box(row["body"])
        fields = ("half_width", "half_length", "half_height", "vertical_offset")
        assert size == tuple(float(row[field]) for field in fields), record
        # Garage can supply its own dimensions for a vehicle.
        if row["box_source"] == "Vehicle Core":
            active = ("active_half_width", "active_half_length", "active_half_height", "offset_z")
            assert size == tuple(float(row[field]) for field in active), record
    print(f"{len(cars)} registrations and {len(cameras.sizes)} body profiles match")
    return {car["record"]: car["kind"] for car in cars if car["player"]}


def camera_checks():
    routes = table("native-routes")
    shops = {row["shop"] for row in routes}
    assert len(shops) == len(routes) == 19
    for row in routes:
        points = row.keys() - {"shop", "name", "source"}
        assert len(points) == 26 and all(row[k] for k in points)
    views = [r for r in table("native-views") if r["off_deck"] == "False"]
    assert len(views) == 176 and len({r["record"] for r in views}) == 36
    assert {r["body"] for r in views} == set(cameras.sizes)
    assert all(abs(float(r["observed_fov"]) - float(r["native_fov"])) <= .001 for r in views)
    for angle in ("hood", "front_wheel"):
        assert {r["shop"] for r in views if r["point"] == angle and
                r["record"] == "Vehicle.v_standard2_thorton_galena_player"} == shops
    print(f"{len(shops) * 26} camera routes and {len(views)} on-deck views checked")


def wheel_checks(players):
    assert Counter(players.values()) == {"Car": 71, "Bike": 15}
    results = by_record("wheel-players", players)
    for record, row in results.items():
        assert row["kind"] == players[record]
        for metric in ("mismatches", "gaps", "extra_treads", "order_diff", "undo_diff", "failures"):
            assert int(row[metric]) == 0, (record, metric)
        if int(row["changes"]):
            assert -12 <= float(row["minimum"]) <= float(row["maximum"]) <= 12, record
    totals = {"component_previews": 11986, "patches": 43993, "previews": 3671, "samples": 14910,
              "changes": 13388, "reversed_pairs": 1908, "batches": 400, "wings": 501, "skirts": 53}
    for metric, expected in totals.items():
        assert sum(int(row[metric]) for row in results.values()) == expected, metric
    pairs = table("wheel-comparison")
    old = {row["record"]: row for row in pairs if row["version"] == "0.3"}
    new = {row["record"]: row for row in pairs if row["version"] == "0.4"}
    assert len(pairs) == 16 and len(old) == 8 and old.keys() == new.keys()
    for record, row in new.items():
        assert row["previews"] == old[record]["previews"]
        assert all(results[record][k] == v for k, v in row.items() if k != "version"), record
    print(f"{len(results)} player records, {totals['previews']} wheel previews and 8 comparisons checked")


def runtime():
    installed = {p.relative_to(SRC).as_posix() for folder in ("archive", "r6")
                 for p in (SRC / folder).rglob("*") if p.is_file()}
    assert installed == set(package.FILES)
    for path in OUT.glob("*.reds"):
        code = path.read_bytes()
        assert not any(marker in code for marker in (b"NccGarageQA", b"DevLocked", b"IsTestSavingLocked"))
    paths = (DATA / "fit-meshes.txt").read_text(encoding="utf-8").splitlines()
    archive = (SRC / package.FIT).read_bytes()
    assert archive[:4] == b"RDAR"
    offset, length = struct.unpack_from("<QI", archive, 8)
    index = archive[offset:offset + length]
    count, = struct.unpack_from("<I", index, 16)
    hashes = {struct.unpack_from("<Q", index, 28 + i * 56)[0] for i in range(count)}
    assert len(paths) == count == len(hashes) == 356
    assert hashes == {fnv(p) for p in paths}
    data = package.build()
    assert data == package.build()
    print(f"{count} fitted meshes and {len(installed)} runtime files checked")
    print("ZIP SHA-256", sha256(data).hexdigest())


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable checks.")
    roster = registry()
    camera_checks()
    wheel_checks(roster)
    runtime()

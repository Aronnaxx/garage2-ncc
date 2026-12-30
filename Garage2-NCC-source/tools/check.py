"""Check the release sources, published snapshots and ZIP offline."""
from collections import Counter
import csv
from hashlib import sha256
import json
import struct
import re

import cameras
import package
from roster import DATA, EMPTY_TWEAK, GATE, OUT, SRC, classes, fnv, tdb
import wheel_bounds
import vehicles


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
    looks = json.loads((DATA / "base-looks.json").read_bytes())
    assert looks.keys() == names
    counts = Counter(looks.values())
    valid = {(r["template"], r["look"]) for r in audit.values() if r["look"]}
    valid.update((r["template"], r["look"]) for r in table("additional-looks"))
    observed = by_record("native-records", names)
    assert sum(row["status"] == "destroyed" for row in audit.values()) == 4
    assert {cameras.profile(car) for car in cars} == set(cameras.sizes)
    for car in cars:
        record = car["record"]
        assert (car["template"], looks[record]) in valid, (record, looks[record])
        observed_name = audit[record]["look"]
        if car["player"] or counts[observed_name] == 1:
            assert looks[record] == observed_name, (record, observed_name)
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
    print(f"{len(cars)} stock reference records and {len(cameras.sizes)} body profiles match")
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


def traffic_checks(cars):
    # Compare shipped text with the independently tested player list.
    players = {row["record"] for row in table("v07-players")}
    assert len(players) == 86 and players == {v["record"] for v in cars if v["player"]}
    compiled = (OUT / "Vehicles.reds").read_text(encoding="utf8")
    registered = re.findall(r'this\.Car\(.*?, t"(Vehicle\.[^"]+)"', compiled)
    assert len(registered) == 86 and set(registered) == players
    # A player flag alone must not add an untested alias to either list.
    extra = dict(next(v for v in cars if not v["player"]), player=True)
    assert classes(cars + [extra]) == classes(cars)
    tweak = (SRC / package.TWEAK).read_bytes()
    assert tweak == EMPTY_TWEAK and b"Vehicle." not in tweak
    lines = re.findall(r'this\.UseSlots\(t"(Vehicle\.[^"]+)", r("[^"]+")\);', compiled)
    targets = {key: json.loads(value) for key, value in lines}
    assert len(lines) == 86 and set(targets) == players
    stock = {v["record"]: v["template"] for v in cars}
    templates = {fnv(path) for path in stock.values()}
    shipped = set()
    for path in (SRC / "archive/pc/mod").glob("*.archive"):
        with path.open("rb") as archive:
            assert archive.read(4) == b"RDAR"
            archive.seek(8)
            offset, length = struct.unpack("<QI", archive.read(12))
            archive.seek(offset)
            index = archive.read(length)
        count, = struct.unpack_from("<I", index, 16)
        shipped.update(struct.unpack_from("<Q", index, 28 + i * 56)[0] for i in range(count))
    assert not templates.intersection(shipped), "An archive replaces a stock vehicle template"
    for key, target in targets.items():
        assert target == "ethan\\vanillaslots\\player\\" + stock[key] and fnv(target) in shipped, key
    print("86 player registrations, 86 player redirects and no stock template replacements")


def runtime():
    installed = {p.relative_to(SRC).as_posix() for folder in ("archive", "r6")
                 for p in (SRC / folder).rglob("*") if p.is_file()}
    assert installed == set(package.FILES)
    for path in OUT.rglob("*.reds"):
        code = path.read_bytes()
        assert not any(marker in code for marker in (b"NccGarageQA", b"DevLocked", b"IsTestSavingLocked"))
        assert not code.startswith(b"\xef\xbb\xbf")
        lines = code.decode("utf-8").splitlines()
        for i, line in enumerate(lines):
            if line.startswith(("import ", "public ", "private ", "protected ", "@addField")):
                before = i - 2 if lines[i - 1].startswith("@addField") else i - 1
                assert lines[before] == GATE, (path.name, i + 1, line)
        if path.name != "Bridge.reds":
            assert not any(line.startswith("import VehicleCore.Internal") for line in lines)
    paths = (DATA / "fit-meshes.txt").read_text(encoding="utf-8").splitlines()
    archive = (SRC / package.FIT).read_bytes()
    assert archive[:4] == b"RDAR"
    offset, length = struct.unpack_from("<QI", archive, 8)
    index = archive[offset:offset + length]
    count, = struct.unpack_from("<I", index, 16)
    hashes = {struct.unpack_from("<Q", index, 28 + i * 56)[0] for i in range(count)}
    assert len(paths) == 356 and len(hashes) == count
    assert {fnv(p) for p in paths} <= hashes
    assert len(package.ASSETS) == 17
    assert len(package.FILES) == len(set(map(package.install_path, package.FILES)))
    cars = json.loads((DATA / "vehicles.json").read_bytes())
    traffic_checks(cars)
    for path in OUT.rglob("*.reds"):
        assert not re.search(r"(?m)^\s*(?:import|module) NightCityCustoms|\bNCC_System\b", path.read_text(encoding="utf8"))
    data = package.build()
    road = json.loads((DATA / "v07-road.json").read_bytes())
    assert all(x["stable"] and x["enabled"] for x in road["drives"].values())
    assert sum(x["fitted_samples"] for x in road["bumper"]) == 1504
    assert not any(x["overlap"] for x in road["bumper"])
    menu = json.loads((DATA / "v071-menu.json").read_bytes())
    counts = json.loads((DATA / "v07-choices.json").read_bytes())
    assert menu["baseline"] == road["sha256"]
    assert menu["vehicles"].keys() == counts.keys() and len(counts) == 86
    for key, row in menu["vehicles"].items():
        assert (row["section"], row["id"], row["first"]) == ("body", "ng_pro_builds", "01 · Pro Builds"), key
        assert row["n"] == counts[key]["ng_pro_builds"] + 1, key  # includes Factory
    traffic = json.loads((DATA / "v072-traffic.json").read_bytes())
    assert traffic["baseline"] == menu["sha256"]
    assert traffic["before"]["burnt"] > 0
    assert traffic["resampled_affected_records"] == len(traffic["before"]["burnt_by_record"])
    assert traffic["after"]["moving"] >= 500
    assert traffic["after"]["nonplayer_stock"] == 1112 and traffic["after"]["player_slotted_matches"] == 86
    for key in ("burnt", "destroyed", "parts_bound", "nonplayer_template_overrides"):
        assert traffic["after"][key] == 0, key
    assert traffic["registration_count"] == traffic["menu_matches"] == 86
    assert traffic["previews_and_resets"] == 258 and traffic["preview_failures"] == 0
    if sha256(data).hexdigest() == traffic["sha256"]:
        print("ZIP matches the v0.7.2 in-game traffic and menu checks. Road tests used v0.7.")
    else:
        print("Build differs from the v0.7.2 in-game test ZIP. Verify before release.")
    assert data == package.build()
    print(f"{len(paths)} fitted meshes and {len(installed)} runtime files checked")
    print("Vehicle pack SHA-256", sha256(data).hexdigest())


def public_results(players):
    rows = by_record("v05-public", players)
    for name, row in rows.items():
        assert row["kind"] == players[name] and row["appearance"], name
        assert int(row["component_previews"]) >= int(row["slots"]) > 0, name
        for metric in ("failures", "extra_treads", "mismatches", "gaps", "beyond", "order_diff", "undo_diff"):
            assert int(row[metric]) == 0, (name, metric)
        if int(row["changes"]):
            assert -12 <= float(row["minimum"]) <= float(row["maximum"]) <= 12, name
    def total(key):
        return sum(int(row[key]) for row in rows.values())
    assert (total("component_previews"), total("slots"), total("patches")) == (11986, 11341, 43993)
    assert (total("previews"), total("samples"), total("reversed_pairs")) == (3671, 14910, 1908)
    assert (total("wings"), total("skirts")) == (501, 53)
    print(f"Public v0.5, {len(rows)} records, {total('component_previews')} component previews, "
          f"{total('samples')} corner measurements")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable checks.")
    roster = registry()
    camera_checks()
    wheel_checks(roster)
    public_results(roster)
    supported = vehicles.roster()
    assert (vehicles.DOCS / "VEHICLES.md").read_text(encoding="utf8") == vehicles.markdown(supported)
    print(f"v0.7 preview results match the {len(supported)} published player variants")
    runtime()

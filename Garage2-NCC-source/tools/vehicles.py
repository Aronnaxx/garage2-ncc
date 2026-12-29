"""Publish the tested roster from per-appearance Garage choices and preview checks."""
import csv
import json
from collections import Counter

from roster import DATA, SRC

DOCS = SRC.parent / "docs"
MAKES = "ARCH Archer Brennan Chevalier Herrera Mahir Makigai Militech Mizutani Porsche Quadra Rayfield Thorton Villefort Yaiba".split()
SECTIONS = {"ng_pro_builds": "Kits", "ng_xrims": "Rims", "ng_xtyres": "Tires",
            "ng_uni_wing": "Wings", "ng_uni_skirt": "Skirts", "ng_paint_all": "Paint",
            "ng_plates": "Plates", "ng_xseats": "Seats", "ng_tint_all": "Tint"}


def roster():
    cars = json.loads((DATA / "vehicles.json").read_bytes())
    players = {x["record"]: x for x in cars if x["player"]}
    with (DATA / "v07-players.csv").open(encoding="utf8", newline="") as stream:
        rows = list(csv.DictReader(stream))
    groups = json.loads((DATA / "v07-choices.json").read_bytes())
    assert len(rows) == len(players) == 86 and {r["record"] for r in rows} == players.keys() == groups.keys()
    result = []
    for row in rows:
        record = row["record"]
        x = players[record]
        cats = groups[record]
        assert len(cats) == int(row["slots"]) > 0 and sum(cats.values()) == int(row["offers"])
        assert all(v > 0 for v in cats.values())
        assert row["kind"] == x["kind"] and row["appearance"]
        assert not any(int(row[k]) for k in ("failures", "mismatches", "gaps", "extra_treads",
                                             "order_diff", "undo_diff", "beyond"))
        assert int(row["component_previews"]) >= len(cats)
        vendor, = [m for m in MAKES if m.lower() in record.split("_")]
        result.append(dict(make=vendor, name=x["label"], record=record, kind=x["kind"],
                           look=row["appearance"], asset="PL" if x["template"].startswith("ep1\\") else "Base",
                           slots=len(cats), previews=int(row["component_previews"]),
                           choices={name: cats[k] for k, name in SECTIONS.items() if k in cats}))
    assert Counter(x["kind"] for x in result) == {"Car": 71, "Bike": 15}
    return sorted(result, key=lambda x: (x["make"].lower(), x["name"]))


def markdown(items):
    out = [
        "# Supported player vehicles",
        "",
        "[Overview](../README.md) · [Installation](INSTALL.md) · [Test details](TESTING.md) · "
        "[Exact appearance and results](../Garage2-NCC-source/data/v07-players.csv)",
        "",
        "**86 player variants passed parts preview and reset checks in v0.7.** "
        "Find your exact trim below. Each row represents one appearance. Parts vary even between versions of the same car.",
        "",
        "The numbers count available choices in selected Garage categories. Kits are Pro Builds. "
        "Rims and tires are separate swap menus. A dash means that menu was absent on this appearance. "
        "A vehicle can still have complete wheel sets, factory parts or individual panels. "
        "Bike wheel alignment was outside the car measurement test.",
        "",
        "Base and PL refer to the base game and Phantom Liberty asset folders. "
        "The tests used a game with Phantom Liberty installed. These folders do not determine which DLC unlocks a car.",
        "",
        "[Cars and trucks](#cars-and-trucks) · [Motorcycles](#motorcycles) · [Other records](#other-records)",
    ]
    for kind, heading in (("Car", "Cars and trucks"), ("Bike", "Motorcycles")):
        out.extend(["", "## " + heading, "", "| Make | Model and trim | Asset | Kits | Rims | Tires | Wings | All slots |",
                    "| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |"])
        for x in items:
            if x["kind"] != kind:
                continue
            cols = [str(x["choices"].get(k, "–")) for k in ("Kits", "Rims", "Tires", "Wings")]
            out.append("| " + " | ".join([x["make"], x["name"], x["asset"], *cols, str(x["slots"])]) + " |")
    out.extend(["", "## Other records", "",
                "Vehicle Core registered 1,198 records. The remaining 1,112 include traffic, quest vehicles and aliases. "
                "They are outside this tested player list. Registration alone does not grant ownership, unlock a purchase or guarantee a Parts menu.",
                "", "[All registrations](../Garage2-NCC-source/data/vehicles.json) · "
                "[Excluded records](../Garage2-NCC-source/data/exclusions.json)"])
    return "\n".join(out) + "\n"


if __name__ == "__main__":
    (DOCS / "VEHICLES.md").write_bytes(markdown(roster()).encode())

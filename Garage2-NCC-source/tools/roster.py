"""Generate both runtime lists from the tested player roster."""
import json
from pathlib import Path
import zlib

import cameras

SRC = Path(__file__).resolve().parents[1]
OUT = SRC / "r6/scripts/Garage2NCC"
DATA = SRC / "data"
TWEAK = "r6/tweaks/GarageVanillaVehicles/player_cars.yaml"
SLOT_PREFIX = "ethan\\vanillaslots\\player\\"


def players(vehicles):
    approved = json.loads((DATA / "v07-choices.json").read_bytes())
    selected = [v for v in vehicles if v["player"] and v["record"] in approved]
    if {v["record"] for v in selected} != approved.keys() or len(selected) != len(approved):
        raise ValueError("Player roster does not match the tested Garage vehicles")
    return selected


# Overwrite the old YAML on manual upgrades. Even a player-only YAML patch
# propagates to other records through TweakXL's inheritance map.
EMPTY_TWEAK = b"# Player templates are now set individually in Vehicles.reds.\n{}\n"


def redirects(vehicles):
    lines = [
        "// Update only these exact records. YAML changes also propagate to quest variants.",
        GATE,
        "public class GarageVanillaPlayerTemplates extends ScriptableTweak {",
        "  private func UseSlots(record: TweakDBID, path: ResRef) -> Void {",
        "    if !IsDefined(TweakDBInterface.GetVehicleRecord(record)) { return; }",
        '    if TweakDBManager.SetFlat(record + t".entityTemplatePath", ToVariant(path)) {',
        "      TweakDBManager.UpdateRecord(record);",
        "    }",
        "  }",
        "  protected cb func OnApply() -> Void {",
    ]
    for car in players(vehicles):
        path = json.dumps(SLOT_PREFIX + car["template"])
        lines.append(f'    this.UseSlots(t"{car["record"]}", r{path});')
    return lines + ["  }", "}", ""]


def fnv(path):
    value = 0xcbf29ce484222325
    for byte in path.lower().encode():
        value = ((value ^ byte) * 0x100000001b3) & 0xffffffffffffffff
    return value


def tdb(record):
    return zlib.crc32(record.encode()) | (len(record) << 32)


GATE = '@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils"))'


def classes(vehicles):
    looks = json.loads((DATA / "base-looks.json").read_bytes())
    lines = [
        "// Generated from the stock TweakDB indexes by tools/roster.py.",
        "module Garage2NCC",
        "",
    ]
    lines.extend(redirects(vehicles))
    for car in players(vehicles):
        key, record = car["key"], car["record"]
        label = json.dumps(car["label"], ensure_ascii=False)
        lines.extend([
            GATE,
            f"public class Car_{key} extends NccGarageCar {{",
            "  public func Build() -> Void {",
            f'    this.Car(n"{key}", {label}, t"{record}", n"{looks[record]}");',
            cameras.registration(cameras.profile(car)),
            "  }", "}",
        ])
    # Preserve the Windows build bytes on every platform.
    return ("\r\n".join(lines) + "\r\n").encode("utf-8")


if __name__ == "__main__":
    roster = json.loads((DATA / "vehicles.json").read_bytes())
    (OUT / "Vehicles.reds").write_bytes(classes(roster))
    (SRC / TWEAK).write_bytes(EMPTY_TWEAK)
    print(f"Registered {len(players(roster))} player records")

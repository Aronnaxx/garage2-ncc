"""Regenerate Vehicle Core registrations from the stock vehicle snapshot."""
import json
from pathlib import Path
import zlib

import cameras

SRC = Path(__file__).resolve().parents[1]
OUT = SRC / "r6/scripts/Garage2NCC"
DATA = SRC / "data"


def fnv(path):
    value = 0xcbf29ce484222325
    for byte in path.lower().encode():
        value = ((value ^ byte) * 0x100000001b3) & 0xffffffffffffffff
    return value


def tdb(record):
    return zlib.crc32(record.encode()) | (len(record) << 32)


GATE = '@if(ModuleExists("VehicleCore.Internal") && ModuleExists("Garage.Services") && ModuleExists("Garage.Aftermarket") && ModuleExists("XUtils") && ModuleExists("NightCityCustoms") && ModuleExists("NightCityCustoms.Coop"))'


def classes(vehicles):
    looks = json.loads((DATA / "base-looks.json").read_bytes())
    lines = [
        "// Generated from the stock TweakDB indexes by tools/roster.py.",
        "module Garage2NCC",
        "",
    ]
    for car in vehicles:
        key, record = car["key"], car["record"]
        label = json.dumps(car["label"], ensure_ascii=False)
        # Shared appearances let Vehicle Core distinguish aliases by record.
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
    print(f"Registered {len(roster)} stock vehicle records")

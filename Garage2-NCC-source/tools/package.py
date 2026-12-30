"""Build the installable Vortex ZIP from the standalone Garage vehicle pack."""
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

SRC = Path(__file__).resolve().parents[1]
OUTPUT = SRC.parent / "Garage-Vanilla-and-Phantom-Liberty-Vehicle-Support-v0.7.1.zip"
SCRIPTS = ("Bridge", "Fit", "Framing", "Specials", "Vehicles", "Bounds", "Wheels")
FIT = "archive/pc/mod/GarageVanillaVehicles_SlotsUniversal.archive"
TWEAK = "r6/tweaks/GarageVanillaVehicles/player_cars.yaml"
ASSETS = json.loads((SRC / "data/archives.json").read_bytes())
LIBRARY = (SRC / "data/library.txt").read_text(encoding="utf-8").splitlines()
FILES = list(ASSETS) + [TWEAK]
FILES += [f"r6/scripts/Garage2NCC/{name}.reds" for name in SCRIPTS]
FILES += [f"r6/scripts/Garage2NCC/Parts/{name}.reds" for name in LIBRARY]


def install_path(name):
    return name.replace("r6/scripts/Garage2NCC/", "r6/scripts/GarageVanillaVehicles/")


def build():
    out = BytesIO()
    with ZipFile(out, "w") as archive:
        for name in FILES:
            path = (SRC / name).resolve()
            if not path.is_relative_to(SRC) or not path.is_file() or not path.stat().st_size:
                raise ValueError(f"Invalid runtime file {name}")
            if name in ASSETS and sha256(path.read_bytes()).hexdigest() != ASSETS[name]:
                raise ValueError(f"Unexpected asset version {name}")
            entry = ZipInfo(install_path(name), (2026, 12, 29, 0, 0, 0))
            entry.create_system = 0  # DOS metadata used by the tested Windows package
            archive.writestr(entry, path.read_bytes(), compress_type=ZIP_DEFLATED, compresslevel=9)

    with ZipFile(out) as archive:
        if archive.namelist() != list(map(install_path, FILES)) or archive.testzip() is not None:
            raise ValueError("Unexpected ZIP members or CRC failure")
        for name in FILES:
            if archive.read(install_path(name)) != (SRC / name).read_bytes():
                raise ValueError(f"Round trip failed for {name}")
    return out.getvalue()


if __name__ == "__main__":
    data = build()
    if OUTPUT.exists():
        if data != OUTPUT.read_bytes():
            raise SystemExit(f"Refusing to overwrite a different build at {OUTPUT}")
    else:
        with OUTPUT.open("xb") as dest:
            dest.write(data)
    print(OUTPUT, len(data), sha256(data).hexdigest())

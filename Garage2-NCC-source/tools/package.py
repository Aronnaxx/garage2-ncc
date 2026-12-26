"""Build the installable Vortex ZIP using only the eight runtime files."""
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

SRC = Path(__file__).resolve().parents[1]
OUTPUT = SRC.parent / "Garage2-NCC-v0.5.zip"
SCRIPTS = ("Bridge", "Fit", "Framing", "Specials", "Vehicles", "Bounds", "Wheels")
FIT = "archive/pc/mod/Garage2NCCFit.archive"
FILES = [FIT] + [f"r6/scripts/Garage2NCC/{name}.reds" for name in SCRIPTS]


def build():
    out = BytesIO()
    with ZipFile(out, "w") as archive:
        for name in FILES:
            path = (SRC / name).resolve()
            if not path.is_relative_to(SRC) or not path.is_file() or not path.stat().st_size:
                raise ValueError(f"Invalid runtime file {name}")
            entry = ZipInfo(name, (2026, 12, 24, 0, 0, 0))
            entry.create_system = 0  # DOS metadata used by the tested Windows package
            archive.writestr(entry, path.read_bytes(), compress_type=ZIP_DEFLATED, compresslevel=9)

    with ZipFile(out) as archive:
        if archive.namelist() != FILES or archive.testzip() is not None:
            raise ValueError("Unexpected ZIP members or CRC failure")
        for name in FILES:
            if archive.read(name) != (SRC / name).read_bytes():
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

"""Build the Nexus package against the pinned public Night City Customs catalog."""
import argparse
from hashlib import sha256
from io import BytesIO
from pathlib import Path
import struct
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

from package import SRC, FILES, FIT
from public_ncc import TARGET, FIXED_SHA, split_catalog
from roster import DATA, fnv

OUTPUT = SRC.parent / "Garage2-NCC-Public-v0.5.zip"
SCRIPTS = [p for p in FILES if p != FIT]
UNIVERSAL = "VanillaSlots-source/universal/archive/pc/mod/VanillaSlotsUniversal.archive"


def mesh_signatures(archive):
    """Return each depot hash and the exact bytes of its compressed segments."""
    if archive[:4] != b"RDAR":
        raise ValueError("Expected a Cyberpunk archive")
    offset, length = struct.unpack_from("<QI", archive, 8)
    index = archive[offset:offset + length]
    count, segments = struct.unpack_from("<II", index, 16)
    result = {}
    for i in range(count):
        key, _, _, start, end = struct.unpack_from("<QQIII", index, 28 + i * 56)
        if key in result or not 0 <= start < end <= segments:
            raise ValueError("Invalid resource entry")
        digest = sha256()
        for j in range(start, end):
            pos, length, size = struct.unpack_from("<QII", index, 28 + count * 56 + j * 16)
            if pos + length > len(archive):
                raise ValueError("Incomplete archive")
            digest.update(struct.pack("<II", length, size))
            digest.update(archive[pos:pos + length])
        result[key] = digest.digest()
    return result


def validate_meshes(universal):
    have = mesh_signatures(universal)
    fitted = mesh_signatures((SRC / FIT).read_bytes())
    names = (DATA / "fit-meshes.txt").read_text(encoding="utf-8").splitlines()
    if len(names) != 356 or set(fitted) != {fnv(path) for path in names}:
        raise ValueError("Unexpected fitted mesh manifest")
    missing = [name for name in names if have.get(fnv(name)) != fitted[fnv(name)]]
    if missing:
        raise ValueError(f"Use the pinned VanillaSlotsUniversal build. {len(missing)} meshes differ.")


def build(public_repo):
    # The matching public archive already has all the wing and skirt meshes.
    validate_meshes((public_repo / UNIVERSAL).read_bytes())
    catalog = split_catalog((public_repo / "NightCityCustoms-source" / TARGET).read_bytes())
    files = {name: (SRC / name).read_bytes() for name in SCRIPTS}
    files[TARGET] = catalog
    buf = BytesIO()
    with ZipFile(buf, "w") as z:
        for name, content in files.items():
            entry = ZipInfo(name, (2026, 12, 25, 0, 0, 0))
            entry.create_system = 0
            z.writestr(entry, content, compress_type=ZIP_DEFLATED, compresslevel=9)
    with ZipFile(buf) as z:
        if z.namelist() != list(files) or z.testzip() or len(files) != 8:
            raise ValueError("Unexpected Nexus ZIP contents")
        if any(z.read(n) != data for n, data in files.items()):
            raise ValueError("Nexus ZIP round trip failed")
        if sha256(z.read(TARGET)).hexdigest() != FIXED_SHA:
            raise ValueError("Wrong compatibility catalog")
    return buf.getvalue()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ncc", type=Path, help="Root of the public night-city-customs checkout")
    args = parser.parse_args()
    data = build(args.ncc)
    if data != build(args.ncc):
        raise RuntimeError("Package was not reproducible")
    if OUTPUT.exists():
        if OUTPUT.read_bytes() != data:
            raise SystemExit(f"Refusing to overwrite a different build at {OUTPUT}")
    else:
        with OUTPUT.open("xb") as stream:
            stream.write(data)
    print(OUTPUT, len(data), sha256(data).hexdigest())


if __name__ == "__main__":
    main()

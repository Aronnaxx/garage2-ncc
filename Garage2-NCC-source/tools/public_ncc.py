"""Build the one-file compatibility patch for the public NCC 2.99.17 catalog."""
from hashlib import sha256
from pathlib import Path
import argparse
import re
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

TARGET = "r6/scripts/NightCityCustoms/NCC_VariantData.reds"
SOURCE_SHA = "5835b448adc9d628b1939c83126a51e3d7088482507609af7b736404a6353c71"
FIXED_SHA = "33343f11769ad98e29b3af66947b0a679cb5997d0eed768f13ae8c94119598b4"
OUTPUT = Path(__file__).resolve().parents[2] / "Garage2-NCC-PublicCatalog-v0.5.zip"


def split_catalog(source):
    source = source.replace(b"\r\n", b"\n")
    if sha256(source).hexdigest() == FIXED_SHA:
        raise SystemExit("This NCC catalog is already split. Skip the compatibility patch.")
    if sha256(source).hexdigest() != SOURCE_SHA:
        raise ValueError("Unrecognized NCC catalog. Use the pinned 2.99.17 snapshot.")

    def split(match):
        original, name = match[0], match[1]
        if original.count("ArrayPush(") < 300:
            return original
        arms = re.findall(r'^      case "([^"]+)":\n(.*?)^        break;', original, re.M | re.S)
        if len(arms) != original.count("      case "):
            raise ValueError(f"Unexpected switch layout in {name}")
        dispatch = [f"  private static func {name}(varId: String) -> array<String> {{",
                    "    let out: array<String>;", "    switch varId {"]
        helpers = []
        for i, (key, rows) in enumerate(arms):
            function = f"{name}_Row{i}"
            dispatch.append(f'      case "{key}": return NCC_VariantData.{function}();')
            helpers.append(f"  private static func {function}() -> array<String> {{\n"
                           "    let out: array<String>;\n" + rows + "    return out;\n  }")
        return "\n".join(dispatch + ["    }", "    return out;", "  }", *helpers])

    original = source.decode("utf-8")
    result = re.sub(r"  private static func (Parts_\d+)\(varId: String\).*?\n  }",
                    split, original, flags=re.S).encode("utf-8")
    if re.findall(b"ArrayPush.*", source) != re.findall(b"ArrayPush.*", result):
        raise ValueError("Catalog rows changed")
    if sha256(result).hexdigest() != FIXED_SHA:
        raise ValueError("Output differs from the tested catalog")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="NCC_VariantData.reds from the public NCC snapshot")
    args = parser.parse_args()
    data = split_catalog(args.source.read_bytes())
    entry = ZipInfo(TARGET, (2026, 12, 25, 0, 0, 0))
    entry.create_system = 0
    if not OUTPUT.exists():
        with ZipFile(OUTPUT, "x") as z:
            z.writestr(entry, data, compress_type=ZIP_DEFLATED, compresslevel=9)
    with ZipFile(OUTPUT) as z:
        if z.namelist() != [TARGET] or z.read(TARGET) != data:
            raise ValueError(f"Different existing package at {OUTPUT}")
    print(OUTPUT, sha256(OUTPUT.read_bytes()).hexdigest())


if __name__ == "__main__":
    main()

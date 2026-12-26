"""Offline regression tests for release packaging, independent of game files."""
import argparse
from hashlib import sha256
from io import BytesIO
from pathlib import Path
import struct
import unittest
from zipfile import ZipFile

import nexus
from public_ncc import split_catalog, TARGET, FIXED_SHA


class NexusTests(unittest.TestCase):
    def test_reject_wrong_catalog(self):
        with self.assertRaises(ValueError):
            split_catalog(b"module NightCityCustoms\n")

    def test_reject_wrong_mesh_archive(self):
        with self.assertRaises(ValueError):
            nexus.validate_meshes(b"not an archive")
        damaged = bytearray((nexus.SRC / nexus.FIT).read_bytes())
        index, = struct.unpack_from("<Q", damaged, 8)
        count, = struct.unpack_from("<I", damaged, index + 16)
        segment, = struct.unpack_from("<Q", damaged, index + 28 + count * 56)
        damaged[segment] ^= 1
        with self.assertRaises(ValueError):
            nexus.validate_meshes(damaged)

    def test_known_mesh_set(self):
        nexus.validate_meshes((nexus.SRC / nexus.FIT).read_bytes())

    def test_exact_file_list(self):
        expected = {f"r6/scripts/Garage2NCC/{name}.reds" for name in
                    ("Bounds", "Bridge", "Fit", "Framing", "Specials", "Vehicles", "Wheels")}
        self.assertEqual(set(nexus.SCRIPTS), expected)
        self.assertEqual(TARGET, "r6/scripts/NightCityCustoms/NCC_VariantData.reds")

    def test_pinned_dependency(self):
        if self.repo is None:
            self.skipTest("Pass an NCC checkout to verify the public package")
        raw = (self.repo / "NightCityCustoms-source" / TARGET).read_bytes()
        fixed = split_catalog(raw)
        self.assertEqual(sha256(fixed).hexdigest(), FIXED_SHA)
        self.assertEqual(fixed.count(b"ArrayPush("), 40609)
        self.assertIn(b"func Parts_25_Row0()", fixed)
        with self.assertRaises(SystemExit):
            split_catalog(fixed)
        data = nexus.build(self.repo)
        self.assertEqual(data, nexus.build(self.repo))
        with ZipFile(BytesIO(data)) as z:
            self.assertEqual(z.namelist(), [*nexus.SCRIPTS, TARGET])
            self.assertEqual(z.read(TARGET), fixed)
            self.assertIsNone(z.testzip())
            for rel in nexus.SCRIPTS:
                self.assertEqual(z.read(rel), (nexus.SRC / rel).read_bytes())

    repo = None


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("ncc", nargs="?", type=Path, help="Pinned public NCC checkout")
    NexusTests.repo = p.parse_args().ncc
    unittest.main(argv=["test_nexus.py"], verbosity=2)

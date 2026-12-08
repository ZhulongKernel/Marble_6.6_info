"""Exercise r30 ROM adaptation with repacked trees and local vendor changes."""

import json
from pathlib import Path
import struct
import sys
import tempfile
import unittest
from zipfile import ZipFile


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE / "stage"))
import compat
import standby


def dtbo_image(entry_offset, selector=0, payload=b"abc"):
    fdt = struct.pack(">II", 0xD00DFEED, 40 + len(payload)) + bytes(32) + payload
    size = entry_offset + len(fdt)
    header = struct.pack(">8I", 0xD7B7AB1E, size, 32, 32, 1, 32, 4096, 0)
    entry = struct.pack(">8I", len(fdt), entry_offset, selector, 0, 0, 0, 0, 0)
    return header + entry + bytes(entry_offset - 64) + fdt


class CompatibilityTests(unittest.TestCase):
    def test_repacked_dtbo_accepts_offsets_and_partition_padding(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "dtbo"
            path.write_bytes(dtbo_image(64))
            expected = compat.dtbo_fingerprint(path)
            path.write_bytes(dtbo_image(256) + bytes(8 * 1024))
            self.assertEqual(compat.dtbo_fingerprint(path), expected)
            path.write_bytes(dtbo_image(256, selector=1))
            self.assertNotEqual(compat.dtbo_fingerprint(path), expected)
            path.write_bytes(dtbo_image(256, payload=b"abd"))
            self.assertNotEqual(compat.dtbo_fingerprint(path), expected)
            path.write_bytes(dtbo_image(256)[:-1])
            with self.assertRaises(ValueError):
                compat.dtbo_fingerprint(path)

    def test_rom_specific_vendor_rules_survive_and_conflicts_fail(self):
        path = "etc/ueventd.rc"
        existing = b"# ROM settings\n/dev/local-test 0660 system system\n"
        added = ["/dev/lirc0 0660 system system", "/dev/fastrpc-cdsp 0664 system system"]
        merged = compat.merge_rules(existing, added, path)
        self.assertTrue(merged.startswith(existing))
        self.assertEqual(compat.merge_rules(merged, added, path), merged)
        with self.assertRaisesRegex(ValueError, "Conflicting vendor rule"):
            compat.merge_rules(existing + b"/dev/lirc0 0600 root root\n", added, path)
        with self.assertRaisesRegex(ValueError, "Missing existing SELinux type"):
            compat.merge_rules(existing, ["/dev/lirc0 u:object_r:ir_spi_device:s0"],
                               "etc/selinux/vendor_file_contexts")

    def test_ufs_recognizes_port_specific_levels_without_resetting_other_values(self):
        base = (HERE.parent / "StandbyFeature.original.xml").read_bytes()
        variant = base.replace(b"<DefaultLevel>3", b"<DefaultLevel>0").replace(
            b"<PowersaveLevel>5", b"<PowersaveLevel>6").replace(b"<Configs>", b"<Configs><!-- Port -->")
        desired = variant.replace(b"<DefaultLevel>0", b"<DefaultLevel>2").replace(
            b"<PowersaveLevel>6", b"<PowersaveLevel>2")
        self.assertEqual(standby.prepare(variant), desired)
        self.assertEqual(standby.prepare(desired), desired)
        with self.assertRaises(ValueError):
            standby.prepare(variant.replace(b"1d84000.ufshc", b"abc.ufshc"))

    def test_package_rules_have_unique_exact_paths(self):
        with ZipFile(PACKAGE) as package:
            rules = json.loads(package.read("vendor-rules.json"))
        self.assertEqual(set(rules), set(compat.TEXT_RULES))
        for lines in rules.values():
            names = [line.split()[0] for line in lines]
            self.assertEqual(len(names), len(set(names)))
            self.assertTrue(all(name.startswith("/") for name in names))


if __name__ == "__main__":
    PACKAGE = Path(sys.argv.pop())
    unittest.main(verbosity=2)

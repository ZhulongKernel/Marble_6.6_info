"""Read-only acceptance checks for the card ZIP's rebuilt images."""

import hashlib
import builtins
import io
import json
from pathlib import Path
import struct
import subprocess
import sys
import tempfile
import tomllib
import zipfile

base, package, evidence = map(Path, sys.argv[1:4])
sys.path[:0] = [str(base / "tools"), str(base / "final-kernel-pipeline")]
import avbtool
from image_layout import align, boot_parts, parse_cpio, raw_cpio, vendor_parts

def sha(data):
    return hashlib.sha256(data).hexdigest()

def proof(path):
    reader = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, header, descriptors, _ = avbtool.Avb()._parse_image(reader)
        reader.seek(footer.vbmeta_offset if footer else 0)
        vbmeta = reader.read(header.SIZE + header.authentication_data_block_size + header.auxiliary_data_block_size)
        key_offset = header.SIZE + header.authentication_data_block_size + header.public_key_offset
        assert avbtool.verify_vbmeta_signature(header, vbmeta), path
        return footer, header, descriptors, vbmeta[key_offset:key_offset + header.public_key_size]
    finally:
        reader._image.close()

symbol_roots = {
    "rootless": Path("<WSL_HOME>/marble-rootless.fTuEqW/out"),
    "nova": Path("<WSL_HOME>/marble-nova.lsrday/out"),
}
fastboot = "lib/skyward-fastboot/modules/"
with zipfile.ZipFile(package) as zip:
    assert zip.testzip() is None
    profile = json.loads(zip.read("profile.json"))
    prefix = zip.read("recovery/skyward-v4")
    recovery = prefix.ljust(104857600 - 64, b"\0") + zip.read("recovery/skyward-avb-footer")
    assert sha(recovery) == profile["recovery_sha256"]
    reference = base / "skyward-marble-20261117/build/marble-ota-r20"
    assert recovery == (reference / "recovery-skyward-marble-6.6-ota-r20-AOSP-CHAIN-OFFLINE.img").read_bytes()
    _, kernel, ramdisk = boot_parts(recovery)
    assert not kernel
    entries = parse_cpio(raw_cpio(ramdisk))
    configuration = tomllib.loads(entries["skyward/device.toml"][1].decode())["modules"]
    assert configuration["kernel_series"] == "6.6" and configuration["load"].count("sg") == 1
    assert entries[fastboot + "modules.load"][1].decode().splitlines().count("sg") == 1
    assert "sg.ko:" in [line.strip() for line in entries[fastboot + "modules.dep"][1].decode().splitlines()]
    module = entries[fastboot + "sg.ko"][1]
    assert b"overall progress " in entries["system/bin/recovery"][1]
    assert b"/tmp/skyward-update-engine.log" in entries["system/bin/recovery"][1]

    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-skyward-pair-") as folder:
        image = Path(folder) / "recovery.img"
        image.write_bytes(recovery)
        _, header, _, recovery_key = proof(image)
        assert header.flags == 0 and header.rollback_index == 1
        sg = Path(folder) / "sg.ko"
        sg.write_bytes(module)
        imports = subprocess.check_output(["modprobe", "--show-modversions", sg], text=True)
        dependencies = {symbol: int(crc, 16) for crc, symbol in map(str.split, imports.splitlines())}
        assert dependencies and "scsi_register_interface" in dependencies

    counts = {}
    for variant, build in symbol_roots.items():
        exports = {symbol: int(crc, 16) for crc, symbol, *_ in map(str.split, (build / "Module.symvers").read_text().splitlines())}
        assert "CONFIG_CHR_DEV_SG=m" in (build / ".config").read_text().splitlines()
        assert all(exports.get(symbol) == crc for symbol, crc in dependencies.items()), variant
        counts[variant] = len(dependencies)
    print(f"Skyward r20 image SHA-256 {sha(recovery)}")
    print(f"Embedded Recovery key SHA-1 {hashlib.sha1(recovery_key).hexdigest()}")
    print(f"Skyward sg.ko imports matched: {counts}")
    (evidence / "skyward-pair.json").write_text(json.dumps({
        "skyward_sha256": sha(recovery), "public_key_sha1": hashlib.sha1(recovery_key).hexdigest(),
        "sg_module_sha256": sha(module), "symbol_crcs": counts,
        "normal_and_fastbootd_sg_load_config": True
    }, indent=2) + "\n")
    if len(sys.argv) == 4:
        raise SystemExit(0)

    work = Path(sys.argv[4])
    variants = sys.argv[5:] or list(symbol_roots)
    assert variants and set(variants) <= set(symbol_roots)
    oldboot = (base / "stock/boot.img").read_bytes()
    original_kernel, original_ramdisk = struct.unpack_from("<2I", oldboot, 8)
    ramdisk_start = 4096 + align(original_kernel)
    oldboot_ramdisk = oldboot[ramdisk_start:ramdisk_start + original_ramdisk]
    old_vb = (base / "stock/vendor_boot.img").read_bytes()
    ohdr, oram, _, otable, obc = vendor_parts(old_vb)
    stock_entries = parse_cpio(raw_cpio(oram))
    _, stock_header, stock_desc, _ = proof(base / "stock/vbmeta.img")
    unchanged_names = {"vbmeta_system", "mi_ext", "odm", "system", "system_ext", "product"}
    expected_change = {"recovery", "boot", "dtbo", "vendor_boot", "vendor", "vendor_dlkm"}
    fixed = {}
    full = {}
    for variant in variants:
        output = work / f"checked-{variant}"
        hdr, target_kernel, target_ramdisk = boot_parts((output / "boot.img").read_bytes())
        assert target_kernel == zip.read(f"kernels/{variant}") and target_ramdisk == oldboot_ramdisk
        assert hdr[:8] == oldboot[:8] and hdr[12:1580] == oldboot[12:1580]
        vhdr, vram, vdtb, vtable, vbc = vendor_parts((output / "vendor_boot.img").read_bytes())
        assert vbc == obc and vtable[4:] == otable[4:]
        assert vhdr[:24] == ohdr[:24] and vhdr[28:2100] == ohdr[28:2100] and vhdr[2104:] == ohdr[2104:]
        after = parse_cpio(raw_cpio(vram))
        old_nonmods = {path: entry for path, entry in stock_entries.items() if not path.startswith("lib/modules/")}
        assert old_nonmods == {path: entry for path, entry in after.items() if not path.startswith("lib/modules/")}
        with zipfile.ZipFile(io.BytesIO(zip.read("components.zip"))) as components:
            recipe = json.loads(components.read("recipe.json"))
            assert vdtb == components.read(recipe["vendor_boot"]["dtb"])
        assert (output / "recovery.img").read_bytes() == recovery

        _, hdr, descs, key = proof(output / "vbmeta.img")
        assert hdr.flags == stock_header.flags == 0
        assert hdr.rollback_index == stock_header.rollback_index
        assert hdr.rollback_index_location == stock_header.rollback_index_location
        assert len(descs) == len(stock_desc)
        changes = set()
        keys = {}
        for old, new in builtins.zip(stock_desc, descs):
            assert type(old) == type(new)
            name = getattr(new, "partition_name", None)
            if old.encode() != new.encode():
                changes.add(name)
            if isinstance(new, avbtool.AvbChainPartitionDescriptor):
                _, child, _, child_key = proof(output / (name + ".img"))
                assert new.public_key == child_key
                keys[name] = {"index_location": new.rollback_index_location, "key_sha1": hashlib.sha1(new.public_key).hexdigest(),
                              "leaf_rollback_index": child.rollback_index}
        assert changes == expected_change, changes
        assert keys["recovery"]["index_location"] == 1 and keys["recovery"]["key_sha1"] == hashlib.sha1(recovery_key).hexdigest()
        assert keys["vbmeta_system"]["index_location"] == 2
        log = (work / f"state-{variant}/avb-results").read_text()
        verified = {line.split(":", 1)[0] for line in log.splitlines()
                    if ": Successfully verified " in line and not line.startswith("vbmeta:")}
        expected_verified = (expected_change | unchanged_names) - {"vbmeta_system"}
        assert expected_verified <= verified, (variant, sorted(verified), sorted(expected_verified))
        full[variant] = {"root_key_sha1": hashlib.sha1(key).hexdigest(), "chain": keys,
                         "AVB_flags": hdr.flags, "verified_partitions": sorted(verified),
                         "changed_descriptors": sorted(changes),
                         "boot_ramdisk_unchanged": True, "vendor_boot_non_module_entries_preserved": len(old_nonmods),
                         "vendor_boot_bootconfig_unchanged": True}
    (evidence / ("validated-" + "-".join(variants) + "-layout.json")).write_text(json.dumps(full, indent=2) + "\n")
    print(f"Validated rebuilt boot set, Skyward r20, and AVB descriptors: {', '.join(variants)}")


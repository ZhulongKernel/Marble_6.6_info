"""Confirm this image differs from the installed r14 only at the Fastbootd fix."""
import hashlib
import json
import stat
import sys
from pathlib import Path

parser, baseline, candidate, staged, linker_root = map(Path, sys.argv[1:])
sys.path.insert(0, str(parser))
from image_layout import boot_parts, parse_cpio, raw_cpio

old_header, old_kernel, old_ramdisk = boot_parts(baseline.read_bytes())
new_header, new_kernel, new_ramdisk = boot_parts(candidate.read_bytes())
assert (old_header[:12], old_header[16:], old_kernel) == (new_header[:12], new_header[16:], new_kernel)
old, new = parse_cpio(raw_cpio(old_ramdisk)), parse_cpio(raw_cpio(new_ramdisk))
allowed = {"system/bin/recovery", "system/etc/init/hw/init.rc", "system/etc/recovery.fstab"}
assert not (old.keys() - new.keys())
prefix = "lib/skyward-fastboot/modules"
modules = sorted(staged.iterdir())
allowed_added = {f"{prefix}/{path.name}" for path in modules}
allowed_added.update(name for name in ["lib", "lib/skyward-fastboot", prefix] if name not in old)
assert new.keys() - old.keys() == allowed_added
# The encoder assigns inode numbers in archive order.
differing = {
    name for name in old
    if (old[name][0][1:], old[name][1]) != (new[name][0][1:], new[name][1])
}
assert differing == allowed, sorted(differing)
for path in modules:
    fields, data = new[f"{prefix}/{path.name}"]
    assert stat.S_ISREG(fields[1]) and fields[1] & 0o7777 == 0o644
    assert fields[2:4] == [0, 0] and data == path.read_bytes()

fstab = "system/etc/recovery.fstab"
assert new[fstab][1] == old[fstab][1] + b'\n/dev/block/bootdevice/by-name/modem /vendor/firmware_mnt vfat ro,shortname=lower,uid=1000,gid=1000,dmask=227,fmask=337,context=u:object_r:firmware_file:s0 wait,slotselect\n'
init_entry = "system/etc/init/hw/init.rc"
old_init, init = old[init_entry][1].decode(), new[init_entry][1].decode()
fastbootd_label = "    seclabel u:r:fastbootd:s0\n"
assert old_init.replace(fastbootd_label, fastbootd_label + "    stdio_to_kmsg\n", 1) == init
for line in (
    "service fastbootd /system/bin/fastbootd",
    "on property:sys.usb.config=fastboot",
    "on property:sys.usb.config=fastboot && property:sys.usb.ffs.ready=1 && property:sys.usb.configfs=1",
    "    symlink /config/usb_gadget/g1/functions/ffs.fastboot /config/usb_gadget/g1/configs/b.1/f1",
    "    write /config/usb_gadget/g1/UDC ${sys.usb.controller}",
):
    assert line in init.splitlines(), line
binary = new["system/bin/recovery"][1]
assert b"Marble Fastbootd display and USB controller are ready" in binary
assert b"/dev/dri/card0" in binary and b"ffs.fastboot" in binary

# Materialize only the Fastbootd linker inputs for a separate ARM64
# loader test, outside the unpacked stock or candidate trees.
for name, (fields, data) in new.items():
    if not (name.startswith("system/lib64/") or name in
            {"system/bin/fastbootd", "system/bin/linker64", "system/etc/ld.config.txt"}):
        continue
    path = linker_root / name
    if stat.S_ISDIR(fields[1]):
        path.mkdir(parents=True, exist_ok=True)
    elif stat.S_ISREG(fields[1]) or stat.S_ISLNK(fields[1]):
        path.parent.mkdir(parents=True, exist_ok=True)
        if stat.S_ISLNK(fields[1]):
            if not path.is_symlink():
                path.symlink_to(data.decode())
            assert path.readlink() == Path(data.decode())
        else:
            path.write_bytes(data)
            path.chmod(fields[1] & 0o7777)

print(json.dumps({
    "base_recovery_sha256": hashlib.file_digest(baseline.open("rb"), "sha256").hexdigest(),
    "candidate_recovery_sha256": hashlib.file_digest(candidate.open("rb"), "sha256").hexdigest(),
    "partition_image_bytes": candidate.stat().st_size,
    "compressed_ramdisk_bytes": len(new_ramdisk),
    "existing_ramdisk_entries_changed": sorted(differing),
    "staged_kernel_modules_verified": sum(path.suffix == ".ko" for path in modules),
    "fastbootd_and_stock_linker_unchanged": True,
    "device_tested": False,
}, indent=2))



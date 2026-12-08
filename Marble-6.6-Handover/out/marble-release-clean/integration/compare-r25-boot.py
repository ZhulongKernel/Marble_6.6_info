"""Compare boot, ramdisk, and storage driver inputs without staging partitions."""

import hashlib
import io
import json
from pathlib import Path
import struct
import subprocess
import sys
from zipfile import ZipFile
import gzip

here = Path(__file__).resolve().parent
base = here.parents[1] / "marble-66-analysis-20261115"
sys.path.insert(0, str(base / "final-kernel-pipeline"))
from image_layout import align, parse_cpio, raw_cpio, vendor_parts

STORAGE = (
    "qcom_ice.ko", "tmecom-intf.ko", "ufs-qcom.ko", "ufshcd-crypto-qti.ko",
    "qcom-scm.ko", "qseecom_dlkm.ko", "smcinvoke_dlkm.ko",
)
FLEX = "Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-SELinux-FIX-r25.zip"
REFERENCE = "Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def cpio(data):
    if data.startswith(b"\x1f\x8b"):
        data = gzip.decompress(data)
    elif data.startswith((b"\x02\x21\x4c\x18", b"\x04\x22\x4d\x18")):
        data = raw_cpio(data)
    return parse_cpio(data)


def boot_input(folder):
    with (folder / "boot.img").open("rb") as source:
        head = source.read(4096)
        assert head[:8] == b"ANDROID!" and struct.unpack_from("<I", head, 40)[0] == 4
        kernel_size, ramdisk_size = struct.unpack_from("<II", head, 8)
        source.seek(4096 + align(kernel_size))
        ramdisk = source.read(ramdisk_size)
        entries = cpio(ramdisk)
    vendor_head, vendor_ram, dtb, table, bootconfig = vendor_parts((folder / "vendor_boot.img").read_bytes())
    vendor = cpio(vendor_ram)
    config = [line for line in bootconfig.decode().splitlines()
              if any(term in line for term in ("fstab", "bootdevice", "hardware", "force_normal", "crypto"))]
    return {
        "boot_cmdline": head[44:1580].split(b"\0")[0].decode(),
        "boot_ramdisk": sha(ramdisk),
        "boot_entries": {n: sha(d) for n, (_, d) in entries.items()},
        "vendor_cmdline": vendor_head[28:2076].split(b"\0")[0].decode(),
        "vendor_config": config,
        "vendor_non_modules": {n: sha(d) for n, (_, d) in vendor.items() if not n.startswith("lib/modules/")},
        "vendor_dtb": sha(dtb),
        "vendor_fstab_data": {
            n: [" ".join(row.split()) for row in data.decode().splitlines()
                if row.split()[1:2] in (["/data"], ["/metadata"])]
            for n, (_, data) in vendor.items() if n.endswith("/fstab.qcom")
        },
    }


def module_sections(blob):
    assert blob[:6] == b"\x7fELF\x02\x01"
    offset = struct.unpack_from("<Q", blob, 40)[0]
    stride, count, name_index = struct.unpack_from("<HHH", blob, 58)
    rows = [struct.unpack_from("<IIQQQQIIQQ", blob, offset + stride * index) for index in range(count)]
    name = rows[name_index]
    names = blob[name[4]:name[4] + name[5]]
    sections = {}
    for row in rows:
        key = names[row[0]:].split(b"\0", 1)[0].decode()
        if key.startswith((".text", ".init.text", ".rodata")):
            sections[key] = sha(blob[row[4]:row[4] + row[5]])
    return sections


def payloads(package):
    with ZipFile(package) as outer, ZipFile(io.BytesIO(outer.read("components.zip"))) as parts:
        recipe = json.loads(parts.read("recipe.json"))
        rows = recipe["filesystem"]["vendor_dlkm"]
        if "paths" in rows:
            rows = rows["paths"]
        targets = {name: parts.read(rows[f"lib/modules/{name}"]["payload"]) for name in STORAGE}
        return targets


def diff(before, after):
    return sorted(n for n in before.keys() | after.keys() if before.get(n) != after.get(n))


def main():
    os2 = Path(sys.argv[1])
    where = Path(sys.argv[2])
    inputs = {
        "os3": base / "stock",
        "os2": os2,
        "hypert_clean": here / "hypert-clean",
        "hypert_mixed": here / "hypert-readonly",
    }
    reports = {name: boot_input(folder) for name, folder in inputs.items()}
    r20 = payloads(base / "marble-dynamic-cardzip" / REFERENCE)
    r25 = payloads(here / FLEX)
    output = {
        "inputs": reports,
        "differences_from_os3": {
            name: {
                "boot_entries": diff(reports["os3"]["boot_entries"], data["boot_entries"]),
                "vendor_non_modules": diff(reports["os3"]["vendor_non_modules"], data["vendor_non_modules"]),
                "boot_cmdline_matches": data["boot_cmdline"] == reports["os3"]["boot_cmdline"],
                "vendor_cmdline_matches": data["vendor_cmdline"] == reports["os3"]["vendor_cmdline"],
                "vendor_fstab_matches": data["vendor_fstab_data"] == reports["os3"]["vendor_fstab_data"],
            } for name, data in reports.items()
        },
        "storage_module_changes_r20_to_r25": {
            name: diff(module_sections(r20[name]), module_sections(r25[name])) for name in STORAGE
        },
    }
    where.write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({k: v for k, v in output.items() if k != "inputs"}, indent=2))


if __name__ == "__main__":
    main()

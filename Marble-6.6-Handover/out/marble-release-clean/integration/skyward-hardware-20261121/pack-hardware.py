"""Repack the latest Marble Skyward with audited program and board configuration."""
import argparse
import importlib.util
import json
import os
from pathlib import Path
import struct
import subprocess
import tempfile
import tomllib

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("work", type=Path)
parser.add_argument("out", type=Path)
parser.add_argument("--wifi-ini", action="store_true")
parser.add_argument("--data-rw", action="store_true")
parser.add_argument("--credit", action="store_true")
parser.add_argument("--zstd", action="store_true", help="use the Marble 6.6 kernel's Zstandard initramfs decoder")
args = parser.parse_args()
if args.data_rw and not args.wifi_ini:
    parser.error("--data-rw requires the validated Wi-Fi configuration (--wifi-ini)")
if args.credit and not args.data_rw:
    parser.error("--credit requires --data-rw for this release")
work, out = (arg.resolve() for arg in (args.work, args.out))
with_wlan_ini = args.wifi_ini
integration = out.parent
release = integration.parent
baseline_dir = integration / "legacy-vold-stretching"
manifest = json.loads((baseline_dir / "verified.json").read_text())
baseline = baseline_dir / manifest["image"]
spec = importlib.util.spec_from_file_location("packer", release / "recovery-r22/r22.py")
packer = importlib.util.module_from_spec(spec)
spec.loader.exec_module(packer)

assert packer.dig(baseline) == manifest["sha256"]
_, footer, descriptors, embedded = packer.avinfo(baseline)
descriptor, = descriptors
fixture = work.parent / "integration/upstream-avb-test-fixture.pem"
public = release / "recovery/aosp-fixture-public.pem"
assert packer.av.RSAPublicKey(str(fixture)).encode() == packer.av.RSAPublicKey(str(public)).encode() == embedded
assert packer.sha(embedded) == manifest["avb_public_sha256"]

def verified(path):
    with tempfile.TemporaryDirectory(dir=work / "tmp", prefix="verify-") as tmp:
        alias = Path(tmp) / "recovery.img"
        alias.symlink_to(path)
        return packer.avcmd("verify_image", "--image", alias, "--key", public)

assert b"Successfully verified sha256 hash" in verified(baseline)
header, entries = packer.parts(baseline)
programname = "system/bin/recovery"
configname = "skyward/device.toml"
new_binary = (work / "recovery").read_bytes()
assert new_binary != entries[programname][1]
assert packer.elflayout(new_binary) == packer.elflayout(entries[programname][1])
audit_binary = new_binary.replace(b"ZeroArch", b"PortName") if args.credit else new_binary
workstation_hits = packer.scan(audit_binary)
assert not workstation_hits, workstation_hits
for marker in (b"Marble haptics driver unavailable", b"qcom,mdss-brightness-max-level", b"unknown APEX payload filesystem"):
    assert marker in new_binary, marker
if with_wlan_ini:
    assert b"/dev/skyward-wlan" in new_binary
    assert b"/metadata/ota/skyward/run/supplicant" not in new_binary
if args.credit:
    assert b"ZeroArch" in new_binary
    assert "© 2026 Kirk Lin".encode() in new_binary

config = entries[configname][1].decode()
before = tomllib.loads(config)
assert before["device"]["codename"] == "marble"
assert config.count('modules = ["rfkill", "cnss2"') == 1
eol = "\r\n" if "\r\n" in config else "\n"
assert config.count(f"[haptics]{eol}") == 1
config = config.replace('modules = ["rfkill", "cnss2"', 'modules = ["rfkill", "qrtr-mhi", "cnss2"')
config = config.replace(f"[haptics]{eol}", f"[haptics]{eol}constant_pulse = true{eol}")
if with_wlan_ini:
    wlan_ini = {
        "name": "wlan/qca_cld/qca6490/WCNSS_qcom_cfg.ini",
        "path": "/vendor/etc/wifi/qca6490/WCNSS_qcom_cfg.ini",
    }
    next_table = f"{eol}# The update server the stock updater"
    assert config.count(next_table) == 1
    # The /vendor/firmware modem bind mount hides the vendor's WLAN INI.
    stanza = eol.join(("[[wlan.firmware]]", *(f'{key} = "{value}"' for key, value in wlan_ini.items()), ""))
    config = config.replace(next_table, f"{eol}{stanza}{next_table}", 1)
after = tomllib.loads(config)
assert after["wlan"]["modules"].pop(1) == "qrtr-mhi"
assert after["haptics"].pop("constant_pulse") is True
if with_wlan_ini:
    assert after["wlan"].pop("firmware") == [wlan_ini]
assert after == before
modified = {programname: new_binary, configname: config.encode()}
removed = {"skyward-data-readonly"} if args.data_rw else set()
assert removed <= entries.keys()
patched = {name: (fields, modified.get(name, data)) for name, (fields, data) in entries.items() if name not in removed}
cpio = packer.make_cpio(patched)
compressor = ["zstd", "-15", "-T2", "-q", "-c"] if args.zstd else ["lz4", "-l", "-9", "-c"]
ramdisk = subprocess.check_output(compressor, input=cpio)
header = bytearray(header)
struct.pack_into("<I", header, 12, len(ramdisk))
variant = "DATA-RW-<HOST>" if args.credit else "DATA-RW" if args.data_rw else "WIFI-HAPTICS" if with_wlan_ini else "HARDWARE-OFFLINE"
if args.zstd:
    variant += "-ZSTD"
output = out / f"recovery-skyward-marble-6.6-{variant}.img"
with tempfile.TemporaryDirectory(dir=work / "tmp", prefix="pack-") as tmp:
    image = Path(tmp) / "recovery.img"
    image.write_bytes(bytes(header) + packer.pad(ramdisk))
    packer.avcmd("add_hash_footer", "--image", image, "--partition_size", packer.SIZE,
                  "--partition_name", descriptor.partition_name, "--algorithm", "SHA256_RSA4096",
                  "--key", fixture, "--rollback_index", footer.rollback_index,
                  "--rollback_index_location", footer.rollback_index_location, "--flags", footer.flags,
                  "--hash_algorithm", descriptor.hash_algorithm, "--salt", descriptor.salt.hex(),
                  "--internal_release_string", footer.release_string)
    assert b"Successfully verified sha256 hash" in verified(image)
    _, signed, descriptions, signer = packer.avinfo(image)
    leaf, = descriptions
    for field in ("algorithm_type", "flags", "rollback_index", "rollback_index_location", "release_string"):
        assert getattr(footer, field) == getattr(signed, field)
    for field in ("partition_name", "hash_algorithm", "flags", "salt"):
        assert getattr(descriptor, field) == getattr(leaf, field)
    assert embedded == signer and image.stat().st_size == packer.SIZE
    if args.zstd:
        revealed, kernel, payload = packer.boot_parts(image.read_bytes())
        assert not kernel and payload.startswith(bytes.fromhex("28b52ffd"))
        decoded = subprocess.check_output(["zstd", "-d", "-q", "-c"], input=payload)
        assert decoded == cpio
        final = packer.parse_cpio(decoded)
    else:
        revealed, final = packer.parts(image)
    assert revealed == header and list(final) == list(patched)
    assert all(final[name] == entries[name] for name in entries.keys() - modified.keys() - removed)
    assert all(final[name][1] == value for name, value in modified.items())
    for name in modified:
        assert final[name][0][:6] == entries[name][0][:6] and final[name][0][7:] == entries[name][0][7:]
    sha = packer.dig(image)
    with image.open("rb") as src, output.open("xb") as dst:
        while chunk := src.read(1 << 20):
            dst.write(chunk)
        dst.flush()
        os.fsync(dst.fileno())
assert packer.dig(output) == sha
checksums = f"SHA256SUMS.{variant.lower()}" if with_wlan_ini or args.zstd else "SHA256SUMS"
verification = f"{variant.lower()}-verified.json" if with_wlan_ini or args.zstd else "hardware-verified.json"
(out / checksums).write_text(f"{sha}  {output.name}\n")
(out / verification).write_text(json.dumps({
    "image": output.name, "sha256": sha, "source_sha256": manifest["sha256"],
    "bytes": packer.SIZE, "ramdisk_bytes": len(ramdisk), "compression": "zstd" if args.zstd else "lz4",
    "changed": sorted(modified),
    "removed": sorted(removed), "unchanged_members": len(patched) - len(modified), "avb_public_sha256": packer.sha(signer),
    "test_device": False,
}, indent=2) + "\n")
print(output.name, sha)



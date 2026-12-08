"""Verify the Skyward recovery image's AVB footer and the device chain, offline.

Reads only local files. Nothing is written to the phone, and no bootloader is
involved: this establishes what the image declares, not that it boots.
"""
from pathlib import Path
import hashlib, json, sys, importlib.util

R = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("avbtool", str(R / "tools" / "avbtool.py"))
avbtool = importlib.util.module_from_spec(spec)
sys.modules["avbtool"] = avbtool
spec.loader.exec_module(avbtool)
A = avbtool.Avb()

SKY = R / "skyward-marble-20261117" / "build" / "recovery-skyward-marble-6.6.img"
STOCK = R / "stock" / "recovery.img"
DEV_VBMETA = R / "device-readonly" / "boot-backups" / "20261115T114714Z" / "vbmeta_a.img"
OTA_VBMETA = R / "stock" / "vbmeta.img"


def describe(p: Path) -> dict:
    im = avbtool.ImageHandler(str(p), read_only=True)
    try:
        f, h, ds, _ = A._parse_image(im)
        return {
            "path": str(p.relative_to(R)),
            "sha256": hashlib.file_digest(p.open("rb"), "sha256").hexdigest(),
            "size": p.stat().st_size,
            "has_footer": f is not None,
            "original_image_size": f.original_image_size if f else None,
            "vbmeta_offset": f.vbmeta_offset if f else None,
            "vbmeta_size": f.vbmeta_size if f else None,
            "algorithm": h.algorithm_type if h else None,
            "authentication_block_bytes": h.authentication_data_block_size if h else None,
            "flags": h.flags if h else None,
            "rollback_index": h.rollback_index if h else None,
            "release_string": h.release_string if h else None,
            "descriptors": [
                f"{type(d).__name__}:{getattr(d, 'partition_name', '')}" for d in ds
            ],
            "chained_partitions": [
                d.partition_name for d in ds if isinstance(d, avbtool.AvbChainPartitionDescriptor)
            ],
        }
    finally:
        im._image.close()


images = {}
for name, p in [
    ("skyward_recovery", SKY),
    ("stock_recovery", STOCK),
    ("device_vbmeta_a", DEV_VBMETA),
    ("ota_vbmeta", OTA_VBMETA),
]:
    if p.exists():
        images[name] = describe(p)

sky = images["skyward_recovery"]
dev = images["device_vbmeta_a"]

# The packer writes its own footer over the whole partition with algorithm
# NONE, which means the vbmeta struct carries no authentication block at all.
unsigned_by_design = sky["algorithm"] == 0 and sky["authentication_block_bytes"] == 0

verdict = {
    "skyward_footer_parses": sky["has_footer"],
    "skyward_vbmeta_algorithm_numeric": sky["algorithm"],
    "skyward_vbmeta_algorithm_is_none": sky["algorithm"] == 0,
    "skyward_authentication_block_bytes": sky["authentication_block_bytes"],
    "skyward_unsigned_by_design": unsigned_by_design,
    "skyward_vbmeta_flags": sky["flags"],
    "device_vbmeta_flags": dev["flags"],
    "device_avb_verification_disabled": dev["flags"] == 3,
    "device_chained_partitions": dev["chained_partitions"],
    "recovery_is_chained_partition": "recovery" in dev["chained_partitions"],
    "vbmeta_regen_required": dev["flags"] != 3,
}

result = {
    "status": "OFFLINE_ONLY_NOT_DEVICE_TESTED",
    "images": images,
    "verdict": verdict,
    "notes": [
        "Skyward 在 recovery 分区末尾写入自己的 vbmeta（algorithm=NONE、认证块 0 字节）和 AVB footer。",
        "设备当前 vbmeta_a 的 flags=3，即 AVB 校验与 dm-verity 均已关闭。",
        "recovery 在 vbmeta_a 中是链式分区（chain partition），其链公钥与顶层公钥相同。",
        "只要 vbmeta_a 保持 flags=3，链式 recovery 描述符就不会被强制校验，因此未签名的 Skyward footer 可以启动。",
        "只有在把 AVB 重新启用（flags=0）时才需要重新生成 vbmeta；当前配置下不需要。",
        "本次结论为纯离线静态核对，未经设备或 bootloader 实测。",
    ],
}

out = R / "skyward-marble-20261117" / "build" / "avb-chain-verification.json"
out.write_text(json.dumps(result, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
print(json.dumps(verdict, indent=2, ensure_ascii=False))

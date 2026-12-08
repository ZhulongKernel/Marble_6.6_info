"""Create a migrated-slot-only rollback with r28 UFS/ICE and the r29 paired updater."""
import hashlib
import json
from pathlib import Path
import sys
from zipfile import ZipFile

INTEGRATION = Path(__file__).resolve().parent.parent
R28 = INTEGRATION / "Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r28.zip"
NAMES = ("ufs-qcom.ko", "qcom_ice.ko")

sys.path.insert(0, str(INTEGRATION / "r28-source"))
from assemble import check_file, dump, repack

forward, output, receipt = (Path(arg).resolve() for arg in sys.argv[1:])
check_file(R28, R28.with_suffix(".sha256").read_text().split()[0])
with ZipFile(R28) as original, ZipFile(forward) as r29:
    old = json.loads(original.read("overwrite.json"))
    new = json.loads(r29.read("overwrite.json"))
    charger = old.pop("charger")
    old.pop("previous_charger")
    old["prior"] = {
        name: {"lib/modules/" + mod: [new[name]["lib/modules/" + mod]] for mod in NAMES}
        for name in ("vendor_boot", "vendor_dlkm")
    }
    assert old["vendor_dlkm"][charger] == new["vendor_dlkm"][charger]
    config = json.loads(r29.read("profile.json"))
    config.update(release_revision="r29-to-r28-ufs-rollback", migrated_only=True)
    stage = r29.read("stage/stage.py")
    previous_message = b"        # The original-source path still validates the source DTBO/DTB pair."
    assert stage.count(previous_message) == 1
    stage = stage.replace(previous_message,
                         b'        if config.get("migrated_only"):\n'
                         b'            raise ValueError("This rollback requires an eligible migrated Marble slot")\n'
                         + previous_message)
    install = r29.read("install.sh")
    start = b'    mode=install\n    option=$(choose "'
    assert install.count(start) == 1
    install = install.replace(start, b'    mode=install\n'
        b'    ui "Restoring the r28 UFS/ICE drivers. Choose the current kernel variant."\n'
        b'    option=$(choose "')
    repack(original, output, {
        "overwrite.json": dump(old).encode(),
        "profile.json": dump(config).encode(),
        "stage/stage.py": stage,
        "stage/recipes.py": r29.read("stage/recipes.py"),
        "install.sh": install,
    })
    with ZipFile(output) as rollback:
        assert rollback.testzip() is None
        for member in ("components.zip", "recovery/skyward-v4", "recovery/skyward-avb-footer",
                       "kernels/rootless", "kernels/nova"):
            assert rollback.getinfo(member).CRC == original.getinfo(member).CRC
            assert rollback.getinfo(member).file_size == original.getinfo(member).file_size
with output.open("rb") as data:
    sha = hashlib.file_digest(data, "sha256").hexdigest()
receipt.write_text(dump({"sha256": sha, "issues": [], "rollback": "r28", "migrated_only": True}))
print("Assembled rollback", sha, flush=True)



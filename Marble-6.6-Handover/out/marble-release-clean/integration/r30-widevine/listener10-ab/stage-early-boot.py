"""Create the shared r30 vendor_boot fixture with boot-time logging only."""
import json
from pathlib import Path
import runpy
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
BASE = runpy.run_path(str(HERE / "stage-ab-images.py"))
CHECK = BASE["CHECK"]
DESTINATION = HERE / "vendor_boot_a-r30-listener10-early-log.img"
QUERY = (
    "format 'Service %d is registered' +pt; "
    "format 'scm_resp->result' +pt; "
    "format 'waking up rcv_req_wq' +pt"
)
CONFIG = ('\nkernel.log_buf_len = "16M"\n'
          f'kernel.qseecom_dlkm.dyndbg = "{QUERY}"\n').encode("ascii")


def main():
    digest = CHECK["digest"]
    original = BASE["VENDOR_BOOT"]
    assert digest(original) == BASE["VENDOR_BOOT_SHA"]
    assert digest(CHECK["PACKAGE"]) == BASE["PACKAGE_SHA"]
    with TemporaryDirectory(prefix="marble-early-log-", dir="/var/tmp") as temp, ZipFile(CHECK["PACKAGE"]) as package:
        work = Path(temp)
        assert subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"],
                                       text=True).strip() == "ext4"
        for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
            (work / name).write_bytes(package.read("stage/" + name))
        sys.path.insert(0, str(work))
        import stage
        from image_layout import pad, vendor_parts

        header, ramdisk, dtb, table, config = vendor_parts(original.read_bytes())
        assert b"qseecom_dlkm.dyndbg" not in config and b"log_buf_len" not in config
        assert b"\0" not in config.rstrip(b"\0")
        expected = config.rstrip(b"\0") + CONFIG
        candidate_header = bytearray(header)
        struct.pack_into("<I", candidate_header, 2124, len(expected))
        raw = bytes(candidate_header) + pad(ramdisk) + pad(dtb) + pad(table) + pad(expected)

        candidate = work / "vendor_boot.img"
        candidate.write_bytes(raw)
        mode = stage.only_hash(stage.avb_info(original)[1], "vendor_boot")
        stage.sign_image(candidate, "vendor_boot", mode, original.stat().st_size)
        print(stage.avb("verify_image", "--image", candidate), end="")
        after_header, after_ramdisk, after_dtb, after_table, after_config = vendor_parts(candidate.read_bytes())
        assert after_header[:2124] == header[:2124] and after_header[2128:] == header[2128:]
        assert (after_ramdisk, after_dtb, after_table, after_config) == (ramdisk, dtb, table, expected)
        BASE["publish"](candidate, DESTINATION, digest)
    result = {
        "image": DESTINATION.name, "sha256": digest(DESTINATION),
        "base_sha256": digest(original), "bytes": DESTINATION.stat().st_size,
        "bootconfig_added": CONFIG.decode("ascii").strip().splitlines(),
        "ramdisk_dtb_table_unchanged": True, "device_tested": False,
    }
    summary = json.dumps(result, indent=2) + "\n"
    (HERE / "early-boot-image-verification.json").write_text(summary)
    print(summary, end="")


if __name__ == "__main__":
    main()


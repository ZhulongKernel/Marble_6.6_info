"""Read the original HyperT ZIP via ADB without transferring its super payload."""
import hashlib
import io
import json
from pathlib import Path
import re
import subprocess
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
PHONE = "/sdcard/Download/MiShare/marble_HyperT-OS4.0.6.0.XPCCNXM-BaSO4-4eb49cefc4.zip"


class AdbFile(io.RawIOBase):
    def __init__(self, path):
        if not re.fullmatch(r"[/A-Za-z0-9._-]+", path):
            raise ValueError("Unexpected device ZIP path")
        self.path = path
        self.adb = ["adb", "-s", "<DEVICE_SERIAL_1>"]
        self.size = int(subprocess.check_output(self.adb + ["shell", "stat", "-c", "%s", path], text=True))
        self.pos = 0

    def seekable(self):
        return True

    def seek(self, offset, whence=0):
        self.pos = (0, self.pos, self.size)[whence] + offset
        if self.pos < 0:
            raise ValueError("Negative ZIP offset")
        return self.pos

    def tell(self):
        return self.pos

    def read(self, count=-1):
        if count < 0:
            count = self.size - self.pos
        count = min(count, self.size - self.pos)
        if count <= 0:
            return b""
        first, rem = divmod(self.pos, 4096)
        blocks = (count + rem + 4095) // 4096
        cmd = f"dd if={self.path} bs=4096 skip={first} count={blocks} 2>/dev/null"
        data = subprocess.check_output(self.adb + ["exec-out", cmd], timeout=120)[rem:rem + count]
        if len(data) != count:
            raise ValueError("Interrupted or short ADB read")
        self.pos += count
        return data


def main():
    captures = HERE / "hypert-readonly"
    stock = HERE.parents[1] / "marble-66-analysis-20261115/stock"
    with ZipFile(AdbFile(PHONE)) as archive:
        entry = "META-INF/com/google/android/update-binary"
        script = archive.read(entry).decode()
        out = {"source": Path(PHONE).name, "installer": script, "has_super_payload": "super.img.zst" in archive.namelist(),
               "zip_images": [n for n in archive.namelist() if n.startswith("images/")], "compared": {}}
        for name in ("boot", "vendor_boot", "dtbo", "vbmeta", "vbmeta_system"):
            data = archive.read(f"images/{name}.img")
            current = (captures / f"{name}.img").read_bytes()
            official = (stock / f"{name}.img").read_bytes()
            out["compared"][name] = {"package_bytes": len(data), "sha256": hashlib.sha256(data).hexdigest(),
                                     "matches_installed_prefix": current.startswith(data),
                                     "matches_os3050_prefix": official.startswith(data)}
    with (captures / "package-origin.json").open("x", encoding="utf-8") as report:
        json.dump(out, report, ensure_ascii=False, indent=2)
        report.write("\n")
    print(json.dumps(out["compared"], indent=2))


if __name__ == "__main__":
    main()

"""Check known workstation identifiers in the distributable and its nested payloads."""
import io
import json
import os
from pathlib import Path
import re
import socket
import sys
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "final-kernel-pipeline"))
from image_layout import boot_parts, parse_cpio, raw_cpio


def audit(path):
    markers = {"<WSL_HOME>", "<WIN_HOME>", "<WIN_HOME>",
               socket.gethostname(), os.environ.get("COMPUTERNAME", "")}
    if Path.home().parent.name == "home":
        markers.add(str(Path.home()))
    forms = {value for marker in markers if len(marker) >= 4
             for value in (marker, marker.replace("/", "\\"))}
    pattern = re.compile(b"|".join(re.escape(value.encode(encoding)) for value in forms
                                  for encoding in ("utf-8", "utf-16le")), re.I)
    hits = set()

    def check(name, data):
        if pattern.search(data):
            hits.add(name)

    def scan(archive, prefix=""):
        check(prefix + "<zip comment>", archive.comment)
        for entry in archive.infolist():
            name = prefix + entry.filename
            check(name, entry.filename.encode() + entry.extra + entry.comment)
            data = archive.read(entry)
            if entry.filename.endswith(".zip"):
                with zipfile.ZipFile(io.BytesIO(data)) as nested:
                    scan(nested, name + "/")
            elif entry.filename == "recovery/skyward-v4":
                check(name, data)
                _, _, ramdisk = boot_parts(data)
                for filename, (_, body) in parse_cpio(raw_cpio(ramdisk)).items():
                    check(name + "/" + filename, body)
            else:
                check(name, data)

    with zipfile.ZipFile(path) as archive:
        scan(archive)
    return sorted(hits)


if __name__ == "__main__":
    hits = audit(sys.argv[1])
    print(json.dumps(hits, indent=2))
    sys.exit(bool(hits))

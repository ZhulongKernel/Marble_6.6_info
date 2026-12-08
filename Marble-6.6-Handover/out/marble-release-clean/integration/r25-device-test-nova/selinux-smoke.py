"""Round-trip an example label through the actual Recovery mkfs and mount."""
import io
import os
from pathlib import Path
import subprocess
import tarfile

from recipes import selinux_context
from stage import mounted

root = Path.cwd()
label = b"u:object_r:vendor_atfwd_exec:s0"
for name, value in (("previous", label + b"\0"), ("normalized", selinux_context((label + b"\0").hex()))):
    tar = root / f"{name}.tar"
    image = root / f"{name}.img"
    with tarfile.open(tar, "w", format=tarfile.PAX_FORMAT) as archive:
        member = tarfile.TarInfo("example")
        member.size = 4
        member.pax_headers["SCHILY.xattr.security.selinux"] = value.decode()
        archive.addfile(member, io.BytesIO(b"test"))
    subprocess.run(["mkfs.erofs", "--quiet", "--tar=f", "-T", "1230768000", "--mkfs-time",
                    "--preserve-mtime", "--mount-point=/vendor", image, tar], check=True)
    with mounted(image, root) as mount:
        path = mount / "example"
        assert path.read_bytes() == b"test"
        observed = os.getxattr(path, "security.selinux")
        print(name, "trailing NUL bytes:", len(observed) - len(observed.rstrip(b"\0")), flush=True)
        assert selinux_context(observed.hex()) == label
        if name == "normalized":
            assert observed in (label, label + b"\0")

"""Check whether the inherited EROFS builder generates a new UUID for identical data."""
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from hashlib import sha256

HERE = Path(__file__).resolve().parent
tools = HERE.parents[3] / "marble-66-analysis-20261115/erofs-tools/root/usr/bin"
with TemporaryDirectory(prefix="marble-ssgtzd-erofs-", dir="/var/tmp") as temp:
    directory = Path(temp)
    root = directory / "root"
    root.mkdir()
    expected = b"session128-control-fixture\n"
    (root / "payload").write_bytes(expected)
    hashes = []
    uuids = []
    for number in (1, 2):
        image = directory / f"{number}.img"
        subprocess.run([tools / "mkfs.erofs", "--quiet", "-zlz4hc,level=12", "-T", "1230768000",
                        "--mkfs-time", "--preserve-mtime", "--mount-point=/vendor_dlkm", image, root],
                        check=True)
        inventory = subprocess.check_output([tools / "dump.erofs", "-s", image], text=True)
        uuid = next(line for line in inventory.splitlines() if "UUID" in line)
        artifact = subprocess.check_output([tools / "dump.erofs", "--cat", "--path=/payload", image])
        assert artifact == expected
        hashes.append(sha256(image.read_bytes()).hexdigest())
        uuids.append(uuid)
        print(number, hashes[-1], uuid)
    assert hashes[0] != hashes[1] and uuids[0] != uuids[1]
print("PASS identical inputs and file readback can produce different image SHA-256 via a new EROFS UUID")

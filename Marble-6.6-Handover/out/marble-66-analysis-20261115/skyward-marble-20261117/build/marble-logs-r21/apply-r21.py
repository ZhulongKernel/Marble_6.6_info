"""Keep recovery and update_engine logs on the recovery's /dev tmpfs."""
from pathlib import Path
import sys

source = Path(sys.argv[1])
for crate, filename in (
    ("skyward-sys/src/lib.rs", "skyward-recovery.log"),
    ("skyward-install/src/logs.rs", "skyward-update-engine.log"),
):
    path = source / "crates" / crate
    data = path.read_bytes()
    old = f'"/tmp/{filename}"'.encode()
    if data.count(old) != 1:
        raise ValueError(f"Unexpected r20 log configuration in {path}")
    path.write_bytes(data.replace(old, f'"/dev/{filename}"'.encode()))

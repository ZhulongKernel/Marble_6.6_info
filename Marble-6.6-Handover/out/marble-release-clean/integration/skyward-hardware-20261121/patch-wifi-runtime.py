from pathlib import Path
import sys

path = Path(sys.argv[1]) / "crates/skyward/src/wlan.rs"
source = path.read_text()
old = """/// The supplicant's settings, and the folder of its control socket, in the
/// recovery service's own folder.
const HOME: &str = "/metadata/ota/skyward/run/supplicant";"""
new = """/// The Android supplicant drops to the Wi-Fi UID before opening its
/// config and binding the socket. Keep these transient files under /dev
/// so that process can traverse the path without opening the OTA state.
const HOME: &str = "/dev/skyward-wlan";"""
if source.count(old) != 1:
    raise SystemExit("Expected exactly one old supplicant path")
path.write_text(source.replace(old, new))

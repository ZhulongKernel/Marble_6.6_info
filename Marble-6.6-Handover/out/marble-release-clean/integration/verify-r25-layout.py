"""Run the real installer resize tool against an OS2 OTA-based layout fixture."""
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

here = Path(__file__).resolve().parent
tools = here.parents[1] / "marble-66-analysis-20261115/source-build/lpmake-libs"
payload = json.loads((here / "os2-ota-manifest.json").read_text())
sizes = {part["name"]: part["size"] for part in payload["partitions"]}
group, = json.loads((here / "os2-dynamic-layout.json").read_text())["groups"]
assert group["name"] == "qti_dynamic_partitions"
if len(sys.argv) == 2:
    expected = json.loads(Path(sys.argv[1]).read_text())
    new_dlkm, = {parts["vendor_dlkm"]["bytes"] for parts in expected["images"].values()}
else:
    new_dlkm = 310378496
before = sum(sizes[name] for name in group["partitions"])
headroom = group["max_bytes"] - before - new_dlkm + sizes["vendor_dlkm"]
assert headroom >= 0
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-r25-os2-layout-") as temp:
    image = Path(temp) / "super.img"
    command = [str(tools / "lpmake"), "--metadata-size", "65536", "--metadata-slots", "3",
               "--super-name", "super", "--device", "super:9663676416",
               "--virtual-ab", "--force-full-image", "--output", str(image)]
    for slot in ("a", "b"):
        group_name = f"{group['name']}_{slot}"
        command.extend(("--group", f"{group_name}:{group['max_bytes']}"))
        for name in group["partitions"]:
            command.extend(("--partition", f"{name}_{slot}:readonly:{sizes[name] if slot == 'a' else 0}:{group_name}"))
    subprocess.run(command, env={**os.environ, "LD_LIBRARY_PATH": str(tools)}, check=True, stdout=subprocess.DEVNULL)
    print(f"OS2 OTA group capacity: {group['max_bytes']}; remaining after resize: {headroom}", flush=True)
    subprocess.run(["bash", here / "verify-hypert-resize.sh", str(new_dlkm), image,
                    str(sizes["vendor_dlkm"])], check=True)

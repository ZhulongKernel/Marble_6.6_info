"""Save raw YARP output and show current installer milestones."""
from pathlib import Path
import re
import subprocess
import sys

run = Path(sys.argv[1])
adb = ["adb", "-s", "<DEVICE_SERIAL_1>"]
match = re.compile(r"LOOP-META|Selected:|Rebuilding |Checking rebuilt|Verified restore ZIP|Resizing |Writing and verifying |^Complete\.|^ERROR:|No partition image|Install took|Traceback|Error:|^.*confirm|^.*continue|SAVING",re.I)
p = subprocess.Popen([*adb, "exec-out", "tail", "-c", "+453831", "-F", "/tmp/recovery.log"], stdout=subprocess.PIPE)
active = False
try:
    with (run / "recovery-live.log").open("wb") as log:
        for raw in p.stdout:
            if b"VOLUME-LOOP-META.zip" in raw:
                active = True
            if active:
                log.write(raw)
                log.flush()
                line = raw.decode("utf-8", "replace").strip()
                if match.search(line):
                    print(line, flush=True)
                if "Install took" in line:
                    break
finally:
    p.terminate()
    p.wait(timeout=5)

"""Exercise both log streams using a simulated ADB process."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
with TemporaryDirectory(prefix="marble-qsee128-capture-") as tmp:
    work = Path(tmp)
    adb = work / "adb-fixture"
    adb.write_text(r"""#!/bin/sh
if [ "$1" = devices ]; then
    printf 'List of devices attached\nfixture\tdevice\n'
else
    case "$3" in
        exec-out) printf 'QSEE128 phase=raw-exit\nWDT128 phase=bark\nirrelevant\n';;
        shell) printf 'fixture-boot-id\n13.7\nreboot,\n_a\n';;
        logcat) printf 'QSEECom early log\n';;
    esac
fi
""")
    adb.chmod(0o700)
    output = work / "logs"
    subprocess.run([sys.executable, HERE / "capture-next-boot.py", "--adb", adb,
                    "--serial", "fixture", "--out", output, "--seconds", "2"], check=True)
    kernel = (output / "01-kernel.log").read_text()
    assert "QSEE128 phase=raw-exit" in kernel and "WDT128 phase=bark" in kernel
    assert "irrelevant" not in kernel
    assert "QSEECom early log" in (output / "01-android.log").read_text()
    assert "fixture-boot-id" in (output / "timeline.txt").read_text()
print("PASS simulated ADB, both diagnostic tags and boot identification")

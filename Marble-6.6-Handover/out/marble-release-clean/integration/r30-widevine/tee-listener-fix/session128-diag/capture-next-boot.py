"""Capture the diagnostic markers on the host during a future test boot."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
from pathlib import Path
import re
import subprocess
from threading import Timer
from time import monotonic, sleep

FOCUS = re.compile(r"QSEE128|WDT128|qseecom|smcinvoke|ssgtzd|KeyMint|Widevine|"
                   r"OEMCrypto|watchdog|panic|ramoops|pstore|reboot|boot_progress|"
                   r"fatal signal|SError|I/O error", re.I)
STREAMS = {
    "kernel": ["exec-out", "su -c 'dmesg -w'"],
    "android": ["logcat", "-b", "main", "-b", "system", "-b", "crash",
                "-b", "events", "-v", "threadtime", "-T", "120"],
}


def stamp():
    return datetime.now().astimezone().isoformat(timespec="milliseconds")


def read_adb(command):
    try:
        result = subprocess.run(command, capture_output=True, encoding="utf-8",
                                errors="replace", timeout=3)
        return result.stdout if result.returncode == 0 else ""
    except subprocess.TimeoutExpired:
        return ""


def stream(command, file, deadline):
    with file.open("x", encoding="utf-8", buffering=1) as out:
        out.write(f"{stamp()} connect\n")
        with subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                              text=True, encoding="utf-8", errors="replace") as process:
            timer = Timer(max(0.0, deadline - monotonic()), process.kill)
            timer.start()
            try:
                for line in process.stdout:
                    if FOCUS.search(line) or line.startswith(("su:", "dmesg:", "adb:")):
                        out.write(line)
            finally:
                timer.cancel()
        out.write(f"{stamp()} exit={process.returncode}\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adb", default="adb")
    parser.add_argument("--serial", required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--seconds", type=int, default=180, choices=range(1, 601),
                        metavar="1-600")
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=False)
    base = [args.adb, "-s", args.serial]
    deadline = monotonic() + args.seconds
    sequence = 0
    previous = ""
    active = {}
    with (args.out / "timeline.txt").open("x", encoding="utf-8", buffering=1) as timeline, \
            ThreadPoolExecutor(max_workers=2) as workers:
        while monotonic() < deadline:
            listed = read_adb([args.adb, "devices"])
            state = next((row.split()[-1] for row in listed.splitlines()
                          if row.startswith(args.serial + "\t")), "absent")
            if state != previous:
                timeline.write(f"{stamp()} USB={state}\n")
                previous = state
            for kind, task in tuple(active.items()):
                if task.done():
                    task.result()
                    del active[kind]
            if state == "device" and not active:
                sequence += 1
                active = {
                    kind: workers.submit(stream, [*base, *command],
                                         args.out / f"{sequence:02}-{kind}.log", deadline)
                    for kind, command in STREAMS.items()
                }
                identity = read_adb([*base, "shell", "cat /proc/sys/kernel/random/boot_id; "
                                     "cat /proc/uptime; getprop sys.boot.reason; "
                                     "getprop ro.boot.slot_suffix; getprop sys.boot_completed"])
                timeline.write(f"{stamp()} stream={sequence}\n{identity}")
            sleep(0.25)


if __name__ == "__main__":
    main()

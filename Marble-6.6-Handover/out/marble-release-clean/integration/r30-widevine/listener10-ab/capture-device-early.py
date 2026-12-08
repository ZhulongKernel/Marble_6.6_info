"""Retrieve early device-resident logs on first Android ADB and stream follow-up."""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
from pathlib import Path
import re
import subprocess
from threading import Timer
from time import monotonic, sleep

FOCUS = re.compile(
    r"qsee|qusee|smcinvoke|smtinvoke|fidoca|gfmar|(?:listener|service) 10\b|"
    r"keymint|keymaster|gatekeeper|ssgtzd|vold|RUNNING_LOCKED|RUNNING_UNLOCKED|"
    r"unlockUser|LockSettings|SyntheticPassword|widevine|oemcrypto|"
    r"log_buf_len|log_buf size|dynamic_debug|dyndbg|bootconfig|"
    r"init: starting service 'logd'|watchdog|fatal signal|EBUSY|"
    r"No such file|Permission denied|^adb:|^error:", re.I)

MODES = {
    "kernel": ("exec-out", "su -c 'dmesg -w'"),
    "android": ("logcat", "-b", "main", "-b", "system", "-b", "crash", "-b", "events",
                "-v", "threadtime", "-T", "1000000"),
}


def stamp():
    return datetime.now().astimezone().isoformat(timespec="milliseconds")


def adb_read(*cmd):
    try:
        result = subprocess.run(cmd, capture_output=True, encoding="utf-8",
                                errors="replace", timeout=3)
    except subprocess.TimeoutExpired:
        return ""
    return result.stdout if result.returncode == 0 else ""


def stream(command, output_path, deadline):
    with output_path.open("x", encoding="utf-8", buffering=1) as out:
        out.write(f"{stamp()} retrieving memory buffer and following\n")
        with subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                              encoding="utf-8", errors="replace") as child:
            timer = Timer(max(0, deadline - monotonic()), child.kill)
            timer.start()
            try:
                for line in child.stdout:
                    if FOCUS.search(line):
                        out.write(line)
            finally:
                timer.cancel()
            code = child.wait()
        out.write(f"{stamp()} stream_exit={code}\n")
    return code


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--adb", required=True)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--seconds", type=int, default=240)
    args = parser.parse_args()
    if not 10 <= args.seconds <= 900:
        parser.error("--seconds must be 10–900")
    args.out.mkdir(exist_ok=False)
    adb = [args.adb, "-s", args.serial]
    stop = monotonic() + args.seconds
    previous = None
    attempt = 0
    jobs = {}
    with (args.out / "timeline.txt").open("x", encoding="utf-8", buffering=1) as log:
        log.write(f"{stamp()} host armed\n")
        with ThreadPoolExecutor(max_workers=2) as workers:
            while monotonic() < stop:
                rows = adb_read(args.adb, "devices").splitlines()
                status = next((r.split()[1] for r in rows if r.startswith(args.serial + "\t")), "absent")
                if status != previous:
                    log.write(f"{stamp()} transport={status}\n")
                    previous = status
                if status == "device" and not jobs:
                    attempt += 1
                    for name, cmd in MODES.items():
                        path = args.out / f"{attempt:02}-{name}.log"
                        jobs[name] = workers.submit(stream, [*adb, *cmd], path, stop)
                    identity = adb_read(*adb, "shell",
                                        "cat /proc/sys/kernel/random/boot_id; cat /proc/uptime; "
                                        "getprop ro.boot.slot_suffix; getprop sys.boot_completed; true ")
                    log.write(f"{stamp()} sample={attempt}\n{identity}\n")
                for name, job in tuple(jobs.items()):
                    if job.done():
                        result = job.result()
                        log.write(f"{stamp()} {name}_exit={result}\n")
                        del jobs[name]
                        if status == "device" and name == "kernel" and monotonic() < stop:
                            attempt += 1
                            path = args.out / f"{attempt:02}-{name}.log"
                            jobs[name] = workers.submit(stream, [*adb, *MODES[name]], path, stop)
                if status == "recovery" and attempt and not jobs:
                    break
                sleep(0.25)
    if not attempt:
        raise SystemExit("Android ADB did not appear")


if __name__ == "__main__":
    main()



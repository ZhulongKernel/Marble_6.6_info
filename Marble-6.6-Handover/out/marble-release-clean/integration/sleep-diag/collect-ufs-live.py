"""Capture a bounded UFS/suspend trace to the computer over existing ADB."""

import argparse
import datetime
import os
import re
import shlex
import subprocess
import threading
import time
from pathlib import Path


ANDROID = re.compile(
    r"EIO\b|I/O error|SQLITE_IOERR|DeadSystemException|"
    r"going to sleep|waking up|wake_reason|failed to exec crash_dump",
    re.IGNORECASE,
)
ERROR = re.compile(
    r"(?:\bEIO\b|I/O error|SQLITE_IOERR|block_rq_error|"
    r"scsi_dispatch_cmd_timeout|scsi_dispatch_cmd_error|ufshcd.*(?:fatal|UIC.*err|timeout))",
    re.IGNORECASE,
)
TRACE_EVENTS = (
    "power/suspend_resume", "ufs/ufshcd_system_suspend", "ufs/ufshcd_system_resume",
    "ufs/ufshcd_runtime_suspend", "ufs/ufshcd_runtime_resume", "ufs/ufshcd_wl_suspend",
    "ufs/ufshcd_wl_resume", "ufs/ufshcd_wl_runtime_suspend", "ufs/ufshcd_wl_runtime_resume",
    "ufs/ufshcd_exception_event", "block/block_rq_error", "scsi/scsi_dispatch_cmd_timeout",
    "scsi/scsi_dispatch_cmd_error",
)


def now():
    return datetime.datetime.now().astimezone().isoformat(timespec="milliseconds")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adb", default="adb")
    parser.add_argument("--serial", required=True)
    parser.add_argument("--seconds", type=int, choices=range(20, 3601), metavar="20..3600", default=240)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    args.out.mkdir()
    adb = [args.adb, "-s", args.serial]
    instance = f"/sys/kernel/tracing/instances/marble_ufs_{os.getpid()}"
    first = threading.Event()
    first_lock = threading.Lock()
    status = args.out / "status.txt"
    snapshot_command = r"""date; cat /proc/uptime /proc/sys/kernel/random/boot_id;
getprop ro.build.version.incremental; getprop ro.boot.bootreason; getprop sys.boot.reason;
cat /sys/power/mem_sleep;
for f in /sys/power/suspend_stats/{success,fail,last_failed_step,last_failed_errno} /sys/kernel/wakeup_reasons/last_resume_reason /sys/bus/platform/drivers/ufshcd-qcom/*/power/runtime_status /sys/bus/platform/drivers/ufshcd-qcom/*/power/runtime_suspended_time; do
 [ -r "$f" ] && { printf "%s=" "$f"; cat "$f"; }
done
grep -E " ufshcd" /proc/interrupts; grep -E " sda " /proc/diskstats"""

    def snapshot(name):
        with (args.out / name).open("wb") as target:
            try:
                subprocess.run(adb + ["shell", "-T", f"su -c '{snapshot_command}'"],
                               stdout=target, stderr=subprocess.STDOUT, timeout=12, check=False)
            except subprocess.TimeoutExpired:
                target.write(b"\n[Snapshot timed out]\n")

    trace = f"""test "$(id -u)" = 0 || exit 1
mkdir {instance} || exit 1
cleanup() {{ echo 0 > {instance}/tracing_on; rmdir {instance}; }}
trap cleanup EXIT
trap 'exit 0' HUP INT TERM
echo 0 > {instance}/tracing_on
for event in {' '.join(TRACE_EVENTS)}; do
 f="{instance}/events/$event/enable"
 if [ -w "$f" ]; then echo 1 > "$f" && echo "enabled $event"; fi
done
echo 1 > {instance}/tracing_on
printf "MARBLE_UFS uptime=%s wall=%s\\n" "$(cat /proc/uptime)" "$(date +%s)" > {instance}/trace_marker
/system/bin/timeout {args.seconds + 5} /system/bin/cat {instance}/trace_pipe"""
    sources = {
        "kernel.txt": ["shell", "-T", f"su -c '/system/bin/timeout {args.seconds + 5} /system/bin/dmesg -W'"],
        "android.txt": ["logcat", "-b", "main", "-b", "system", "-b", "crash", "-T", "1", "-v", "monotonic"],
        "ufs-trace.txt": ["shell", "-T", f"su -c {shlex.quote(trace)}"],
    }

    def capture(name, process):
        with (args.out / name).open("w", encoding="utf-8", buffering=1) as target:
            for line in process.stdout:
                if name == "android.txt" and not ANDROID.search(line):
                    continue
                target.write(line)
                if line.startswith("enabled ") or not ERROR.search(line):
                    continue
                with first_lock:
                    if not first.is_set():
                        (args.out / "first-error.txt").write_text(
                            f"{now()} {name}\n{line}", encoding="utf-8"
                        )
                        first.set()

    status.write_text(f"{now()} capture started for {args.seconds}s\n", encoding="utf-8")
    running = []
    deadline = time.monotonic() + args.seconds
    try:
        for name, command in sources.items():
            process = subprocess.Popen(adb + command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                       text=True, encoding="utf-8", errors="replace")
            task = threading.Thread(target=capture, args=(name, process), daemon=True)
            task.start()
            running.append((process, task))
        print(f"Streaming to {args.out}", flush=True)
        snapshot("before.txt")
        if first.wait(max(0, deadline - time.monotonic())):
            print("First storage error captured; collecting the immediate state.", flush=True)
            snapshot("first-error-state.txt")
            time.sleep(min(20, max(0, deadline - time.monotonic())))
        snapshot("after.txt")
    finally:
        for process, task in running:
            if process.poll() is None:
                process.terminate()
            try:
                process.wait(timeout=4)
            except subprocess.TimeoutExpired:
                process.kill()
            task.join(timeout=4)
        # In addition to the target-side trap, clean up only our own instance.
        try:
            subprocess.run(adb + ["shell", "-T", f"su -c 'if [ -d {instance} ]; then "
                            f"echo 0 > {instance}/tracing_on; rmdir {instance}; fi'"],
                           capture_output=True, timeout=8, check=False)
        except subprocess.TimeoutExpired:
            pass
        with status.open("a", encoding="utf-8") as log:
            log.write(f"{now()} capture ended; storage error observed={first.is_set()}\n")
    print(status.read_text(encoding="utf-8"), end="")


if __name__ == "__main__":
    main()

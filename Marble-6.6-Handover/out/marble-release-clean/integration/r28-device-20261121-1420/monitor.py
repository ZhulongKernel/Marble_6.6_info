import datetime
import pathlib
import subprocess
import sys
import time

ADB = [r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]
OUT = pathlib.Path(sys.argv[1])
LOGS = ("/dev/skyward-recovery.log", "/tmp/skyward-recovery.log", "/tmp/recovery.log")
WORDS = ("Marble 6.6", "Load", "restore ZIP", "Writing and verifying", "Complete.", "ERROR:", "安装失败", "staging", "updater", "槽位", "migrated", "AVB configuration", "Flash the verified", "No partition", "Leaving verified", "boot kernel", "failed")
SAMPLE = """printf 'MODE '; getprop ro.bootmode
printf 'SLOT '; getprop ro.boot.slot_suffix
printf 'DEVICE '; getprop ro.product.device
printf 'UID '; id -u
printf 'UPTIME '; cat /proc/uptime
grep -E '^(MemTotal|MemAvailable|SwapFree|Shmem|Dirty|Writeback):' /proc/meminfo
grep -E ' /data | /tmp | /dev ' /proc/self/mountinfo
for p in /tmp /dev /data/media/0; do
    printf 'SPACE %s ' "$p"
    df -Pk "$p" 2>/dev/null | tail -n 1
done
for p in /tmp/marble-install.* /dev/marble-install.* /data/media/0/.marble-stage.* /tmp/.marble-stage.* /data/media/0/MarbleKernelBackups/*.partial; do
    [ -e "$p" ] || continue
    ls -ld "$p"
    if [ -f "$p/targets" ]; then
        printf 'TARGETS %s\\n' "$p"
        cat "$p/targets"
    fi
    if [ -d "$p" ]; then
        for f in "$p"/*.img; do [ ! -f "$f" ] || ls -l "$f"; done
    fi
done
for p in /dev/skyward-recovery.log /tmp/skyward-recovery.log /tmp/recovery.log; do
    [ ! -f "$p" ] || printf 'LOGFILE %s\\n' "$p"
done
true"""

def adb(*args):
    try:
        result = subprocess.run(ADB + list(args), capture_output=True, timeout=5)
        return result.stdout if result.returncode == 0 else b""
    except (OSError, subprocess.TimeoutExpired):
        return b""

def append(path, data):
    with (OUT / path).open("ab") as stream:
        stream.write(data)

def stamp():
    return datetime.datetime.now().astimezone().isoformat(timespec="seconds")

OUT.mkdir(parents=True, exist_ok=True)
seen = set()
old = {}
last_phase = ""
while not (OUT / "stop-monitor").exists():
    now = stamp()
    data = adb("shell", SAMPLE)
    recovery = b"UID 0" in data and (b"MODE recovery" in data or b"MODE fastboot" in data or b"LOGFILE " in data)
    phase = "recovery" if recovery else ("online" if data else "disconnected")
    append("samples.log", f"\n=== {now} {phase} ===\n".encode() + data)
    if phase != last_phase:
        print(now, phase, flush=True)
        last_phase = phase
    if recovery:
        if b"TARGETS " in data:
            start = data.find(b"TARGETS ")
            rows = data[start:].splitlines()
            rows = [row for row in rows[1:] if len(row.split()) == 3 and row.split()[1].isdigit() and len(row.split()[2]) == 64]
            if rows:
                (OUT / "staged-targets.txt").write_bytes(b"\n".join(rows) + b"\n")
        for path in LOGS:
            if b"LOGFILE " + path.encode() not in data:
                continue
            log = adb("exec-out", "cat", path)
            if not log or log == old.get(path):
                continue
            before = old.get(path, b"")
            delta = log[len(before):] if log.startswith(before) else log
            old[path] = log
            (OUT / (path.strip("/").replace("/", "-") + ".log")).write_bytes(log)
            append("recovery-live.log", f"\n=== {now} {path} ===\n".encode() + delta)
            for line in delta.decode("utf-8", "replace").splitlines():
                if line not in seen and any(word.lower() in line.lower() for word in WORDS):
                    print(now, line[:600], flush=True)
                    seen.add(line)
    time.sleep(2)


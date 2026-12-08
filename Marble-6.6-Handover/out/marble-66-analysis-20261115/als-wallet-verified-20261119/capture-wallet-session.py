"""Capture only eSE session stages, status codes and whitelisted Qualcomm ioctl results."""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import re
import shutil
import subprocess
import threading
import time

parser = argparse.ArgumentParser()
parser.add_argument("output", type=Path)
parser.add_argument("--seconds", default=100, type=int, choices=range(20, 181), metavar="20..180")
args = parser.parse_args()
args.output.mkdir()
adb = [shutil.which("adb.exe") or r"C:\adb\platform-tools\adb.exe", "-s", "<DEVICE_SERIAL_1>"]
pid = subprocess.check_output(
    [*adb, "exec-out", "su -c 'getprop init.svc_debug_pid.qteeconnector-hal-1-0'"], text=True
).strip()
assert pid.isdecimal() and int(pid) > 1
commands = {
    "0xc0049803", "0xc0049804", "0xc0189801", "0xc0309802",
    "0xc0089804", "0xc0109803", "0xc0209800", "0xc0209801",
    "0xc0389802", "0xc06498ff",
}
log_prefix = re.compile(r"^(\d\d-\d\d\s+\d\d:\d\d:\d\d\.\d+)\s+\d+\s+\d+\s+[VDIWEF]\s+([^:]+):\s*(.*)$")
stages = {
    "open_session": r"\b(?:TEEC_OpenSession|OpenSession|open session)\b",
    "initialize": r"\b(?:TEEC_InitializeContext|initialize context)\b",
    "invoke": r"\b(?:TEEC_InvokeCommand|InvokeCommand)\b",
    "close": r"\b(?:TEEC_CloseSession|CloseSession)\b",
    "i2c_read_error": r"\bI2C\s*(?:read|write)?\s*(?:error|fail(?:ed|ure)?)",
    "link_error": r"\b(?:eSE|I2C|qteeconnector)\b.*\b(?:timeout|cannot connect|connection failed)\b",
}
ioctl_re = re.compile(r"(?:ioctl\([^,]+,\s*|\bcmd=)(0x[0-9a-fA-F]+)(?:,|\b).*?\s=\s*(0x[0-9a-fA-F]+|-?\d+|\?)\b(?:\s+([A-Z][A-Z0-9_]+)\b)?")
status_re = re.compile(r"\b(?:code|result|status|return(?:ed|s)?|ret|error|failed\s+with)\s*[:= ]+\s*(0x(?:ffff[0-9a-f]{4}|0{1,8})|\b0\b)", re.I)
origin_re = re.compile(r"\borigin\s*[:= ]+\s*(0x0*[1-4]|[1-4])\b", re.I)


def logs(process):
    for raw in process.stdout:
        match = log_prefix.match(raw)
        if not match:
            continue
        stamp, unit, message = match.groups()
        stage = next((key for key, pattern in stages.items() if re.search(pattern, message, re.I)), None)
        if not stage:
            continue
        event = {"time": stamp, "component": unit.strip(), "stage": stage}
        status = status_re.search(message)
        generic = re.search(r"\b0x[fF]{4}[a-fA-F0-9]{4}\b", message)
        origin = origin_re.search(message)
        if status or generic:
            event["result"] = (status.group(1) if status else generic.group()).lower()
        if origin:
            event["origin"] = origin.group(1).lower()
        if re.search(r"\b(?:success|successful|succeeded|opened)\b", message, re.I):
            event["outcome"] = "success"
        elif re.search(r"\b(?:fail(?:ed|ure)?|error|timeout)\b", message, re.I):
            event["outcome"] = "failure"
        yield event


def ioctls(process):
    attach_error = False
    for raw in process.stdout:
        if not attach_error and ("attach:" in raw or "ptrace(" in raw):
            attach_error = True
            yield {"event": "trace_attach_failure"}
        match = ioctl_re.search(raw)
        if not match or match[1].lower() not in commands:
            continue
        status, errno_value = match[2], match[3]
        timestamp = re.search(r"\b\d\d:\d\d:\d\d(?:\.\d+)?\b", raw)
        event = {"time": timestamp.group() if timestamp else None, "ioctl": match[1].lower(),
                 "result": status}
        if status in {"-1", "0xffffffffffffffff"} and "(errno 25)" in raw:
            errno_value = "ENOTTY"
        if errno_value:
            event["errno"] = errno_value
        yield event


def write_stream(process, iterator, path):
    with path.open("w", encoding="utf-8", buffering=1) as stream:
        for event in iterator(process):
            stream.write(json.dumps(event) + "\n")


log = subprocess.Popen(
    [*adb, "logcat", "-b", "main", "-b", "system", "-v", "threadtime",
     "-T", "1", "GPQeSE-HAL:V", "NxpTml:E", "*:S"],
    stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True, encoding="utf-8", errors="replace"
)
# Raw ioctl formatting prints just numeric arguments. Discard the fd and argument pointer.
trace = subprocess.Popen(
    [*adb, "exec-out", f"su -c 'timeout -s INT {args.seconds} strace -f -qq -tt "
     f"-e trace=ioctl -e raw=ioctl -p {pid}' 2>&1"],
    stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True, encoding="utf-8", errors="replace"
)
streams = ((log, logs, "ese-stages.jsonl"), (trace, ioctls, "qtee-ioctl.jsonl"))
threads = [threading.Thread(target=write_stream, args=(process, read, args.output / name), daemon=True)
           for process, read, name in streams]
for thread in threads:
    thread.start()
time.sleep(1)
state = {"time": datetime.now(timezone.utc).isoformat(), "logcat_active": log.poll() is None,
         "ioctl_trace_active": trace.poll() is None}
(args.output / "ready.json").write_text(json.dumps(state) + "\n", encoding="utf-8")
print(json.dumps(state), flush=True)
try:
    time.sleep(args.seconds)
finally:
    for process, _, _ in streams:
        if process.poll() is None:
            process.terminate()
    for thread in threads:
        thread.join(4)




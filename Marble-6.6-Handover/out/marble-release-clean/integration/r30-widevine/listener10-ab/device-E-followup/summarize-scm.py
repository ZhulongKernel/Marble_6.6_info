"""Pair numeric SCM records for the two confirmed service PIDs."""
from argparse import ArgumentParser
import csv
from decimal import Decimal
from pathlib import Path
import re

parser = ArgumentParser(description=__doc__)
parser.add_argument("directory", type=Path)
parser.add_argument("--gatekeeper-pid", default=940, type=int)
parser.add_argument("--keymint-pid", default=857, type=int)
args = parser.parse_args()
line = re.compile(r"-(\d+)\s+\[\d+\]\s+\S+\s+(\d+\.\d+): (scm_in|scm_out):.*\b(command|ret)=(-?[\dxabcdef]+)$")
records = []
for service, name, expected_pid in (
    ("GateKeeper (PIN unlock)", "unlock-scm-trace.txt", args.gatekeeper_pid),
    ("KeyMint (hardware AES)", "keymint-scm-trace.txt", args.keymint_pid),
):
    pending = None
    count = 0
    for raw in (args.directory / name).read_text(encoding="utf-8-sig").splitlines():
        entry = line.search(raw)
        if not entry:
            continue
        pid, stamp, action, _, value = entry.groups()
        if int(pid) != expected_pid:
            continue
        stamp = Decimal(stamp)
        if action == "scm_in":
            if pending is not None:
                raise ValueError(f"unpaired SCM entry for {service}")
            pending = stamp, value
            continue
        if pending is None:
            raise ValueError(f"unpaired SCM return for {service}")
        start, command = pending
        elapsed = (stamp - start) * 1000
        records.append((service, pid, start, stamp, command, f"{elapsed:.3f}", value))
        count += 1
        pending = None
    if not count or pending is not None:
        raise ValueError(f"Missing or incomplete SCM records for {service}")

with (args.directory / "scm-timing.csv").open("w", encoding="utf-8", newline="") as stream:
    report = csv.writer(stream)
    report.writerow(("service", "pid", "start_s", "end_s", "command", "elapsed_ms", "return"))
    report.writerows(records)
for record in records:
    print(*record, sep=" | ")
raise SystemExit(int(any(Decimal(row[-2]) > 50 or int(row[-1]) != 0 for row in records)))
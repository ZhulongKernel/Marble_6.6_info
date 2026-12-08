"""Fetch a pinned Git subtree as bounded, individually verified Git object packs."""
import argparse
import json
import os
import subprocess
import sys
import threading
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path


parser = argparse.ArgumentParser()
parser.add_argument("repository")
parser.add_argument("commit")
parser.add_argument("prefix")
parser.add_argument("--batch-size", type=int, default=256)
parser.add_argument("--retries", type=int, default=2)
parser.add_argument("--report", required=True)
parser.add_argument("--repository-url", default="")
parser.add_argument("--max-successful-batches", type=int, default=0,
                    help="stop after this many successful packs (0 means no limit)")
parser.add_argument("--workers", type=int, default=4,
                    help="number of disjoint object packs to fetch concurrently (1-4)")
parser.add_argument("--paths-file", type=Path,
                    help="optional newline-delimited exact Git tree paths to fetch")
args = parser.parse_args()
if not 1 <= args.workers <= 4:
    parser.error("--workers must be between 1 and 4")
if args.max_successful_batches and args.workers != 1:
    parser.error("--max-successful-batches requires --workers 1")
repo = str(Path(args.repository).resolve())
report_path = Path(args.report)
report_path.parent.mkdir(parents=True, exist_ok=True)
log_path = report_path.with_suffix(".jsonl")
env_no_lazy = os.environ.copy()
env_no_lazy["GIT_NO_LAZY_FETCH"] = "1"
env_no_lazy["GIT_TERMINAL_PROMPT"] = "0"


def git(args_, *, input_bytes=None, env=None):
    return subprocess.run(
        ["git", "-C", repo, *args_],
        input=input_bytes,
        capture_output=True,
        env=env or env_no_lazy,
    )


def present_objects():
    result = git(["cat-file", "--batch-all-objects", "--batch-check=%(objectname) %(objecttype)"])
    if result.returncode:
        raise RuntimeError(result.stderr.decode(errors="replace"))
    present = set()
    for line in result.stdout.decode().splitlines():
        fields = line.split()
        if len(fields) == 2:
            present.add(fields[0])
    return present


tree_result = git(["ls-tree", "-rz", "--full-tree", args.commit, "--", args.prefix])
if tree_result.returncode:
    raise SystemExit(tree_result.stderr.decode(errors="replace"))
tree_records = []
for record in tree_result.stdout.split(b"\0"):
    if not record:
        continue
    header, raw_path = record.split(b"\t", 1)
    mode, kind, oid = header.decode().split()
    if kind != "blob":
        continue
    path = raw_path.decode()
    tree_records.append({"path": path, "mode": mode, "oid": oid})
if args.paths_file:
    requested_paths = {line.strip() for line in args.paths_file.read_text(encoding="utf-8").splitlines() if line.strip()}
    available_paths = {row["path"] for row in tree_records}
    unknown_paths = sorted(requested_paths - available_paths)
    if unknown_paths:
        raise SystemExit(f"paths not found in pinned tree: {unknown_paths[:10]}")
    tree_records = [row for row in tree_records if row["path"] in requested_paths]
all_oids = list(dict.fromkeys(row["oid"] for row in tree_records))
if not all_oids:
    raise SystemExit(f"no blobs found under {args.prefix}")

present = present_objects()
initial_present = sum(oid in present for oid in all_oids)
missing = [oid for oid in all_oids if oid not in present]
fetched_count = initial_present
failed = []
batch_count = 0
attempt_count = 0
state_lock = threading.Lock()
record_lock = threading.Lock()


def record(event):
    with record_lock:
        with log_path.open("a", encoding="utf-8") as stream:
            stream.write(json.dumps(event, sort_keys=True) + "\n")


def fetch_batch(oids):
    global batch_count, attempt_count, fetched_count, present
    with state_lock:
        if args.max_successful_batches and batch_count >= args.max_successful_batches:
            return
        todo = [oid for oid in oids if oid not in present]
    if not todo:
        return
    argv = ["-c", "fetch.negotiationAlgorithm=noop", "fetch", "--no-tags",
            "--no-write-fetch-head", "--no-auto-maintenance", "--filter=blob:none",
            "--stdin", "origin"]
    payload = ("\n".join(todo) + "\n").encode()
    last_error = ""
    for attempt in range(1, args.retries + 1):
        with state_lock:
            attempt_count += 1
        result = git(argv, input_bytes=payload, env={**os.environ, "GIT_TERMINAL_PROMPT": "0"})
        found = present_objects()
        with state_lock:
            present.update(found)
            got = set(todo) & present
        if set(todo) <= got:
            with state_lock:
                batch_count += 1
                fetched_count = sum(oid in present for oid in all_oids)
                current_batch = batch_count
                current_count = fetched_count
            record({"status": "ok", "objects": len(todo), "batch": current_batch,
                    "attempt": attempt, "git_returncode": result.returncode})
            print(f"batch={current_batch} objects={len(todo)} fetched={current_count}/{len(all_oids)}", flush=True)
            return
        last_error = (result.stderr + result.stdout).decode(errors="replace")[-2000:]
        record({"status": "retry", "objects": len(todo), "attempt": attempt, "error": last_error})
        with state_lock:
            todo = [oid for oid in todo if oid not in present]
        if not todo:
            return
        time.sleep(min(2 ** attempt, 8))
    if len(todo) > 1:
        middle = len(todo) // 2
        fetch_batch(todo[:middle])
        fetch_batch(todo[middle:])
        return
    with state_lock:
        failed.append({"oid": todo[0], "error": last_error})
    record({"status": "failed", "oid": todo[0], "error": last_error})


chunks = [missing[start : start + args.batch_size] for start in range(0, len(missing), args.batch_size)]
if args.workers == 1:
    for chunk in chunks:
        fetch_batch(chunk)
        if args.max_successful_batches and batch_count >= args.max_successful_batches:
            break
else:
    with ThreadPoolExecutor(max_workers=args.workers) as executor:
        futures = [executor.submit(fetch_batch, chunk) for chunk in chunks]
        for future in as_completed(futures):
            future.result()

present_final = present_objects()
missing_final = sorted(set(all_oids) - present_final)
repository_url = args.repository_url
if not repository_url:
    remote_result = git(["remote", "get-url", "origin"])
    repository_url = remote_result.stdout.decode().strip() if remote_result.returncode == 0 else "unknown"
summary = {
    "repository": repository_url,
    "commit": args.commit,
    "prefix": args.prefix,
    "expected_blobs": len(tree_records),
    "unique_blob_objects": len(all_oids),
    "present_blob_objects": sum(oid in present_final for oid in all_oids),
    "missing_blob_objects": missing_final,
    "failed_fetches": failed,
    "fetch_batches": batch_count,
    "fetch_attempts": attempt_count,
    "batch_size": args.batch_size,
    "workers": args.workers,
    "passed": not missing_final and not failed,
}
report_path.write_text(json.dumps(summary, indent=2), encoding="utf-8")
console_summary = dict(summary)
console_summary["missing_blob_objects"] = f"{len(missing_final)} object IDs; see report file for details"
print(json.dumps(console_summary, indent=2), flush=True)
raise SystemExit(0 if summary["passed"] else 1)

"""Verify one official Gitiles subarchive against its pinned tree JSON."""
import argparse
import hashlib
import json
import tarfile
from pathlib import Path


parser = argparse.ArgumentParser()
parser.add_argument("archive")
parser.add_argument("tree_json")
parser.add_argument("--report", required=True)
args = parser.parse_args()

tree = json.loads(Path(args.tree_json).read_text(encoding="utf-8").split("\n", 1)[1])
expected = {}
for entry in tree["entries"]:
    if entry["type"] != "blob":
        raise SystemExit(f"tree JSON includes nested tree {entry['name']}; verify its own subarchive separately")
    expected[entry["name"]] = {
        "mode": format(entry["mode"], "o"),
        "sha": entry["id"],
    }

seen = set()
errors = []
try:
    with tarfile.open(args.archive, "r:gz") as archive:
        for member in archive:
            if member.isdir():
                continue
            name = member.name.removeprefix("./")
            if name not in expected:
                errors.append("unexpected " + name)
                continue
            if name in seen:
                errors.append("duplicate " + name)
                continue
            seen.add(name)
            if member.issym():
                data = member.linkname.encode()
            elif member.isfile():
                stream = archive.extractfile(member)
                if stream is None:
                    errors.append("unreadable " + name)
                    continue
                data = stream.read()
            else:
                errors.append("unsupported type " + name)
                continue
            digest = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
            if digest != expected[name]["sha"]:
                errors.append("blob mismatch " + name)
            want_mode = expected[name]["mode"]
            if (want_mode == "120000") != member.issym():
                errors.append("symlink mismatch " + name)
            if member.isfile() and bool(member.mode & 0o111) != (want_mode == "100755"):
                errors.append("execute bit mismatch " + name)
except (tarfile.TarError, EOFError, OSError) as exc:
    errors.append(type(exc).__name__ + ": " + str(exc))

missing = sorted(set(expected) - seen)
report = {
    "tree_id": tree["id"],
    "expected_blobs": len(expected),
    "checked_members": len(seen),
    "missing_count": len(missing),
    "missing_first20": missing[:20],
    "errors": errors,
    "passed": not errors and not missing,
}
Path(args.report).write_text(json.dumps(report, indent=2), encoding="utf-8")
print(json.dumps(report, indent=2))
raise SystemExit(0 if report["passed"] else 1)

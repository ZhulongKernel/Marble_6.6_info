"""Exercise the exact six YARP records and reject genuinely different metadata."""
import importlib.util
import json
from pathlib import Path
import sys

source = Path(sys.argv[1])
spec = importlib.util.spec_from_file_location("recipes", source)
recipes = importlib.util.module_from_spec(spec)
spec.loader.exec_module(recipes)

def diff(before, after):
    if hasattr(recipes, "filesystem_differences"):
        return recipes.filesystem_differences(before, after)
    return {"raw_record_comparison": [before, after]} if before != after else {}

observations = [json.loads(line) for line in Path(sys.argv[2]).read_text(encoding="utf-8-sig").splitlines()
                if line.startswith("{")]
assert len(observations) == 6
for observation in observations:
    fields = observation["fields"]
    label = fields["security.selinux"]
    direct = label["direct_getxattr"]
    assert bytes.fromhex(direct) == bytes.fromhex(label["expected"]) + b"\0"
    expected = {name: values["expected"] for name, values in fields.items() if name != "security.selinux"}
    actual = {name: values["actual"] for name, values in fields.items() if name != "security.selinux"}
    assert expected == actual
    expected["xattrs"] = {"security.selinux": label["expected"]}
    actual["xattrs"] = observation["xattrs"]
    assert not diff(expected, actual), observation["file"]

for name, modified in (("sha256", "f"*64), ("mode", 0o100600), ("uid", 1), ("gid", 1),
                       ("mtime_ns", 0), ("nlink", 2), ("rdev", 1)):
    assert set(diff(expected, dict(actual, **{name: modified}))) == {name}
for modified in ("", label["expected"] + "0000", "75", None):
    xattrs = {"security.selinux": modified} if modified is not None else {}
    assert set(diff(expected, dict(actual, xattrs=xattrs))) == {"xattrs.security.selinux"}
expected["xattrs"]["user.sample"] = "6f"
assert set(diff(expected, dict(actual, xattrs=dict(actual["xattrs"], **{"user.sample":"6f00"})))) == {"xattrs.user.sample"}
assert diff(expected, None) and diff(None, actual)
print("PASS: six observed YARP records; content, mode, owners, mtime, incorrect/missing labels and other xattrs checked.")

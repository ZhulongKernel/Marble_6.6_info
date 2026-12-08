#!/usr/bin/env bash
set -euo pipefail

diagnosis=$(cd "$(dirname "$0")" && pwd -P)
r30=$(dirname "$diagnosis")
integration=$(dirname "$r30")
analysis=$(realpath "$integration/../../marble-66-analysis-20261115")
base=<WSL_HOME>/marble-release-clean
build=$(cat "$diagnosis/keymint-build-path.txt")
test "$(realpath -e "$build")" = "$build"
test "$(findmnt -T "$build" -no FSTYPE)" = ext4
out="$integration/r30-keymint-fix"
test ! -e "$out/os3"
test ! -e "$out/hypert-mixed"
mkdir -p "$out"
scratch=$(mktemp -d "$base/r30-keymint-verify.XXXXXXXX")
trap 'rm -r -- "$scratch"' EXIT
name=Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r30-KEYMINT-FIX.zip
candidate="$scratch/$name"
old="$r30/Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r30-WIFI-HAPTICS-PIDNS.zip"

python3 -B "$diagnosis/repack-keymint-fix.py" "$build/recovery" "$scratch" "$scratch" | tee "$out/artifact-audit.json"
python3 -B "$integration/audit_release.py" "$candidate" --base "$analysis" \
    --release 6.6.144-4k-marble-r1 --report "$out/portable-audit.json"

verify() {
    local label=$1
    shift
    sudo -n python3 -Bu "$integration/r29-source/verify_candidate.py" "$analysis" "$candidate" \
        "$out/$label" --scratch "$scratch" \
        --installer-fixture "$integration/r29-source/verify-installer.py" "$@" \
        > "$out/$label.log" 2>&1
}

verify os3 &
first=$!
verify hypert-mixed --hypert-capture "$integration/hypert-readonly" --overwrite-from "$old" &
second=$!
status=0
wait "$first" || status=1
wait "$second" || status=1
test "$status" -eq 0

python3 -B - "$scratch" "$out" "$name" <<'PY'
import hashlib
import json
from pathlib import Path
import shutil
import sys

scratch, out = map(Path, sys.argv[1:3])
name = sys.argv[3]
receipt = json.loads((out / "artifact-audit.json").read_text())
for profile in ("os3", "hypert-mixed"):
    report = json.loads((out / profile / "verified.json").read_text())
    assert report["package_sha256"] == receipt["package_sha256"]
    assert set(report["images"]) == {"rootless", "nova"}
    assert all(len(parts) == 7 and parts["recovery"]["sha256"] == receipt["recovery_sha256"]
               for parts in report["images"].values())
    if profile == "hypert-mixed":
        assert set(report["overwrite"]) == {
            f"{source}-{variant}-to-r30-{peer}"
            for source in ("r30-previous", "r30")
            for variant, peer in (("rootless", "nova"), ("nova", "rootless"))
        }
for artifact, expected in ((name, receipt["package_sha256"]),
                           ("recovery-skyward-marble-6.6-r30-KEYMINT-FIX.img", receipt["recovery_sha256"])):
    temporary = out / (artifact + ".part")
    shutil.copyfile(scratch / artifact, temporary)
    with temporary.open("rb") as stream:
        assert hashlib.file_digest(stream, "sha256").hexdigest() == expected
    temporary.rename(out / artifact)
    shutil.copyfile(scratch / (artifact + ".sha256"), out / (artifact + ".sha256"))
shutil.copyfile(scratch / "recovery-avb.log", out / "recovery-avb.log")
print("Verified and published both r30 artifacts")
PY

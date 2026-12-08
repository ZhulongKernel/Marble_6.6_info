#!/usr/bin/env bash
set -euo pipefail

out=$(cd "$(dirname "$0")" && pwd -P)
integration=$(dirname "$out")
marble=$(realpath "$integration/../../marble-66-analysis-20261115")
workspace=<WSL_HOME>/marble-release-clean
name=Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r30-WIFI-HAPTICS-PIDNS.zip
test "$#" = 1
build=$(realpath -e "$1")
baseline="$workspace/kernel/nova-cold01"
test "$(findmnt -n -o FSTYPE -T "$build")" = ext4
test "$(cat "$build/exit-code")" = 0
test ! -e "$out/$name"

scratch=$(mktemp -d "$workspace/r30-stage.XXXXXXXX")
trap 'rm -r -- "$scratch"' EXIT
rootless="$integration/skyward-webview-pidns-20261121/Image-marble-6.6-PIDNS"
nova="$build/arch/arm64/boot/Image"
old="$integration/Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r29.zip"
candidate="$scratch/$name"
{
    "$baseline/src/scripts/extract-ikconfig" "$nova" > "$scratch/nova.config"
    grep -Ex 'CONFIG_(PID_NS|ANDROID_BINDERFS|KSU)=y' "$scratch/nova.config"
    "$baseline/src/scripts/diffconfig" "$baseline/out/.config" "$scratch/nova.config"
    diff -u <(sort "$baseline/out/Module.symvers") <(sort "$build/Module.symvers")
    cmp "$baseline/out/certs/signing_key.x509" "$build/certs/signing_key.x509"
    cmp "$baseline/out/include/config/kernel.release" "$build/include/config/kernel.release"
    printf 'Nova module export, CRC, version and certificate match the baseline.\n'
    sha256sum "$rootless" "$nova"
} | tee "$out/kernel-verification.txt"
gzip -n -c "$build/build.log" > "$out/nova-build.log.gz"

vm="$workspace/skyward-arm64-vm.ZR92IkVL/runtime"
smoke="$(realpath "$marble/../../skyward-system-webview")/arm64-kernel-smoke.sh"
bbox=/var/tmp/marble-runtime-arm64-20261119/root/usr/bin/busybox
probe="$integration/skyward-system-webview-20261121/skyward-webview-probe-arm64"
product="$integration/skyward-webview-firstframe-20261121/official-product.json"
bash "$smoke" prepare "$build" "$bbox" "$probe" "$product" "$scratch/nova-initramfs.cpio.gz"
LD_LIBRARY_PATH="$vm/usr/lib/x86_64-linux-gnu:$vm/lib/x86_64-linux-gnu" \
    bash "$smoke" run "$vm/usr/bin/qemu-system-aarch64" "$nova" "$scratch/nova-initramfs.cpio.gz" \
    "$marble/stock/product.img" "$out/nova-qemu-smoke.log" </dev/null >/dev/null

python3 -B "$out/assemble.py" "$candidate" "$rootless" "$nova" "$out/zip-diff.json"
python3 -B "$integration/audit_release.py" "$candidate" --base "$marble" \
    --release 6.6.144-4k-marble-r1 --report "$out/portable-audit.json"

verify() {
    local label=$1
    shift
    sudo -n python3 -B "$integration/r29-source/verify_candidate.py" "$marble" "$candidate" \
        "$out/$label" --scratch "$scratch" \
        --installer-fixture "$integration/r29-source/verify-installer.py" "$@" \
        > "$out/$label.log" 2>&1
}

wait_pair() {
    local status=0
    wait "$1" || status=1
    wait "$2" || status=1
    return "$status"
}

verify os3 &
first=$!
verify hypert-mixed --hypert-capture "$integration/hypert-readonly" --overwrite-from "$old" &
wait_pair "$first" "$!"
verify os2 --os2-images "$workspace/os2-source-check/images" &
first=$!
verify hypert-clean --hypert-clean "$integration/hypert-clean" &
wait_pair "$first" "$!"

python3 -B - "$candidate" "$out" <<'PY'
import hashlib
import json
from pathlib import Path
import shutil
import sys
import tempfile

candidate, out = map(Path, sys.argv[1:])
with candidate.open("rb") as stream:
    sha = hashlib.file_digest(stream, "sha256").hexdigest()
for profile in ("os2", "os3", "hypert-mixed", "hypert-clean"):
    report = json.loads((out / profile / "verified.json").read_text())
    assert report["package_sha256"] == sha
    assert set(report["images"]) == {"rootless", "nova"}
    assert all(len(parts) == 7 for parts in report["images"].values())
    if profile == "hypert-mixed":
        assert set(report["overwrite"]) == {
            f"{before}-{first}-to-r30-{second}"
            for before in ("r29", "r30")
            for first, second in (("rootless", "nova"), ("nova", "rootless"))
        }
destination = out / candidate.name
if destination.exists():
    with destination.open("rb") as stream:
        assert hashlib.file_digest(stream, "sha256").hexdigest() == sha
else:
    with tempfile.TemporaryDirectory(dir=out, prefix=".checked-r30-") as temporary:
        published = Path(temporary) / candidate.name
        shutil.copyfile(candidate, published)
        with published.open("rb") as stream:
            assert hashlib.file_digest(stream, "sha256").hexdigest() == sha
        published.rename(destination)
receipt = out / (candidate.stem + ".sha256")
receipt.write_text(f"{sha}  {candidate.name}\n", encoding="ascii")
print(receipt.read_text(), end="")
PY

#!/usr/bin/env bash
set -euo pipefail

archive=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
recovery_builds="$archive/skyward-marble-20261117/build"
keys="$recovery_builds/marble-keys-r17"
revision="${1:-r17}"
case "$revision" in
    r17) delivery="$keys"; name=recovery-skyward-marble-6.6-keys-r17-OFFLINE.img ;;
    r18) delivery="$recovery_builds/marble-ota-r18"; name=recovery-skyward-marble-6.6-ota-r18-OFFLINE.img ;;
    r19) delivery="$recovery_builds/marble-ota-r19"; name=recovery-skyward-marble-6.6-ota-r19-OFFLINE.img ;;
    r20) delivery="$recovery_builds/marble-ota-r20"; name=recovery-skyward-marble-6.6-ota-r20-OFFLINE.img ;;
    r21) delivery="$recovery_builds/marble-logs-r21"; name=recovery-skyward-marble-6.6-logs-r21-OFFLINE.img ;;
    *) exit 2 ;;
esac
base=<WSL_HOME>/marble-skyward-fastbootd-r16
drivers=<WSL_HOME>/marble-skyward-fastbootd-r15-drivers
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29
export PATH="$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:/usr/local/bin:/usr/sbin:/usr/bin:/bin"

job=$(mktemp -d "<WSL_HOME>/marble-skyward-$revision.XXXXXX")
printf '%s\n' "$job"
printf '%s\n' "$job" > "$delivery/wsl-job.txt"
for build_path in "$job" "$CARGO_HOME" "$CARGO_TARGET_DIR" "$NDK_HOME"; do
    [[ $(findmnt -T "$build_path" -no FSTYPE) == ext4 ]]
done
cp -a "$base/source" "$job/source"
cd "$job/source"
export RUSTFLAGS="${RUSTFLAGS:+$RUSTFLAGS }--remap-path-prefix=$PWD=/src/skyward --remap-path-prefix=$CARGO_HOME=/src/cargo --remap-path-prefix=$HOME=/build"
python3 "$keys/apply-keys.py" "$PWD"
if [[ "$revision" != r17 ]]; then
    python3 "$recovery_builds/marble-ota-r18/apply-ota.py" "$PWD"
fi
if [[ "$revision" == r19 || "$revision" == r20 || "$revision" == r21 ]]; then
    python3 "$recovery_builds/marble-ota-r19/apply-logs.py" "$PWD"
fi
extra_modules=()
if [[ "$revision" == r20 || "$revision" == r21 ]]; then
    python3 "$recovery_builds/marble-ota-r20/apply-r20.py" "$PWD"
    extra_modules=(sg)
fi
if [[ "$revision" == r21 ]]; then
    python3 "$delivery/apply-r21.py" "$PWD"
fi
python3 "$keys/stage-keys.py" "$drivers/modules" "$drivers/vendor_dlkm/lib/modules" "$job/drivers" "${extra_modules[@]}"

cargo test --workspace --release --locked --offline > "$job/tests.log" 2>&1 || {
    tail -n 80 "$job/tests.log"
    exit 1
}
python3 - "$job/tests.log" <<'PY'
import re, sys
from pathlib import Path
counts = re.findall(r"test result: .*?\. (\d+) passed; (\d+) failed;", Path(sys.argv[1]).read_text())
passed = sum(int(ok) for ok, _ in counts)
failed = sum(int(fail) for _, fail in counts)
print(f"{passed} passed / {failed} failed")
assert passed >= 878 and not failed
PY
cargo build --release --locked --offline -p skyward-pack
cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward
packer="$CARGO_TARGET_DIR/release/skyward-pack"
candidate="$job/recovery.img"
printf '%s  %s\n' '707cc936e55169fcfc208b4faa92bea27310067b1cfebd6d8965ba2ffe400303' "$base/stock-recovery.img" | sha256sum --check
printf '%s  %s\n' 'f76aa2536903699d864394a938e4b0ace799d2fdfa098a7555ea8bd03a7fc5dc' "$base/recovery.img" | sha256sum --check
"$packer" recovery \
    --stock "$base/stock-recovery.img" \
    --binary "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" \
    --system-init "$base/system-init-r14" \
    --config devices/marble.toml \
    --font resources/fonts/MiSansVF.ttf \
    --mono resources/fonts/KirkMono-Regular.ttf \
    --mono-license resources/fonts/KirkMono-OFL.txt \
    --marble-fastboot-modules "$job/drivers" \
    --out "$candidate"
test "$(stat -c %s "$candidate")" -eq 104857600
python3 "$archive/tools/avbtool.py" verify_image --image "$candidate" > "$job/avb.log"
"$packer" list "$candidate" > "$job/ramdisk.txt"
PYTHONDONTWRITEBYTECODE=1 python3 "$keys/verify-recovery.py" \
    "$archive" "$base/recovery.img" "$candidate" "$job/drivers" "$drivers/vendor_dlkm/lib/modules" \
    > "$job/image-verification.json"
cp "$candidate" "$delivery/$name"
cp "$job/"{avb.log,ramdisk.txt,tests.log,image-verification.json} "$delivery/"
(cd "$delivery" && sha256sum "$name" > SHA256SUMS)
cmp "$candidate" "$delivery/$name"
cat "$job/image-verification.json"

#!/usr/bin/env bash
set -euo pipefail

source_dir=<WSL_HOME>/skyward-src
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29
export PATH="$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:/usr/local/bin:/usr/bin:/bin"
archive=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
delivery="$archive/skyward-marble-20261117/build/${1:-apex-20261118-r2}"
stock_sha=707cc936e55169fcfc208b4faa92bea27310067b1cfebd6d8965ba2ffe400303

for build_path in "$source_dir" "$CARGO_HOME" "$CARGO_TARGET_DIR" "$NDK_HOME"; do
    [[ $(findmnt -T "$build_path" -no FSTYPE) == ext4 ]]
done
cd "$source_dir"
export RUSTFLAGS="${RUSTFLAGS:+$RUSTFLAGS }--remap-path-prefix=$HOME=/build --remap-path-prefix=$CARGO_HOME=/src/cargo --remap-path-prefix=$PWD=/src/skyward"
work_dir=$(mktemp -d <WSL_HOME>/skyward-apex-build.XXXXXX)
printf 'ext4 build: %s\n' "$work_dir"
image="$work_dir/recovery-skyward-marble-6.6-APEX-OFFLINE.img"
stock="$work_dir/stock-recovery.img"
cp "$archive/stock/recovery.img" "$stock"
printf '%s  %s\n' "$stock_sha" "$stock" | sha256sum --check
mkdir -p "$delivery"
[[ ! -e "$delivery/$(basename "$image")" ]]

cargo test --workspace --release --locked --offline > "$work_dir/tests.log" 2>&1 || { tail -n 80 "$work_dir/tests.log"; exit 1; }
python3 - "$work_dir/tests.log" <<'PY'
import re, sys
from pathlib import Path
counts = re.findall(r"test result: .*?\. (\d+) passed; (\d+) failed;", Path(sys.argv[1]).read_text())
passed = sum(int(ok) for ok, _ in counts)
failed = sum(int(fail) for _, fail in counts)
print(f"{passed} passed / {failed} failed")
if passed < 878 or failed:
    raise SystemExit("test baseline not met")
PY
cargo build --release --locked --offline -p skyward-pack
cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward
RUSTFLAGS="$RUSTFLAGS -C target-feature=+crt-static" \
    cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward-system-init

packer="$CARGO_TARGET_DIR/release/skyward-pack"
"$packer" recovery \
    --stock "$stock" \
    --binary "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" \
    --system-init "$CARGO_TARGET_DIR/aarch64-linux-android/release/system-init" \
    --config "$source_dir/devices/marble.toml" \
    --font "$source_dir/resources/fonts/MiSansVF.ttf" \
    --mono "$source_dir/resources/fonts/KirkMono-Regular.ttf" \
    --mono-license "$source_dir/resources/fonts/KirkMono-OFL.txt" \
    --out "$image"
"$packer" list "$image" > "$work_dir/ramdisk.txt"
"$packer" cat "$image" system/etc/init/hw/init.rc > "$work_dir/init.rc"
grep -q 'apex/com.android.runtime$' "$work_dir/ramdisk.txt"
grep -q '^service servicemanager /system/bin/sh /system/etc/skyward-launch-service.sh /mnt/system/system/bin/servicemanager$' "$work_dir/init.rc"
[[ $(stat -c %s "$image") == 104857600 ]]
ln -s "$(basename "$image")" "$work_dir/recovery.img"
python3 "$archive/tools/avbtool.py" verify_image --image "$work_dir/recovery.img" > "$work_dir/avb.log"
(cd "$work_dir" && sha256sum "$(basename "$image")" > SHA256SUMS)
cp "$image" "$work_dir/"{tests.log,ramdisk.txt,init.rc,avb.log,SHA256SUMS} "$delivery/"
git diff -- crates/skyward-block/src/loopdev.rs crates/skyward-bootimg/src/ramdisk.rs \
    crates/skyward-pack/src/main.rs crates/skyward/src/main.rs crates/skyward/src/secure.rs crates/skyward-block/src/mount.rs crates/skyward-crypto/src/data.rs crates/skyward/src/services.rs crates/skyward/src/keys.rs crates/skyward-binder/src/parcel.rs crates/skyward-sys/src/ueventd.rs devices/marble.toml > "$delivery/skyward-source-diff.patch"
cp "$source_dir/crates/skyward-pack/src/marble-runtime.rc" "$delivery/"
cat "$delivery/SHA256SUMS"
printf 'ext4 build: %s\n' "$work_dir"

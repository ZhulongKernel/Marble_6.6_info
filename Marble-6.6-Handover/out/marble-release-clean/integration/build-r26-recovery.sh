#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd -P)
home_dir=<WSL_HOME>
release="$home_dir/marble-release-clean"
old="$release/recovery-r22"
work="$release/recovery-r26"
out="$here/r26-recovery"
test ! -e "$work"
test ! -e "$out"
mkdir "$work" "$out"
mkdir "$work/tmp"
scratch=$(realpath "$work/tmp")
[[ "$scratch" = "$work/tmp" ]]
trap 'find "$scratch" -depth -delete' EXIT
cp -a "$old/source-r21" "$work/source"
python3 -B "$here/prepare-r26-recovery.py" "$work/source"
test "$(findmnt -T "$work" -no FSTYPE)" = ext4
export TMPDIR="$work/tmp" CARGO_HOME="$old/cargo" CARGO_TARGET_DIR="$old/target"
export RUSTUP_HOME="$home_dir/.rustup" CARGO_INCREMENTAL=0 CARGO_BUILD_JOBS=5 CARGO_NET_OFFLINE=true
export PATH="$home_dir/skyward-cargo/bin:$RUSTUP_HOME/toolchains/1.100.0-x86_64-unknown-linux-gnu/bin:/usr/bin:/bin"
export NDK_HOME="$home_dir/ndk-r29/android-ndk-r29"
export ANDROID_NDK_HOME="$NDK_HOME"
export RUSTFLAGS="--remap-path-prefix=$home_dir=/build --remap-path-prefix=$RUSTUP_HOME=/src/rustup --remap-path-prefix=$old=/build/work --remap-path-prefix=$CARGO_HOME=/src/cargo --remap-path-prefix=$work=/build/work-r26 --remap-path-prefix=$work/source=/src/skyward --remap-path-prefix=/mnt/c/Users=/build/users"
cd "$work/source"
cargo test --workspace --release --locked --offline > "$out/tests.log" 2>&1
python3 -B - "$out/tests.log" <<'PY'
from pathlib import Path
import re, sys
log = Path(sys.argv[1]).read_text()
rows = re.findall(r"^test result: ok\. (\d+) passed; (\d+) failed; (\d+) ignored;", log, re.M)
counts = [sum(int(row[i]) for row in rows) for i in range(3)]
assert counts[0] >= 884 and counts[1:] == [0, 0] and "test result: FAILED" not in log, counts
print("Skyward tests:", counts)
PY
cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward > "$out/build.log" 2>&1
cp "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" "$work/recovery"
python3 -B "$here/pack-r26-recovery.py" "$work" "$out"

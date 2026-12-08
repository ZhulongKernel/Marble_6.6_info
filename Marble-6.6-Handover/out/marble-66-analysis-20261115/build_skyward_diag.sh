#!/usr/bin/env bash
# Build the diagnostic variant of the Marble Skyward recovery image.
#
# A diagnostic build keeps a second copy of the recovery's own log on the
# metadata partition, at /metadata/skyward-diag.log, so that what the
# recovery said before it stopped responding can be read out of the booted
# system with:
#
#   adb shell su -c 'cat /metadata/skyward-diag.log'
#
# The metadata partition is neither the data partition nor anything a failed
# boot needs, and the recovery mounts it before anything that can hang.
#
#   wsl.exe -d Ubuntu-26.04 -- bash build_skyward_diag.sh
set -euo pipefail

export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH="$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH"
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29

WORK=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
SRC=<WSL_HOME>/skyward-src
OUT="$WORK/skyward-marble-20261117/build"

rsync -a --delete --exclude target "$WORK/skyward-sparse-20261117/" "$SRC/"
cd "$SRC"

echo "== host packer =="
cargo build --release -p skyward-pack

echo "== android recovery service =="
cargo ndk -t arm64-v8a --platform 30 build --release -p skyward

echo "== android system-init (static) =="
RUSTFLAGS="-C target-feature=+crt-static" \
    cargo ndk -t arm64-v8a --platform 30 build --release -p skyward-system-init

echo "== diagnostic recovery image =="
mkdir -p "$OUT"
"$CARGO_TARGET_DIR/release/skyward-pack" recovery \
    --stock        "$WORK/stock/recovery.img" \
    --binary       "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" \
    --system-init  "$CARGO_TARGET_DIR/aarch64-linux-android/release/system-init" \
    --config       "$SRC/devices/marble.toml" \
    --font         "$SRC/resources/fonts/MiSansVF.ttf" \
    --mono         "$SRC/resources/fonts/KirkMono-Regular.ttf" \
    --mono-license "$SRC/resources/fonts/KirkMono-OFL.txt" \
    --diag \
    --out          "$OUT/recovery-skyward-marble-6.6-DIAG.img"

echo "== the diagnostic marker is in the ramdisk =="
"$CARGO_TARGET_DIR/release/skyward-pack" list "$OUT/recovery-skyward-marble-6.6-DIAG.img" | grep skyward-diag

echo "== hashes =="
sha256sum "$OUT/recovery-skyward-marble-6.6-DIAG.img"

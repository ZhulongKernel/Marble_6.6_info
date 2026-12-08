#!/usr/bin/env bash
# Rebuild every Marble Skyward artifact from source, then verify them.
#
# Run inside WSL (Ubuntu-26.04). Everything is local: nothing is written to the
# phone, and no network access is needed once the toolchain and crate cache are
# in place.
#
#   wsl.exe -d Ubuntu-26.04 -- bash build_skyward_marble.sh
#
# Requirements, all of which are already provisioned on this machine:
#   - Rust 1.100.0 with the aarch64-linux-android target  (~/.rustup)
#   - cargo-ndk 4.1.2                                     (~/skyward-cargo/bin)
#   - Android NDK r29, extracted on the WSL ext4 filesystem, NOT on /mnt/c
#     (<WSL_HOME>/ndk-r29/android-ndk-r29)
#
# Why the toolchain lives on ext4: DrvFs (/mnt/c) cannot hold the NDK's
# symbolic links, and cargo fails to write rustc metadata there with
# "Input/output error (os error 5)".
set -euo pipefail

export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH="$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH"
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29

SRC=<WSL_HOME>/skyward-src
WORK=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
OUT="$WORK/skyward-marble-20261117/build"

# Keep the WSL build tree in step with the workspace copy, which is where the
# configuration and tests are edited.
rsync -a --delete --exclude target "$WORK/skyward-sparse-20261117/" "$SRC/"

cd "$SRC"

echo "== tests =="
cargo test --workspace --release

echo "== host packer =="
cargo build --release -p skyward-pack

echo "== android recovery service =="
cargo ndk -t arm64-v8a --platform 30 build --release -p skyward

echo "== android system-init (static) =="
RUSTFLAGS="-C target-feature=+crt-static" \
    cargo ndk -t arm64-v8a --platform 30 build --release -p skyward-system-init

echo "== recovery image =="
mkdir -p "$OUT"
"$CARGO_TARGET_DIR/release/skyward-pack" recovery \
    --stock        "$WORK/stock/recovery.img" \
    --binary       "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" \
    --system-init  "$CARGO_TARGET_DIR/aarch64-linux-android/release/system-init" \
    --config       "$SRC/devices/marble.toml" \
    --font         "$SRC/resources/fonts/MiSansVF.ttf" \
    --mono         "$SRC/resources/fonts/KirkMono-Regular.ttf" \
    --mono-license "$SRC/resources/fonts/KirkMono-OFL.txt" \
    --out          "$OUT/recovery-skyward-marble-6.6.img"

echo "== hashes =="
sha256sum \
    "$OUT/recovery-skyward-marble-6.6.img" \
    "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" \
    "$CARGO_TARGET_DIR/aarch64-linux-android/release/system-init" \
    "$CARGO_TARGET_DIR/release/skyward-pack"

echo "done. Verify AVB with: python $WORK/verify_skyward_avb.py"

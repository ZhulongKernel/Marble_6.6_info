#!/bin/bash
set -e
# Sync source from Windows to WSL ext4 (DrvFs breaks NDK symlinks)
rsync -a --delete <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-sparse-20261117/ <WSL_HOME>/skyward-src/
cd <WSL_HOME>/skyward-src
export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH="$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH"
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
export ANDROID_NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29

# Build pack tool
cargo build --release -p skyward-pack

# Build recovery binary with DIAG flag
cargo ndk -t arm64-v8a --platform 30 build --release -p skyward

# Pack the image
OUT=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build
mkdir -p "$OUT"
"$CARGO_TARGET_DIR/release/skyward-pack" \
  --recovery "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" \
  --diag \
  --config devices/marble.toml \
  --output "$OUT/recovery-skyward-marble-6.6-DIAG.img" 2>&1

echo "=== IMAGE BUILT ==="
sha256sum "$OUT/recovery-skyward-marble-6.6-DIAG.img"
ls -la "$OUT/recovery-skyward-marble-6.6-DIAG.img"

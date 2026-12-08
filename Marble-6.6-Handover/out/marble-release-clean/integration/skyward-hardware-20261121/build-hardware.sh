set -euo pipefail
base=<WSL_HOME>/marble-release-clean
work=$base/recovery-hardware-browser-20261121
out=<WORKSPACE_ROOT>/out/marble-release-clean/integration/skyward-hardware-20261121
cache=$base/recovery-r22
export TMPDIR="$work/tmp"
export CARGO_HOME="$cache/cargo" CARGO_TARGET_DIR="$cache/target"
export RUSTUP_HOME=<WSL_HOME>/.rustup CARGO_INCREMENTAL=0 CARGO_BUILD_JOBS=5 CARGO_NET_OFFLINE=true
export PATH=<WSL_HOME>/skyward-cargo/bin:$RUSTUP_HOME/toolchains/1.100.0-x86_64-unknown-linux-gnu/bin:/usr/bin:/bin
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29
export ANDROID_NDK_HOME="$NDK_HOME"
export RUSTFLAGS="--remap-path-prefix=<WSL_HOME>=/build --remap-path-prefix=$RUSTUP_HOME=/src/rustup --remap-path-prefix=$cache=/build/work --remap-path-prefix=$CARGO_HOME=/src/cargo --remap-path-prefix=$work=/build/hardware --remap-path-prefix=$work/source=/src/skyward --remap-path-prefix=/mnt/c/Users=/build/users"
cd "$work/source"
cargo test --workspace --release --locked --offline > "$out/hardware-tests.log" 2>&1 &
tests=$!
cargo ndk -t arm64-v8a --platform 30 build --release --locked --offline -p skyward > "$out/hardware-build.log" 2>&1
cp "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" "$work/recovery"
wait "$tests"
python3 -B "$out/pack-hardware.py" "$work" "$out"

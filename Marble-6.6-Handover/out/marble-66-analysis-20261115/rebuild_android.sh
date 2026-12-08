set -e
cd <WSL_HOME>/skyward-src
export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH=$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29
export ANDROID_NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29
rm -f "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward"
cargo ndk -t arm64-v8a --platform 30 build --release -p skyward 2>&1 | tail -8
echo "=== mtime now ==="
stat -c '%y %n' "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward"
echo "=== string present? ==="
strings "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" | grep -c "^/dev/input$" || echo 0
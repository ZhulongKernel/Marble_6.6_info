set -e
cd <WSL_HOME>/skyward-src
export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH=$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
echo "=== mtime of binary vs source ==="
stat -c '%y %n' crates/skyward/src/input.rs
stat -c '%y %n' "$CARGO_TARGET_DIR/release/skyward" 2>/dev/null || echo "no host binary"
stat -c '%y %n' "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" 2>/dev/null || echo "no android binary"
echo "=== clean rebuild of the android target ==="
cargo clean -p skyward --target aarch64-linux-android 2>/dev/null || true
cargo ndk -t arm64-v8a --platform 30 build --release -p skyward 2>&1 | tail -8
echo "=== string present now? ==="
strings "$CARGO_TARGET_DIR/aarch64-linux-android/release/skyward" | grep -c "^/dev/input$" || echo 0
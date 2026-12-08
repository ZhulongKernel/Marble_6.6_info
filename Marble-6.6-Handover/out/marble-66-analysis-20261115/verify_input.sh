set -e
cd <WSL_HOME>/skyward-src
echo "=== is the new code actually in the WSL source? ==="
grep -n "make /dev/input\|create_dir_all(at)" crates/skyward/src/input.rs | head -3
echo "=== is it in the built binary? ==="
strings <WSL_HOME>/skyward-target/aarch64-linux-android/release/skyward | grep -E "^/dev/input$" | head -3
echo "=== force rebuild to be sure ==="
export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH=$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
touch crates/skyward/src/input.rs
cargo build --release -p skyward 2>&1 | tail -5
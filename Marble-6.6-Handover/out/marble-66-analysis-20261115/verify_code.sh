set -e
cd <WSL_HOME>/skyward-src
echo "=== verify the code block ==="
sed -n "198,215p" crates/skyward/src/input.rs
echo ""
echo "=== search binary for the contextual error message we added ==="
strings <WSL_HOME>/skyward-target/aarch64-linux-android/release/skyward | grep -c "make .*" | head -1
strings <WSL_HOME>/skyward-target/aarch64-linux-android/release/skyward | grep -E "watch /dev/input" | head -2
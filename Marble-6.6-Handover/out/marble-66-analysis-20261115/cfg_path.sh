set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
echo "=== where does /skyward/device.toml live in the ramdisk? ==="
"$T/release/skyward-pack" list "$D" 2>/dev/null | grep -E 'skyward'
echo ""
echo "=== the config load path in code ==="
grep -n 'ramdisk::CONFIG\|skyward/device.toml' <WSL_HOME>/skyward-src/crates/skyward/src/main.rs | head -5
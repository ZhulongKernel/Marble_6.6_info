set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
echo "=== is / writable? rootfs mount in init.rc ==="
"$T/release/skyward-pack" cat "$D" system/etc/init/hw/init.rc 2>/dev/null | grep -nE "mount|rootfs|tmpfs" | head -20
echo ""
echo "=== skyward RUN path ==="
grep -n 'pub const RUN' <WSL_HOME>/skyward-src/crates/skyward-sys/src/lib.rs
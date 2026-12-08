set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
echo "=== where does skyward_block::fstab read the table from? ==="
grep -n 'RECOVERY_FSTAB\|recovery.fstab\|fn partition' <WSL_HOME>/skyward-src/crates/skyward-block/src/fstab.rs | head -10
echo ""
echo "=== is that file in our ramdisk? ==="
"$T/release/skyward-pack" list "$D" 2>/dev/null | grep -iE 'fstab'
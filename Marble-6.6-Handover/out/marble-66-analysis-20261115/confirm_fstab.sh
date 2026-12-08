set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
echo "=== CONFIRM: /vendor/etc/fstab.qcom in ramdisk? ==="
"$T/release/skyward-pack" cat "$D" vendor/etc/fstab.qcom 2>/dev/null | head -3 || echo ">>> NOT PRESENT <<<"
echo "--- odm ---"
"$T/release/skyward-pack" cat "$D" odm/etc/fstab.qcom 2>/dev/null | head -3 || echo ">>> NOT PRESENT <<<"
echo ""
echo "=== so which is the only usable table? ==="
"$T/release/skyward-pack" cat "$D" system/etc/recovery.fstab 2>/dev/null | grep -E 'metadata' 
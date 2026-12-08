set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
echo "=== ueventd.rc: input subsystem ==="
"$T/release/skyward-pack" cat "$D" system/etc/ueventd.rc 2>/dev/null | grep -A4 -B1 'subsystem input'
echo ""
echo "=== ueventd.rc: full subsystem list ==="
"$T/release/skyward-pack" cat "$D" system/etc/ueventd.rc 2>/dev/null | grep -E '^subsystem' | head -20
set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
"$T/release/skyward-pack" cat "$D" sepolicy 2>/dev/null > /tmp/sepolicy.bin
ls -l /tmp/sepolicy.bin
echo "=== recovery -> rootfs ==="
sesearch -A -s recovery -t rootfs /tmp/sepolicy.bin 2>&1 | head -8
echo ""
echo "=== recovery -> tmpfs ==="
sesearch -A -s recovery -t tmpfs /tmp/sepolicy.bin 2>&1 | head -8
echo ""
echo "=== recovery -> shell_data_file or similar for /skyward ==="
sesearch -A -s recovery -p create /tmp/sepolicy.bin 2>&1 | grep -iE 'dir' | head -10
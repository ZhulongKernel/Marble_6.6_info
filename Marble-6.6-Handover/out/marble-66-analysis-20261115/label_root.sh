set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
"$T/release/skyward-pack" cat "$D" plat_file_contexts 2>/dev/null > /tmp/plat_fc
"$T/release/skyward-pack" cat "$D" vendor_file_contexts 2>/dev/null > /tmp/vend_fc
echo "=== fc entries for / itself and /tmp ==="
grep -E '^/  |^/space|^/tmp' /tmp/plat_fc | head -5
echo ""
echo "=== genfscon for rootfs ==="
seinfo --genfscon rootfs /tmp/sepolicy.bin 2>&1 | head -10
echo ""
echo "=== what labels can recovery CREATE in? (dir add_name) ==="
sesearch -A -s recovery -p add_name -c dir /tmp/sepolicy.bin 2>&1 | head -10
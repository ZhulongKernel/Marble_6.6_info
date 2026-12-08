set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
echo "=== spi-msm-geni deps ==="
grep "spi-msm-geni.ko:" "$D/modules.dep"
echo ""
echo "=== does 6.6 dmesg show spi4 controller probing? ==="
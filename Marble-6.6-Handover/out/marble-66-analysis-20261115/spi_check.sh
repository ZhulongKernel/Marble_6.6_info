set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
echo "=== SPI-related modules available ==="
ls "$D" | grep -iE 'spi|geni|qupv3|qcom_geni' | head -10
echo ""
echo "=== is spi-geni-qcom built-in or module? check modules.dep ==="
grep -iE 'spi' "$D/modules.dep" | head -10
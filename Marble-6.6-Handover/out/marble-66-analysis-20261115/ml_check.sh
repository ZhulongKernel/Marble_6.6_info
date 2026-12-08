set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
echo "=== 6.6 modules.load: what comes before goodix_ts (SPI/touch area) ==="
grep -n "spi-msm-geni\|i2c-msm-geni\|xiaomi_touch\|goodix\|qts\|panel_event" "$D/modules.load" 2>/dev/null
echo ""
echo "=== does the real 6.6 system load i2c-msm-geni too? ==="
grep -n "geni" "$D/modules.load" 2>/dev/null | head -10
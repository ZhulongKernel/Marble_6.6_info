set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
echo "=== does goodix_ts depend on spi-msm-geni in modules.dep? ==="
grep "goodix_ts.ko:" "$D/modules.dep"
echo ""
echo "=== what does the 6.6 system actually load before goodix? ==="
grep -n "spi_msm_geni\|spi-msm-geni" "$D/modules.load" 2>/dev/null || echo "(not in modules.load)"
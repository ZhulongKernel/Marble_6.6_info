set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
echo "=== goodix_ts: firmware names it asks for ==="
strings "$D/goodix_ts.ko" 2>/dev/null | grep -iE 'goodix_firmware|goodix_cfg|_TM_|\.bin' | sort -u | head -15
echo ""
echo "=== where does the real system get them? ==="
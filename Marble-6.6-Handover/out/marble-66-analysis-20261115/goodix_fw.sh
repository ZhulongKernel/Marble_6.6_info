set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
echo "=== goodix_ts: firmware / config file paths ==="
strings "$D/goodix_ts.ko" 2>/dev/null | grep -E '^/|firmware|_TM_|_MP_|\.bin|odm|vendor' | sort -u | head -25
echo ""
echo "=== xiaomi_touch: device node ==="
strings "$D/xiaomi_touch.ko" 2>/dev/null | grep -E '^/dev|xiaomi-touch' | sort -u | head -10
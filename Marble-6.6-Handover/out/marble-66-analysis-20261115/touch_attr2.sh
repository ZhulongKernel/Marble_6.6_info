set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules
echo "=== goodix_ts: raw / report mode attrs ==="
strings "$D/goodix_ts.ko" 2>/dev/null | grep -iE 'raw|report|report_rate|touch_report' | sort -u | head -20
echo ""
echo "=== xiaomi_touch: touch_mode values ==="
strings "$D/xiaomi_touch.ko" 2>/dev/null | grep -iE 'touch_mode|TOUCH_MODE|mode_group' | sort -u | head -15
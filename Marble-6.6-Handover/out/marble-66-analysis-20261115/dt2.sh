echo "=== find mdss_dsi_m16t node anywhere ==="
find /proc/device-tree -maxdepth 3 -name "*mdss_dsi_m16t*" -type d 2>/dev/null | head -5
echo "=== soc dir sample ==="
ls /proc/device-tree/soc/ 2>/dev/null | head -25
echo "=== count ==="
ls /proc/device-tree/soc/ 2>/dev/null | wc -l
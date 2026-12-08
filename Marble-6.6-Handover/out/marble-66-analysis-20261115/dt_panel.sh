set -e
echo "=== panel nodes ==="
ls /proc/device-tree/soc/ 2>/dev/null | grep -i m16t | head -5
echo ""
echo "=== look for the dsi panel node with its properties ==="
for n in /proc/device-tree/soc/*mdss_dsi_m16t*; do
  [ -d "$n" ] || continue
  echo "NODE: $n"
  ls "$n" | head -30
  break
done
set -e
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
echo "=== does the stock vendor partition carry goodix firmware? ==="
find "$D/stock" -iname "*goodix*" 2>/dev/null | head -10
echo ""
echo "=== search the whole workspace for goodix firmware files ==="
find "$D" -maxdepth 3 -iname "goodix_*" 2>/dev/null | grep -vE 'cargo|rustup|ndk' | head -10
echo ""
echo "=== recovery fstab: is /odm/firmware or /vendor/firmware reachable? ==="
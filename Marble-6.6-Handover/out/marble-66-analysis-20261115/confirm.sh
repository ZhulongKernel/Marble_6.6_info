set -e
echo "=== CONFIRM: recovery cannot create in rootfs ==="
sesearch -A -s recovery -t rootfs -p add_name /tmp/sepolicy.bin 2>&1 || echo ">>> NO add_name: cannot create dirs under / <<<"
sesearch -A -s recovery -t rootfs -p create /tmp/sepolicy.bin 2>&1 || echo ">>> NO create <<<"
echo ""
echo "=== ???charger ???? recovery ????????? ==="
sesearch -A -s charger -t rootfs -p add_name /tmp/sepolicy.bin 2>&1 || echo "charger also cannot"
echo ""
echo "=== ?? skyward ?????????? /tmp ???? ==="
sesearch -A -s recovery -t tmpfs -p create /tmp/sepolicy.bin 2>&1 | head -3
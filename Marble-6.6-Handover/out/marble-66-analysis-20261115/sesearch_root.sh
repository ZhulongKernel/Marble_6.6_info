set -e
NDK=<WSL_HOME>/ndk-r29/android-ndk-r29
RE=$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-readelf
echo "=== does recovery domain have create on rootfs? ==="
sesearch -A -s recovery -t rootfs /tmp/sepolicy.bin 2>&1 | head -10
echo ""
echo "=== recovery -> tmpfs ==="
sesearch -A -s recovery -t tmpfs /tmp/sepolicy.bin 2>&1 | head -10
echo ""
echo "=== what type is / labeled? file_contexts for / itself ==="
grep -E "^/  |^/\\s" /tmp/plat_fc 2>/dev/null | head -3 || echo "(need fc file)"
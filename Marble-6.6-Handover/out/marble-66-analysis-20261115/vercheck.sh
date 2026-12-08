set -e
NDK=<WSL_HOME>/ndk-r29/android-ndk-r29
RE=<WSL_HOME>/ndk-r29/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-readelf
echo "=== version requirements of our binary ==="
$RE -V /tmp/rec.bin 2>/dev/null | head -40
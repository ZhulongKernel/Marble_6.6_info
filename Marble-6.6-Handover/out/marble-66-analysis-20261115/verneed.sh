set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
RE=<WSL_HOME>/ndk-r29/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-readelf
echo "=== version NAMES required by our binary ==="
$RE -V /tmp/rec.bin 2>/dev/null | grep -A20 "Version needs"
echo ""
echo "=== extract ramdisk libc and check its version defs ==="
"$T/release/skyward-pack" cat "$D" system/lib64/libc.so 2>/dev/null > /tmp/ram_libc.so
ls -l /tmp/ram_libc.so
$RE -V /tmp/ram_libc.so 2>/dev/null | grep -A20 "Version definition" | head -25
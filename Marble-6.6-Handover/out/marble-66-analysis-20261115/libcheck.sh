set -e
export PATH=<WSL_HOME>/.cargo/bin:$PATH
T=<WSL_HOME>/skyward-target
D=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img
echo "=== does recovery binary run at all? check its interpreter/lib deps ==="
"$T/release/skyward-pack" cat "$D" system/bin/recovery 2>/dev/null > /tmp/rec.bin
ls -l /tmp/rec.bin
file /tmp/rec.bin
echo "=== NEEDED libs ==="
<WSL_HOME>/ndk-r29/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/bin/llvm-readelf -d /tmp/rec.bin 2>/dev/null | grep NEEDED
echo ""
echo "=== are those libs in the ramdisk? ==="
for l in libdl.so libm.so libc.so; do
  printf '%s: ' "$l"
  "$T/release/skyward-pack" list "$D" 2>/dev/null | grep -c "system/lib64/$l$" || echo 0
done
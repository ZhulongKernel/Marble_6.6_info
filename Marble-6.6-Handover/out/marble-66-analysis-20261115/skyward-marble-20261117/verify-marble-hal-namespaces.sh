#!/usr/bin/env bash
set -euo pipefail

image=$(realpath "$1")
archive=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
packer=<WSL_HOME>/skyward-target/release/skyward-pack
work=$(mktemp -d <WSL_HOME>/skyward-vendor-linker-test.XXXXXX)
chmod 0755 "$work"
mkdir -p "$work/"{system,system_ext,vendor,odm,product,apex-runtime,apex-vndk,root/linkerconfig}
mount -t erofs -o loop,ro <WSL_HOME>/skyward-apex-build.2VYKYw/stock-system.img "$work/system"
mount -t erofs -o loop,ro <WSL_HOME>/skyward-apex-build.2VYKYw/stock-vendor.img "$work/vendor"
mount -t ext4 -o loop,ro,noload <WSL_HOME>/skyward-apex-inspect.jbrGHw/runtime.img "$work/apex-runtime"
mount -o loop,ro <WSL_HOME>/skyward-marble-hal.iYFTua/vndk.img "$work/apex-vndk"
"$packer" cat "$image" system/etc/ld.config.txt > "$work/packed.conf"
grep -Fxq 'dir.skyward_vendor = /vendor/bin/hw/' "$work/packed.conf"
sed -e "s@/vendor@${work}/vendor@g" -e "s@/odm@${work}/odm@g" \
    -e "s@/mnt/system/system@${work}/system/system@g" -e "s@/mnt/system_ext@${work}/system_ext@g" \
    -e "s@/mnt/product@${work}/product@g" -e "s@/apex/com.android.runtime@${work}/apex-runtime@g" \
    -e "s@/apex/com.android.vndk.v32@${work}/apex-vndk@g" "$work/packed.conf" > "$work/root/linkerconfig/ld.config.txt"
cd "$work"
ulimit -c 0

for name in android.hardware.security.keymint-service-qti android.hardware.gatekeeper@1.0-service-qti; do
    binary="$work/vendor/bin/hw/$name"
    loader="$work/apex-runtime/bin/linker64"
    runuser -u zeroarch -- env -u LD_LIBRARY_PATH -u LD_PRELOAD qemu-aarch64 -L "$work/root" \
        "$loader" --list "$binary" > "$work/$name-libraries.log" 2>&1 || { cat "$work/$name-libraries.log"; exit 1; }
    grep -Fq "$work/apex-vndk/lib64/libc++.so" "$work/$name-libraries.log"
    if [[ "$name" == *keymint* ]]; then
        grep -Fq "$work/system/system/lib64/libc++.so" "$work/$name-libraries.log"
        grep -Fq "$work/system/system/lib64/libbinder.so" "$work/$name-libraries.log"
    fi
    status=0
    timeout 4 runuser -u zeroarch -- env -u LD_LIBRARY_PATH -u LD_PRELOAD qemu-aarch64 -L "$work/root" \
        "$loader" "$binary" > "$work/$name-relocation.log" 2>&1 || status=$?
    if grep -Ei 'cannot link executable|cannot locate symbol|library .* not found' "$work/$name-relocation.log"; then
        exit 1
    fi
    printf '%s: namespace dependencies resolved, runtime probe exit=%s\n' "$name" "$status"
    head -n 4 "$work/$name-relocation.log"
done
printf 'Logs: %s\n' "$work"

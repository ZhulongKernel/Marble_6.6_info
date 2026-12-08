#!/usr/bin/env bash
# Inspect relocations only. Bionic --list exits before the HAL entry point.
set -euo pipefail

fixture=$(realpath -e "$1")
out=$(cd "$(dirname "$0")" && pwd -P)
vndk=/apex/com.android.vndk.v32/lib64
runtime=/apex/com.android.runtime
system=/mnt/system/system/lib64
vendor=/vendor/lib64:/vendor/lib64/hw
keymint=/vendor/bin/hw/android.hardware.security.keymint-service-qti

launch() {
    bwrap --unshare-user --unshare-net --unshare-pid --die-with-parent \
        --ro-bind "$fixture" / --proc /proc --dev /dev \
        --ro-bind /usr/bin/qemu-aarch64 /qemu-aarch64 --chdir / --clearenv "$@"
}

if [[ ${2:-} == original-r30 ]]; then
    if launch --setenv LD_LIBRARY_PATH "/system/lib64:$vendor:$vndk:$system:$system/bootstrap" \
        /qemu-aarch64 -cpu max /system/bin/linker64 --list "$keymint" > "$out/linker-r30-before.txt" 2>&1; then
        echo "r30 fixture failed to reproduce linker error" >&2
        exit 1
    fi
    grep -F 'cannot locate symbol "_ZN7android7BBinder21setTransactionCodeMapEPKNS_19TransactionCodeDataE"' "$out/linker-r30-before.txt"
fi

label=${3:-r30}
launch /qemu-aarch64 -cpu max "$runtime/bin/linker64" --list "$keymint" > "$out/linker-$label-platform.txt" 2>&1
grep -E 'libbinder(_ndk)?\.so' "$out/linker-$label-platform.txt"
grep -F 'libbinder.so => /mnt/system/system/lib64/libbinder.so' "$out/linker-$label-platform.txt"
launch /qemu-aarch64 -cpu max "$runtime/bin/linker64" --list \
    /vendor/bin/hw/android.hardware.gatekeeper@1.0-service-qti > "$out/linker-$label-gatekeeper.txt" 2>&1
launch --setenv LD_LIBRARY_PATH "$runtime/lib64/bionic:$vendor:$vndk:$system:$system/bootstrap" \
    --setenv LD_PRELOAD "$system/libc++.so" /qemu-aarch64 -cpu max "$runtime/bin/linker64" --list \
    /vendor/bin/ssgtzd > "$out/linker-$label-ssgtzd.txt" 2>&1
echo "$label: all three secure services linked"

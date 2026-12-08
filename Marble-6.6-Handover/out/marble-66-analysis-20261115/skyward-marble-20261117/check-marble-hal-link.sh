#!/usr/bin/env bash
set -euo pipefail
archive=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
dump="$archive/erofs-tools/root/usr/bin/dump.erofs"
assets=<WSL_HOME>/skyward-apex-build.2VYKYw
recovery=<WSL_HOME>/skyward-linker-compare.kbDh9D
work=$(mktemp -d <WSL_HOME>/skyward-marble-hal.XXXXXX)
mkdir "$work/"{system,vendor,runtime,vndk}
"$dump" --cat --path=/apex/com.android.vndk.v32.apex "$archive/stock/system_ext.img" > "$work/vndk.apex"
unzip -p "$work/vndk.apex" apex_payload.img > "$work/vndk.img"
mount -t erofs -o loop,ro "$assets/stock-system.img" "$work/system"
mount -t erofs -o loop,ro "$assets/stock-vendor.img" "$work/vendor"
mount -t ext4 -o loop,ro,noload <WSL_HOME>/skyward-apex-inspect.jbrGHw/runtime.img "$work/runtime"
mount -o loop,ro "$work/vndk.img" "$work/vndk"
for suffix in security.keymint-service-qti gatekeeper@1.0-service-qti; do
    printf '\n%s\n' "$suffix"
    binary="$work/vendor/bin/hw/android.hardware.$suffix"
    for setup in stock replacement; do
        if [[ $setup == stock ]]; then
            linker="$recovery/diag-linker64"
            paths="$work/vendor/lib64:$recovery/root/system/lib64:$work/vndk/lib64"
        else
            linker="$work/runtime/bin/linker64"
            paths="$work/runtime/lib64/bionic:$work/vendor/lib64:$work/vndk/lib64:$work/system/system/lib64"
        fi
        if qemu-aarch64 -L "$recovery/root" -E "LD_LIBRARY_PATH=$paths" "$linker" --list "$binary" > "$work/$setup-$suffix.log" 2>&1; then
            printf '%s: linked, %s libraries\n' "$setup" "$(grep -c ' => ' "$work/$setup-$suffix.log")"
        else
            printf '%s: failed\n' "$setup"
            grep -E 'CANNOT LINK|cannot locate' "$work/$setup-$suffix.log" || cat "$work/$setup-$suffix.log"
        fi
    done
done
printf 'Complete logs: %s\n' "$work"

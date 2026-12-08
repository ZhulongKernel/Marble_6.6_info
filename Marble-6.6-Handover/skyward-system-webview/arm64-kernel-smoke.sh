#!/usr/bin/env bash
set -euo pipefail

here=$(dirname "$(realpath -e "$0")")

case ${1:-} in
    prepare)
        if [ "$#" -ne 6 ]; then
            echo "Usage: $0 prepare KERNEL_OUT BUSYBOX NAMESPACE_PROBE PRODUCT_AUDIT INITRAMFS"
            exit 2
        fi
        kernel=$2
        busybox=$3
        probe=$4
        audit=$5
        image=$6
        test ! -e "$image"
        test -s "$kernel/arch/arm64/boot/Image"
        grep -qx CONFIG_PID_NS=y "$kernel/.config"
        for binary in "$busybox" "$probe"; do
            readelf -h "$binary" | grep -q 'Machine:.*AArch64'
            if readelf -l "$binary" | grep -q 'INTERP'; then
                printf 'Early guest binary is dynamically linked: %s\n' "$binary" >&2
                exit 2
            fi
        done

        staging=$(mktemp -d)
        trap 'rm -r -- "$staging"' EXIT
        mkdir "$staging"/{bin,data,dev,modules,proc,product,skyward,sys}
        install -m 0755 "$busybox" "$staging/bin/busybox"
        install -m 0755 "$probe" "$staging/bin/namespace-probe"
        tr -d '\r' < "$here/arm64-kernel-smoke-init.sh" > "$staging/init"
        chmod 0755 "$staging/init"
        printf '# Skyward isolation probe in the offline kernel smoke VM\n' > "$staging/skyward/device.toml"
        python3 - "$audit" > "$staging/official-product.sha256" <<'PY'
import json
from pathlib import Path, PurePosixPath
import re
import sys

audit = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8-sig"))
for name in ("webview", "trichrome"):
    entry = audit[name]
    path = PurePosixPath(entry["path"])
    assert re.fullmatch(r"[0-9a-f]{64}", entry["sha256"])
    assert path.is_absolute() and path.parts[:3] == ("/", "product", "app")
    assert ".." not in path.parts
    print(entry["sha256"], " " + str(path).lstrip("/"))
PY
        # The two virtio PCI transport libraries must precede the transport driver.
        for module in drivers/virtio/virtio_pci_modern_dev drivers/virtio/virtio_pci_legacy_dev \
                      drivers/virtio/virtio_pci drivers/block/virtio_blk; do
            install -m 0644 "$kernel/$module.ko" "$staging/modules/"
            printf '%s\n' "${module##*/}" >> "$staging/modules/load-order"
        done
        (cd "$staging" && find . -print0 | sort -z | cpio --null -o -H newc --owner=0:0 --quiet) |
            gzip -n > "$image"
        gzip -t "$image"
        ;;
    run)
        if [ "$#" -ne 6 ]; then
            echo "Usage: $0 run QEMU_SYSTEM_AARCH64 IMAGE INITRAMFS PRODUCT_IMAGE LOG"
            exit 2
        fi
        qemu=$2
        image=$3
        ramdisk=$4
        product=$5
        log=$6
        if ! command -v "$qemu" >/dev/null; then
            echo "ARM64 system emulator unavailable: $qemu" >&2
            exit 127
        fi
        test -f "$image" && test -f "$ramdisk" && test -f "$product"
        # Use QEMU TCG and a read-only raw disk. Do not expose USB, network or user storage.
        timeout 480s "$qemu" -nodefaults -machine virt,accel=tcg,gic-version=3 \
            -cpu cortex-a57 -smp 2 -m 2048 -display none -serial stdio -monitor none \
            -no-reboot -nic none -kernel "$image" -initrd "$ramdisk" \
            -append 'console=ttyAMA0 rdinit=/init panic=5 skyward_webview_kernel_smoke=1' \
            -drive "file=$product,format=raw,if=none,id=officialproduct,readonly=on" \
            -device virtio-blk-pci,drive=officialproduct 2>&1 | tr -d '\r' | tee "$log"
        grep -Fxq SKYWARD_ARM64_KERNEL_SMOKE_PASS "$log"
        ;;
    *)
        echo "Usage: $0 {prepare|run} ..."
        exit 2
        ;;
esac

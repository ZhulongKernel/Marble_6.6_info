#!/usr/bin/env bash
set -euo pipefail
checks=$(cd "$(dirname "$0")" && pwd -P)
base=$(realpath "$checks/../../marble-66-analysis-20261115")
work=$(mktemp -d /var/tmp/marble-hypert-resize.XXXXXX)
loop=
cleanup() {
    if [[ -n "$loop" ]]; then losetup -d "$loop"; fi
    rm -f -- "$work/super.img"
    rmdir "$work"
}
trap cleanup EXIT
prefix=${2:-"$checks/hypert-readonly/super-metadata-prefix.bin"}
dd if="$prefix" of="$work/super.img" bs=4096 count=1024 status=none
truncate -s 9663676416 "$work/super.img"
loop=$(losetup --find --show "$work/super.img")
loop_minor=${loop#/dev/loop}
tool="$base/anykernel3-source/verified/tools/lptools_static"
export loop_minor tool
export new_size=${1:?pass the verified vendor_dlkm size}
export old_size=${3:-28925952}
unshare --mount --pid --fork --mount-proc sh -eu -c '
    ulimit -c 0
    mount -t tmpfs -o size=4M tmpfs /dev
    mknod -m 666 /dev/null c 1 3
    mknod -m 666 /dev/urandom c 1 9
    mkdir -p /dev/block/by-name
    mknod -m 600 /dev/block/by-name/super b 7 "$loop_minor"
    free_before=$(qemu-arm "$tool" free | awk "\$1 == \"Free\" {print \$3}")
    qemu-arm "$tool" resize vendor_dlkm_a "$new_size"
    free_after=$(qemu-arm "$tool" free | awk "\$1 == \"Free\" {print \$3}")
    test "$((free_before - free_after))" = "$((new_size - old_size))"
    qemu-arm "$tool" resize vendor_dlkm_a "$old_size"
    free_restored=$(qemu-arm "$tool" free | awk "\$1 == \"Free\" {print \$3}")
    test "$free_restored" = "$free_before"
    printf "Free before: %s\nFree after: %s\nFree restored: %s\n" "$free_before" "$free_after" "$free_restored"
'
echo "PASS profile resize and restore: $new_size -> $old_size"

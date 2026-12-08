#!/bin/bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
root=${here%/*}
tool="$root/anykernel3-source/verified/tools/lptools_static"
libs="$root/source-build/lpmake-libs"
scratch=$(mktemp -d /var/tmp/marble-card-lp.XXXXXX)
name=marble_cardzip_fixture_vendor_dlkm_a
! dmsetup info "$name" >/dev/null 2>&1
LD_LIBRARY_PATH="$libs" "$libs/lpmake" --metadata-size 65536 --metadata-slots 3 --device super:67108864 \
    --group qti_dynamic_partitions_a:50331648 --group qti_dynamic_partitions_b:50331648 \
    --partition system_a:readonly:4194304:qti_dynamic_partitions_a \
    --partition vendor_a:readonly:8388608:qti_dynamic_partitions_a \
    --partition "$name:readonly:4194304:qti_dynamic_partitions_a" \
    --partition system_b:readonly:0:qti_dynamic_partitions_b --virtual-ab \
    --force-full-image --output "$scratch/super.img"
loop=$(losetup --find --show "$scratch/super.img")
cleanup() {
    dmsetup remove "$name" >/dev/null 2>&1 || true
    losetup --detach "$loop"
    rm -f "$scratch/super.img"
    rmdir "$scratch"
}
trap cleanup EXIT
number=${loop#/dev/loop}
major=$(awk '$2 == "device-mapper" { print $1 }' /proc/devices)
export tool name number major
unshare -mp --fork bash -eu -o pipefail -c '
    mount --make-rprivate /
    mount -t tmpfs -o size=4M tmpfs /dev
    mkdir -p /dev/block/by-name /dev/block/mapper/by-uuid
    mknod -m 666 /dev/null c 1 3
    mknod -m 666 /dev/urandom c 1 9
    mknod -m 600 /dev/device-mapper c 10 236
    mknod -m 600 /dev/block/by-name/super b 7 "$number"
    for num in $(seq 0 31); do mknod -m 600 "/dev/block/dm-$num" b "$major" "$num"; done
    (
        while :; do
            for node in /sys/block/dm-*; do
                test -r "$node/dm/name" || continue
                test "$(cat "$node/dm/name")" = "$name" || continue
                uuid=$(cat "$node/dm/uuid")
                dm=${node##*/}
                ln -sf "../../$dm" "/dev/block/mapper/by-uuid/$uuid"
                ln -sf "../$dm" "/dev/block/mapper/$name"
            done
            sleep 0.05
        done
    ) &
    watcher=$!
    trap "kill $watcher 2>/dev/null || true" EXIT
    lp() { timeout 25 qemu-arm "$tool" "$@"; }
    before=$(lp free)
    for bytes in 6291456 4194304; do
        lp resize "$name" "$bytes"
        lp map "$name"
        test "$(blockdev --getsize64 "/dev/block/mapper/$name")" = "$bytes"
        test "$(blockdev --getro "/dev/block/mapper/$name")" = 0
        lp unmap "$name"
    done
    test "$(lp free)" = "$before"
'
printf '%s\n' 'PASS packaged lptools map, grow, remap and restore size'

#!/bin/sh
set -eu
BASE=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
WORK=$BASE/recovery-flash-incremental-20261116
REC=$WORK/recovery-fixture
LIBS=$BASE/source-build/lpmake-libs
IMG=$WORK/synthetic-map-super.img
NAME=codex_marble_test_vendor_a
! dmsetup info "$NAME" >/dev/null 2>&1
if [ ! -e "$IMG" ]; then
 LD_LIBRARY_PATH="$LIBS" "$LIBS/lpmake" --metadata-size 65536 --metadata-slots 3 --super-name super --device super:67108864 --group qti_dynamic_partitions_a:50331648 --partition system_a:readonly:4194304:qti_dynamic_partitions_a --partition "$NAME:readonly:8388608:qti_dynamic_partitions_a" --virtual-ab --force-full-image --output "$IMG"
fi
LOOP=$(losetup --find --show "$IMG")
cleanup() { dmsetup remove "$NAME" >/dev/null 2>&1 || true; losetup --detach "$LOOP"; }
trap cleanup EXIT
TASK_LOOP_MINOR=${LOOP#/dev/loop}; TASK_DM_MAJOR=$(awk '$2=="device-mapper" {print $1}' /proc/devices)
case "$TASK_LOOP_MINOR:$TASK_DM_MAJOR" in *[!0-9:]*|:*|*:) exit 1;; esac
export TASK_LOOP_MINOR TASK_DM_MAJOR TASK_WORK="$WORK" TASK_NAME="$NAME"
unshare -m sh -eu -c '
 mount -t tmpfs -o size=4M tmpfs /dev
 mknod -m 666 /dev/null c 1 3
 mknod -m 666 /dev/urandom c 1 9
 mknod -m 600 /dev/device-mapper c 10 236
 mkdir -p /dev/block/by-name /dev/block/mapper/by-uuid
 mknod -m 600 /dev/block/by-name/super b 7 "$TASK_LOOP_MINOR"
 i=0; while [ "$i" -lt 16 ]; do mknod -m 600 /dev/block/dm-$i b "$TASK_DM_MAJOR" "$i"; i=$((i+1)); done
 REC=$TASK_WORK/recovery-fixture
 # Emulate only ueventd symlinks for our uniquely named test mapping.
 (
  while :; do
   for p in /sys/block/dm-*; do
    [ -r "$p/dm/name" ] || continue
    read -r name < "$p/dm/name"; [ "$name" = "$TASK_NAME" ] || continue
    read -r uuid < "$p/dm/uuid"; minor=${p##*/}
    ln -sf "../../$minor" "/dev/block/mapper/by-uuid/$uuid"
    ln -sf "../$minor" "/dev/block/mapper/$name"
   done
   sleep 0.05
  done
 ) &
 watcher=$!
 trap "kill $watcher 2>/dev/null || true" EXIT
 timeout 25 qemu-aarch64 -strace -E LD_LIBRARY_PATH="$REC/system/lib64" "$REC/system/bin/linker64" "$REC/system/bin/lptools" map "$TASK_NAME" 2>"$TASK_WORK/lptools-map-strace.log"
 test "$(blockdev --getsize64 "/dev/block/mapper/$TASK_NAME")" = 8388608
 timeout 25 qemu-aarch64 -E LD_LIBRARY_PATH="$REC/system/lib64" "$REC/system/bin/linker64" "$REC/system/bin/lptools" unmap "$TASK_NAME"
'
echo 'RECOVERY_LPTOOLS_MAP_UNMAP_SYNTHETIC_PASS'

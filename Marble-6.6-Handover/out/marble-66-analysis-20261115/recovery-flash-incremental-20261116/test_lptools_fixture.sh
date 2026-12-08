#!/bin/sh
set -eu
BASE=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
WORK=$BASE/recovery-flash-incremental-20261116
REC=$WORK/recovery-fixture
LIBS=$BASE/source-build/lpmake-libs
IMG=$WORK/synthetic-super.img
if [ ! -e "$IMG" ]; then
 LD_LIBRARY_PATH="$LIBS" "$LIBS/lpmake" --metadata-size 65536 --metadata-slots 3 --super-name super --device super:67108864 --group qti_dynamic_partitions_a:50331648 --group qti_dynamic_partitions_b:50331648 --partition system_a:readonly:4194304:qti_dynamic_partitions_a --partition vendor_a:readonly:8388608:qti_dynamic_partitions_a --partition vendor_dlkm_a:readonly:4194304:qti_dynamic_partitions_a --partition system_b:readonly:0:qti_dynamic_partitions_b --virtual-ab --force-full-image --output "$IMG"
fi
sync
LOOP=$(losetup --find --show "$IMG")
trap 'losetup --detach "$LOOP"' EXIT
LOOP_MINOR=${LOOP#/dev/loop}
case "$LOOP_MINOR" in *[!0-9]*|'') exit 1;; esac
export TASK_BASE="$BASE" TASK_WORK="$WORK" TASK_REC="$REC" TASK_IMG="$IMG" TASK_LOOP_MINOR="$LOOP_MINOR"
unshare -m sh -eu -c '
  mount -t tmpfs -o size=4M tmpfs /dev
  mknod -m 666 /dev/null c 1 3
  mknod -m 666 /dev/urandom c 1 9
  mkdir -p /dev/block/by-name
  mknod -m 600 /dev/block/by-name/super b 7 "$TASK_LOOP_MINOR"
  qemu-aarch64 -strace -E LD_LIBRARY_PATH="$TASK_REC/system/lib64" "$TASK_REC/system/bin/linker64" "$TASK_REC/system/bin/lptools" resize vendor_a 6291456 2>"$TASK_WORK/lptools-fixture-strace.log"
  qemu-aarch64 -E LD_LIBRARY_PATH="$TASK_REC/system/lib64" "$TASK_REC/system/bin/linker64" "$TASK_REC/system/bin/lptools" resize vendor_dlkm_a 6291456
'

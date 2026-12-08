#!/bin/sh
set -eu
WORK=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/recovery-flash-incremental-20261116
IMG=$WORK/synthetic-super.img
LOOP=$(losetup --find --show --read-only "$IMG")
trap 'losetup --detach "$LOOP"' EXIT
TASK_LOOP_MINOR=${LOOP#/dev/loop}; export TASK_LOOP_MINOR TASK_WORK="$WORK"
unshare -m sh -eu -c '
 mount -t tmpfs -o size=4M tmpfs /dev
 mknod -m 666 /dev/null c 1 3
 mknod -m 666 /dev/urandom c 1 9
 mkdir -p /dev/block/by-name
 mknod -m 600 /dev/block/by-name/super b 7 "$TASK_LOOP_MINOR"
 REC=$TASK_WORK/recovery-fixture
 timeout 15 qemu-aarch64 -E LD_LIBRARY_PATH="$REC/system/lib64" "$REC/system/bin/linker64" "$REC/system/bin/lpdump" /dev/block/by-name/super
'

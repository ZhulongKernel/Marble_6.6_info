#!/bin/sh
set -eu
BASE=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
REC="$BASE/recovery-flash-incremental-20261116/recovery-fixture"
TASK_TMP=$(mktemp -d /tmp/marble-lpfree.XXXXXX)
TASK_LOOP=
cleanup() { [ -z "$TASK_LOOP" ] || losetup -d "$TASK_LOOP"; rm -rf "$TASK_TMP"; }
trap cleanup EXIT
cp "$BASE/recovery-flash-incremental-20261116/synthetic-super.img" "$TASK_TMP/super.img"
before=$(sha256sum "$TASK_TMP/super.img" | cut -d' ' -f1)
TASK_LOOP=$(losetup --find --show "$TASK_TMP/super.img")
TASK_MINOR=${TASK_LOOP#/dev/loop}
export TASK_MINOR REC
unshare -m sh -eu -c '
 mount -t tmpfs -o size=4M tmpfs /dev
 mknod -m 666 /dev/null c 1 3
 mknod -m 666 /dev/urandom c 1 9
 mkdir -p /dev/block/by-name
 mknod -m 600 /dev/block/by-name/super b 7 "$TASK_MINOR"
 qemu-aarch64 -E LD_LIBRARY_PATH="$REC/system/lib64" "$REC/system/bin/linker64" "$REC/system/bin/lptools" free
'
after=$(sha256sum "$TASK_TMP/super.img" | cut -d' ' -f1)
test "$before" = "$after"
echo 'PASS free query did not change synthetic super'

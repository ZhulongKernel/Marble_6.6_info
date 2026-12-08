#!/bin/sh
TASKROOT=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/recovery-flash-incremental-20261116/recovery-fixture
exec qemu-aarch64 -strace -E LD_LIBRARY_PATH="$TASKROOT/system/lib64" "$TASKROOT/system/bin/linker64" "$TASKROOT/system/bin/lptools"

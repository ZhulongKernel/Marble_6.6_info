#!/bin/bash
set -euo pipefail
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit
T=/var/tmp/marble-rpc-loader
python3 "$O/patch-rpc-needed.py"
python3 "$O/prepare-loader.py"
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -fPIC -pie -O2 -Wall -Wextra -Werror \
 -Wl,-e,_start -Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64 \
 -Wl,-z,relro,-z,now,-z,noexecstack -L"$T/namespaces/system" -lc -ldl \
 -o "$T/rootfs/vendor/bin/rpc_link_probe" "$O/rpc_link_probe.c"
mount --bind /proc "$T/rootfs/proc"
trap 'umount "$T/rootfs/proc"' EXIT
chroot "$T/rootfs" /qemu /apex/com.android.runtime/bin/linker64 /vendor/bin/rpc_link_probe 2>&1 | tee "$O/android-loader-test.log"

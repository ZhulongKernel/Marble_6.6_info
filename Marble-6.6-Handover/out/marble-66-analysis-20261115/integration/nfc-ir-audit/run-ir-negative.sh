#!/bin/bash
set -euo pipefail
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ir-audit
T=/var/tmp/marble-ir-lirc-offline
F=$T/rootfs
mkdir -p "$F/vendor/lib64/hw" "$F/vendor/bin"
cp -a /var/tmp/marble-backlight-loader/rootfs/apex /var/tmp/marble-backlight-loader/rootfs/system /var/tmp/marble-backlight-loader/rootfs/linkerconfig "$F/"
cp /var/tmp/marble-backlight-loader/rootfs/qemu "$F/qemu"
cp "$O/stock/lib64/hw/consumerir.qcom.so" "$F/vendor/lib64/consumerir.qcom.so"
cp "$O/../camera-fastrpc-audit/rpc-library-inputs/pixel/lib64/libcutils.so" "$F/system/lib64/libcutils.so"
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -fPIC -pie -O2 -Wall -Wextra -Werror \
 -Wl,-e,_start -Wl,-E -Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64 -Wl,-z,relro,-z,now,-z,noexecstack \
 -L"$F/system/lib64" -lc -ldl -o "$O/ir_android_harness" "$O/ir_android_harness.c"
cp "$O/ir_android_harness" "$F/vendor/bin/ir_android_harness"
mkdir -p "$F/proc"
mount --bind /proc "$F/proc"
trap 'umount "$F/proc"' EXIT
set +e
chroot "$F" /qemu /apex/com.android.runtime/bin/linker64 /vendor/bin/ir_android_harness > "$O/ir-stock-negative.log" 2>&1
result=$?
set -e
cat "$O/ir-stock-negative.log"
test "$result" = 1
grep -F 'valid signal must reach LIRC' "$O/ir-stock-negative.log"
echo 'IR_STOCK_WRONG_PROTOCOL_REPRODUCED'

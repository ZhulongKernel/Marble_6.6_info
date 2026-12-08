#!/bin/bash
set -euo pipefail
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ir-audit
F=/var/tmp/marble-ir-lirc-offline/rootfs
test -f "$F/vendor/bin/ir_android_harness"
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -shared -fPIC -O2 -Wall -Wextra -Werror \
 -mbranch-protection=standard -fvisibility=hidden -Wl,-soname,consumerir.qcom.so -Wl,--build-id=sha1 \
 -Wl,-z,relro,-z,now,-z,noexecstack -Wl,--no-undefined -L"$F/system/lib64" \
 "$O/consumerir_lirc.c" -lc -o "$O/consumerir.qcom.lirc-candidate.so"
cp "$O/consumerir.qcom.lirc-candidate.so" "$F/vendor/lib64/consumerir.qcom.so"
mkdir -p "$F/proc"
mount --bind /proc "$F/proc"
trap 'umount "$F/proc"' EXIT
chroot "$F" /qemu /apex/com.android.runtime/bin/linker64 /vendor/bin/ir_android_harness | tee "$O/ir-candidate-positive.log"
llvm-readelf-21 -h -l -d -s --wide "$O/consumerir.qcom.lirc-candidate.so" > "$O/ir-candidate-elf.txt"
sha256sum "$O/consumerir.qcom.lirc-candidate.so" "$O/consumerir_lirc.c" "$O/ir_android_harness.c" > "$O/ir-candidate-sha256.txt"

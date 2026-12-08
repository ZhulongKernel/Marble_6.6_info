#!/bin/bash
set -euo pipefail
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit
T=/var/tmp/marble-rpc-loader
F=$T/rootfs
bash "$O/build_bridge.sh"
bash "$O/run-android-loader.sh"
mount --bind /proc "$F/proc"
restore() {
 for name in libmrpc_heap.so android.hardware.common-V2-ndk.so; do
  if test -f "$F/vendor/lib64/$name.negative-control"; then
   mv "$F/vendor/lib64/$name.negative-control" "$F/vendor/lib64/$name"
  fi
 done
 umount "$F/proc"
}
trap restore EXIT
for name in libadsprpc.so libcdsprpc.so libsdsprpc.so; do
 clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -fPIC -pie -O2 -Wall -Wextra -Werror \
  -Wl,-e,_start -Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64 \
  -Wl,-z,relro,-z,now,-z,noexecstack -L"$T/namespaces/system" -lc -ldl \
  "-DRPC_TEST_NAME=\"$name\"" -o "$F/vendor/bin/rpc_single_probe" "$O/rpc_link_probe.c"
 chroot "$F" /qemu /apex/com.android.runtime/bin/linker64 /vendor/bin/rpc_single_probe > "$O/android-single-$name.log" 2>&1
done
for name in libmrpc_heap.so android.hardware.common-V2-ndk.so; do
 mv "$F/vendor/lib64/$name" "$F/vendor/lib64/$name.negative-control"
 set +e
 chroot "$F" /qemu /apex/com.android.runtime/bin/linker64 /vendor/bin/rpc_link_probe > "$O/negative-$name.log" 2>&1
 result=$?
 set -e
 mv "$F/vendor/lib64/$name.negative-control" "$F/vendor/lib64/$name"
 if test "$result" != 71; then
  echo "Expected initial RTLD_NOW dependency failure (71), got $result for $name" >&2
  exit 1
 fi
 grep -F "library \"$name\" not found" "$O/negative-$name.log"
done
cp "$O/libmrpc_heap.so" "$O/prepared-rpc/libmrpc_heap.so"
cp "$O/rpc-library-inputs/pixel/lib64/vendor.qti.hardware.dsp-V1-ndk.so" "$O/prepared-rpc/vendor.qti.hardware.dsp-V1-ndk.so"
cp "$O/stock-vndk32-common-V2.so" "$O/prepared-rpc/android.hardware.common-V2-ndk.so"
echo "RPC prepared-artifact positive and missing-dependency negative controls PASS"

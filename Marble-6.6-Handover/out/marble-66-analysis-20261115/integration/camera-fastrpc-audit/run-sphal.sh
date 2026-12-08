#!/bin/bash
set -euo pipefail
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit
T=/var/tmp/marble-rpc-loader
F=$T/rootfs
mkdir -p "$F/system/bin"
python3 - "$O" "$F" <<'PY'
import hashlib,json,pathlib,sys
o,f=map(pathlib.Path,sys.argv[1:])
m=json.loads((o/'prepared-rpc-manifest.json').read_text())
for path,expected in m['artifacts'].items():
 p=f/path.lstrip('/')
 assert hashlib.sha256(p.read_bytes()).hexdigest()==expected['sha256'],path
assert (f/'linkerconfig/ld.config.txt').read_bytes()==(o.parents[1]/'device-test/attempt-4/confirmed-resume-failure-143951Z/ld.config.txt').read_bytes()
print('All six actual prepared ELF bytes and unmodified live namespace config bound to test')
PY
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -fPIC -pie -O2 -Wall -Wextra -Werror -DREQUIRE_SECURE=1 \
 -Wl,-e,_start -Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64 -Wl,-z,relro,-z,now,-z,noexecstack \
 -L"$T/namespaces/system" -lc -ldl -o "$F/system/bin/rpc_sphal_probe" "$O/rpc_sphal_probe.c"
mount --bind /proc "$F/proc"
cleanup(){
 for name in libmrpc_heap.so android.hardware.common-V2-ndk.so; do
  if test -f "$F/vendor/lib64/$name.sphal-negative"; then mv "$F/vendor/lib64/$name.sphal-negative" "$F/vendor/lib64/$name"; fi
 done
 setcap -r "$F/qemu" 2>/dev/null || true
 umount "$F/proc"
}
trap cleanup EXIT
setcap cap_net_bind_service=ep "$F/qemu"
chroot --userspec=65534:65534 "$F" /qemu /apex/com.android.runtime/bin/linker64 /system/bin/rpc_sphal_probe 2>&1 | tee "$O/android-sphal-secure.log"
for name in libmrpc_heap.so android.hardware.common-V2-ndk.so; do
 mv "$F/vendor/lib64/$name" "$F/vendor/lib64/$name.sphal-negative"
 set +e
 chroot --userspec=65534:65534 "$F" /qemu /apex/com.android.runtime/bin/linker64 /system/bin/rpc_sphal_probe > "$O/android-sphal-missing-$name.log" 2>&1
 result=$?
 set -e
 mv "$F/vendor/lib64/$name.sphal-negative" "$F/vendor/lib64/$name"
 test "$result" = 71
 grep -F "library \"$name\" not found" "$O/android-sphal-missing-$name.log"
done
echo 'RPC_SPHAL_SECURE_POSITIVE_AND_NEGATIVE_PASS'

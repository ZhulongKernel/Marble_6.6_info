#!/bin/bash
set -euo pipefail
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/backlight-linker-review
T=/var/tmp/marble-backlight-loader
F=$T/rootfs
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -fPIC -pie -O2 -Wall -Wextra -Werror \
 -Wl,-e,_start -Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64 -Wl,-z,relro,-z,now,-z,noexecstack \
 -L"$T/namespaces/system" -lc -ldl -o "$F/vendor/bin/android_bl_probe" "$O/android_bl_probe.c"
mount --bind /proc "$F/proc"
cleanup(){
 if test -f "$F/vendor/lib64/libmb_blfix.so.negative-control"; then mv "$F/vendor/lib64/libmb_blfix.so.negative-control" "$F/vendor/lib64/libmb_blfix.so"; fi
 setcap -r "$F/qemu" 2>/dev/null || true
 umount "$F/proc"
}
trap cleanup EXIT
printf 0 > "$F/sys/class/backlight/panel0-backlight/brightness"
chroot "$F" /qemu /apex/com.android.runtime/bin/linker64 /vendor/bin/android_bl_probe 2>&1 | tee "$O/android-production.log"
# A capability only on this temporary QEMU copy gives an unprivileged host exec
# AT_SECURE=1, passed into guest auxiliary data. The probe asserts it, rather
# than assuming secure mode from this setup. No network or device call is made.
chmod 0777 "$F/sys/class/mi_display/disp-DSI-0"
printf 0 > "$F/sys/class/backlight/panel0-backlight/brightness"
chmod 0666 "$F/sys/class/backlight/panel0-backlight/brightness" "$F/sys/class/backlight/panel0-backlight/max_brightness"
clang-21 --target=aarch64-linux-android35 -fuse-ld=lld -nostdlib -fPIC -pie -O2 -Wall -Wextra -Werror -DREQUIRE_SECURE=1 \
 -Wl,-e,_start -Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64 -Wl,-z,relro,-z,now,-z,noexecstack \
 -L"$T/namespaces/system" -lc -ldl -o "$F/vendor/bin/android_bl_probe_secure" "$O/android_bl_probe.c"
setcap cap_net_bind_service=ep "$F/qemu"
chroot --userspec=65534:65534 "$F" /qemu /apex/com.android.runtime/bin/linker64 /vendor/bin/android_bl_probe_secure 2>&1 | tee "$O/android-secure-production.log"
mv "$F/vendor/lib64/libmb_blfix.so" "$F/vendor/lib64/libmb_blfix.so.negative-control"
set +e
chroot --userspec=65534:65534 "$F" /qemu /apex/com.android.runtime/bin/linker64 /vendor/bin/android_bl_probe_secure > "$O/android-secure-missing-shim.log" 2>&1
result=$?
set -e
mv "$F/vendor/lib64/libmb_blfix.so.negative-control" "$F/vendor/lib64/libmb_blfix.so"
test "$result" = 71
grep -F 'library "libmb_blfix.so" not found' "$O/android-secure-missing-shim.log"
echo 'BACKLIGHT_SECURE_POSITIVE_AND_MISSING_SHIM_NEGATIVE_PASS'

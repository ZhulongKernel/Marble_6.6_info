#!/system/bin/sh
set -eu
umask 077
PROBE="$1"
PACKAGE="$2"
case "$PROBE" in /tmp/marble-vendor-meta.*) ;; *) exit 91;; esac
test -d "$PROBE"
test "$(id -u)" = 0
test "$(getprop ro.boot.slot_suffix)" = _a
test "$(getprop ro.twrp.boot)" = 1
test -f "$PACKAGE"
trap 'test -z "$(grep -F " $PROBE/" /proc/self/mountinfo)" && rm -rf -- "$PROBE"' EXIT
unzip -q "$PACKAGE" 'runtime/*' 'stage/*' 'tools/busybox' -d "$PROBE"
test ! -f "$PROBE/recipes-fixed.py" || cp "$PROBE/recipes-fixed.py" "$PROBE/stage/recipes.py"
chmod 755 "$PROBE"/runtime/bin/* "$PROBE"/runtime/lib/ld-linux-aarch64.so.1 "$PROBE"/tools/busybox
mkdir "$PROBE/bin" "$PROBE/work"
"$PROBE/tools/busybox" --install -s "$PROBE/bin"
export MARBLE_RUNTIME="$PROBE/runtime"
export PATH="$MARBLE_RUNTIME/bin:$PROBE/bin:/system/bin:/sbin:/vendor/bin:/bin"
printf 'Device probe context\n'
id
df -h /tmp
"$MARBLE_RUNTIME/bin/marble-python" -Bu "$PROBE/probe.py" "$PROBE/work" /dev/block/mapper/vendor_a "$PACKAGE"

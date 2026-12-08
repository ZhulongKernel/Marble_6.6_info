#!/system/bin/sh
# Stage only. The files named in partitions are opened as sources.
set -eu
umask 077
archive=/tmp/Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r26-OFFLINE.zip
test "$(getprop ro.boot.slot_suffix)" = _a
test "$(bootctl get-snapshot-merge-status)" = none
case "$(uname -r)" in 5.10.*) ;; *) exit 1;; esac
test "$(sha256sum "$archive" | cut -d ' ' -f 1)" = 79cc94abfc4aee4b5dd589f57c491329aba653b9b648ac0165ba224909a5df8c
test "$(awk '/^MemAvailable:/ {print $2}' /proc/meminfo)" -ge 12582912
work=$(mktemp -d /tmp/marble-r26-preflight.XXXXXX)
test "$(readlink -f "$work")" = "$work"
case "$work" in /tmp/marble-r26-preflight.??????) ;; *) exit 1;; esac
if ! mount -t tmpfs -o size=10G,mode=0700,nodev,nosuid tmpfs "$work"; then
    rmdir "$work"
    exit 1
fi
cleanup() {
    cd /
    if awk -v root="$work/" 'index($5, root) == 1 {found=1} END {exit !found}' /proc/self/mountinfo; then
        printf '%s\n' "Scratch mount requires cleanup: $work" >&2
    else
        /system/bin/umount "$work" && rmdir "$work"
    fi
}
trap cleanup EXIT
cd "$work"
mkdir bin images state
unzip -p "$archive" tools/busybox >busybox
chmod 700 busybox
./busybox --install -s "$work/bin"
PATH="$work/bin:/system/bin:/sbin:/vendor/bin:/bin"
export PATH
unzip -q "$archive" 'runtime/*' 'stage/*' 'notices/*'
chmod 700 runtime/bin/* runtime/lib/ld-linux-aarch64.so.1
for part in vendor_dlkm vendor dtbo vendor_boot boot recovery vbmeta vbmeta_system system system_ext product odm mi_ext; do
    case "$part" in
        vendor_dlkm|vendor|system|system_ext|product|odm|mi_ext) kind=mapper;;
        *) kind=by-name;;
    esac
    source="/dev/block/$kind/${part}_a"
    test -b "$source"
    size=$(blockdev --getsize64 "$source")
    printf '%s %s %s\n' "$part" "$size" "$source" >>partitions
done
MARBLE_RUNTIME="$work/runtime"
PATH="$MARBLE_RUNTIME/bin:$PATH"
export MARBLE_RUNTIME PATH
marble-python "$work/stage/stage.py" "$archive" nova "$work/partitions" "$work/images" "$work/state"
test -f state/preserve-vbmeta
test ! -e state/avb-disabled
cmp -s images/vbmeta.img /dev/block/by-name/vbmeta_a
printf '\nStaged SHA-256 and lengths\n'
cat state/targets
printf '\nAVB validation\n'
cat state/avb-results
printf '\nPASS r26 Nova with unchanged original vbmeta in 5.10 TWRP\n'

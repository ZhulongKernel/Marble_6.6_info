set -eu
stage=$1
new_vendor=$2
case "$stage" in /tmp/marble-ssgtzd.*) ;; *) exit 2 ;; esac
case "$new_vendor" in *[!0-9a-f]*) exit 2 ;; esac
test "${#new_vendor}" = 64
target=/dev/block/mapper/vendor_a
size=1619030016
old=e38aaea1fc6c97219bfd560afd760e3dbca0651332ac5fa89104bdefeca6b679
image="$stage/vendor_a-ssgtzd-continuation-ab.img"

check_hash() {
    result=$(sha256sum "$1")
    actual=${result%% *}
    test "$actual" = "$2"
    printf '%s  %s\n' "$actual" "$1"
}

match_block() {
    test -b "$target"
    test "$(blockdev --getsize64 "$target")" = "$size"
    real=$(readlink -f "$target")
    sys=/sys/class/block/${real##*/}
    devno=$(cat "$sys/dev")
    test "$(cat "$sys/dm/name")" = vendor_a
}

idle() {
    for mounts in /proc/self/mountinfo /proc/1/mountinfo; do
        awk -v key="$devno" '$3 == key {busy=1} END {exit busy}' "$mounts"
    done
    for holder in "$sys"/holders/*; do test ! -e "$holder"; done
}

snapshot_idle() {
    if command -v bootctl >/dev/null 2>&1; then
        merge=$(timeout 10 bootctl get-snapshot-merge-status 2>/dev/null)
        case "$merge" in none|NONE|'') ;; *) return 1 ;; esac
    fi
    awk '$5 == "/metadata" {found=1} $5 == "/data" {data=1} END {exit !found || data}' /proc/self/mountinfo
    ls -a /metadata >/dev/null
    if test -e /metadata/ota/state; then
        state=$(od -An -tx1 /metadata/ota/state | tr -d ' \n')
        case "$state" in ''|0800|6e6f6e65) ;; *) return 1 ;; esac
    fi
    for marker in /metadata/ota/snapshot-boot /metadata/ota/snapshot-boot-without-slot-switch \
                  /metadata/ota/merge_state /metadata/ota/snapshots/*; do
        test ! -e "$marker" || return 1
    done
    for file in /sys/class/block/dm-*/dm/name; do
        test -r "$file" || continue
        case "$(cat "$file")" in *-cow*|*-snapshot*) return 1 ;; esac
    done
}

test "$(id -u)" = 0
test "$(getprop ro.product.device)" = marble
test "$(getprop ro.boot.slot_suffix)" = _a
test "$(getprop ro.boot.verifiedbootstate)" = orange
test "$(getprop init.svc.recovery)" = running
snapshot_idle
test "$(stat -c %s "$image")" = "$size"
check_hash "$image" "$new_vendor"
check_hash "$stage/lptools" 28f288a0312fecbab4422d3d425d9c973591f92400036a19d9536f7f22299d67
check_hash /dev/block/by-name/vbmeta_a 15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6
match_block
check_hash "$target" "$old"
# Release only the identified Recovery children before the normal unmount.
recovery=$(pidof recovery)
case "$recovery" in ''|*[!0-9]*) exit 3 ;; esac
test "$(readlink "/proc/$recovery/exe")" = /system/bin/recovery
for proc in /proc/[0-9]*; do
    if ! grep -qm1 ' /vendor/' "$proc/maps" 2>/dev/null; then continue; fi
    args=$(tr '\000' ' ' < "$proc/cmdline")
    case "$args" in
        '/vendor/bin/qseecomd '|'/apex/com.android.runtime/bin/linker64 /vendor/bin/ssgtzd '|\
        '/apex/com.android.runtime/bin/linker64 /vendor/bin/hw/android.hardware.security.keymint-service-qti '|\
        '/apex/com.android.runtime/bin/linker64 /vendor/bin/hw/android.hardware.gatekeeper@1.0-service-qti '|\
        '/vendor/bin/hw/android.hardware.boot@1.2-service ') ;;
        *) printf 'Unexpected vendor process: %s\n' "${proc##*/}"; exit 4 ;;
    esac
    test "$(awk '$1=="PPid:" {print $2}' "$proc/status")" = "$recovery"
    printf 'Stopping Recovery child PID %s\n' "${proc##*/}"
    kill -TERM "${proc##*/}"
done
sleep 1
for mountpoint in /vendor/firmware /vendor/firmware_mnt /vendor; do
    if awk -v path="$mountpoint" '$5==path {found=1} END{exit !found}' /proc/self/mountinfo; then
        umount "$mountpoint"
    fi
done
idle
if test "$(blockdev --getro "$target")" = 1; then
    timeout 40 "$stage/lptools" unmap vendor_a
    timeout 40 "$stage/lptools" map vendor_a
fi
match_block
idle
test "$(blockdev --getro "$target")" = 0
check_hash "$target" "$old"
snapshot_idle

echo 'WRITE vendor_a'
dd if="$image" of="$target" bs=1048576
sync
check_hash "$target" "$new_vendor"
echo 'DONE vendor_a readback verified'

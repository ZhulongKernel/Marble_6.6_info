#!/system/bin/sh
set -o pipefail
umask 077
physical=/dev/block/by-name
mapper=/dev/block/mapper
mountinfo=/proc/self/mountinfo
storage=/data/media/0
parts="vendor_dlkm vendor dtbo vendor_boot boot recovery vbmeta_system vbmeta"
fixed="system system_ext product odm mi_ext"
bootstub=META-INF/com/google/android/update-binary
scriptstub=META-INF/com/google/android/updater-script
staging=
pending=
started=no
saved=

ui() { printf 'ui_print %s\nui_print\n' "$1" >"/proc/self/fd/$OUTFD"; }
fail() {
    ui "ERROR: $1"
    if test "$started" = yes; then
        ui "A partition may be partially written. Stay in Recovery."
        test -z "$saved" || ui "Reflash the verified restore ZIP: $saved"
    else
        ui "No partition image or logical layout was written."
    fi
    exit 1
}
cleanup() {
    if test -n "$staging"; then
        for name in $parts; do rm -f "$staging/$name.img"; done
        rmdir "$staging" 2>/dev/null
    fi
    test -z "$pending" || rm -f "$pending"
}
trap cleanup EXIT
sum() {
    hash=$(sha256sum "$1") || return 1
    printf '%s\n' "${hash%% *}"
}
zipsum() {
    hash=$(unzip -p "$1" "$2" | sha256sum) || return 1
    printf '%s\n' "${hash%% *}"
}
size() { test -b "$1" && blockdev --getsize64 "$1"; }
choose() {
    ui "$1"
    shift
    ui "Volume keys move. Power selects. 90 seconds: cancel."
    "$WORK/marble-tool" keys "$OUTFD" /dev/input "$@"
}
logical() {
    case "$1" in vendor|vendor_dlkm|system|system_ext|product|odm|mi_ext) return 0;; esac
    return 1
}
device() {
    if logical "$1"; then
        printf '%s/%s_a\n' "$mapper" "$1"
    else
        printf '%s/%s_a\n' "$physical" "$1"
    fi
}
lp() { timeout 30 "$lptool" "$@"; }
map() {
    where=$(device "$1")
    if logical "$1"; then
        if test "${2:-}" = fresh || ! test -b "$where"; then
            lp map "${1}_a" >&2 || return 1
        fi
        resolved=$(readlink -f "$where") || return 1
        test "$(cat "/sys/class/block/${resolved##*/}/dm/name" 2>/dev/null)" = "${1}_a" || return 1
    fi
    test -b "$where"
}
in_use() {
    resolved=$(readlink -f "$1") || fail "Cannot resolve $1"
    sys="/sys/class/block/${resolved##*/}"
    devno=$(cat "$sys/dev") || fail "Cannot inspect device $1"
    if awk -v key="$devno" '$3 == key { found = 1 } END { exit !found }' "$mountinfo"; then
        return 0
    fi
    test -d "$sys/holders" || fail "Cannot inspect holders for $1"
    for held in "$sys"/holders/*; do
        test ! -e "$held" || return 0
    done
    return 1
}
snapshot_idle() {
    if command -v bootctl >/dev/null 2>&1; then
        status=$(timeout 10 bootctl get-snapshot-merge-status 2>/dev/null)
        case "$status" in
            none) ;;
            '') ;;
            *) return 1;;
        esac
    fi
    # On Skyward, snapshot state is read directly from the mounted stock metadata filesystem.
    metadata=$(readlink -f "$physical/metadata") || return 1
    number=$(cat "/sys/class/block/${metadata##*/}/dev") || return 1
    awk -v key="$number" '$3 == key && $5 == "/metadata" { found = 1 } END { exit !found }' "$mountinfo" || return 1
    ls -a /metadata >/dev/null 2>&1 || return 1
    if test -d /metadata/ota; then
        ls -a /metadata/ota >/dev/null 2>&1 || return 1
    fi
    if test -e /metadata/ota/state; then
        state=$(od -An -tx1 /metadata/ota/state | tr -d ' \n') || return 1
        case "$state" in ''|0800|6e6f6e65) ;; *) return 1;; esac
    fi
    for marker in /metadata/ota/snapshot-boot /metadata/ota/snapshot-boot-without-slot-switch /metadata/ota/merge_state /metadata/ota/snapshots/*; do
        test ! -e "$marker" || return 1
    done
    for dmname in /sys/class/block/dm-*/dm/name; do
        test ! -r "$dmname" && continue
        name=$(cat "$dmname") || return 1
        case "$name" in *-cow*|*-snapshot*|*-user-cow*) return 1;; esac
    done
}
plan() {
    requested=$1
    row=$(awk -v name="$requested" '$1 == name { print; found++ } END { exit found != 1 }' "$WORK/plan.txt") || fail "Bad plan for $requested"
    set -- $row
    test "$1" = "$requested" || fail "Bad plan identity: $requested"
    oldsize=$2
    allowed=$3
    newsize=${4:-}
    rootless=${5:-}
    nova=${6:-}
}
allowed_hash() {
    case ",$allowed," in *,"$1",*) return 0;; esac
    return 1
}
target_hash() {
    case "$variant" in rootless) printf '%s\n' "$rootless";; nova) printf '%s\n' "$nova";; esac
}
originals() {
    for name in $parts $fixed; do
        plan "$name"
        input=$(device "$name")
        test "$(size "$input")" = "$oldsize" || fail "Unsupported source size: $name"
        got=$(sum "$input") || fail "Cannot read source: $name"
        allowed_hash "$got" || fail "Unsupported source hash: $name"
        printf '%s %s %s\n' "$name" "$oldsize" "$got" >>"$WORK/originals"
    done
}
capacity() {
    current=$(size "$(device vendor_dlkm)") || fail "Cannot measure vendor_dlkm"
    lpinfo=$(lp free 2>/dev/null) || fail "Cannot inspect super metadata"
    group=$(printf '%s\n' "$lpinfo" | awk '/^Best group seems to be / {print $6}')
    test "$group" = qti_dynamic_partitions_a || fail "Logical metadata is not slot A"
    free=$(printf '%s\n' "$lpinfo" | awk '$1=="Free" && $2=="space:" {print $3}')
    case "$free" in ''|*[!0-9]*) fail "Cannot measure free group space";; esac
    test "$((current + free))" -ge "$1" || fail "Insufficient logical partition capacity"
}
save_backup() {
    printf 'MARBLE-RESTORE-1 %s _a\n' "$serial" >"$WORK/restore.txt" || fail "Cannot record restore identity"
    awk '$1 !~ /^(system|system_ext|product|odm|mi_ext)$/' "$WORK/originals" >>"$WORK/restore.txt" || fail "Cannot record backup hashes"
    stem="$storage/MarbleKernelBackups/Marble-restore-$(date +%Y%m%d-%H%M%S)-${WORK##*/}"
    pending="$stem.partial"
    for file in "$bootstub" "$scriptstub" LICENSE.AnyKernel3; do
        unzip -p "$ZIPFILE" "$file" >"$WORK/${file##*/}" || fail "Cannot stage $file for backup"
    done
    set -- "$WORK/update-binary" "$bootstub" "$WORK/updater-script" "$scriptstub" \
        "$WORK/LICENSE.AnyKernel3" LICENSE.AnyKernel3 "$WORK/install.sh" install.sh \
        "$WORK/plan.txt" plan.txt "$WORK/marble-tool" tools/marble-tool \
        "$WORK/lptools" tools/lptools "$WORK/zipstore" tools/zipstore "$WORK/restore.txt" restore.txt
    for name in $parts; do
        set -- "$@" "$(device "$name")" "images/$name.img"
    done
    ui "Creating and verifying the restore ZIP. This can take several minutes."
    "$WORK/zipstore" "$pending" "$@" || fail "Cannot create restore ZIP"
    while test "$#" -gt 0; do
        case "$2" in
            images/*)
                part=${2#images/}; part=${part%.img}
                expected=$(awk -v p="$part" '$1 == p { print $3 }' "$WORK/originals");;
            *) expected=$(sum "$1") || fail "Backup source is unreadable: $2";;
        esac
        test -n "$expected" && test "$(zipsum "$pending" "$2")" = "$expected" || fail "Backup readback failed: $2"
        shift 2
    done
    mv "$pending" "$stem.zip" || fail "Cannot publish verified restore ZIP"
    sync || fail "Cannot sync restore ZIP"
    pending=
    saved="$stem.zip"
    ui "Verified restore ZIP: $saved"
}

test "$(id -u)" = 0 || fail "Recovery root required"
test "$(getprop ro.boot.slot_suffix)" = _a || fail "Supported slot: A"
test "$(getprop ro.boot.product.hardware.sku)" = marble || fail "Unsupported hardware SKU"
locked=$(getprop ro.boot.flash.locked)
state=$(getprop ro.boot.vbmeta.device_state)
case "$locked:$state" in 0:|0:unlocked|:unlocked) ;; *) fail "Unlocked bootloader required";; esac
serial=$(getprop ro.boot.serialno)
case "$serial" in ''|*[!A-Za-z0-9_-]*) fail "Cannot confirm the device serial";; esac
test "$(size "$physical/super")" = 9663676416 || fail "Unknown super layout"
for cmd in unzip sha256sum blockdev timeout stat dd readlink awk df od tr; do
    command -v "$cmd" >/dev/null 2>&1 || fail "Recovery command unavailable: $cmd"
done
snapshot_idle || fail "Cannot verify an idle virtual A/B snapshot state"
lptool="$WORK/lptools"
if test -x /system/bin/lptools && test "$(sum /system/bin/lptools)" = 2770fc79668cb38d2967193453f08180192eb72da9a929c890357fddd6fa0dab; then
    lptool=/system/bin/lptools
fi

for name in $parts $fixed; do
    map "$name" || fail "Cannot locate $name"
done
for name in $parts; do
    in_use "$(device "$name")" && fail "Unmount $name in Recovery first"
done
if unzip -p "$ZIPFILE" restore.txt >"$WORK/restore.txt" 2>/dev/null; then
    mode=restore
    IFS= read -r owner <"$WORK/restore.txt"
    test "$owner" = "MARBLE-RESTORE-1 $serial _a" || fail "Restore ZIP belongs to another device or slot"
    for name in $fixed; do
        plan "$name"
        input=$(device "$name")
        test "$(size "$input")" = "$oldsize" && allowed_hash "$(sum "$input")" || fail "Restore base has changed: $name"
    done
    for name in $parts; do
        plan "$name"
        current=$(size "$(device "$name")") || fail "Missing restore target $name"
        case "$name:$current" in "$name:$oldsize"|"$name:$newsize") ;; *) fail "Unsafe restore size $name";; esac
        backup=$(awk -v p="$name" '$1 == p { print; found++ } END { exit found != 1 }' "$WORK/restore.txt") || fail "Missing restore descriptor: $name"
        set -- $backup
        test "$#" = 3 && test "$1" = "$name" && test "$2" = "$oldsize" && allowed_hash "$3" || fail "Invalid restore descriptor: $name"
        printf '%s %s %s\n' "$name" "$2" "$3" >>"$WORK/targets"
    done
    plan vendor_dlkm
    capacity "$oldsize"
    option=$(choose "Restore the eight backed-up partitions?" "Cancel" "Restore this backup") || fail "No restore confirmation"
    test "$option" = 1 || fail "Restore cancelled"
else
    mode=install
    ui "Checking exact HyperOS OS3.0.5.0.VMRCNXM 5.10 partition inputs..."
    originals
    plan vendor_dlkm
    capacity "$newsize"
    option=$(choose "Select a Marble 6.6.144-r1 kernel" "Cancel" "Rootless" "SukiSU Nova") || fail "No kernel selection"
    case "$option" in 1) variant=rootless;; 2) variant=nova;; *) fail "Installation cancelled";; esac
    option=$(choose "Save modified partitions as a one-click restore ZIP?" "Cancel" "Save restore ZIP" "Continue without backup") || fail "No backup selection"
    case "$option" in 1) backup_mode=yes;; 2) backup_mode=no;; *) fail "Installation cancelled";; esac
    for name in $parts; do
        plan "$name"
        printf '%s %s %s\n' "$name" "$newsize" "$(target_hash)" >>"$WORK/targets"
    done
fi

# Restore streams original images, validated before any writes. Install reconstructs signed images first.
if test "$mode" = install; then
    test -d "$storage" && test -w "$storage" || fail "Unlock internal storage in Recovery first"
    awk '$5 == "/data" && $6 ~ /^rw([,]|$)/ { found = 1 } END { exit !found }' "$mountinfo" || fail "Internal storage is not mounted read/write"
    if test "$backup_mode" = yes; then
        test ! -L "$storage/MarbleKernelBackups" && mkdir -p "$storage/MarbleKernelBackups" || fail "Cannot open backup directory"
    fi
    dfree=$(df -Pk "$storage" | awk 'END { print $4 }')
    case "$dfree" in ''|*[!0-9]*) fail "Cannot measure internal storage";; esac
    required=$(awk '{ sum += $2 } END { printf "%.0f\n", int((sum + 1023) / 1024) + 65536 }' "$WORK/targets")
    if test "$backup_mode" = yes; then
        backupkb=$(awk '$1 !~ /^(system|system_ext|product|odm|mi_ext)$/ { sum += $2 } END { printf "%.0f\n", int((sum + 1023) / 1024) + 8192 }' "$WORK/originals")
        required=$((required + backupkb))
    fi
    test "$dfree" -ge "$required" || fail "Internal free space too small. Required: $required KiB"
    staging=$(mktemp -d "$storage/.marble-stage.XXXXXX") || fail "Cannot create staging area"
    while read -r part bytes sha; do
        case "$part" in boot|vbmeta) group=$variant;; *) group=shared;; esac
        ui "Reconstructing and checking $part..."
        unzip -p "$ZIPFILE" "delta/$group/$part" | "$WORK/marble-tool" delta "$(device "$part")" "$staging/$part.img" "$bytes" || fail "Delta failed: $part"
        test "$(sum "$staging/$part.img")" = "$sha" || fail "Reconstructed hash mismatch: $part"
    done <"$WORK/targets"
    if test "$backup_mode" = yes; then save_backup; fi
    option=$(choose "Ready to flash $variant and Skyward r16. Confirm the write." "Cancel" "Flash checked images") || fail "No flash confirmation"
    test "$option" = 1 || fail "Installation cancelled"
else
    while read -r part bytes sha; do
        ui "Checking restore image $part..."
        test "$(zipsum "$ZIPFILE" "images/$part.img")" = "$sha" || fail "Corrupt restore image: $part"
    done <"$WORK/targets"
fi

snapshot_idle || fail "Snapshot state changed during preparation"
for name in $parts; do
    in_use "$(device "$name")" && fail "Unmount $name in Recovery before writing"
done
want=$(awk '$1 == "vendor_dlkm" { print $2 }' "$WORK/targets")
capacity "$want"
started=yes
current=$(size "$(device vendor_dlkm)") || fail "Cannot measure current driver partition"
if test "$current" != "$want"; then
    ui "Resizing vendor_dlkm for the selected images..."
    lp unmap vendor_dlkm_a >&2 || fail "Cannot unmap vendor_dlkm"
    lp resize vendor_dlkm_a "$want" >&2 || fail "Cannot resize vendor_dlkm"
    map vendor_dlkm fresh || fail "Cannot remap vendor_dlkm"
fi
while read -r part bytes sha; do
    output=$(device "$part")
    test "$(size "$output")" = "$bytes" || fail "Wrong destination size: $part"
    if logical "$part" && test "$(blockdev --getro "$output")" != 0; then
        lp unmap "${part}_a" >&2 && map "$part" fresh || fail "Cannot create writable mapping: $part"
        test "$(size "$output")" = "$bytes" || fail "Remap changed size: $part"
    fi
    test "$(blockdev --getro "$output")" = 0 || fail "Destination is read-only: $part"
    in_use "$output" && fail "Destination in use: $part"
    ui "Writing and verifying $part..."
    if test "$mode" = install; then
        dd if="$staging/$part.img" of="$output" bs=1048576 >&2 || fail "Write failed: $part"
    else
        unzip -p "$ZIPFILE" "images/$part.img" | dd of="$output" bs=1048576 >&2 || fail "Restore failed: $part"
    fi
    sync || fail "Cannot sync $part"
    test "$(sum "$output")" = "$sha" || fail "Readback mismatch: $part"
done <"$WORK/targets"
ui "Completed. All written partitions passed readback. No automatic reboot."
exit 0

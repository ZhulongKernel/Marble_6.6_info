#!/system/bin/sh
set -o pipefail
umask 077
physical=/dev/block/by-name
mapper=/dev/block/mapper
mountinfo=/proc/self/mountinfo
storage=/data/media/0
parts="vendor_dlkm vendor dtbo vendor_boot boot recovery vbmeta"
fixed="vbmeta_system system system_ext product odm mi_ext"
bootstub=META-INF/com/google/android/update-binary
scriptstub=META-INF/com/google/android/updater-script
started=no
storage_stage=
pending=
saved=
meta_mounted=no

ui() { printf 'ui_print %s\nui_print\n' "$1" >"/proc/self/fd/$OUTFD"; }
fail() {
    ui "ERROR: $1"
    if test "$started" = yes; then
        ui "Stay in Recovery. Partition writes may be incomplete."
        if test -n "$saved"; then ui "Restore ZIP: $saved"; fi
    else
        ui "No partition image or logical layout was written."
    fi
    exit 1
}
cleanup() {
    if test "$meta_mounted" = yes; then umount "$WORK/metadata" || true; fi
    if test -n "$storage_stage"; then rm -rf -- "$storage_stage"; fi
    if test -n "$pending"; then rm -f -- "$pending"; fi
}
trap cleanup EXIT

mkdir "$WORK/bin" || fail "Cannot create tool path"
"$WORK/busybox" --install -s "$WORK/bin" || fail "Cannot set up portable utilities"
PATH="$WORK/bin:/system/bin:/sbin:/vendor/bin:/bin"
export PATH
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
    "$WORK/marble-tool" volume "$OUTFD" /dev/input "$@"
}
logical() {
    case "$1" in vendor|vendor_dlkm|system|system_ext|product|odm|mi_ext) return 0;; esac
    return 1
}
device() {
    if logical "$1"; then
        printf '%s/%s%s\n' "$mapper" "$1" "$slot"
    else
        printf '%s/%s%s\n' "$physical" "$1" "$slot"
    fi
}
lp() { timeout 40 "$WORK/lptools" "$@"; }
map() {
    where=$(device "$1")
    if logical "$1"; then
        if ! test -b "$where"; then
            lp map "$1$slot" >&2 || return 1
        fi
        resolved=$(readlink -f "$where") || return 1
        test "$(cat "/sys/class/block/${resolved##*/}/dm/name" 2>/dev/null)" = "$1$slot" || return 1
    fi
    test -b "$where"
}
in_use() {
    resolved=$(readlink -f "$1") || fail "Cannot resolve $1"
    sys="/sys/class/block/${resolved##*/}"
    devno=$(cat "$sys/dev") || fail "Cannot inspect $1"
    if awk -v key="$devno" '$3 == key { found = 1 } END { exit !found }' "$mountinfo"; then
        return 0
    fi
    test -d "$sys/holders" || fail "Cannot inspect holders for $1"
    for held in "$sys"/holders/*; do test ! -e "$held" || return 0; done
    return 1
}
metadata_path() {
    meta_number=$(cat "/sys/class/block/${metadata##*/}/dev") || return 1
    if awk -v key="$meta_number" '$3 == key && $5 == "/metadata" { yes = 1 } END { exit !yes }' "$mountinfo"; then
        metaroot=/metadata
    else
        metaroot="$WORK/metadata"
        mkdir "$metaroot" || return 1
        mount -t ext4 -o ro,noload,nosuid,nodev,noexec "$metadata" "$metaroot" || return 1
        meta_mounted=yes
    fi
}
snapshot_idle() {
    if command -v bootctl >/dev/null 2>&1; then
        check=$(timeout 10 bootctl get-snapshot-merge-status 2>/dev/null)
        case "$check" in none|''|NONE) ;; *) return 1;; esac
    fi
    ls -a "$metaroot" >/dev/null 2>&1 || return 1
    if test -e "$metaroot/ota/state"; then
        state=$(od -An -tx1 "$metaroot/ota/state" | tr -d ' \n') || return 1
        case "$state" in ''|0800|6e6f6e65) ;; *) return 1;; esac
    fi
    for marker in "$metaroot"/ota/snapshot-boot "$metaroot"/ota/snapshot-boot-without-slot-switch \
                  "$metaroot"/ota/merge_state "$metaroot"/ota/snapshots/*; do
        test ! -e "$marker" || return 1
    done
    for dmname in /sys/class/block/dm-*/dm/name; do
        test -r "$dmname" || continue
        name=$(cat "$dmname") || return 1
        case "$name" in *-cow*|*-snapshot*|*-user-cow*) return 1;; esac
    done
    return 0
}
capacity() {
    current=$(size "$(device vendor_dlkm)") || fail "Cannot measure vendor_dlkm"
    if test "$current" = "$1"; then return; fi
    info=$(lp free 2>/dev/null) || fail "Cannot inspect super metadata"
    group=$(printf '%s\n' "$info" | awk '/^Best group seems to be / {print $6}')
    case "$group" in qti_dynamic_partitions_a|qti_dynamic_partitions_b) ;; *) fail "Cannot identify Marble logical partition groups";; esac
    free=$(printf '%s\n' "$info" | awk '$1=="Free" && $2=="space:" {print $3}')
    case "$free" in ''|*[!0-9]*) fail "Cannot measure logical capacity";; esac
    # The free command may report the first group. Resize still checks the named partition and its actual group.
    if test "$group" = "qti_dynamic_partitions$slot"; then
        test "$((current + free))" -ge "$1" || fail "Insufficient space in caller slot for driver partition"
    fi
}
save_backup() {
    printf 'MARBLE-DYNAMIC-RESTORE-1 %s %s\n' "$serial" "$slot" >"$WORK/restore.txt"
    stem="$storage/MarbleKernelBackups/Marble-restore-$(date +%Y%m%d-%H%M%S)-${WORK##*/}"
    pending="$stem.partial"
    for file in "$bootstub" "$scriptstub" LICENSE.AnyKernel3; do
        unzip -p "$ZIPFILE" "$file" >"$WORK/${file##*/}" || fail "Cannot stage $file for backup"
    done
    set -- "$WORK/update-binary" "$bootstub" "$WORK/updater-script" "$scriptstub" \
        "$WORK/LICENSE.AnyKernel3" LICENSE.AnyKernel3 "$WORK/install.sh" install.sh \
        "$WORK/marble-tool" tools/marble-tool "$WORK/lptools" tools/lptools \
        "$WORK/zipstore" tools/zipstore "$WORK/busybox" tools/busybox
    for name in $parts; do
        image=$(device "$name")
        oldsize=$(size "$image") || fail "Cannot measure backup $name"
        newsize=$(awk -v p="$name" '$1 == p { print $2 }' "$WORK/targets")
        newsize=${newsize:-$oldsize}
        oldhash=$(sum "$image") || fail "Cannot read backup $name"
        printf '%s %s %s %s\n' "$name" "$oldsize" "$newsize" "$oldhash" >>"$WORK/restore.txt"
        set -- "$@" "$image" "images/$name.img"
    done
    set -- "$@" "$WORK/restore.txt" restore.txt
    ui "Creating a recovery ZIP from the original partitions..."
    "$WORK/zipstore" "$pending" "$@" || fail "Cannot create restore ZIP"
    while test "$#" -gt 0; do
        case "$2" in
            images/*)
                part=${2#images/}; part=${part%.img}
                expected=$(awk -v p="$part" '$1 == p { print $4 }' "$WORK/restore.txt");;
            *) expected=$(sum "$1") || fail "Backup source unavailable: $2";;
        esac
        test -n "$expected" && test "$(zipsum "$pending" "$2")" = "$expected" || fail "Backup readback failed: $2"
        shift 2
    done
    # Keep the temporary archive private until all entries have been verified.
    # Android's shared-storage service must be able to read the published ZIP.
    chmod 0644 "$pending" && mv "$pending" "$stem.zip" && sync || fail "Cannot publish the checked restore ZIP"
    pending=
    saved="$stem.zip"
    ui "Verified restore ZIP: $saved"
}

test "$(id -u)" = 0 || fail "Recovery root required"
slot=$(getprop ro.boot.slot_suffix)
case "$slot" in _a|_b) ;; *) fail "Cannot identify current slot";; esac
sku=$(getprop ro.boot.product.hardware.sku)
if test -z "$sku"; then sku=$(getprop ro.product.device); fi
case "$sku" in marble|marblein) ;; *) fail "Unsupported device $sku";; esac
# Keep the lock guard, but do not require properties that some recoveries omit.
boot_field() {
    awk -v key="$1" '
        {
            row = $0
            sub(/^[ \t]*/, "", row)
            name = row
            sub(/[ \t=].*$/, "", name)
            if (name != key) next
            if (row !~ /^[^ \t=]+[ \t]*=/ || ++n != 1) { bad = 1; exit }
            sub(/^[^=]+=[ \t]*/, "", row)
            sub(/[ \t\r]*$/, "", row)
            if (row ~ /^"[^"]+"$/) row = substr(row, 2, length(row) - 2)
            if (row !~ /^[a-z0-9_-]+$/) { bad = 1; exit }
            value = row
        }
        END { if (bad) exit 2; if (n == 1) print value }
    ' /proc/bootconfig
}
flash_locked=$(getprop ro.boot.flash.locked)
vbmeta_state=$(getprop ro.boot.vbmeta.device_state)
prop_verified=$(getprop ro.boot.verifiedbootstate)
kernel_flash=
kernel_state=
kernel_verified=
if test -r /proc/bootconfig; then
    kernel_flash=$(boot_field androidboot.flash.locked) || fail "Unlocked bootloader required: invalid kernel bootconfig"
    kernel_state=$(boot_field androidboot.vbmeta.device_state) || fail "Unlocked bootloader required: invalid kernel bootconfig"
    kernel_verified=$(boot_field androidboot.verifiedbootstate) || fail "Unlocked bootloader required: invalid kernel bootconfig"
fi
# An explicit lock, unexpected value, or contradiction takes precedence over any positive signal.
case "$flash_locked" in ''|0) ;; *) fail "Unlocked bootloader required: flash lock signal";; esac
case "$vbmeta_state" in ''|unlocked) ;; *) fail "Unlocked bootloader required: vbmeta lock signal";; esac
case "$kernel_flash" in ''|0) ;; *) fail "Unlocked bootloader required: kernel flash lock signal";; esac
case "$kernel_state" in ''|unlocked) ;; *) fail "Unlocked bootloader required: kernel vbmeta lock signal";; esac
case "$prop_verified:$kernel_verified" in
    :|orange:|:orange|orange:orange) ;;
    *) fail "Unlocked bootloader required: conflicting verified boot state";;
esac
case "$flash_locked:$vbmeta_state" in
    0:|0:unlocked|:unlocked) ;;
    :)
        test "$kernel_verified" = orange || fail "Unlocked bootloader required: no kernel orange state"
        ui "Bootloader unlock confirmed from kernel bootconfig (Recovery properties absent)."
        ;;
esac
serial=$(getprop ro.boot.serialno)
case "$serial" in ''|*[!A-Za-z0-9_-]*) fail "Cannot confirm the device serial";; esac
test "$(size "$physical/super")" = 9663676416 || fail "Unexpected Marble super layout"
metadata=$(readlink -f "$physical/metadata") || fail "Cannot locate metadata"
metadata_path && snapshot_idle || fail "Cannot verify idle OTA snapshots"
for name in $parts; do map "$name" || fail "Cannot locate $name$slot"; done
for name in $parts; do
    if in_use "$(device "$name")"; then fail "Unmount $name$slot in Recovery first"; fi
done
ui "Target: current Marble slot $slot"

if unzip -p "$ZIPFILE" restore.txt >"$WORK/restore.txt" 2>/dev/null && test -s "$WORK/restore.txt"; then
    mode=restore
    IFS= read -r owner <"$WORK/restore.txt"
    test "$owner" = "MARBLE-DYNAMIC-RESTORE-1 $serial $slot" || fail "Backup belongs to another device or slot"
    test "$(wc -l <"$WORK/restore.txt")" -eq 8 || fail "Wrong number of restore entries"
    for name in $parts; do
        recorded=$(awk -v p="$name" '$1 == p { print; n++ } END { exit n != 1 }' "$WORK/restore.txt") || fail "Missing restore descriptor: $name"
        read -r pname oldsize newsize oldhash extra <<EOF
$recorded
EOF
        test "$pname" = "$name" && test -z "$extra" || fail "Bad restore descriptor: $name"
        case "$oldsize:$newsize" in *[!0-9:]*) fail "Invalid restore sizes: $name";; esac
        test "${#oldhash}" = 64 || fail "Invalid restore digest: $name"
        case "$oldhash" in *[!0-9a-f]*) fail "Invalid restore digest: $name";; esac
        current=$(size "$(device "$name")") || fail "Cannot measure restore target: $name"
        case "$name:$current" in "$name:$oldsize"|"vendor_dlkm:$newsize") ;; *) fail "Restore size mismatch: $name";; esac
        test "$(zipsum "$ZIPFILE" "images/$name.img")" = "$oldhash" || fail "Corrupt restore entry: $name"
        printf '%s %s %s\n' "$name" "$oldsize" "$oldhash" >>"$WORK/targets"
    done
    option=$(choose "恢复 $slot 槽的七个分区？ / Restore seven original partitions on $slot?" \
        "恢复已校验备份 / Restore verified backup" "取消恢复 / Cancel restore") ||
        fail "恢复选择超时或无法读取按键 / Restore choice timed out or input unavailable"
    test "$option" = up || fail "已取消恢复 / Restore cancelled"
else
    mode=install
    option=$(choose "选择 Marble 6.6 内核 / Select the Marble 6.6 kernel" \
        "裸 GKI / Bare GKI" "SukiSU Nova") ||
        fail "内核选择超时或无法读取按键 / Kernel choice timed out or input unavailable"
    case "$option" in
        up) variant=rootless; variant_label="裸 GKI / Bare GKI";;
        down) variant=nova; variant_label="SukiSU Nova";;
        *) fail "已取消安装 / Installation cancelled";;
    esac
    option=$(choose "生成一键恢复 ZIP？ / Create a one-click restore ZIP?" \
        "备份并继续 / Back up and continue" "跳过备份并继续 / Skip backup and continue") ||
        fail "备份选择超时或无法读取按键 / Backup choice timed out or input unavailable"
    case "$option" in up) backup_mode=yes;; down) backup_mode=no;; *) fail "已取消安装 / Installation cancelled";; esac
    for name in $parts $fixed; do
        map "$name" || fail "Cannot map required partition $name$slot"
        path=$(device "$name")
        bytes=$(size "$path") || fail "Cannot measure $name$slot"
        printf '%s %s %s\n' "$name" "$bytes" "$path" >>"$WORK/partitions"
    done

    ui "Loading portable tools and checking the installed ROM..."
    unzip -q "$ZIPFILE" 'runtime/*' 'stage/*' 'notices/*' -d "$WORK" || fail "Cannot extract patch runtime"
    if test -n "${MARBLE_SHELL:-}"; then
        for entry in marble-python mkfs.erofs lz4 openssl; do
            wrapper="$WORK/runtime/bin/$entry"
            { printf '#!%s\n' "$MARBLE_SHELL"; tail -n +2 "$wrapper"; } >"$WORK/runtime-wrapper" &&
            mv "$WORK/runtime-wrapper" "$wrapper" || fail "Cannot configure shell for $entry"
        done
    fi
    chmod 700 "$WORK/runtime/bin/"* "$WORK/runtime/lib/ld-linux-aarch64.so.1" || fail "Cannot enable patch runtime"
    export MARBLE_RUNTIME="$WORK/runtime"
    PATH="$MARBLE_RUNTIME/bin:$PATH"
    export PATH
    if ! staged_mode=$(marble-python "$WORK/stage/stage.py" "$ZIPFILE" "$variant" "$WORK/partitions" "$WORK" "$WORK" --inspect 2>"$WORK/inspect-error"); then
        while IFS= read -r line; do ui "$line"; done <"$WORK/inspect-error"
        fail "Cannot identify a supported installation path"
    fi
    case "$staged_mode" in
        overwrite|overwrite-vendor)
            required=1835008
            staged_parts="vendor_dlkm vendor_boot boot recovery vbmeta"
            if test "$staged_mode" = overwrite-vendor; then
                vendor_bytes=$(size "$(device vendor)") || fail "Cannot measure vendor for the UFS update"
                required=$((required + (vendor_bytes + 1023) / 1024))
                staged_parts="vendor_dlkm vendor vendor_boot boot recovery vbmeta"
                ui "现场修补 UFS 待机配置 / Updating the installed UFS standby configuration"
            fi
            ui "检测到已迁移的 6.6 槽位 / Detected a migrated 6.6 slot"
            ui "更新 UFS 启动驱动 / Updating UFS first-stage drivers"
            ;;
        full)
            vendor_bytes=$(size "$(device vendor)") || fail "Cannot measure vendor for staging"
            required=$((1572864 + (vendor_bytes + 1023) / 1024))
            staged_parts="$parts"
            ;;
        *) fail "Unknown verified installation mode";;
    esac
    shared="$(readlink -f "$storage")"
    rw_data=no
    if test "$shared" = "$storage" && test -d "$storage" && test -w "$storage" &&
        awk '$5 == "/data" && $6 ~ /^rw([,]|$)/ { yes = 1 } END { exit !yes }' "$mountinfo"; then
        rw_data=yes
    fi
    if test "$rw_data" = yes; then
        writable=$storage
    else
        test "$backup_mode" = no || fail "Unlock and mount internal storage read/write to save a backup"
        writable=/tmp
        free_memory=$(awk '/^MemAvailable:/ {print $2}' /proc/meminfo)
        test "${free_memory:-0}" -ge "$required" || fail "Not enough RAM for staging; mount internal storage read/write"
    fi
    if test "$backup_mode" = yes; then
        backup_dir="$storage/MarbleKernelBackups"
        # Android's shared-storage service needs to traverse directories
        # created by Recovery, including ones left by older installers.
        test ! -L "$backup_dir" && (umask 077; mkdir -p "$backup_dir") &&
            chmod 0755 "$backup_dir" || fail "Cannot prepare shared backup directory"
        for name in $parts; do
            bytes=$(size "$(device "$name")") || fail "Cannot measure $name"
            required=$((required + (bytes + 1023) / 1024))
        done
    fi
    free_storage=$(df -Pk "$writable" | awk 'END { print $4 }')
    test "${free_storage:-0}" -ge "$required" || fail "Need $required KiB of staging/backup space"
    storage_stage=$(mktemp -d "$writable/.marble-stage.XXXXXX") || fail "Cannot create image staging directory"
    if ! marble-python "$WORK/stage/stage.py" "$ZIPFILE" "$variant" "$WORK/partitions" "$storage_stage" "$WORK" --expect "$staged_mode" 2>&1 |
        while IFS= read -r line; do ui "$line"; done
    then
        fail "Staging or AVB verification failed for the current ROM"
    fi
    test "$(awk '{print $1}' "$WORK/targets" | tr '\n' ' ')" = "$staged_parts " ||
        fail "Unexpected verified partition plan"
    if test "$staged_mode" != full; then
        test -f "$WORK/preserve-vbmeta" || fail "Overwrite must preserve the existing vbmeta"
        test "$(awk '$1 == "vendor_dlkm" { print $2 }' "$WORK/targets")" = "$(size "$(device vendor_dlkm)")" ||
            fail "Overwrite must preserve the existing vendor_dlkm size"
    fi
    if test -f "$WORK/preserve-vbmeta"; then
        ui "保留当前槽的验证配置 / Keep the slot's existing disabled AVB configuration"
    elif test -f "$WORK/avb-disabled"; then
        ui "此包将关闭当前槽的 AVB 和 dm-verity / This package disables AVB and dm-verity on the current slot"
    fi
    if test "$backup_mode" = yes; then
        save_backup
    else
        ui "已跳过备份，本次不会生成一键恢复 ZIP / Backup skipped. No restore ZIP will be created."
    fi
    option=$(choose "确认刷入 $slot 槽的 $variant_label、驱动及配套 Skyward？ / Flash the verified kernel, drivers and Skyward on $slot?" \
        "确认刷入 / Flash verified images" "取消刷入 / Cancel installation") ||
        fail "刷入选择超时或无法读取按键 / Flash choice timed out or input unavailable"
    test "$option" = up || fail "已取消安装 / Installation cancelled"
fi

snapshot_idle || fail "OTA snapshot state changed"
preserved_vbmeta=
if test "$mode" = install && test -f "$WORK/preserve-vbmeta"; then
    preserved_vbmeta=$(awk '$1 == "vbmeta" { print $3; n++ } END { exit n != 1 }' "$WORK/targets") ||
        fail "Missing unique vbmeta descriptor"
    test "${#preserved_vbmeta}" = 64 && test "$(sum "$(device vbmeta)")" = "$preserved_vbmeta" ||
        fail "Existing vbmeta changed after staging"
fi
for name in $parts; do
    if in_use "$(device "$name")"; then fail "$name$slot is in use before write"; fi
done
want=$(awk '$1 == "vendor_dlkm" { print $2 }' "$WORK/targets")
case "$want" in ''|*[!0-9]*) fail "Invalid vendor_dlkm size";; esac
capacity "$want"
current=$(size "$(device vendor_dlkm)") || fail "Cannot inspect current driver size"
if test "$current" != "$want"; then
    ui "Resizing vendor_dlkm$slot..."
    lp unmap "vendor_dlkm$slot" >&2 || fail "Cannot unmap vendor_dlkm"
    started=yes
    lp resize "vendor_dlkm$slot" "$want" >&2 || fail "Cannot resize vendor_dlkm"
    map vendor_dlkm || fail "Cannot remap vendor_dlkm"
fi
while read -r part bytes sha; do
    output=$(device "$part")
    test "$(size "$output")" = "$bytes" || fail "Wrong target size for $part"
    if test "$part" = vbmeta && test -n "$preserved_vbmeta"; then
        test "$(sum "$output")" = "$preserved_vbmeta" || fail "Existing vbmeta changed during installation"
        ui "Leaving verified vbmeta unchanged: $part$slot"
        continue
    fi
    if logical "$part" && test "$(blockdev --getro "$output")" != 0; then
        lp unmap "$part$slot" >&2 && map "$part" || fail "Cannot make a writable mapping: $part"
        test "$(size "$output")" = "$bytes" || fail "Remap changed size: $part"
    fi
    test "$(blockdev --getro "$output")" = 0 || fail "Read-only destination $part"
    if in_use "$output"; then fail "$part is in use"; fi
    ui "Writing and verifying $part$slot..."
    started=yes
    if test "$mode" = install; then
        dd if="$storage_stage/$part.img" of="$output" bs=1048576 >&2 || fail "Write failed: $part"
    else
        unzip -p "$ZIPFILE" "images/$part.img" | dd of="$output" bs=1048576 >&2 || fail "Restore failed: $part"
    fi
    sync && test "$(sum "$output")" = "$sha" || fail "Readback mismatch: $part"
done <"$WORK/targets"
ui "Complete. All written partitions passed readback. Slot unchanged."
exit 0


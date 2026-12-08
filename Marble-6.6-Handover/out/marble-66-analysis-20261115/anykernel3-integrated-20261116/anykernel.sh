#!/system/bin/sh
: <<'AK3PROPS'
kernel.string=Marble 6.6 no KPM - audio camera recovery experimental
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
AK3PROPS

umask 077
PATH=/system/bin:/sbin:/vendor/bin:$PATH
export PATH
case "$OUTFD" in ''|*[!0-9]*) exit 1;; esac
ui() { printf 'ui_print %s\nui_print\n' "$1" > "/proc/self/fd/$OUTFD"; }
fail() { ui "ERROR: $1"; ui 'Stay in Recovery after partial writes; use the matching verified backup.'; exit 1; }
sumfile() { set -- $(sha256sum "$1"); echo "$1"; }
sumzip() { set -- $(unzip -p "$ZIPFILE" "images/$1.img" | sha256sum); echo "$1"; }
checksize() { test -b "$1" || fail "Missing block device $1"; test "$(blockdev --getsize64 "$1")" = "$2" || fail "Wrong block size $1"; }
checkblock() { checksize "$1" "$2"; test "$(sumfile "$1")" = "$3" || fail "Unexpected source $1"; }
imgcheck() { test "$(sumzip "$1")" = "$2" || fail "Invalid image $1"; }
ensuremap() { test -b "/dev/block/mapper/$1" || lptools map "$1" || fail "Cannot map $1"; }
test "$(id -u)" = 0 || fail 'Recovery root required'
test "$(getprop ro.boot.slot_suffix)" = _a || fail 'Only slot A is supported'
test "$(getprop ro.boot.product.hardware.sku)" = marble || fail 'Cannot confirm Marble hardware SKU'
serial=$(getprop ro.boot.serialno)
case "$serial" in ''|*[!A-Za-z0-9_-]*) fail 'Cannot confirm serial';; esac
for cmd in unzip sha256sum dd blockdev lptools bootctl timeout grep df; do command -v "$cmd" >/dev/null 2>&1 || fail "Missing $cmd"; done
test "$(sumfile /system/bin/lptools)" = 2770fc79668cb38d2967193453f08180192eb72da9a929c890357fddd6fa0dab || fail 'Unverified Recovery lptools'
checksize /dev/block/by-name/recovery_a 104857600
test "$(blockdev --getsize64 /dev/block/by-name/super)" = 9663676416 || fail 'Wrong super size'
snapshot=$(timeout 15 bootctl get-snapshot-merge-status 2>/dev/null) || fail 'Cannot inspect snapshot state'
test "$snapshot" = none || fail 'Snapshot state not confirmed idle'
grep -q ' /vendor ' /proc/mounts && fail 'Unmount vendor in Recovery first'
grep -q ' /vendor_dlkm ' /proc/mounts && fail 'Unmount vendor_dlkm in Recovery first'

old_boot=a5cabaccd441e3a20712c8bdae99ce64bd9f476a48d0ca075c6ba52869945dda
old_vboot=931ac12c7004359dd999a9879c0ba830a6041feb604cb36c77e854ed5189567c
old_dtbo=fa35b3b3b9299cd20afe52eef80be43ceb4629e0e26029a32e44c5dde1c0c5c3
old_vendor=f0c3b531d76f41ee25eda07e31bed4cff44a16672d2bb285b53d07abf3419f60
old_dlkm=930ed18b8db022f9af7704af3c84919c8412eda2028b9dc0600874a1c6cee9ad
old_rec=5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724
old_vbs=19257a52de8eafe1af783e2ca9e3a98e1a643533e567521bb5721939f9d0dcd5
old_vb=4a62cb3e6c35c198212eedc24408b180150abf4e0a5a2d7d956f6d19b89d1eb3
new_dlkm=853c6348dc15ce2c88000086121cc48041e2f07f57962dbc403fb44cbdc52719
new_rec=172e747187f8f4f997deee6114a6fed574dddb067be45eb3b101b75da50838db
new_vb=bb414aa49471d0b6a0a8299c2f177e75f47c38e0547cefc68c322c4713ddd7d8
for p in vendor_a vendor_dlkm_a; do ensuremap "$p"; done
if test -f restore.serial; then
 mode=restore
 test "$(cat restore.serial)" = "$serial" || fail 'Backup belongs to another device'
 checksize /dev/block/mapper/vendor_a 1615413248
 checksize /dev/block/by-name/boot_a 201326592
 checksize /dev/block/by-name/vendor_boot_a 100663296
 checksize /dev/block/by-name/dtbo_a 25165824
 checksize /dev/block/by-name/vbmeta_system_a 131072
 checksize /dev/block/by-name/vbmeta_a 131072
 current_dlkm=$(blockdev --getsize64 /dev/block/mapper/vendor_dlkm_a) || fail 'Cannot inspect vendor_dlkm size'
 case "$current_dlkm" in 309940224|310988800) ;; *) fail 'Unknown vendor_dlkm size';; esac
 dlkm=$old_dlkm; rec=$old_rec; vb=$old_vb
else
 mode=install
 dlkm=$new_dlkm; rec=$new_rec; vb=$new_vb
 ui 'Checking the exact tested 6.6 source combination...'
 checkblock /dev/block/mapper/vendor_a 1615413248 "$old_vendor"
 checkblock /dev/block/mapper/vendor_dlkm_a 309940224 "$old_dlkm"
 checkblock /dev/block/by-name/boot_a 201326592 "$old_boot"
 checkblock /dev/block/by-name/vendor_boot_a 100663296 "$old_vboot"
 checkblock /dev/block/by-name/dtbo_a 25165824 "$old_dtbo"
 checkblock /dev/block/by-name/recovery_a 104857600 "$old_rec"
 checkblock /dev/block/by-name/vbmeta_system_a 131072 "$old_vbs"
 checkblock /dev/block/by-name/vbmeta_a 131072 "$old_vb"
 lpinfo=$(timeout 15 lptools free 2>/dev/null) || fail 'Cannot inspect dynamic group free space'
 test "$(printf '%s\n' "$lpinfo" | grep -c '^Best group seems to be qti_dynamic_partitions_a$')" = 1 || fail 'Unexpected dynamic partition group'
 lpfree=$(printf '%s\n' "$lpinfo" | awk '$1=="Free" && $2=="space:" {print $3}')
 case "$lpfree" in ''|*[!0-9]*) fail 'Cannot determine dynamic free space';; esac
 test "$lpfree" -ge 1048576 || fail 'Insufficient dynamic group space'
fi
for p in system_a system_ext_a product_a odm_a mi_ext_a; do ensuremap "$p"; done
checkblock /dev/block/mapper/system_a 760135680 9bfefd6b0349ae636e8331d1db190efbb9210c13a5d7fb930dac75601ed6d65e
checkblock /dev/block/mapper/system_ext_a 771301376 716b6a64ccf7fb526f4c5de6837b826915f61348dc1624bd31e2dd1d4ef90ad1
checkblock /dev/block/mapper/product_a 4694753280 084aa0618f37c0b492ad369cc67fb5fa3322476cc231fa35cc313f6b18a24bf9
checkblock /dev/block/mapper/odm_a 40873984 d229e2368ce0569b084656c2f04c4adac5eb49d1ade04b829b7fdbf22cce9973
checkblock /dev/block/mapper/mi_ext_a 196558848 5f3379ae53bc055b0007bd67007dab929c6a96a601b3f60448a9ba0a6ba89a7d
ui 'Verifying all archive images before partition changes...'
imgcheck vendor_dlkm_a "$dlkm"; imgcheck recovery_a "$rec"; imgcheck vbmeta_a "$vb"
if test "$mode" = restore; then
 imgcheck boot_a "$old_boot"; imgcheck vendor_boot_a "$old_vboot"; imgcheck dtbo_a "$old_dtbo"
 imgcheck vendor_a "$old_vendor"; imgcheck vbmeta_system_a "$old_vbs"
fi

if test "$mode" = install; then
 ui 'EXPERIMENTAL: device boot, recovery, camera and sound not yet validated.'
 ui 'Backup contains partitions, not personal data.'
 ui 'Save pre-install images as a one-click recovery ZIP?'
 ui 'Volume UP: save backup. Volume DOWN: continue without backup.'
 ui 'No choice within 90 seconds cancels installation.'
 choice=$(tools/keychoice) || fail 'No backup choice received'
 case "$choice" in
 yes)
  dest=/data/media/0/MarbleKernelBackups
  test -d /data/media/0 && test -w /data/media/0 || fail 'User storage unavailable or locked'
  mkdir -p "$dest" || fail 'Cannot create backup directory'
  free=$(df -Pk "$dest" | awk 'END {print $4}')
  case "$free" in ''|*[!0-9]*) fail 'Cannot determine free storage';; esac
  test "$free" -ge 2700000 || fail 'Insufficient free storage for backup'
  printf '%s\n' "$serial" > restore.serial || fail 'Cannot save backup identity'
  backup="$dest/Marble-restore-${serial}-$(date +%Y%m%d-%H%M%S).zip"
  ui 'Saving pre-install images; this can take several minutes...'
  tools/zipstore "$backup" \
   META-INF/com/google/android/update-binary META-INF/com/google/android/update-binary \
   META-INF/com/google/android/updater-script META-INF/com/google/android/updater-script \
   anykernel.sh anykernel.sh tools/busybox tools/busybox restore.serial restore.serial \
   /dev/block/by-name/boot_a images/boot_a.img \
   /dev/block/by-name/vendor_boot_a images/vendor_boot_a.img \
   /dev/block/by-name/dtbo_a images/dtbo_a.img \
   /dev/block/by-name/recovery_a images/recovery_a.img \
   /dev/block/mapper/vendor_a images/vendor_a.img \
   /dev/block/mapper/vendor_dlkm_a images/vendor_dlkm_a.img \
   /dev/block/by-name/vbmeta_system_a images/vbmeta_system_a.img \
   /dev/block/by-name/vbmeta_a images/vbmeta_a.img || fail "Backup creation failed: $backup"
  savedzip=$ZIPFILE; ZIPFILE=$backup
  imgcheck boot_a "$old_boot"; imgcheck vendor_boot_a "$old_vboot"; imgcheck dtbo_a "$old_dtbo"
  imgcheck recovery_a "$old_rec"; imgcheck vendor_a "$old_vendor"; imgcheck vendor_dlkm_a "$old_dlkm"
  imgcheck vbmeta_system_a "$old_vbs"; imgcheck vbmeta_a "$old_vb"
  for f in META-INF/com/google/android/update-binary META-INF/com/google/android/updater-script anykernel.sh tools/busybox restore.serial; do
   set -- $(unzip -p "$backup" "$f" | sha256sum)
   test "$1" = "$(sumfile "$f")" || fail "Backup component invalid: $f"
  done
  ZIPFILE=$savedzip
  ui "Verified backup: $backup"
  ;;
 no) ui 'Continuing without a recovery ZIP at your choice.';;
 *) fail 'Invalid backup choice';;
 esac
fi

ui 'Updating vendor_dlkm size. Do not interrupt.'
lptools unmap vendor_dlkm_a || fail 'Cannot unmap vendor_dlkm'
if test "$mode" = install; then want_dlkm=310988800; else want_dlkm=309940224; fi
lptools resize vendor_dlkm_a "$want_dlkm" || fail 'Cannot resize vendor_dlkm'
lptools map vendor_dlkm_a || fail 'Cannot remap vendor_dlkm'
checksize /dev/block/mapper/vendor_dlkm_a "$want_dlkm"
writeimg() {
 ui "Writing $1..."
 unzip -p "$ZIPFILE" "images/$1.img" | dd of="$2" bs=1048576 2>/tmp/marble-dd.log || fail "Write failed $1"
 sync || fail 'Sync failed'
 test "$(sumfile "$2")" = "$3" || fail "Readback failed $1"
}
writeimg vendor_dlkm_a /dev/block/mapper/vendor_dlkm_a "$dlkm"
if test "$mode" = restore; then
 checksize /dev/block/mapper/vendor_a 1615413248
 writeimg vendor_a /dev/block/mapper/vendor_a "$old_vendor"
 writeimg boot_a /dev/block/by-name/boot_a "$old_boot"
 writeimg vendor_boot_a /dev/block/by-name/vendor_boot_a "$old_vboot"
 writeimg dtbo_a /dev/block/by-name/dtbo_a "$old_dtbo"
 writeimg vbmeta_system_a /dev/block/by-name/vbmeta_system_a "$old_vbs"
fi
writeimg recovery_a /dev/block/by-name/recovery_a "$rec"
writeimg vbmeta_a /dev/block/by-name/vbmeta_a "$vb"
ui 'Images written and read back. No automatic reboot.'
exit 0

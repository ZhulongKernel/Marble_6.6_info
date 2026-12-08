#!/system/bin/sh
: <<'AK3PROPS'
kernel.string=Marble 6.6 no KPM - restricted experimental build
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
AK3PROPS

# Restricted to the inspected stock image set and the inspected recovery.
# A restore archive contains the exact pre-install blocks and device serial.
umask 077
PATH=/system/bin:/sbin:/vendor/bin:$PATH
export PATH
case "$OUTFD" in ''|*[!0-9]*) exit 1;; esac
ui() { printf 'ui_print %s\nui_print\n' "$1" > "/proc/self/fd/$OUTFD"; }
fail() { ui "ERROR: $1"; ui 'Stay in Recovery. Do not reboot after a partial write.'; exit 1; }
sumfile() { set -- $(sha256sum "$1"); echo "$1"; }
sumzip() { set -- $(unzip -p "$ZIPFILE" "images/$1.img" | sha256sum); echo "$1"; }
requireblock() {
 test -b "$1" || fail "Missing block device $1"
 test "$(blockdev --getsize64 "$1")" = "$2" || fail "Wrong block size $1"
 test "$(sumfile "$1")" = "$3" || fail "Wrong source $1"
}
ensuremap() { test -b "/dev/block/mapper/$1" || lptools map "$1" || fail "Cannot map $1"; }
imgcheck() { test "$(sumzip "$1")" = "$2" || fail "Invalid archive image $1"; }

test "$(id -u)" = 0 || fail 'Recovery root required'
test "$(getprop ro.boot.slot_suffix)" = _a || fail 'Only slot A is supported'
sku=$(getprop ro.boot.product.hardware.sku)
test "$sku" = marble || fail 'Cannot confirm Marble hardware SKU'
serial=$(getprop ro.boot.serialno)
case "$serial" in ''|*[!A-Za-z0-9_-]*) fail 'Cannot confirm device serial';; esac
for cmd in unzip sha256sum dd blockdev lptools bootctl timeout grep df; do
 command -v "$cmd" >/dev/null 2>&1 || fail "Missing $cmd"
done
test "$(sumfile /system/bin/lptools)" = 2770fc79668cb38d2967193453f08180192eb72da9a929c890357fddd6fa0dab || fail 'Unverified Recovery lptools'
requireblock /dev/block/by-name/recovery_a 104857600 5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724
test "$(blockdev --getsize64 /dev/block/by-name/super)" = 9663676416 || fail 'Wrong super size'
snapshot=$(timeout 15 bootctl get-snapshot-merge-status 2>/dev/null) || fail 'Cannot inspect snapshot state'
test "$snapshot" = none || fail 'Snapshot merge is active or unknown'
grep -q ' /vendor ' /proc/mounts && fail 'Unmount vendor in Recovery first'
grep -q ' /vendor_dlkm ' /proc/mounts && fail 'Unmount vendor_dlkm in Recovery first'

stock_boot=46e894b6145f6a59bf265020cf41661d68ef2a8265a5b93591ff03ef8f2bda6f
stock_vboot=f15e0c9c5a0115b9ecf64990f0fde924d67d298ec7caf7474585d5acdc0d4071
stock_dtbo=004fa2f8afaa45b2e1702b913dd09627c6a01dbcad89c5513b2c385e8e50364f
stock_vendor=d55742a96f98b8a5c4be9da23042299d611bface24310624f800112e6a6bbcb0
stock_dlkm=21e8f07084ddf9625ca106fef20cea77eb97a1af5157c9a9ff200f5d3f3a667d
stock_vbs=ade393ada8d10c18319362aa27d751fd9795f4258f1525dcf5f493a8b700c2b3
stock_vb=15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6
new_boot=a5cabaccd441e3a20712c8bdae99ce64bd9f476a48d0ca075c6ba52869945dda
new_vboot=931ac12c7004359dd999a9879c0ba830a6041feb604cb36c77e854ed5189567c
new_dtbo=fa35b3b3b9299cd20afe52eef80be43ceb4629e0e26029a32e44c5dde1c0c5c3
new_vendor=f0c3b531d76f41ee25eda07e31bed4cff44a16672d2bb285b53d07abf3419f60
new_dlkm=930ed18b8db022f9af7704af3c84919c8412eda2028b9dc0600874a1c6cee9ad
new_vbs=19257a52de8eafe1af783e2ca9e3a98e1a643533e567521bb5721939f9d0dcd5
new_vb=4a62cb3e6c35c198212eedc24408b180150abf4e0a5a2d7d956f6d19b89d1eb3

for p in vendor_a vendor_dlkm_a; do ensuremap "$p"; done
if test -f restore.serial; then
 mode=restore
 test "$(cat restore.serial)" = "$serial" || fail 'Backup belongs to another device'
 boot=$stock_boot; vboot=$stock_vboot; dtbo=$stock_dtbo; vendor=$stock_vendor; dlkm=$stock_dlkm; vbs=$stock_vbs; vb=$stock_vb
else
 mode=install
 boot=$new_boot; vboot=$new_vboot; dtbo=$new_dtbo; vendor=$new_vendor; dlkm=$new_dlkm; vbs=$new_vbs; vb=$new_vb
 ui 'Checking OS3.0.5.0 stock partition set...'
 requireblock /dev/block/mapper/vendor_a 1645359104 "$stock_vendor"
 requireblock /dev/block/mapper/vendor_dlkm_a 29564928 "$stock_dlkm"
 requireblock /dev/block/by-name/boot_a 201326592 "$stock_boot"
 requireblock /dev/block/by-name/vendor_boot_a 100663296 "$stock_vboot"
 requireblock /dev/block/by-name/dtbo_a 25165824 "$stock_dtbo"
 requireblock /dev/block/by-name/vbmeta_system_a 131072 "$stock_vbs"
 requireblock /dev/block/by-name/vbmeta_a 131072 "$stock_vb"
fi
# Both versions of AVB metadata cover these unchanged partitions. Do not
# restore a captured stock set onto a subsequently installed different ROM.
for p in system_a system_ext_a product_a odm_a mi_ext_a; do ensuremap "$p"; done
requireblock /dev/block/mapper/system_a 760135680 9bfefd6b0349ae636e8331d1db190efbb9210c13a5d7fb930dac75601ed6d65e
requireblock /dev/block/mapper/system_ext_a 771301376 716b6a64ccf7fb526f4c5de6837b826915f61348dc1624bd31e2dd1d4ef90ad1
requireblock /dev/block/mapper/product_a 4694753280 084aa0618f37c0b492ad369cc67fb5fa3322476cc231fa35cc313f6b18a24bf9
requireblock /dev/block/mapper/odm_a 40873984 d229e2368ce0569b084656c2f04c4adac5eb49d1ade04b829b7fdbf22cce9973
requireblock /dev/block/mapper/mi_ext_a 196558848 5f3379ae53bc055b0007bd67007dab929c6a96a601b3f60448a9ba0a6ba89a7d
ui 'Verifying all archive images before any write...'
imgcheck boot_a "$boot"; imgcheck vendor_boot_a "$vboot"; imgcheck dtbo_a "$dtbo"
imgcheck vendor_a "$vendor"; imgcheck vendor_dlkm_a "$dlkm"
imgcheck vbmeta_system_a "$vbs"; imgcheck vbmeta_a "$vb"

if test "$mode" = install; then
 ui 'Save a one-click recovery ZIP before installation?'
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
  test "$free" -ge 2400000 || fail 'Insufficient free storage for backup'
  printf '%s\n' "$serial" > restore.serial || fail 'Cannot create backup identity'
  backup="$dest/Marble-restore-${serial}-$(date +%Y%m%d-%H%M%S).zip"
  ui 'Backing up original images; this can take several minutes...'
  tools/zipstore "$backup" \
   META-INF/com/google/android/update-binary META-INF/com/google/android/update-binary \
   META-INF/com/google/android/updater-script META-INF/com/google/android/updater-script \
   anykernel.sh anykernel.sh tools/busybox tools/busybox \
   restore.serial restore.serial \
   /dev/block/by-name/boot_a images/boot_a.img \
   /dev/block/by-name/vendor_boot_a images/vendor_boot_a.img \
   /dev/block/by-name/dtbo_a images/dtbo_a.img \
   /dev/block/mapper/vendor_a images/vendor_a.img \
   /dev/block/mapper/vendor_dlkm_a images/vendor_dlkm_a.img \
   /dev/block/by-name/vbmeta_system_a images/vbmeta_system_a.img \
   /dev/block/by-name/vbmeta_a images/vbmeta_a.img || fail "Backup creation failed: $backup"
  savedzip=$ZIPFILE; ZIPFILE=$backup
  imgcheck boot_a "$stock_boot"; imgcheck vendor_boot_a "$stock_vboot"; imgcheck dtbo_a "$stock_dtbo"
  imgcheck vendor_a "$stock_vendor"; imgcheck vendor_dlkm_a "$stock_dlkm"
  imgcheck vbmeta_system_a "$stock_vbs"; imgcheck vbmeta_a "$stock_vb"
  for f in META-INF/com/google/android/update-binary META-INF/com/google/android/updater-script anykernel.sh tools/busybox restore.serial; do
   set -- $(unzip -p "$backup" "$f" | sha256sum)
   test "$1" = "$(sumfile "$f")" || fail "Backup component verification failed: $f"
  done
  ZIPFILE=$savedzip
  ui "Verified backup: $backup"
  ;;
 no) ui 'Continuing without a recovery ZIP at your choice.';;
 *) fail 'Invalid backup choice';;
 esac
fi

ui 'Updating dynamic partition sizes. Do not interrupt.'
lptools unmap vendor_a || fail 'Cannot unmap vendor'
lptools unmap vendor_dlkm_a || fail 'Cannot unmap vendor_dlkm'
if test "$mode" = install; then
 lptools resize vendor_a 1615413248 || fail 'Cannot shrink vendor'
 lptools resize vendor_dlkm_a 309940224 || fail 'Cannot grow vendor_dlkm'
 want_vendor=1615413248; want_dlkm=309940224
else
 lptools resize vendor_dlkm_a 29564928 || fail 'Cannot shrink vendor_dlkm'
 lptools resize vendor_a 1645359104 || fail 'Cannot grow vendor'
 want_vendor=1645359104; want_dlkm=29564928
fi
lptools map vendor_a || fail 'Cannot remap vendor'
lptools map vendor_dlkm_a || fail 'Cannot remap vendor_dlkm'
test "$(blockdev --getsize64 /dev/block/mapper/vendor_a)" = "$want_vendor" || fail 'Wrong vendor mapping'
test "$(blockdev --getsize64 /dev/block/mapper/vendor_dlkm_a)" = "$want_dlkm" || fail 'Wrong vendor_dlkm mapping'
writeimg() {
 ui "Writing $1..."
 unzip -p "$ZIPFILE" "images/$1.img" | dd of="$2" bs=1048576 2>/tmp/marble-dd.log || fail "Write failed $1"
 sync || fail 'Sync failed'
 test "$(sumfile "$2")" = "$3" || fail "Readback failed $1"
}
writeimg vendor_dlkm_a /dev/block/mapper/vendor_dlkm_a "$dlkm"
writeimg vendor_a /dev/block/mapper/vendor_a "$vendor"
writeimg boot_a /dev/block/by-name/boot_a "$boot"
writeimg vendor_boot_a /dev/block/by-name/vendor_boot_a "$vboot"
writeimg dtbo_a /dev/block/by-name/dtbo_a "$dtbo"
writeimg vbmeta_system_a /dev/block/by-name/vbmeta_system_a "$vbs"
writeimg vbmeta_a /dev/block/by-name/vbmeta_a "$vb"
ui 'Images written and verified. No automatic reboot.'
exit 0

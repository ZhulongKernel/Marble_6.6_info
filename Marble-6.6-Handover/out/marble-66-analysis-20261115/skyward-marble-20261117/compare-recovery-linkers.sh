#!/usr/bin/env bash
set -euo pipefail

archive=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
packer=<WSL_HOME>/skyward-target/release/skyward-pack
assets=$(realpath "$1")
system_image=$(realpath "$2")
vendor_image=$(realpath "$3")
for path in "$assets" "$system_image" "$vendor_image"; do
    [[ $(findmnt -T "$path" -no FSTYPE) == ext4 ]]
done

work=$(mktemp -d <WSL_HOME>/skyward-linker-compare.XXXXXX)
recovery="$work/root"
stock="$archive/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img"
mkdir -p "$recovery/system/lib64" "$recovery/linkerconfig" "$work/"{system,vendor,apex}
for dir in system vendor apex; do
    mountpoint="$work/$dir"
    case "$dir" in
        system) mount -t erofs -o loop,ro "$system_image" "$mountpoint" ;;
        vendor) mount -t erofs -o loop,ro "$vendor_image" "$mountpoint" ;;
        apex) mount -t ext4 -o loop,ro,noload "$assets/runtime.img" "$mountpoint" ;;
    esac
done
"$packer" cat "$stock" system/etc/ld.config.txt > "$recovery/linkerconfig/ld.config.txt"
"$packer" cat "$stock" system/bin/linker64 > "$work/diag-linker64"
chmod 0755 "$work/diag-linker64"
"$packer" list "$stock" > "$work/ramdisk.txt"
while IFS= read -r library; do
    "$packer" cat "$stock" "$library" > "$recovery/$library"
done < <(awk '$1 ~ /^100/ && $NF ~ /^system\/lib64\/[^/]+\.so$/ { print $NF }' "$work/ramdisk.txt")

program="$work/system/system/bin/servicemanager"
printf 'DIAG: ramdisk linker and recovery/vendor library paths\n'
set +e
qemu-aarch64 -L "$recovery" -E "LD_LIBRARY_PATH=$recovery/system/lib64:$work/vendor/lib64" \
    "$work/diag-linker64" --list "$program" > "$work/diag.log" 2>&1
diag_status=$?
set -e
cat "$work/diag.log"
printf 'DIAG status: %s\n\n' "$diag_status"

printf 'APEX: Android 15 linker, bionic and installed system libraries\n'
qemu-aarch64 -L "$recovery" -E "LD_LIBRARY_PATH=$work/apex/lib64/bionic:$work/apex/lib64:$work/system/system/lib64" \
    "$work/apex/bin/linker64" --list "$program" | tee "$work/apex.log"
grep -q '/apex/lib64/bionic/libc.so' "$work/apex.log"
grep -q '/system/system/lib64/libbinder.so' "$work/apex.log"
printf 'APEX status: 0\nExt4 evidence directory: %s\n' "$work"

#!/usr/bin/env bash
# Run in a private mount namespace. Official images and APEX payloads are read-only.
set -euo pipefail

out=$(cd "$(dirname "$0")" && pwd -P)
stock=$(realpath "$out/../../../../marble-66-analysis-20261115/stock")
stage=$(mktemp -d <WSL_HOME>/marble-release-clean/r30-keymint-os3.XXXXXXXX)
chmod 0755 "$stage"
mounts=()
cleanup() {
    local index
    for ((index=${#mounts[@]}-1; index>=0; index--)); do
        umount "${mounts[index]}" || return 1
    done
    rm -r -- "$stage"
}
trap cleanup EXIT

attach() {
    local image=$1 path=$2 filesystem options
    filesystem=$(blkid -s TYPE -o value "$image")
    options=ro,loop
    if [ "$filesystem" = ext4 ]; then options+=,noload; fi
    mkdir -p "$path"
    mount -t "$filesystem" -o "$options" "$image" "$path"
    mounts+=("$path")
}

root="$stage/root"
mkdir -p "$root"/{linkerconfig,proc,dev}
touch "$root/qemu-aarch64"
cp -- "$out/r30.system_etc_ld.config.txt" "$root/linkerconfig/ld.config.txt"
attach "$stock/system.img" "$root/mnt/system"
attach "$stock/system_ext.img" "$root/mnt/system_ext"
attach "$stock/vendor.img" "$root/vendor"
attach "$stock/odm.img" "$root/odm"
unzip -p "$root/mnt/system/system/apex/com.android.runtime.apex" apex_payload.img > "$stage/runtime.img"
unzip -p "$root/mnt/system_ext/apex/com.android.vndk.v32.apex" apex_payload.img > "$stage/vndk.img"
attach "$stage/runtime.img" "$root/apex/com.android.runtime"
attach "$stage/vndk.img" "$root/apex/com.android.vndk.v32"
sudo -u zeroarch bash "$out/replay-keymint-linker.sh" "$root" fixed os3

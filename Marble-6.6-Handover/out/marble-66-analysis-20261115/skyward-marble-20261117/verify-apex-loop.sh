#!/usr/bin/env bash
set -euo pipefail

apex=$(realpath "$1")
[[ $(findmnt -T "$apex" -no FSTYPE) == ext4 ]]
read -r offset length < <(python3 - "$apex" <<'PY'
import struct
import sys
import zipfile

with zipfile.ZipFile(sys.argv[1]) as archive:
    payload = archive.getinfo('apex_payload.img')
    assert payload.compress_type == zipfile.ZIP_STORED
    with open(sys.argv[1], 'rb') as image:
        image.seek(payload.header_offset)
        header = image.read(30)
    assert header[:4] == b'PK\x03\x04'
    name_length, extra_length = struct.unpack_from('<HH', header, 26)
    print(payload.header_offset + 30 + name_length + extra_length, payload.file_size)
PY
)

folder=$(mktemp -d <WSL_HOME>/skyward-apex-loop.XXXXXX)
device=
system=
cleanup() {
    if [[ -n "$system" ]]; then
        if mountpoint -q "$system"; then umount "$system"; fi
        rmdir "$system"
    fi
    if mountpoint -q "$folder"; then umount "$folder"; fi
    if [[ -n "$device" ]]; then losetup --detach "$device"; fi
    rmdir "$folder"
}
trap cleanup EXIT
device=$(losetup --find --show --read-only --offset "$offset" --sizelimit "$length" "$apex")
[[ $(blockdev --getro "$device") == 1 ]]
mount -t ext4 -o ro,noload "$device" "$folder"
findmnt -T "$folder" -no SOURCE,FSTYPE,OPTIONS
printf 'ZIP payload offset=%s size=%s\n' "$offset" "$length"
for file in bin/linker64 lib64/bionic/{libc,libm,libdl,libdl_android}.so; do
    test -f "$folder/$file"
    file "$folder/$file"
done
echo 'Stock runtime APEX read-only loop mount passed'

if [[ $# == 2 ]]; then
    system_image=$(realpath "$2")
    [[ $(findmnt -T "$system_image" -no FSTYPE) == ext4 ]]
    system=$(mktemp -d <WSL_HOME>/skyward-apex-system.XXXXXX)
    mount -t erofs -o loop,ro "$system_image" "$system"
    qemu-aarch64 -E "LD_LIBRARY_PATH=$folder/lib64/bionic:$folder/lib64:$system/system/lib64" \
        "$folder/bin/linker64" --list "$system/system/bin/servicemanager"
fi

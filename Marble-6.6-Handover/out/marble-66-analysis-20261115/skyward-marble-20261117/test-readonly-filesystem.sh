#!/usr/bin/env bash
set -euo pipefail
root=$(mktemp -d <WSL_HOME>/skyward-readonly-check.XXXXXX)
image="$root/filesystem.img"
mkdir "$root/view"
truncate -s 32M "$image"
mkfs.ext4 -q -F "$image"
before=$(sha256sum "$image")
mount -t ext4 -o loop,ro,noload "$image" "$root/view"
findmnt --mountpoint "$root/view" -no SOURCE,FSTYPE,OPTIONS
if touch "$root/view/write-must-fail"; then
    echo 'write unexpectedly succeeded' >&2
    exit 1
fi
umount "$root/view"
[[ $(sha256sum "$image") == "$before" ]]
printf 'Read-only mount leaves the backing image unchanged\n'

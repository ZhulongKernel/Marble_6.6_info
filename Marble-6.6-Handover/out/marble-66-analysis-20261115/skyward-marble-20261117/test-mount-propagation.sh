#!/usr/bin/env bash
set -euo pipefail

root=$(mktemp -d <WSL_HOME>/skyward-mount-check.XXXXXX)
trap 'umount -R "$root"; rmdir "$root"' EXIT
mount -t tmpfs tmpfs "$root"
mkdir "$root/old" "$root/park" "$root/new"
mount -t tmpfs tmpfs "$root/old"
mount -t tmpfs tmpfs "$root/park"
mount -t tmpfs tmpfs "$root/new"
mkdir "$root/old/sub" "$root/park/sub" "$root/new/sub"
mount -t tmpfs source "$root/old/sub"
mount --make-shared "$root/park"
mount --move "$root/old/sub" "$root/park/sub"
if mount --move "$root/park/sub" "$root/new/sub"; then
    echo 'expected move out of the shared staging parent to fail' >&2
    exit 1
fi
mount --make-private "$root/park"
mount --move "$root/park/sub" "$root/new/sub"
findmnt --mountpoint "$root/new/sub" -no SOURCE,FSTYPE,PROPAGATION

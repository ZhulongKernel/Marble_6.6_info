#!/usr/bin/env bash
set -euo pipefail

test_binary=$1
test "$(findmnt -n -T "$test_binary" -o FSTYPE)" = ext4
test "$(findmnt -n -T /dev/shm -o FSTYPE)" = tmpfs
# Isolate all fixture mounts from the host mount namespace.
mount --make-rprivate /
fixture=$(mktemp -d /var/tmp/skyward-r19-metadata.XXXXXX)
mkdir "$fixture/backing" "$fixture/metadata"
cleanup() {
    if mountpoint -q "$fixture/metadata"; then umount "$fixture/metadata"; fi
    if [[ -f "$fixture/backing/diagnostic.log" ]]; then rm -- "$fixture/backing/diagnostic.log"; fi
    rmdir "$fixture/backing" "$fixture/metadata" "$fixture"
}
trap cleanup EXIT
mount --bind "$fixture/backing" "$fixture/metadata"
SKYWARD_R19_MOUNT_FIXTURE="$fixture" "$test_binary" --exact logs_survive_metadata_unmount_and_remount
printf '%s\n' "r18 file handle reproduced EBUSY; r19 released the mount and kept the RAM log across remount."

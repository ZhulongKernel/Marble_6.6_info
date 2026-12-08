#!/usr/bin/env bash
set -euo pipefail

base=$1
root=$(mktemp -d /var/tmp/marble-apex-mount.XXXXXX)
mkdir "$root/source" "$root/apex"
cleanup() {
    mountpoint -q "$root/apex" && umount "$root/apex" || true
    mountpoint -q "$root/source" && umount "$root/source" || true
    rmdir "$root/apex" "$root/source" "$root"
}
trap cleanup EXIT

check() {
    local partition=$1 relative=$2 expected=$3
    local source="$root/source/$relative"
    local offset length
    mount -t erofs -o loop,ro,nosuid,nodev,noexec "$base/$partition.img" "$root/source"
    read -r offset length < <(python3 - "$source" <<'PY'
import sys, struct, zipfile
with open(sys.argv[1], "rb") as stream, zipfile.ZipFile(stream) as bundle:
    item = bundle.getinfo("apex_payload.img")
    assert item.compress_type == zipfile.ZIP_STORED
    stream.seek(item.header_offset)
    header = stream.read(30)
    assert header[:4] == b"PK\x03\x04"
    names, extra = struct.unpack_from("<HH", header, 26)
    print(item.header_offset + 30 + names + extra, item.file_size)
PY
    )
    mount -t ext4 -o "loop,ro,noload,offset=$offset,sizelimit=$length" "$source" "$root/apex"
    test -e "$root/apex/$expected"
    if umount "$root/source" 2>"$root/busy"; then
        echo "Archive-backed loop failed to reproduce the busy mount" >&2
        exit 1
    fi
    grep -qi 'busy' "$root/busy"
    rm "$root/busy"
    umount "$root/apex"

    # Pass an anonymous tmpfs file to losetup, the same object lifetime as
    # Skyward's tempfile + LOOP_CONFIGURE path.
    python3 - "$source" "$offset" "$length" "$root/apex" <<'PY'
import os, subprocess, sys, tempfile
source, offset, length, target = sys.argv[1:]
with open(source, "rb") as src, tempfile.TemporaryFile(dir="/dev/shm") as dst:
    src.seek(int(offset))
    left = int(length)
    while left:
        part = src.read(min(left, 1048576))
        assert part
        dst.write(part)
        left -= len(part)
    dst.flush()
    fd = dst.fileno()
    loop = subprocess.check_output(["losetup", "--find", "--show", "--read-only", f"/proc/self/fd/{fd}"],
                                   pass_fds=(fd,), text=True).strip()
    try:
        subprocess.run(["mount", "-t", "ext4", "-o", "ro,noload", loop, target], check=True)
    finally:
        subprocess.run(["losetup", "-d", loop], check=True)
PY
    umount "$root/source"
    test -e "$root/apex/$expected"
    umount "$root/apex"
    printf '%s: archive backing reproduced EBUSY; RAM backing released %s and kept %s readable\n' "$relative" "$partition" "$expected"
}

check system_ext apex/com.android.vndk.v32.apex lib64
check system system/apex/com.android.runtime.apex bin/linker64

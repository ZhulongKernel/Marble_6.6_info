#!/usr/bin/env bash
# Run inside a private mount namespace. Host input images are mounted read-only.
set -euo pipefail

build=<WSL_HOME>/marble-release-clean/skyward-cuttlefish-ci/16968706
support=$(cd "$(dirname "$0")" && pwd -P)
tools=$(realpath "$support/../../../marble-66-analysis-20261115/tools")
super="$build/images/super.img"
read -r offset length < <(PYTHONPATH="$tools" python3 -B - "$super" <<'PY'
from build_super_offline import name, parse
import struct
import sys

with open(sys.argv[1], "rb") as super_image:
    _, _, _, copies = parse(super_image.read(1024**2))
_, table, descriptors = copies[0]
partition_offset, count, partition_size = descriptors[0]
extent_offset, _, extent_size = descriptors[1]
for idx in range(count):
    entry = struct.unpack_from("<36sIIII", table, partition_offset + idx * partition_size)
    if name(entry[0]) == "product_a":
        _, _, first, extents, _ = entry
        assert extents == 1
        sectors, kind, offset, device = struct.unpack_from(
            "<QIQI", table, extent_offset + first * extent_size)
        assert kind == 0 and device == 0 and sectors > 0
        print(offset * 512, sectors * 512)
        break
else:
    raise SystemExit("Cuttlefish product_a not found")
PY
)
stage=$(mktemp -d "$build/lab-tools/fixture.XXXXXXXX")
cleanup() {
    if mountpoint -q "$stage/product"; then umount "$stage/product"; fi
    rm -r -- "$stage"
}
trap cleanup EXIT
mkdir -p "$stage/product" "$stage/files/apps"
fs=$(blkid -p -O "$offset" -S "$length" -s TYPE -o value "$super")
options="ro,loop,offset=$offset,sizelimit=$length"
if [ "$fs" = ext4 ]; then options+=,noload; fi
mount -t "$fs" -o "$options" "$super" "$stage/product"
for app in "$stage/product/app"/*; do
    test ! -d "$app" || mkdir "$stage/files/apps/${app##*/}"
done
mkdir "$stage/files/apps/WebViewGoogle64" "$stage/files/apps/TrichromeLibrary64"
install -m 0644 "$support/cuttlefish-lab/guest-framework-res.apk" "$stage/files/framework-res.apk"
truncate -s 64M "$stage/framework-fixture.ext4"
mkfs.ext4 -q -F -d "$stage/files" "$stage/framework-fixture.ext4"
for node in /framework-res.apk /apps "$stage/files/apps"/*; do
    if [[ "$node" == "$stage/files/apps/"* ]]; then node="/apps/${node##*/}"; fi
    debugfs -w -R "ea_set $node security.selinux u:object_r:system_file:s0" "$stage/framework-fixture.ext4"
done
chown 1000:991 "$stage/framework-fixture.ext4"
chmod 0644 "$stage/framework-fixture.ext4"
mv -T -- "$stage/framework-fixture.ext4" "$build/lab-tools/framework-fixture.ext4"

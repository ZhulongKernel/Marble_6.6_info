#!/bin/bash
set -Eeuo pipefail
b=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
p="$b/marble-dynamic-cardzip"
d="$b/yarp-nova-install-20261120-123759"
w=$(mktemp -d /var/tmp/marble-yarp-loop-check.XXXXXX)
test "$(findmnt -n -o FSTYPE -T "$w")" = ext4
trap 'test -d "$w" && test "$(realpath "$w")" = "$w" && rm -rf --one-file-system -- "$w"' EXIT
python3 -Bu - "$p" "$w" <<'PY'
from pathlib import Path
import sys, zipfile
p,w=map(Path,sys.argv[1:])
with zipfile.ZipFile(p/'Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-VERIFIED.zip') as package:
    for n in package.namelist():
        if n.startswith(('runtime/', 'stage/')) or n=='tools/busybox':
            package.extract(n,w)
for f in (w/'runtime/bin').iterdir():
    raw=f.read_bytes()
    if raw.startswith(b'#!/system/bin/sh'):
        f.write_bytes(raw.replace(b'#!/system/bin/sh',b'#!/bin/sh',1))
    f.chmod(0o700)
(w/'runtime/lib/ld-linux-aarch64.so.1').chmod(0o700)
(w/'tools/busybox').chmod(0o700)
(w/'stage/stage.py').write_bytes((p/'stage.py').read_bytes())
PY
cp "$d/test-android-loop.py" "$w/stage/"
mkdir "$w/fs" "$w/applets"
printf 'Marble YARP readback fixture\n' > "$w/expected.txt"
cp "$w/expected.txt" "$w/fs/expected.txt"
"$b/erofs-tools/root/usr/bin/mkfs.erofs" --quiet "$w/sample.img" "$w/fs"
"$w/tools/busybox" --install -s "$w/applets"
export WSL_LOOP_FIXTURE="$w"
unshare -m --fork bash -euo pipefail -c '
    w="$WSL_LOOP_FIXTURE"
    mount --make-rprivate /
    mount -t tmpfs -o size=4m tmpfs /dev
    mkdir /dev/block
    mknod /dev/null c 1 3
    mknod /dev/zero c 1 5
    mknod /dev/urandom c 1 9
    mknod /dev/loop-control c 10 237
    for v in /sys/class/block/loop[0-9]*/dev; do
        name=$(basename "$(dirname "$v")")
        IFS=: read -r major minor < "$v"
        mknod "/dev/block/$name" b "$major" "$minor"
    done
    export PATH="$w/applets:$PATH"
    export MARBLE_RUNTIME="$w/runtime"
    "$w/runtime/bin/marble-python" -Bu "$w/stage/test-android-loop.py" "$w"
'


#!/bin/bash
set -Eeuo pipefail
b=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
p="$b/marble-dynamic-cardzip"
d="$b/yarp-nova-install-20261120-123759"
w=$(mktemp -d /var/tmp/marble-yarp-loop-package.XXXXXX)
test "$(findmnt -n -o FSTYPE -T "$w")" = ext4
trap 'test -d "$w" && test "$(realpath "$w")" = "$w" && rm -rf --one-file-system -- "$w"' EXIT
name=Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-OFFLINE.zip
python3 -Bu "$d/repack-android-loop.py" "$p/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-VERIFIED.zip" \
    "$w/$name" "$p/stage.py" | tee "$d/loop-package.log"
python3 -Bu "$p/verify-installer.py" "$w/$name" | tee "$d/loop-installer-fixture.log"
test "$(grep -c '^PASS ' "$d/loop-installer-fixture.log")" = 11
test ! -e "$p/$name" && test ! -e "$p/$name.partial"
hash=$(sha256sum "$w/$name" | awk '{print $1}')
cp -- "$w/$name" "$p/$name.partial"
printf '%s  %s\n' "$hash" "$p/$name.partial" | sha256sum -c -
mv -- "$p/$name.partial" "$p/$name"
printf '%s  %s\n' "$hash" "$name" >"$p/SHA256SUMS-loop"
(cd "$p" && sha256sum -c SHA256SUMS-loop)


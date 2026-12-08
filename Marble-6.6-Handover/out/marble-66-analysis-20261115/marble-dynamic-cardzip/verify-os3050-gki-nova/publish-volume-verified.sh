#!/bin/bash
set -Eeuo pipefail
p=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/marble-dynamic-cardzip
d="$p/verify-os3050-gki-nova"
w=/var/tmp/marble-os3050-verify.HCHkhJ
name=Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-VERIFIED.zip
expected=12730bcff40f78f62fc9219ed7eacdd3f30e1d975cf67354543ba320435b2af2
test "$(realpath "$w")" = "$w"
for v in rootless nova; do
    test "$(<"$d/$v.done")" = PASS && test "$(<"$d/$v.cleaned")" = PASS
    test -s "$d/validated-$v-layout.json" && test -s "$d/$v-avb.log"
done
test "$(grep -c '^PASS ' "$d/installer-fixture-volume.log")" = 11
grep -Fq '"power_key_ignored": true' "$d/volume-evdev.log"
grep -Fq 'Changed ZIP members: install.sh, tools/marble-tool' "$d/repacked-volume.sha256"
test ! -e "$p/$name" && test ! -e "$p/$name.partial"
printf '%s  %s\n' "$expected" "$w/$name" | sha256sum -c -
cp -- "$w/$name" "$p/$name.partial"
printf '%s  %s\n' "$expected" "$p/$name.partial" | sha256sum -c -
mv -- "$p/$name.partial" "$p/$name"
printf '%s  %s\n' "$expected" "$name" >"$p/SHA256SUMS"
(cd "$p" && sha256sum -c SHA256SUMS)
for path in "$w" /var/tmp/marble-volume-evdev-6_gtf207 /var/tmp/marble-volume-evdev-x1mefa_c; do
    if test -d "$path"; then
        test ! -L "$path" && test "$(realpath "$path")" = "$path"
        if findmnt -rn -o TARGET | awk -v p="$path" '$0==p || index($0,p"/")==1 {a=1} END{exit !a}'; then exit 23; fi
        du -skx "$path"
        rm -rf --one-file-system -- "$path"
        test ! -e "$path"
    fi
done
sync
fstrim -v /
df -h /mnt/c


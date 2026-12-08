#!/bin/bash
set -Eeuo pipefail
variant=$1
case "$variant" in rootless|nova) ;; *) exit 2;; esac
b=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
d="$b/marble-dynamic-cardzip/verify-os3050-gki-nova"
w=/var/tmp/marble-os3050-verify.HCHkhJ
test "$(realpath "$w")" = "$w" && test "$(findmnt -n -o FSTYPE -T "$w")" = ext4
test "$(<"$d/$variant.done")" = PASS
test -s "$d/$variant-avb.log" && test -s "$d/$variant-targets.txt"
test ! -e "$w/state-$variant/avb-signing.pem"
python3 -Bu "$d/verify-rebuilt-layout.py" "$b" "$w/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VERIFIED.zip" "$d" "$w" "$variant"
test -s "$d/validated-$variant-layout.json"
for folder in "$w/checked-$variant" "$w/state-$variant"; do
    test -d "$folder" && test ! -L "$folder" && test "$(realpath "$folder")" = "$folder"
    if findmnt -rn -o TARGET | awk -v p="$folder" '$0==p || index($0,p"/")==1 {a=1} END{exit !a}'; then exit 23; fi
    du -skx "$folder"
    rm -rf --one-file-system -- "$folder"
    test ! -e "$folder"
done
sync
fstrim -v /
df -h /mnt/c
printf '%s\n' PASS >"$d/$variant.cleaned"


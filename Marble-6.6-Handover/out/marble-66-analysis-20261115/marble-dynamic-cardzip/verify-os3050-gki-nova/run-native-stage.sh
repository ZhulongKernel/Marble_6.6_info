#!/bin/bash
set -Eeuo pipefail
variant=$1
case "$variant" in rootless|nova) ;; *) exit 2;; esac
base=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
package_dir="$base/marble-dynamic-cardzip"
evidence="$package_dir/verify-os3050-gki-nova"
w=/var/tmp/marble-os3050-verify.HCHkhJ
test "$(realpath "$w")" = "$w"
test "$(findmnt -n -o FSTYPE -T "$w")" = ext4
test -f "$w/verify-runtime/stage/stage.py" && test -f "$w/verify-runtime/partitions"
archive="$w/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VERIFIED.zip"
output="$w/checked-$variant"
if test -d "$output"; then
    test ! -L "$output" && test "$(realpath "$output")" = "$output"
    if findmnt -rn -o TARGET | awk -v p="$output" '$0==p || index($0,p"/")==1 {a=1} END{exit !a}'; then exit 23; fi
    test ! -f "$w/state-$variant/targets"
    rm -rf --one-file-system -- "$output"
fi
mkdir "$output"
mkdir -p "$w/state-$variant" "$w/native-bin"
test ! -f "$w/state-$variant/targets"
cat >"$w/native-bin/mkfs.erofs" <<'CMD'
#!/bin/bash
exec <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/erofs-tools/root/usr/bin/mkfs.erofs --workers=10 "$@"
CMD
chmod 700 "$w/native-bin/mkfs.erofs"
unset MARBLE_PYTHON
export PATH="$w/native-bin:$PATH"
echo "Running packaged stage.py on WSL ext4 using native mkfs.erofs, Python, OpenSSL and LZ4"
"$w/native-bin/mkfs.erofs" -V
python3 -Bu "$w/verify-runtime/stage/stage.py" "$archive" "$variant" \
    "$w/verify-runtime/partitions" "$output" "$w/state-$variant"
cp "$w/state-$variant/avb-results" "$evidence/$variant-avb.log"
cp "$w/state-$variant/targets" "$evidence/$variant-targets.txt"
test ! -e "$w/state-$variant/avb-signing.pem"
echo "$variant full reconstruction and AVB PASS"
printf '%s\n' PASS > "$evidence/$variant.done"


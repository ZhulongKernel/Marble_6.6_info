#!/bin/bash
set -Eeuo pipefail
base=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
evidence="$base/yarp-vendor-metadata-20261120"
pkg="$base/marble-dynamic-cardzip/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip"
variant="$1"
case "$variant" in rootless|nova) ;; *) exit 2;; esac
scratch=$(<"$evidence/wslscratch.txt")
test "$(realpath "$scratch")" = "$scratch"
[[ "$scratch" =~ ^/var/tmp/marble-vendor-meta\.[a-zA-Z0-9]{6}$ ]]
test "$(findmnt -n -o FSTYPE -T "$scratch")" = ext4
mkdir -p "$scratch/stage" "$scratch/bin"
python3 -Bu - "$pkg" "$scratch" <<'PY'
from pathlib import Path
import sys,zipfile
path, target=map(Path,sys.argv[1:])
with zipfile.ZipFile(path) as package:
    for name in package.namelist():
        if name.startswith('stage/'):
            (target/name).write_bytes(package.read(name))
PY
cat > "$scratch/bin/mkfs.erofs" <<'SH'
#!/bin/bash
exec <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/erofs-tools/root/usr/bin/mkfs.erofs --workers=10 "$@"
SH
chmod 700 "$scratch/bin/mkfs.erofs"
unset MARBLE_RUNTIME MARBLE_PYTHON
export PATH="$scratch/bin:$PATH"
output="$scratch/checked-$variant"
state="$scratch/state-$variant"
mkdir "$output" "$state"
printf 'Verify %s on %s with packaged stage and native EROFS\n' "$variant" "$(findmnt -n -o FSTYPE -T "$scratch")"
mkfs.erofs -V
python3 -Bu "$scratch/stage/stage.py" "$pkg" "$variant" "$scratch/partitions" "$output" "$state"
test ! -e "$state/avb-signing.pem"
cp "$state/targets" "$evidence/$variant-targets.txt"
cp "$state/avb-results" "$evidence/$variant-avb.log"
python3 -Bu "$base/marble-dynamic-cardzip/verify-os3050-gki-nova/verify-rebuilt-layout.py" \
    "$base" "$pkg" "$evidence" "$scratch" "$variant"
test -s "$evidence/validated-$variant-layout.json"
for dir in "$output" "$state"; do
    test ! -L "$dir" && test "$(realpath "$dir")" = "$dir"
    if findmnt -rn -o TARGET | awk -v p="$dir" '$0==p || index($0,p"/")==1 {a=1} END{exit !a}'; then exit 23; fi
    rm -rf --one-file-system -- "$dir"
    test ! -e "$dir"
done
echo "$variant full reconstruction, Skyward r20 and AVB PASS"

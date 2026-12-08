#!/bin/bash
set -Eeuo pipefail
project=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
package_dir="$project/marble-dynamic-cardzip"
out="$package_dir/verify-os3050-gki-nova"
archive="$package_dir/Marble-5.10-to-6.6-Dynamic-Skyward-r20-OFFLINE.zip"
scratch=$(mktemp -d /var/tmp/marble-os3050-verify.XXXXXX)
printf '%s\n' "$scratch" >"$out/wsl-run.txt"
trap 'result=$?; printf "%s\n" "$result" >"$out/stage.exit"' EXIT
exec >>"$out/stage.log" 2>&1
echo "WSL scratch: $scratch"
test "$(findmnt -n -o FSTYPE -T "$scratch")" = ext4
echo 'Scratch filesystem: ext4'
unset MARBLE_TEST_NATIVE_MKFS MARBLE_TEST_NATIVE_STAGE
mkdir "$scratch/stock"
cp "$package_dir/verify-arm64-stage.py" "$scratch/verify-arm64-stage.py"
python3 -Bu - "$project" "$scratch" "$archive" <<'PY'
import hashlib, json, shutil, sys
from pathlib import Path
project, scratch, archive = map(Path, sys.argv[1:])
def digest(path):
    with path.open('rb') as f:
        return hashlib.file_digest(f,'sha256').hexdigest()
assert digest(archive)=='a84a008e98203d6063c9491c5511fc39201b5d45c6db2672053682daaf9e8927'
manifest=json.loads((project/'stock-full-verification-manifest.json').read_text())
expected={p['name']:p for p in manifest['partitions']}
for name in ('vendor_dlkm','vendor','dtbo','vendor_boot','boot','recovery','vbmeta',
             'vbmeta_system','system','system_ext','product','odm','mi_ext'):
    path=project/'stock'/f'{name}.img'
    assert digest(path)==expected[name]['sha256'], (name,'hash mismatch')
    dest=scratch/'stock'/path.name
    if name in ('vendor','vendor_dlkm'):
        shutil.copyfile(path,dest)
        assert digest(dest)==expected[name]['sha256']
    else:
        dest.symlink_to(path)
    print(f'Official {name}: {expected[name]["sha256"]}',flush=True)
PY
MARBLE_TEST_STOCK="$scratch/stock" python3 -Bu "$scratch/verify-arm64-stage.py" "$project" "$archive" "$scratch"
cp "$scratch/arm64-stage-verification.json" "$out/"
for variant in rootless nova; do
    cp "$scratch/$variant.log" "$out/$variant-stage.log"
    cp "$scratch/state-$variant/avb-results" "$out/$variant-avb.log"
    cp "$scratch/state-$variant/targets" "$out/$variant-targets.txt"
done
echo "Both complete ARM64 stages and full AVB checks passed."


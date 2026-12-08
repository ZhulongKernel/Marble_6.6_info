#!/bin/bash
set -Eeuo pipefail
base=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
evidence="$base/yarp-vendor-metadata-20261120"
scratch=$(mktemp -d /var/tmp/marble-vendor-meta.XXXXXX)
printf '%s\n' "$scratch" >"$evidence/wslscratch.txt"
test "$(findmnt -n -o FSTYPE -T "$scratch")" = ext4
mkdir "$scratch/stock"
python3 -Bu - "$base" "$scratch" <<'PY'
import hashlib, json, shutil, sys
from pathlib import Path
base, work = map(Path, sys.argv[1:])
parts = {p['name']:p for p in json.loads((base/'stock-full-verification-manifest.json').read_text())['partitions']}
caps = {"dtbo":25165824,"vbmeta":131072,"vbmeta_system":131072}
with (work/'partitions').open('w') as manifest:
    for name in ('vendor_dlkm','vendor','dtbo','vendor_boot','boot','recovery','vbmeta','vbmeta_system',
                 'system','system_ext','product','odm','mi_ext'):
        source=base/'stock'/f'{name}.img'
        target=work/'stock'/source.name
        if name in ('vendor','vendor_dlkm'):
            shutil.copyfile(source,target)
        else:
            target.symlink_to(source)
        with target.open('rb') as stream:
            digest=hashlib.file_digest(stream,'sha256').hexdigest()
        assert digest==parts[name]['sha256'], (name,digest)
        manifest.write(f'{name} {caps.get(name,target.stat().st_size)} {target}\n')
        print(f'Official {name} SHA-256 {digest}',flush=True)
PY

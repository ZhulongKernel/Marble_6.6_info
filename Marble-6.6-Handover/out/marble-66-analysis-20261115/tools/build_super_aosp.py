"""Build and read-back-verify a local raw super using verified AOSP lpmake."""
import argparse, json, os, subprocess
from pathlib import Path
from verify_super_offline import verify

p=argparse.ArgumentParser();p.add_argument('candidate',type=Path)
p.add_argument('--lpmake',type=Path,required=True)
p.add_argument('--library-path',type=Path,required=True)
a=p.parse_args();out=a.candidate/'super.img'
assert not out.exists(), 'Refuse to replace an existing super image'
manifest=json.loads((a.candidate/'manifest.json').read_text())
names=['odm','product','system','system_ext','vendor','vendor_dlkm','mi_ext']
sizes={n:(a.candidate/(n+'.img')).stat().st_size for n in names}
assert sum(sizes.values())<=8589934592
for n,size in sizes.items():
    assert size%4096==0 and manifest['images'][n+'.img']['bytes']==size
cmd=[str(a.lpmake.resolve()),'--metadata-size','65536','--metadata-slots','3',
     '--super-name','super','--device','super:9663676416:1048576:0',
     '--group','qti_dynamic_partitions_a:8589934592',
     '--group','qti_dynamic_partitions_b:8589934592','--virtual-ab',
     '--block-size','4096','--output',str(out.resolve())]
for n,size in sizes.items():
    cmd+=['--partition',f'{n}_a:readonly:{size}:qti_dynamic_partitions_a',
          '--partition',f'{n}_b:readonly:0:qti_dynamic_partitions_b',
          '--image',f'{n}_a={(a.candidate/(n+".img")).resolve()}']
env=os.environ.copy();env['LD_LIBRARY_PATH']=str(a.library_path.resolve())
(a.candidate/'super-build-command.json').write_text(json.dumps(cmd,indent=2))
with (a.candidate/'super-build.log').open('w') as log:
    subprocess.run(cmd,env=env,stdout=log,stderr=subprocess.STDOUT,check=True)
r=verify(out,a.candidate)
(a.candidate/'super.verification.json').write_text(json.dumps(r,indent=2))
print(json.dumps(r,indent=2))

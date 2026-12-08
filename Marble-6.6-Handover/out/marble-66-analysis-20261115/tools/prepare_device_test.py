"""PC-only preflight and known-current rollback image staging; no phone writes."""
from pathlib import Path
import hashlib,json,os
R=Path(__file__).resolve().parent.parent
C=R/'candidate-v4-device';B=R/'device-readonly/boot-backups/20261115T114714Z'
O=R/'device-test';O.mkdir(exist_ok=True)
cm=json.loads((C/'manifest.json').read_text());bm=json.loads((B/'manifest.json').read_text())
live=json.loads((R/'device-readonly/live-os-partition-hashes.json').read_text())
parts=['boot','vendor_boot','dtbo','vendor','vendor_dlkm','vbmeta','vbmeta_system']
def verify(p,expected):
 with p.open('rb') as f:got=hashlib.file_digest(f,'sha256').hexdigest()
 assert p.stat().st_size==expected['bytes'] and got==expected['sha256'],str(p)
 return {'bytes':p.stat().st_size,'sha256':got}
report={'scope':'local preflight; no device writes','candidate':{},'backup':{},'rollback_logical_images':{}}
for n in parts:report['candidate'][n]=verify(C/(n+'.img'),cm['images'][n+'.img'])
for n,v in bm['images'].items():report['backup'][n]=verify(B/n,v)
target=O/'rollback';target.mkdir(exist_ok=True)
for n in ('odm','product','system','system_ext','vendor','vendor_dlkm','mi_ext'):
 src=B/'vendor_dlkm_a.img' if n=='vendor_dlkm' else R/'stock'/(n+'.img')
 expected=live['partitions'][n]
 report['rollback_logical_images'][n]=verify(src,expected)
 dst=target/(n+'.img')
 if dst.exists():assert os.path.samefile(src,dst)
 else:os.link(src,dst)
(target/'manifest.json').write_text(json.dumps({'images':{n+'.img':v for n,v in report['rollback_logical_images'].items()},'source':'verified exact current phone logical partition bytes'},indent=2))
(O/'preflight.json').write_text(json.dumps(report,indent=2))
print('PASS: all 7 candidate images, current boot backups, and all 7 rollback logical images verified')

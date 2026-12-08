"""Build the uncompressed verified payload; does not access the phone."""
from pathlib import Path
import hashlib,json,zipfile
R=Path(__file__).resolve().parent; W=R.parent; S=W/'stable-20261116-brightness-camera'; M=json.loads((S/'manifest.json').read_text()); P=R/'payload.partial.zip'
assert not P.exists(),'Do not overwrite an existing payload'
names=['boot_a','vendor_boot_a','dtbo_a','vendor_a','vendor_dlkm_a','vbmeta_a','vbmeta_system_a']
with zipfile.ZipFile(P,'x',compression=zipfile.ZIP_STORED,allowZip64=False) as z:
 for name in names:
  src=S/'stable'/(name+'.img'); rec=M['images']['stable/'+name+'.img']; assert src.stat().st_size==rec['bytes']
  digest=hashlib.sha256();info=zipfile.ZipInfo('images/'+name+'.img');info.compress_type=zipfile.ZIP_STORED;info.external_attr=0o100644<<16
  with src.open('rb') as f,z.open(info,'w') as out:
   for chunk in iter(lambda:f.read(1024*1024),b''):digest.update(chunk);out.write(chunk)
  assert digest.hexdigest()==rec['sha256'],name
  print('STAGED',name,rec['bytes'],flush=True)
assert P.stat().st_size<2**31-1
print('PAYLOAD_STAGED_ONLY_NOT_INSTALLABLE',P.stat().st_size,flush=True)

import io,json,sys,tomllib,zipfile
from pathlib import Path
base=Path(sys.argv[1])
sys.path.insert(0,str(base/'final-kernel-pipeline'))
from image_layout import boot_parts,parse_cpio,raw_cpio
p=base/'marble-dynamic-cardzip/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip'
with zipfile.ZipFile(p) as z:
 _,_,ram=boot_parts(z.read('recovery/skyward-v4')); cp=parse_cpio(raw_cpio(ram)); cfg=tomllib.loads(cp['skyward/device.toml'][1].decode())
 print(json.dumps(cfg['modules'],ensure_ascii=False)); print([x for x in cp if x.endswith(('modules.load','modules.dep','modules.softdep','modules.blocklist'))])
 for n,(_,d) in cp.items():
  if n.endswith('modules.load'): print(n, d.decode().splitlines())
 with zipfile.ZipFile(io.BytesIO(z.read('components.zip'))) as c:
  data=json.loads(c.read('recipe.json'))
  print({p : c.read(y['payload']).decode().splitlines() for p,y in data['vendor_boot']['paths'].items() if p.endswith('modules.load')})

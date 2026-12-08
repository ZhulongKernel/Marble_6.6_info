"""Read existing image contents in memory; do not extract or edit images."""
from pathlib import Path
import hashlib, json, re, struct, sys, zipfile, zlib, subprocess
here=Path(__file__).resolve().parent
base=here.parents[1]/'marble-66-analysis-20261115'
sys.path.insert(0,str(base/'final-kernel-pipeline'))
from image_layout import boot_parts,parse_cpio,raw_cpio
sha=lambda b:hashlib.sha256(b).hexdigest()
pack=base/'marble-dynamic-cardzip/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip'
with zipfile.ZipFile(pack) as z: image=z.read('recovery/skyward-v4')
h,k,r=boot_parts(image);entries=parse_cpio(raw_cpio(r));stock=(base/'stock/recovery.img').read_bytes();hs,ks,rs=boot_parts(stock); se=parse_cpio(raw_cpio(rs))
kp={'compressed_bytes':len(k),'sha256':sha(k),'head':k[:16].hex(),'stock_equal':k==ks}
if k.startswith(b'\x1f\x8b'):
 d=zlib.decompressobj(31); raw=d.decompress(k)+d.flush();kp.update(format='gzip',eof=d.eof,trailing_bytes=len(d.unused_data),arm64_image_magic=raw[56:60].hex(),uncompressed_size=len(raw),uncompressed_sha256=sha(raw))
elif k.startswith((bytes.fromhex('02214c18'),bytes.fromhex('04224d18'))):
 raw=subprocess.run(['lz4','-dc'],input=k,capture_output=True,check=True).stdout;kp.update(format='lz4',arm64_image_magic=raw[56:60].hex(),uncompressed_size=len(raw),uncompressed_sha256=sha(raw))
else:kp.update(format='absent' if not k else 'raw-arm64' if k[56:60]==b'ARMd' else 'unidentified')
rep={'r20_image_sha256':sha(image),'stock_image_sha256':sha(stock),'kernel':kp,'entries':{}}
for n,(_,data) in entries.items():
 if n in ['system/bin/recovery','skyward/system-init','system/etc/copylib.txt'] or n.startswith('vendor/lib/modules/') and n.rsplit('/',1)[-1].split('.')[0] in ['adsp_loader_dlkm','gpr_dlkm','q6_notifier_dlkm','q6_pdr_dlkm','snd_event_dlkm','spf_core_dlkm']:
  paths=sorted({m.group().decode('ascii','replace')[:280] for m in re.finditer(rb'/home/[ -~]{1,350}',data)})
  rep['entries'][n]={'bytes':len(data),'sha256':sha(data),'matches_stock_recovery_member':n in se and se[n][1]==data,'home_strings':paths[:8],'n_unique_home_samples':len(paths),'has_module_sig_trailer':data.endswith(b'~Module signature appended~\n') if n.endswith('.ko') else None}
print(json.dumps(rep,indent=2))

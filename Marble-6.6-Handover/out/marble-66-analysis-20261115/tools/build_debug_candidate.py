"""Local debug variant: boot command line + corresponding AVB signatures only."""
from pathlib import Path
import argparse, hashlib, json, os, shutil, struct, subprocess, sys

R=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(R/'tools'));import avbtool
p=argparse.ArgumentParser();p.add_argument('base',type=Path);p.add_argument('output',type=Path)
a=p.parse_args();a.base=a.base.resolve();a.output=a.output.resolve()
assert a.base!=a.output and not a.output.exists()
base_manifest=json.loads((a.base/'manifest.json').read_text())
a.output.mkdir()
for n in ('variant-metadata.json','filesystem-verification.json','encryption-input-preservation.json','binary-adaptation-evidence.json'):
 if (a.base/n).exists():shutil.copyfile(a.base/n,a.output/n)
for image_name in base_manifest['images']:
 f=a.base/image_name
 assert f.suffix=='.img' and f.parent==a.base
 if f.name in ('boot.img','vbmeta.img'):continue
 os.link(f,a.output/f.name)
boot=a.output/'boot.img';shutil.copyfile(a.base/'boot.img',boot)
avb=[sys.executable,str(R/'tools/avbtool.py')]
key=str(R/'candidate-v2-avb-lab/keys/lab.pem')
def run(args):subprocess.run(avb+args,check=True)
run(['erase_footer','--image',str(boot)])
raw=boot.read_bytes();assert raw[:8]==b'ANDROID!' and struct.unpack_from('<I',raw,40)[0]==4
old=raw[44:1580].split(b'\0',1)[0]
extra=b'loglevel=7 ignore_loglevel printk.time=1 initcall_debug log_buf_len=4M'
assert b'--' not in old.split()
new=(old+b' '+extra).strip();assert len(new)<1536
changed=bytearray(raw);changed[44:1580]=new.ljust(1536,b'\0')
assert changed[:44]==raw[:44] and changed[1580:]==raw[1580:]
boot.write_bytes(changed)
run(['add_hash_footer','--image',str(boot),'--partition_name','boot',
     '--partition_size',str((a.base/'boot.img').stat().st_size),
     '--algorithm','SHA256_RSA2048','--key',key,'--salt','6d6172626c652d6465627567'])
av=avbtool.Avb()
_,bh,bd,_=av._parse_image(avbtool.ImageHandler(str(a.base/'vbmeta.img'),read_only=True))
assert bh.public_key_metadata_size==0 and bh.flags==0
run(['make_vbmeta_image','--output',str(a.output/'vbmeta.img'),'--algorithm','SHA256_RSA2048',
     '--key',key,'--flags','0','--rollback_index',str(bh.rollback_index),
     '--rollback_index_location',str(bh.rollback_index_location),
     '--internal_release_string',bh.release_string,
     '--include_descriptors_from_image',str(a.base/'vbmeta.img'),
     '--include_descriptors_from_image',str(boot),'--padding_size','8192'])
_,dh,dd,_=av._parse_image(avbtool.ImageHandler(str(a.output/'vbmeta.img'),read_only=True))
assert dh.flags==bh.flags and dh.rollback_index==bh.rollback_index
assert dh.rollback_index_location==bh.rollback_index_location
unchanged=lambda ds:sorted(d.encode() for d in ds if getattr(d,'partition_name',None)!='boot')
assert unchanged(bd)==unchanged(dd)
with (a.output/'avb-chain-verification.txt').open('w') as log:
 subprocess.run([sys.executable,str(R/'candidate-v3/verify_chain.py'),str(a.output)],stdout=log,stderr=subprocess.STDOUT,check=True)
manifest=dict(base_manifest);manifest['debug_base']=str(a.base)
manifest['debug_changes']={'boot_cmdline_before':old.decode(),'boot_cmdline_after':new.decode(),
 'kernel_and_ramdisk_bytes_unchanged':True,'only_boot_and_root_vbmeta_changed':True,
 'security_and_encryption_parameters_changed':False,'device_log_capture_tested':False}
for n in ('boot.img','vbmeta.img'):
 with (a.output/n).open('rb') as f:digest=hashlib.file_digest(f,'sha256').hexdigest()
 manifest['images'][n]={'bytes':(a.output/n).stat().st_size,'sha256':digest}
(a.output/'manifest.json').write_text(json.dumps(manifest,indent=2))
with (a.output/'debug-bundle-verification.txt').open('w') as log:
 subprocess.run([sys.executable,str(a.base/'verify_bundle.py'),'--candidate-dir',str(a.output),
                 '--debug-base',str(a.base)],stdout=log,stderr=subprocess.STDOUT,check=True)
print(json.dumps(manifest['debug_changes'],indent=2))

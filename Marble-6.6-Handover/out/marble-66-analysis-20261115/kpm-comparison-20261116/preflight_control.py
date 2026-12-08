"""Read-only preflight for one no-KPM device test."""
from pathlib import Path
import hashlib,json,shlex,subprocess,datetime
O=Path(__file__).resolve().parent;R=O.parent;B=R/'candidate-new-kernel-final';C=O/'control-no-kpm-v2';S=R/'stable-20261116-brightness-camera';manifest=json.loads((S/'manifest.json').read_text());target=json.loads((B/'manifest.json').read_text());gate=json.loads((O/'offline-verification.json').read_text());adb=r'C:\adb\platform-tools\adb.exe'
def sha(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def read(cmd):
 p=subprocess.run([adb,'-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(cmd)],capture_output=True,timeout=90,check=True);return p.stdout.decode(errors='replace').strip()
assert 'uid=0(' in read('id') and read('getprop ro.product.device')=='marble' and read('getprop ro.boot.slot_suffix')=='_a' and read('getprop sys.boot_completed')=='1' and read('getprop sys.user.0.ce_available')=='true'
rows={}
for name in ['boot_a','vendor_boot_a','dtbo_a','vbmeta_a','vbmeta_system_a','vendor_a','vendor_dlkm_a']:
 row=manifest['images']['original/'+name+'.img'];p=S/'original'/(name+'.img');assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256']
 dev='/dev/block/'+('mapper/' if name in ['vendor_a','vendor_dlkm_a'] else 'by-name/')+name
 assert int(read('blockdev --getsize64 '+dev))==row['bytes'] and read('sha256sum '+dev).split()[0]==row['sha256'],name
 rows[name]={'original_bytes':row['bytes'],'original_sha256':row['sha256']}
for n in ['vendor_boot.img','dtbo.img','vbmeta_system.img','vendor.img','vendor_dlkm.img']:
 row=target['images'][n];assert (B/n).stat().st_size==row['bytes'] and sha(B/n)==row['sha256'],n
for n in ['boot','vbmeta']:
 p=C/(n+'.img');assert sha(p)==gate['variants']['control-no-kpm-v2'][n+'_sha256']
layout=read('lpdump /dev/block/by-name/super');assert 'Update state: none' in layout and 'Metadata slot count: 3' in layout
out={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'status':'PREFLIGHT_ORIGINAL_AND_CONTROL_PASS_NO_DEVICE_WRITES','original_live_hashes':rows,'candidate':'control-no-kpm-v2','snapshot_state':'none','metadata_slots':3,'note':'Recovery, userdata, metadata, firmware not written; no boot tested'}
(O/'control-preflight.json').write_text(json.dumps(out,indent=2)+'\n');(O/'control-preflight-lpdump.txt').write_text(layout);print(out['status'],flush=True)

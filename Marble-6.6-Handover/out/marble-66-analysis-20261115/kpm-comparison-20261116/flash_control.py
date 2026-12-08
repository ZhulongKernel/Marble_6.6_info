"""Explicit authorized one-shot control flash; never boots automatically."""
from pathlib import Path
import datetime,hashlib,json,subprocess
O=Path(__file__).resolve().parent;R=O.parent;B=R/'candidate-new-kernel-final';C=O/'control-no-kpm-v2';S=R/'stable-20261116-brightness-camera';M=json.loads((B/'manifest.json').read_text());backup=json.loads((S/'manifest.json').read_text());V=json.loads((O/'offline-verification.json').read_text());FB=r'C:\adb\platform-tools\fastboot.exe';log=O/'control-flash.log'
def sha(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
targets=[('vendor_dlkm_a',B/'vendor_dlkm.img'),('vendor_a',B/'vendor.img'),('boot_a',C/'boot.img'),('vendor_boot_a',B/'vendor_boot.img'),('dtbo_a',B/'dtbo.img'),('vbmeta_system_a',C/'vbmeta_system_a.img'),('vbmeta_a',C/'vbmeta.img')]
def run(*args,timeout=180):
 with log.open('a',encoding='utf8') as f:f.write(datetime.datetime.now(datetime.timezone.utc).isoformat()+' START '+repr(args)+'\n')
 try:q=subprocess.run([FB,'-s','<DEVICE_SERIAL_1>',*map(str,args)],capture_output=True,timeout=timeout)
 except BaseException as e:
  with log.open('a',encoding='utf8') as f:f.write('FAILED; DO NOT BOOT MIXED STATE '+repr(e)+'\n')
  raise
 s=(q.stdout+q.stderr).decode(errors='replace');print(s,flush=True)
 with log.open('a',encoding='utf8') as f:f.write(s+'\n')
 assert q.returncode==0 and 'FAILED' not in s and 'error:' not in s.lower(),args
 return s
assert json.loads((O/'control-preflight.json').read_text())['status']=='PREFLIGHT_ORIGINAL_AND_CONTROL_PASS_NO_DEVICE_WRITES'
for n,p in targets:
 if n=='boot_a':expected=V['variants']['control-no-kpm-v2']['boot_sha256']
 elif n=='vbmeta_a':expected=V['variants']['control-no-kpm-v2']['vbmeta_sha256']
 elif n=='vbmeta_system_a':expected='19257a52de8eafe1af783e2ca9e3a98e1a643533e567521bb5721939f9d0dcd5'
 else:expected=M['images'][p.name]['sha256']
 assert sha(p)==expected,n
for name,row in backup['images'].items():
 if name.startswith('original/'):
  p=S/name;assert p.stat().st_size==row['bytes'] and sha(p)==row['sha256'],name
for key,value in [('product','marble'),('current-slot','a'),('is-userspace','yes'),('snapshot-update-status','none')]:assert key+': '+value in run('getvar',key,timeout=10)
s=run('getvar','partition-size:vendor_dlkm_a',timeout=10);assert '0x1C32000' in s.upper().replace('0X','0x'),s
(O/'control-writes-started').write_text(datetime.datetime.now(datetime.timezone.utc).isoformat())
run('resize-logical-partition','vendor_dlkm_a','309940224')
for n,p in targets:run('flash',n,p)
(O/'control-writes-complete').write_text(datetime.datetime.now(datetime.timezone.utc).isoformat());print('CONTROL_WRITTEN_REMAIN_IN_FASTBOOTD',flush=True)

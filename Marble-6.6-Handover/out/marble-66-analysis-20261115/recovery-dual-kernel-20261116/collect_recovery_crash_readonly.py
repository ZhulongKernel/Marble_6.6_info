"""Collect Recovery crash evidence locally. This tool never reboots or writes to device."""
import argparse,datetime,hashlib,json,os,re,subprocess,sys
from pathlib import Path

LIMIT=16*1024*1024
NAME=re.compile(r'^tombstone_[0-9][0-9](?:\.pb)?$')

def run(adb,serial,args,timeout=30):
 return subprocess.run([adb,'-s',serial,*args],stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=timeout,check=False)

def collect(adb,serial,out):
 state=run(adb,serial,['get-state'])
 if state.returncode or state.stdout.strip()!=b'device':raise RuntimeError('ADB device unavailable or unauthorized')
 props={}
 for prop in ('ro.twrp.boot','init.svc.recovery','ro.boot.slot_suffix'):
  p=run(adb,serial,['shell','getprop',prop]);
  if p.returncode:raise RuntimeError('Cannot read '+prop)
  props[prop]=p.stdout.decode('utf-8','replace').strip()
 if props['ro.twrp.boot'] not in ('1','true') and props['init.svc.recovery'] not in ('running','restarting'):
  raise RuntimeError('Not confirmed Recovery; no crash files read')
 listing=run(adb,serial,['shell','ls','-1','/tmp/tombstones'])
 names=[] if listing.returncode else [n for n in listing.stdout.decode('utf-8','replace').splitlines() if NAME.fullmatch(n)]
 out.mkdir(parents=True,exist_ok=False);records={}
 def save(name,result,limited=False):
  data=result.stdout;truncated=limited and len(data)>LIMIT
  if truncated:data=data[:LIMIT]
  if result.returncode:
   records[name]={'status':'unavailable','exit_code':result.returncode,'error':result.stderr.decode('utf-8','replace')[:500]};return
  p=out/name;p.write_bytes(data);records[name]={'status':'saved','bytes':len(data),'sha256':hashlib.sha256(data).hexdigest(),'truncated':truncated}
 def file(src,dst):save(dst,run(adb,serial,['exec-out','head','-c',str(LIMIT+1),src],timeout=60),True)
 for name in names:file('/tmp/tombstones/'+name,name)
 for src,dst in (('/tmp/recovery.log','recovery.log'),('/tmp/recovery66-crash-logcat.txt','captured-crash-logcat.txt')):file(src,dst)
 save('crash-logcat.txt',run(adb,serial,['exec-out','sh','-c',f'logcat -b crash -d -v threadtime | head -c {LIMIT+1}'],timeout=60),True)
 save('kernel-log.txt',run(adb,serial,['exec-out','sh','-c',f'dmesg | head -c {LIMIT+1}'],timeout=60),True)
 manifest={'scope':'Recovery RAM logs only; no device writes or reboot','serial':serial,'properties':props,'tombstone_listing_exit_code':listing.returncode,'tombstone_names':names,'files':records,'privacy':'May contain memory and private information. Keep local.','warning':'A saved empty file is not proof of a complete crash trace. Truncated/unavailable files require follow-up.'}
 (out/'collection-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n',encoding='utf-8')
 return manifest

def main():
 p=argparse.ArgumentParser();p.add_argument('--serial',required=True);p.add_argument('--output',required=True,type=Path);p.add_argument('--adb',default='adb');a=p.parse_args()
 if not re.fullmatch(r'[A-Za-z0-9._:-]+',a.serial):p.error('invalid serial')
 try:result=collect(a.adb,a.serial,a.output)
 except (OSError,subprocess.TimeoutExpired,RuntimeError) as e:print('Collection stopped:',e,file=sys.stderr);return 1
 print(json.dumps(result,indent=2));return 0
if __name__=='__main__':raise SystemExit(main())

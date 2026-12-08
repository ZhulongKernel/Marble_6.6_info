from pathlib import Path
import hashlib,json,subprocess,sys
O=Path(__file__).resolve().parent/'pretest-backup-20261116';O.mkdir(exist_ok=True)
adb=r'C:\adb\platform-tools\adb.exe';serial='<DEVICE_SERIAL_1>'
parts={'boot_a':(201326592,'a5cabaccd441e3a20712c8bdae99ce64bd9f476a48d0ca075c6ba52869945dda'),'vendor_boot_a':(100663296,'931ac12c7004359dd999a9879c0ba830a6041feb604cb36c77e854ed5189567c'),'recovery_a':(104857600,'5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724'),'vbmeta_a':(131072,'4a62cb3e6c35c198212eedc24408b180150abf4e0a5a2d7d956f6d19b89d1eb3')}
result={}
for name,(size,expected) in parts.items():
 dst=O/(name+'.img')
 if dst.exists():
  with dst.open('rb') as f:actual=hashlib.file_digest(f,'sha256').hexdigest()
  assert dst.stat().st_size==size and actual==expected,(name,'existing mismatch')
 else:
  tmp=O/(name+'.partial');assert not tmp.exists()
  with tmp.open('xb') as f:
   proc=subprocess.run([adb,'-s',serial,'exec-out',f"su -c 'cat /dev/block/by-name/{name}'"],stdout=f,stderr=subprocess.PIPE,timeout=180)
  assert proc.returncode==0,(name,proc.stderr.decode(errors='replace'))
  with tmp.open('rb') as f:actual=hashlib.file_digest(f,'sha256').hexdigest()
  assert tmp.stat().st_size==size and actual==expected,(name,tmp.stat().st_size,actual)
  tmp.rename(dst)
 result[name]={'bytes':size,'sha256':actual,'path':str(dst)}
report={'status':'PASS_READONLY_LIVE_BACKUP','serial':serial,'slot':'a','partitions':result,'recovery_candidate_flashed':False}
(O/'manifest.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8');print(json.dumps(report,indent=2))

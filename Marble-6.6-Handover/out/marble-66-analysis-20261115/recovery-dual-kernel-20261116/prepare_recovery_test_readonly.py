"""Read-only current device comparison and misc backup; never flashes/reboots."""
from pathlib import Path
import datetime,hashlib,json,subprocess,sys
O=Path(__file__).resolve().parent
ADB=r'C:\adb\platform-tools\adb.exe'; SERIAL='<DEVICE_SERIAL_1>'
backup=O/'pretest-backup-20261116';old=json.loads((backup/'manifest.json').read_text())
def shell(cmd):
 p=subprocess.run([ADB,'-s',SERIAL,'shell',"su -c '"+cmd+"'"],capture_output=True,timeout=60,check=False)
 if p.returncode:raise RuntimeError(p.stderr.decode(errors='replace'))
 return p.stdout.decode(errors='replace').strip()
def prop(name):return subprocess.check_output([ADB,'-s',SERIAL,'shell','getprop',name],timeout=15).decode().strip()
assert prop('ro.boot.slot_suffix')=='_a' and prop('sys.boot_completed')=='1'
assert subprocess.check_output([ADB,'-s',SERIAL,'shell','uname','-r'],timeout=15).decode().strip()=='6.6.144-4k-g225ffe72c6f3-dirty'
names=['boot_a','vendor_boot_a','recovery_a','vbmeta_a','misc']
current={}
for n in names:
 path='/dev/block/by-name/'+n
 size=int(shell('blockdev --getsize64 '+path));sha=shell('sha256sum '+path).split()[0]
 assert len(sha)==64 and size>0
 current[n]={'bytes':size,'sha256':sha}
 if n!='misc':
  item=old['partitions'][n];disk=backup/(n+'.img')
  with disk.open('rb') as f:localhash=hashlib.file_digest(f,'sha256').hexdigest()
  current[n]['matches_existing_backup']=(disk.stat().st_size==size==item['bytes'] and sha==localhash==item['sha256'])
  current[n]['backup_path']=str(disk)
stamp=datetime.datetime.now().strftime('%Y%m%d-%H%M%S');dest=O/('live-readonly-'+stamp);dest.mkdir(exist_ok=False)
target=dest/'misc.img'
with target.open('xb') as f:
 p=subprocess.run([ADB,'-s',SERIAL,'exec-out',"su -c 'cat /dev/block/by-name/misc'"],stdout=f,stderr=subprocess.PIPE,timeout=90)
assert p.returncode==0,p.stderr.decode(errors='replace')
with target.open('rb') as f:actual=hashlib.file_digest(f,'sha256').hexdigest()
after=shell('sha256sum /dev/block/by-name/misc').split()[0]
assert target.stat().st_size==current['misc']['bytes'] and actual==current['misc']['sha256']==after
with target.open('rb') as f:bcb=f.read(32)
current['misc'].update(backup_path=str(target),backup_verified=True,command_hex=bcb.hex(),command=bcb.split(b'\0',1)[0].decode('ascii','backslashreplace'))
summary={'status':'READONLY_PREPARATION_NO_FLASH','serial':SERIAL,'slot':'a','build':prop('ro.build.version.incremental'),'boot_completed':prop('sys.boot_completed'),'ce_available':prop('sys.user.0.ce_available'),'verified_boot':prop('ro.boot.verifiedbootstate'),'partitions':current,'all_four_historical_backups_match_live':all(current[n]['matches_existing_backup'] for n in names[:-1]),'phone_written':False,'note':'Fastboot availability and suitability of candidate vbmeta must still be checked before any device write.'}
(dest/'manifest.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8');print(json.dumps(summary,indent=2))

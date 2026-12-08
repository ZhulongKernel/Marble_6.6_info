"""Read-only preflight and local staging for an explicitly authorized candidate."""
from pathlib import Path
import argparse,hashlib,json,re,shlex,subprocess
R=Path(__file__).resolve().parent.parent
p=argparse.ArgumentParser();p.add_argument('--attempt',type=int,required=True);p.add_argument('--candidate',required=True);p.add_argument('--current-candidate');args=p.parse_args()
assert args.attempt>=3 and re.fullmatch(r'candidate-[A-Za-z0-9-]+',args.candidate)
assert args.current_candidate is None or re.fullmatch(r'candidate-[A-Za-z0-9-]+',args.current_candidate)
O=R/f'device-test/attempt-{args.attempt}';O.mkdir(exist_ok=True)
assert not (O/'preflight.json').exists() and not (O/'candidate-write-started').exists()
C=R/args.candidate;B=R/'device-readonly/boot-backups/20261115T114714Z'
cm=json.loads((C/'manifest.json').read_text());bm=json.loads((B/'manifest.json').read_text())
assert cm['status'].startswith('OFFLINE_'), 'Do not retest a runtime-failed candidate unchanged'
live=json.loads((R/'device-readonly/live-os-partition-hashes.json').read_text())
current_dir=R/args.current_candidate if args.current_candidate else None
current_manifest=json.loads((current_dir/'manifest.json').read_text()) if current_dir else None
def read(cmd,timeout=120):
 p=subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(cmd)],capture_output=True,timeout=timeout,check=True)
 return p.stdout.decode(errors='replace').strip()
def digest(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
assert 'uid=0(' in read('id')
assert read('getprop ro.product.device')=='marble'
assert read('getprop ro.boot.slot_suffix')=='_a'
assert read('getprop sys.boot_completed')=='1'
assert read('getprop sys.user.0.ce_available')=='true'
report={'authorization':'User authorized continued evidence-based repair and testing; preserve data; collect failure logs and restore','candidate_name':args.candidate,'attempt':args.attempt,'current_baseline':args.current_candidate or 'original-system','device':{'kernel':read('uname -r'),'battery':read('dumpsys battery')},'candidate':{},'rollback':{},'live_checks':{}}
for n in ('boot','vendor_boot','dtbo','vendor','vendor_dlkm','vbmeta','vbmeta_system'):
 p=C/(n+'.img');expected=cm['images'][p.name]
 assert p.stat().st_size==expected['bytes'] and digest(p)==expected['sha256']
 staged=p
 if n in ('vbmeta','vbmeta_system'):
  staged=O/(n+'.img');raw=p.read_bytes();assert len(raw)<=131072;staged.write_bytes(raw+bytes(131072-len(raw)))
 report['candidate'][n+'_a']={'path':str(staged),'bytes':staged.stat().st_size,'sha256':digest(staged)}
 backup=R/'stock/vendor.img' if n=='vendor' else B/(n+'_a.img')
 expected=live['partitions'][n] if n=='vendor' else bm['images'][backup.name]
 assert backup.stat().st_size==expected['bytes'] and digest(backup)==expected['sha256']
 current_expected=expected
 if current_dir:
  current_file=current_dir/(n+'.img');current_expected=current_manifest['images'][current_file.name]
  assert current_file.stat().st_size==current_expected['bytes'] and digest(current_file)==current_expected['sha256']
  if n in ('vbmeta','vbmeta_system'):
   raw=current_file.read_bytes();assert len(raw)<=131072
   current_expected={'bytes':131072,'sha256':hashlib.sha256(raw+bytes(131072-len(raw))).hexdigest()}
 source='/dev/block/'+('mapper/' if n in ('vendor','vendor_dlkm') else 'by-name/')+n+'_a'
 size=int(read('blockdev --getsize64 '+source));h=read('sha256sum '+source).split()[0]
 assert size==current_expected['bytes'] and h==current_expected['sha256'],('Current phone changed',n,size,h)
 report['rollback'][n+'_a']={'path':str(backup),'bytes':expected['bytes'],'sha256':expected['sha256']}
 report['live_checks'][n+'_a']={'matches_declared_baseline':True,'baseline':args.current_candidate or 'original-system','bytes':size,'sha256':h}
 print(n,'new candidate and original backup verified; current baseline MATCH',flush=True)
 (O/'preflight-progress.json').write_text(json.dumps(report,indent=2))
recovery=B/'recovery_a.img';assert digest(recovery)==bm['images'][recovery.name]['sha256']
assert read('sha256sum /dev/block/by-name/recovery_a').split()[0]==bm['images'][recovery.name]['sha256']
report['recovery_preserved_and_matches_backup']=True
report['forbidden_writes']=['userdata','metadata','recovery','abl','xbl','gpt']
report['normal_fastboot_rollback']='Restore original boot/vendor_boot/dtbo/vbmeta_system/vbmeta; original recovery fastbootd was proven reachable in attempt 1; restore original vendor_dlkm/vendor there. Never boot mixed candidate to Android.'
report['crash_capture']='Retain RAM where possible; copy pstore first if ADB available; after restoration immediately copy Xiaomi exported last_kmsg and md_history before another test. No repeated candidate boots.'
(O/'preflight.json').write_text(json.dumps(report,indent=2))
print('PREFLIGHT PASS; no device writes/reboots performed')

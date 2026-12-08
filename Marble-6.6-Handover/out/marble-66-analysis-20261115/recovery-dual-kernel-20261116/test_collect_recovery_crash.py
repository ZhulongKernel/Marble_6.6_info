from pathlib import Path
import importlib.util,subprocess,tempfile
p=Path(__file__).with_name('collect_recovery_crash_readonly.py')
spec=importlib.util.spec_from_file_location('collector',p);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
def result(data=b'',code=0,err=b''):return subprocess.CompletedProcess([],code,data,err)
calls=[]
def fake(adb,serial,args,timeout=30):
 calls.append(args)
 if args==['get-state']:return result(b'device\n')
 if args[:2]==['shell','getprop']:
  return result({'ro.twrp.boot':b'1\n','init.svc.recovery':b'restarting\n','ro.boot.slot_suffix':b'_a\n'}[args[2]])
 if args[:3]==['shell','ls','-1']:return result(b'tombstone_00\ntombstone_00.pb\n../../userdata\nother\n')
 if args[:3]==['exec-out','head','-c']:return result(('evidence '+args[-1]).encode())
 if args[:3]==['exec-out','sh','-c']:return result(b'diagnostic output')
 raise AssertionError(args)
m.run=fake
with tempfile.TemporaryDirectory() as t:
 out=Path(t)/'evidence';report=m.collect('adb','testserial',out)
 assert report['tombstone_names']==['tombstone_00','tombstone_00.pb']
 assert (out/'tombstone_00').read_bytes().startswith(b'evidence ')
 assert (out/'collection-manifest.json').is_file()
 assert all('reboot' not in a and 'push' not in a and 'dd' not in a for a in calls)
 def wrong_mode(adb,serial,args,timeout=30):
  if args==['get-state']:return result(b'device\n')
  if args[:2]==['shell','getprop']:return result(b'\n')
  raise AssertionError('read after mode guard')
 m.run=wrong_mode
 try:m.collect('adb','testserial',Path(t)/'wrong')
 except RuntimeError:pass
 else:raise AssertionError('normal Android should be rejected')
 assert not (Path(t)/'wrong').exists()
print('PASS recovery mode guard, tombstone filtering, local manifest and read-only command mock')

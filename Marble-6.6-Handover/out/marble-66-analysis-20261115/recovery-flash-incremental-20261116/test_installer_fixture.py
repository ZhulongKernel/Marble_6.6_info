"""Exercise the installer with tiny regular files and mock device utilities only."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess,tempfile,zipfile,sys,fcntl
R=Path(__file__).resolve().parent;SRC=R/'update-binary';M=json.loads((R.parent/'stable-20261116-brightness-camera/manifest.json').read_text())
parts=['boot_a','vendor_boot_a','dtbo_a','vendor_a','vendor_dlkm_a','vbmeta_system_a','vbmeta_a']
sha=lambda b:hashlib.sha256(b).hexdigest()
MOCK='''#!/usr/bin/python3
import os,sys,pathlib
n=pathlib.Path(sys.argv[0]).name; a=sys.argv[1:]; root=pathlib.Path(os.environ['MOCKROOT']); log=root/'commands.log'
def trace(s):
 with log.open('a') as f:f.write(s+'\\n')
if n=='getprop':
 print(os.getenv('SLOT','_a') if a[0]=='ro.boot.slot_suffix' else os.getenv('SERIAL','<DEVICE_SERIAL_1>'));sys.exit(0)
if n=='bootctl':
 print(os.getenv('SNAPSHOT','none'));sys.exit(0)
if n=='blockdev': print(pathlib.Path(a[1]).stat().st_size);sys.exit(0)
if n=='sync':sys.exit(0)
if n=='lptools':
 cmd,part=a[:2];trace('lptools:'+cmd+':'+part)
 if os.getenv('FAIL_AT')=='lptools:'+cmd+':'+part:sys.exit(1)
 link=root/'mapper'/part; raw=root/'raw'/part
 if cmd=='map': link.symlink_to(raw)
 elif cmd=='unmap':link.unlink(missing_ok=True)
 elif cmd=='resize':
  with raw.open('r+b') as f:f.truncate(int(a[2]))
 else:sys.exit(2)
 sys.exit(0)
if n=='dd':
 out=next(x[3:] for x in a if x.startswith('of='));part=pathlib.Path(out).name;trace('dd:'+part)
 if os.getenv('FAIL_AT')=='dd:'+part:sys.exit(1)
 with open(out,'wb') as f:
  while True:
   b=sys.stdin.buffer.read(65536)
   if not b:break
   f.write(b)
 sys.exit(0)
sys.exit(2)
'''
def run_case(label,*,slot='_a',serial='<DEVICE_SERIAL_1>',snapshot='none',fail='',corrupt=False):
 with tempfile.TemporaryDirectory(prefix='installer-fixture-') as td:
  t=Path(td);(t/'bin').mkdir();(t/'by-name').mkdir();(t/'mapper').mkdir();(t/'raw').mkdir();(t/'mounts').write_text('')
  for n in ['getprop','bootctl','blockdev','sync','lptools','dd']:
   p=t/'bin'/n;p.write_text(MOCK);p.chmod(0o755)
  vals={}; content={}
  for group in ('original','stable'):
   for n in parts:
    size=(8192 if (group,n) in [('original','vendor_a'),('stable','vendor_dlkm_a')] else 4096)
    b=(group+':'+n+':').encode();data=(b*((size//len(b))+1))[:size];content[(group,n)]=data;vals[(group,n)]=(size,sha(data))
  rec=b'R'*4096;(t/'by-name/recovery_a').write_bytes(rec);(t/'by-name/super').write_bytes(b'S'*40960)
  for n in parts:
   p=(t/'raw'/n) if n in ('vendor_a','vendor_dlkm_a') else (t/'by-name'/n);p.write_bytes(content[('original',n)])
   if n in ('vendor_a','vendor_dlkm_a'):(t/'mapper'/n).symlink_to(p)
  z=t/'fixture.zip'
  with zipfile.ZipFile(z,'w',compression=zipfile.ZIP_STORED) as f:
   for n in parts:f.writestr('images/'+n+'.img',b'corrupt' if corrupt and n=='boot_a' else content[('stable',n)])
  text=SRC.read_text().replace('export PATH=/system/bin:/sbin:/vendor/bin','export PATH="'+str(t/'bin')+':/usr/bin:/bin"')
  text=text.replace('/system/bin/lptools',str(t/'bin/lptools')).replace('/dev/block/by-name',str(t/'by-name')).replace('/dev/block/mapper',str(t/'mapper')).replace('/proc/mounts',str(t/'mounts')).replace('/tmp/marble-',str(t/'tmp-marble-')).replace('test -b ','test -f ')
  text=text.replace('2770fc79668cb38d2967193453f08180192eb72da9a929c890357fddd6fa0dab',sha((t/'bin/lptools').read_bytes())).replace('5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724',sha(rec)).replace('9663676416','40960').replace('104857600','4096')
  for group in ('original','stable'):
   for n in parts:text=text.replace(M['images'][group+'/'+n+'.img']['sha256'],vals[(group,n)][1])
  # Partition sizes in this controlled fixture; substitution preserves distinct vendor sizes.
  for a,b in [('1645359104','8192'),('1615413248','4096'),('29564928','4096'),('33054720','8192'),('201326592','4096'),('100663296','4096'),('25165824','4096'),('131072','4096')]:text=text.replace(a,b)
  script=t/'update-binary';script.write_text(text);script.chmod(0o755)
  env={**os.environ,'MOCKROOT':str(t),'SLOT':slot,'SERIAL':serial,'SNAPSHOT':snapshot,'FAIL_AT':fail}
  readfd,writefd=os.pipe();highfd=fcntl.fcntl(writefd,fcntl.F_DUPFD,30);os.close(writefd)
  runner=['/bin/sh']
  if '--recovery-shell' in sys.argv:
   rec=R/'recovery-fixture';runner=['qemu-aarch64','-E',f'LD_LIBRARY_PATH={rec}/system/lib64',str(rec/'system/bin/linker64'),str(rec/'system/bin/sh')]
  try:p=subprocess.run([*runner,str(script),'3',str(highfd),str(z)],env=env,pass_fds=(highfd,),capture_output=True,timeout=60)
  finally:os.close(highfd);ui=os.read(readfd,65536).decode(errors='replace');os.close(readfd)
  actions=(t/'commands.log').read_text().splitlines() if (t/'commands.log').exists() else []
  if label=='success':
   assert p.returncode==0,(ui,p.stderr.decode(errors='replace'),actions,text.splitlines()[:18],str(t/'bin/getprop'))
   for n in parts:
    path=(t/'raw'/n) if n in ('vendor_a','vendor_dlkm_a') else (t/'by-name'/n)
    assert path.read_bytes()==content[('stable',n)],n
   assert [x for x in actions if x.startswith('dd:')]==['dd:vendor_dlkm_a','dd:vendor_a','dd:boot_a','dd:vendor_boot_a','dd:dtbo_a','dd:vbmeta_system_a','dd:vbmeta_a']
  else:
   assert p.returncode!=0,(label,ui,actions)
   assert 'Do not reboot' in ui,(label,ui)
   if label in ('wrong_slot','wrong_serial','active_snapshot','corrupt_zip'):assert not actions,(label,actions)
   if fail:assert actions[-1]==fail,(label,actions)
  return {'case':label,'exit':p.returncode,'action_count':len(actions)}
cases=[run_case('success'),run_case('wrong_slot',slot='_b'),run_case('wrong_serial',serial='other'),run_case('active_snapshot',snapshot='merging'),run_case('corrupt_zip',corrupt=True)]
for fail in ['lptools:unmap:vendor_a','lptools:unmap:vendor_dlkm_a','lptools:resize:vendor_a','lptools:resize:vendor_dlkm_a','lptools:map:vendor_a','lptools:map:vendor_dlkm_a','dd:vendor_dlkm_a','dd:vendor_a','dd:boot_a','dd:vendor_boot_a','dd:dtbo_a','dd:vbmeta_system_a','dd:vbmeta_a']:
 cases.append(run_case('fail_'+fail,fail=fail))
out={'status':'PASS_SHELL_CONTROL_FLOW_FIXTURES_ONLY','cases':cases,'real_block_device_or_phone_tested':False,'warning':'fixture replaces device paths, sizes, hashes and low-level tools'}
result_name='installer-recovery-shell-fixture-results.json' if '--recovery-shell' in sys.argv else 'installer-fixture-results.json'
(R/result_name).write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

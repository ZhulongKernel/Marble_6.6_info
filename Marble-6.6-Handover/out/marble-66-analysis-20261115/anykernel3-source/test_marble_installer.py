from pathlib import Path
import fcntl, hashlib, json, os, subprocess, tempfile, zipfile

R=Path(__file__).resolve().parent
src=(R/'anykernel-marble.sh').read_text()
parts=['boot_a','vendor_boot_a','dtbo_a','vendor_a','vendor_dlkm_a','vbmeta_system_a','vbmeta_a']
others=['system_a','system_ext_a','product_a','odm_a','mi_ext_a']
stock=['46e894b6145f6a59bf265020cf41661d68ef2a8265a5b93591ff03ef8f2bda6f','f15e0c9c5a0115b9ecf64990f0fde924d67d298ec7caf7474585d5acdc0d4071','004fa2f8afaa45b2e1702b913dd09627c6a01dbcad89c5513b2c385e8e50364f','d55742a96f98b8a5c4be9da23042299d611bface24310624f800112e6a6bbcb0','21e8f07084ddf9625ca106fef20cea77eb97a1af5157c9a9ff200f5d3f3a667d','ade393ada8d10c18319362aa27d751fd9795f4258f1525dcf5f493a8b700c2b3','15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6']
new=['a5cabaccd441e3a20712c8bdae99ce64bd9f476a48d0ca075c6ba52869945dda','931ac12c7004359dd999a9879c0ba830a6041feb604cb36c77e854ed5189567c','fa35b3b3b9299cd20afe52eef80be43ceb4629e0e26029a32e44c5dde1c0c5c3','f0c3b531d76f41ee25eda07e31bed4cff44a16672d2bb285b53d07abf3419f60','930ed18b8db022f9af7704af3c84919c8412eda2028b9dc0600874a1c6cee9ad','19257a52de8eafe1af783e2ca9e3a98e1a643533e567521bb5721939f9d0dcd5','4a62cb3e6c35c198212eedc24408b180150abf4e0a5a2d7d956f6d19b89d1eb3']
otherhash=['9bfefd6b0349ae636e8331d1db190efbb9210c13a5d7fb930dac75601ed6d65e','716b6a64ccf7fb526f4c5de6837b826915f61348dc1624bd31e2dd1d4ef90ad1','084aa0618f37c0b492ad369cc67fb5fa3322476cc231fa35cc313f6b18a24bf9','d229e2368ce0569b084656c2f04c4adac5eb49d1ade04b829b7fdbf22cce9973','5f3379ae53bc055b0007bd67007dab929c6a96a601b3f60448a9ba0a6ba89a7d']
sha=lambda b:hashlib.sha256(b).hexdigest()
mock=r'''#!/usr/bin/python3
import os,sys,pathlib,zipfile,subprocess
n=pathlib.Path(sys.argv[0]).name;a=sys.argv[1:];root=pathlib.Path(os.environ['MOCKROOT'])
def trace(s):
 with (root/'commands').open('a') as f:f.write(s+'\n')
if n=='id': print('0');sys.exit(0)
if n=='getprop':
 vals={'ro.boot.slot_suffix':os.getenv('SLOT','_a'),'ro.boot.product.hardware.sku':os.getenv('SKU','marble'),'ro.boot.serialno':os.getenv('SERIAL','fixture123')};print(vals.get(a[0],''));sys.exit(0)
if n=='bootctl': print(os.getenv('SNAPSHOT','none'));sys.exit(0)
if n=='blockdev': print(pathlib.Path(a[1]).stat().st_size);sys.exit(0)
if n=='sync':sys.exit(0)
if n=='df': print('Filesystem 1024-blocks Used Available Capacity Mounted\nfixture 9999999 1 '+os.getenv('FREE','9000000')+' 1% /data');sys.exit(0)
if n=='keychoice':
 if os.getenv('CHOICE','yes')=='timeout':sys.exit(2)
 print(os.getenv('CHOICE','yes'));sys.exit(0)
if n=='zipstore':
 trace('backup')
 if os.getenv('FAIL_AT')=='backup':sys.exit(1)
 if os.getenv('REAL_ZIPSTORE'):sys.exit(subprocess.call(['qemu-aarch64',os.environ['REAL_ZIPSTORE'],*a]))
 with zipfile.ZipFile(a[0],'x',allowZip64=True) as z:
  for i in range(1,len(a),2):z.write(a[i],a[i+1])
 sys.exit(0)
if n=='lptools':
 cmd,part=a[:2];trace('lptools:'+cmd+':'+part)
 if os.getenv('FAIL_AT')=='lptools:'+cmd+':'+part:sys.exit(1)
 link=root/'mapper'/part;raw=root/'raw'/part
 if cmd=='map':link.symlink_to(raw)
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
def content(label,size):
 b=(label+':').encode();return (b*((size//len(b))+1))[:size]
def fixture(case, choice='yes', slot='_a', sku='marble', snapshot='none', free='9000000', fail='', corrupt=False, wrong_rom=False, restore=False, real_zipstore=False):
 with tempfile.TemporaryDirectory(prefix='marble-ak3-') as tmp:
  t=Path(tmp)
  for d in ['bin','by-name','mapper','raw','tools','META-INF/com/google/android','data/media/0']:(t/d).mkdir(parents=True,exist_ok=True)
  (t/'mounts').write_text('')
  for name in ['id','getprop','bootctl','blockdev','sync','df','lptools','dd']:
   p=t/'bin'/name;p.write_text(mock);p.chmod(0o755)
  for name in ['keychoice','zipstore']:
   p=t/'tools'/name;p.write_text(mock);p.chmod(0o755)
  (t/'tools/busybox').write_text('fixture busybox');(t/'META-INF/com/google/android/update-binary').write_text('fixture wrapper');(t/'META-INF/com/google/android/updater-script').write_text('fixture updater')
  orig={};target={};text=src
  for i,n in enumerate(parts):
   osz=8192 if n=='vendor_a' else 4096
   nsz=8192 if n=='vendor_dlkm_a' else 4096
   orig[n]=content('stock-'+n,osz);target[n]=content('new-'+n,nsz)
   text=text.replace(stock[i],sha(orig[n])).replace(new[i],sha(target[n]))
   p=t/('raw' if n in ('vendor_a','vendor_dlkm_a') else 'by-name')/n;p.write_bytes(orig[n])
   if n in ('vendor_a','vendor_dlkm_a'):(t/'mapper'/n).symlink_to(p)
  for i,n in enumerate(others):
   b=content('other-'+n,4096);(t/'raw'/n).write_bytes(b);(t/'mapper'/n).symlink_to(t/'raw'/n)
   text=text.replace(otherhash[i],sha(b))
  if wrong_rom:(t/'raw/system_a').write_bytes(b'X'*4096)
  rec=b'R'*4096;(t/'by-name/recovery_a').write_bytes(rec);(t/'by-name/super').write_bytes(b'S'*40960)
  text=text.replace('PATH=/system/bin:/sbin:/vendor/bin:$PATH','PATH='+str(t/'bin')+':/usr/bin:/bin')
  text=text.replace('/system/bin/lptools',str(t/'bin/lptools')).replace('/dev/block/by-name',str(t/'by-name')).replace('/dev/block/mapper',str(t/'mapper')).replace('/proc/mounts',str(t/'mounts')).replace('/data/media/0',str(t/'data/media/0')).replace('/tmp/marble-dd.log',str(t/'dd.log')).replace('test -b ','test -f ')
  text=text.replace('2770fc79668cb38d2967193453f08180192eb72da9a929c890357fddd6fa0dab',sha((t/'bin/lptools').read_bytes())).replace('5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724',sha(rec))
  for a,b in [('9663676416','40960'),('1645359104','8192'),('1615413248','4096'),('29564928','4096'),('309940224','8192'),('4694753280','4096'),('201326592','4096'),('100663296','4096'),('104857600','4096'),('25165824','4096'),('131072','4096'),('760135680','4096'),('771301376','4096'),('40873984','4096'),('196558848','4096')]:text=text.replace(a,b)
  (t/'anykernel.sh').write_text(text)
  archive=t/'input.zip'
  with zipfile.ZipFile(archive,'w') as z:
   for n in parts:z.writestr('images/'+n+'.img',b'bad' if corrupt and n=='boot_a' else target[n])
  env={**os.environ,'TMPDIR':str(t),'MOCKROOT':str(t),'SLOT':slot,'SKU':sku,'SNAPSHOT':snapshot,'FREE':free,'CHOICE':choice,'FAIL_AT':fail,'SERIAL':'fixture123'}
  if real_zipstore:env['REAL_ZIPSTORE']=str(R/'zipstore')
  recdir=R.parent/'recovery-flash-incremental-20261116/recovery-fixture'
  shell=['qemu-aarch64','-E',f'LD_LIBRARY_PATH={recdir}/system/lib64',str(recdir/'system/bin/linker64'),str(recdir/'system/bin/sh')]
  def run(zip_path, env):
   rd,wr=os.pipe();high=fcntl.fcntl(wr,fcntl.F_DUPFD,30);os.close(wr)
   try:p=subprocess.run([*shell,str(t/'anykernel.sh')],cwd=t,env={**env,'OUTFD':str(high),'ZIPFILE':str(zip_path)},pass_fds=(high,),capture_output=True,timeout=60)
   finally:os.close(high);ui=os.read(rd,65536).decode(errors='replace');os.close(rd)
   return p,ui
  p,ui=run(archive,env)
  actions=(t/'commands').read_text().splitlines() if (t/'commands').exists() else []
  if case in ('yes','no'):
   assert p.returncode==0,(case,ui,p.stderr.decode(),actions)
   for n in parts:
    path=t/('raw' if n in ('vendor_a','vendor_dlkm_a') else 'by-name')/n
    assert path.read_bytes()==target[n],n
   assert ('backup' in actions)==(case=='yes')
  else:
   assert p.returncode!=0,(case,ui,actions)
   if not fail or fail=='backup': assert not any(x.startswith(('lptools:resize','dd:')) for x in actions),(case,actions)
  if restore:
   backup=list((t/'data/media/0/MarbleKernelBackups').glob('*.zip'))
   assert len(backup)==1,(case,ui,actions)
   (t/'restore.serial').write_text('fixture123\n')
   p2,ui2=run(backup[0],{**env,'FAIL_AT':''})
   assert p2.returncode==0,(case,ui2,p2.stderr.decode())
   for n in parts:
    path=t/('raw' if n in ('vendor_a','vendor_dlkm_a') else 'by-name')/n
    assert path.read_bytes()==orig[n],(case,n)
  return {'case':case,'exit':p.returncode,'restore_checked':restore,'actions':actions}

cases=[fixture('yes',restore=True),fixture('yes',restore=True,real_zipstore=True),fixture('no',choice='no'),fixture('timeout',choice='timeout'),fixture('wrong_slot',slot='_b'),fixture('wrong_sku',sku='other'),fixture('snapshot',snapshot='merging'),fixture('no_space',free='1'),fixture('corrupt',corrupt=True),fixture('wrong_rom',wrong_rom=True),fixture('backup_failure',fail='backup'),fixture('write_failure',fail='dd:boot_a',restore=True)]
for f in ['lptools:unmap:vendor_a','lptools:unmap:vendor_dlkm_a','lptools:resize:vendor_a','lptools:resize:vendor_dlkm_a','lptools:map:vendor_a','lptools:map:vendor_dlkm_a','dd:vendor_dlkm_a','dd:vendor_a','dd:vendor_boot_a','dd:dtbo_a','dd:vbmeta_system_a','dd:vbmeta_a']:
 cases.append(fixture('fail_'+f,fail=f,restore=True))
result={'status':'PASS_MOCKED_CONTROL_FLOW_ONLY','cases':cases,'real_device_write_tested':False,'limitations':'simulated files and tools, recovery shell under QEMU; not a real Recovery or dynamic partition write'}
(R/'anykernel-installer-fixture-results.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))

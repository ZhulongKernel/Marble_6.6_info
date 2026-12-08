from pathlib import Path
import ast,fcntl,hashlib,json,os,subprocess,tempfile,zipfile
R=Path(__file__).resolve().parent;A=R.parent/'anykernel3-source';src=(R/'anykernel.sh').read_text()
tree=ast.parse((A/'test_marble_installer.py').read_text());mock=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='mock' for t in n.targets))
mock=mock.replace("if os.getenv('FAIL_AT')=='dd:'+part:sys.exit(1)","if os.getenv('FAIL_AT')=='dd:partial:'+part:\n  with open(out,'r+b') as f:f.write(b'partial-write')\n  sys.exit(1)\n if os.getenv('FAIL_AT')=='dd:'+part:sys.exit(1)")
mock=mock.replace("if n=='lptools':\n cmd,part=a[:2]", "if n=='lptools' and a==['free']:\n print('Best group seems to be '+os.getenv('LP_GROUP','qti_dynamic_partitions_a'));print('Free space: '+os.getenv('LP_FREE','5000000'));sys.exit(0)\nif n=='lptools':\n cmd,part=a[:2]")
parts=['boot_a','vendor_boot_a','dtbo_a','vendor_a','vendor_dlkm_a','recovery_a','vbmeta_system_a','vbmeta_a'];changed=['vendor_dlkm_a','recovery_a','vbmeta_a'];other=['system_a','system_ext_a','product_a','odm_a','mi_ext_a']
old=['a5cabaccd441e3a20712c8bdae99ce64bd9f476a48d0ca075c6ba52869945dda','931ac12c7004359dd999a9879c0ba830a6041feb604cb36c77e854ed5189567c','fa35b3b3b9299cd20afe52eef80be43ceb4629e0e26029a32e44c5dde1c0c5c3','f0c3b531d76f41ee25eda07e31bed4cff44a16672d2bb285b53d07abf3419f60','930ed18b8db022f9af7704af3c84919c8412eda2028b9dc0600874a1c6cee9ad','5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724','19257a52de8eafe1af783e2ca9e3a98e1a643533e567521bb5721939f9d0dcd5','4a62cb3e6c35c198212eedc24408b180150abf4e0a5a2d7d956f6d19b89d1eb3']
new=['853c6348dc15ce2c88000086121cc48041e2f07f57962dbc403fb44cbdc52719','172e747187f8f4f997deee6114a6fed574dddb067be45eb3b101b75da50838db','bb414aa49471d0b6a0a8299c2f177e75f47c38e0547cefc68c322c4713ddd7d8']
otherhash=['9bfefd6b0349ae636e8331d1db190efbb9210c13a5d7fb930dac75601ed6d65e','716b6a64ccf7fb526f4c5de6837b826915f61348dc1624bd31e2dd1d4ef90ad1','084aa0618f37c0b492ad369cc67fb5fa3322476cc231fa35cc313f6b18a24bf9','d229e2368ce0569b084656c2f04c4adac5eb49d1ade04b829b7fdbf22cce9973','5f3379ae53bc055b0007bd67007dab929c6a96a601b3f60448a9ba0a6ba89a7d']
sha=lambda b:hashlib.sha256(b).hexdigest()
def data(label,size):
 b=(label+':').encode();return (b*((size//len(b))+1))[:size]
def case(name,choice='yes',slot='_a',sku='marble',snapshot='none',free='9000000',fail='',corrupt='',wrong_source='',restore=False,real_zip=False,wrong_restore_serial=False,bad_restore_image=False,lp_free='5000000',lp_group='qti_dynamic_partitions_a'):
 with tempfile.TemporaryDirectory(prefix='marble-integrated-') as tmp:
  t=Path(tmp)
  for d in ['bin','by-name','mapper','raw','tools','META-INF/com/google/android','data/media/0']:(t/d).mkdir(parents=True,exist_ok=True)
  (t/'mounts').write_text('')
  for n in ['id','getprop','bootctl','blockdev','sync','df','lptools','dd']:
   p=t/'bin'/n;p.write_text(mock);p.chmod(0o755)
  for n in ['keychoice','zipstore']:
   p=t/'tools'/n;p.write_text(mock);p.chmod(0o755)
  (t/'tools/busybox').write_text('fixture busybox');(t/'META-INF/com/google/android/update-binary').write_text('fixture wrapper');(t/'META-INF/com/google/android/updater-script').write_text('fixture updater')
  text=src;original={};target={}
  for i,n in enumerate(parts):
   original[n]=data('old-'+n,4096);target[n]=data('new-'+n,8192 if n=='vendor_dlkm_a' else 4096) if n in changed else original[n]
   text=text.replace(old[i],sha(original[n]));p=t/('raw' if n in ('vendor_a','vendor_dlkm_a') else 'by-name')/n;p.write_bytes(original[n])
   if n in ('vendor_a','vendor_dlkm_a'):(t/'mapper'/n).symlink_to(p)
  for i,n in enumerate(changed):text=text.replace(new[i],sha(target[n]))
  for i,n in enumerate(other):
   b=data('other-'+n,4096);(t/'raw'/n).write_bytes(b);(t/'mapper'/n).symlink_to(t/'raw'/n);text=text.replace(otherhash[i],sha(b))
  if wrong_source:(t/('raw' if wrong_source in ('vendor_a','vendor_dlkm_a') else 'by-name')/wrong_source).write_bytes(b'X'*4096)
  (t/'by-name/super').write_bytes(b'S'*40960)
  text=text.replace('PATH=/system/bin:/sbin:/vendor/bin:$PATH','PATH='+str(t/'bin')+':/usr/bin:/bin')
  text=text.replace('/system/bin/lptools',str(t/'bin/lptools')).replace('/dev/block/by-name',str(t/'by-name')).replace('/dev/block/mapper',str(t/'mapper')).replace('/proc/mounts',str(t/'mounts')).replace('/data/media/0',str(t/'data/media/0')).replace('/tmp/marble-dd.log',str(t/'dd.log')).replace('test -b ','test -f ')
  text=text.replace('2770fc79668cb38d2967193453f08180192eb72da9a929c890357fddd6fa0dab',sha((t/'bin/lptools').read_bytes()))
  for a,b in [('9663676416','40960'),('310988800','8192'),('309940224','4096'),('1615413248','4096'),('4694753280','4096'),('201326592','4096'),('100663296','4096'),('104857600','4096'),('25165824','4096'),('131072','4096'),('760135680','4096'),('771301376','4096'),('40873984','4096'),('196558848','4096')]:text=text.replace(a,b)
  (t/'anykernel.sh').write_text(text);archive=t/'input.zip'
  with zipfile.ZipFile(archive,'w') as z:
   for n in changed:z.writestr('images/'+n+'.img',b'corrupt' if corrupt==n else target[n])
  env={**os.environ,'TMPDIR':str(t),'MOCKROOT':str(t),'SLOT':slot,'SKU':sku,'SNAPSHOT':snapshot,'FREE':free,'CHOICE':choice,'FAIL_AT':fail,'SERIAL':'fixture123','LP_FREE':lp_free,'LP_GROUP':lp_group}
  if real_zip:env['REAL_ZIPSTORE']=str(A/'zipstore')
  recdir=R.parent/'recovery-flash-incremental-20261116/recovery-fixture';shell=['qemu-aarch64','-E',f'LD_LIBRARY_PATH={recdir}/system/lib64',str(recdir/'system/bin/linker64'),str(recdir/'system/bin/sh')]
  def run(z,e):
   rd,wr=os.pipe();high=fcntl.fcntl(wr,fcntl.F_DUPFD,30);os.close(wr)
   try:p=subprocess.run([*shell,str(t/'anykernel.sh')],cwd=t,env={**e,'OUTFD':str(high),'ZIPFILE':str(z)},pass_fds=(high,),capture_output=True,timeout=90)
   finally:os.close(high);ui=os.read(rd,65536).decode(errors='replace');os.close(rd)
   return p,ui
  p,ui=run(archive,env);actions=(t/'commands').read_text().splitlines() if (t/'commands').exists() else []
  if name in ('yes','no','real_zip'):
   assert p.returncode==0,(name,ui,p.stderr.decode(),actions)
   for n in parts:assert (t/('raw' if n in ('vendor_a','vendor_dlkm_a') else 'by-name')/n).read_bytes()==target[n],n
   assert [x for x in actions if x.startswith('dd:')]==['dd:vendor_dlkm_a','dd:recovery_a','dd:vbmeta_a']
  else:
   assert p.returncode!=0,(name,ui,actions)
   if not fail or fail=='backup':assert not any(x.startswith(('lptools:resize','dd:')) for x in actions),(name,actions)
  if restore:
   zips=list((t/'data/media/0/MarbleKernelBackups').glob('*.zip'));assert len(zips)==1,(name,ui,actions)
   with zipfile.ZipFile(zips[0]) as z:
    for n in parts:assert z.read('images/'+n+'.img')==original[n],n
   if bad_restore_image:
    with zipfile.ZipFile(zips[0]) as z:items={n:z.read(n) for n in z.namelist()}
    items['images/recovery_a.img']=b'corrupt';zips[0].unlink()
    with zipfile.ZipFile(zips[0],'w') as z:
     for n,b in items.items():z.writestr(n,b)
   (t/'restore.serial').write_text('fixture123\n');prior=(t/'commands').read_text() if (t/'commands').exists() else ''
   p2,ui2=run(zips[0],{**env,'FAIL_AT':'','SERIAL':'different' if wrong_restore_serial else 'fixture123'})
   if wrong_restore_serial or bad_restore_image:
    assert p2.returncode!=0,(name,ui2) 
    assert ((t/'commands').read_text() if (t/'commands').exists() else '')==prior,(name,ui2)
   else:
    assert p2.returncode==0,(name,ui2,p2.stderr.decode())
    for n in parts:assert (t/('raw' if n in ('vendor_a','vendor_dlkm_a') else 'by-name')/n).read_bytes()==original[n],(name,n)
  return {'case':name,'exit':p.returncode,'restore_checked':restore,'wrong_restore_serial':wrong_restore_serial,'bad_restore_image':bad_restore_image,'actions':actions}
cases=[case('yes',restore=True),case('real_zip',real_zip=True,restore=True),case('yes',restore=True,wrong_restore_serial=True),case('yes',restore=True,bad_restore_image=True),case('no',choice='no'),case('timeout',choice='timeout'),case('wrong_slot',slot='_b'),case('wrong_sku',sku='other'),case('snapshot',snapshot='merging'),case('no_space',free='1'),case('no_dynamic_space',lp_free='1'),case('wrong_group',lp_group='other'),case('bad_source_recovery',wrong_source='recovery_a'),case('bad_source_boot',wrong_source='boot_a'),case('backup_failure',fail='backup'),case('partial_recovery',fail='dd:partial:recovery_a',restore=True)]
for n in changed:cases.append(case('corrupt_'+n,corrupt=n))
for f in ['lptools:unmap:vendor_dlkm_a','lptools:resize:vendor_dlkm_a','lptools:map:vendor_dlkm_a','dd:vendor_dlkm_a','dd:recovery_a','dd:vbmeta_a']:
 cases.append(case('fail_'+f,fail=f,restore=True))
result={'status':'PASS_MOCKED_RECOVERY_CONTROL_FLOW_ONLY','cases':cases,'device_write_tested':False,'limitations':'regular simulated files, fake block tools, Recovery shell under QEMU'}
(R/'installer-fixture-results.json').write_text(json.dumps(result,indent=2)+'\n');print('PASS',len(cases),'cases')

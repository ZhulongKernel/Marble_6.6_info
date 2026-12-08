from pathlib import Path
import hashlib,json,re,shutil,subprocess
O=Path(__file__).resolve().parent;R=O.parents[2];F=Path('/var/tmp/marble-mink-probe/rootfs');T=Path('/var/tmp/marble-rpc-loader')
mounts=[('/mnt/marble-native-vndk',T/'vndk.img'),('/mnt/marble-native-system',R/'stock/system.img'),('/mnt/marble-native-systemext',R/'stock/system_ext.img')]
active=[];records={}
try:
 for directory,source in mounts:
  m=Path(directory);m.mkdir(exist_ok=True);assert subprocess.call(['mountpoint','-q',str(m)])!=0;subprocess.run(['mount','-o','loop,ro',str(source),str(m)],check=True);active.append(m)
 sources=[(Path('/mnt/marble-vendor-original/lib64'),'vendor/lib64'),(Path('/mnt/marble-native-vndk/lib64'),'apex/com.android.vndk.v32/lib64'),(Path('/mnt/marble-native-system/system/lib64'),'system/lib64'),(Path('/mnt/marble-native-systemext/lib64'),'system_ext/lib64')]
 todo=[O.parent/'inputs/lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so',O.parent/'pixel-libminkdescriptor.so'];seen=set();missing=[]
 while todo:
  p=todo.pop()
  if str(p) in seen:continue
  seen.add(str(p))
  for name in re.findall(r'\(NEEDED\).*\[(.*?)\]',subprocess.check_output(['readelf','-dW',str(p)],text=True)):
   found=False
   for src,logical in sources:
    sp=src/name
    if not sp.exists():continue
    found=True;target=F/logical/name;target.parent.mkdir(parents=True,exist_ok=True)
    if not target.exists():shutil.copyfile(sp,target)
    records[logical+'/'+name]={'source':str(sp),'source_sha256':hashlib.sha256(sp.read_bytes()).hexdigest(),'rootfs_sha256':hashlib.sha256(target.read_bytes()).hexdigest()};todo.append(sp);break
   if not found:missing.append(name)
 result={'copied_or_checked':records,'unresolved_by_flat_source_scan':sorted(set(missing)),'notes':'Read-only mounts, original source libs only; no replacement of existing rootfs libraries. Namespace resolution is tested separately by actual Android linker.','source_images':{str(p):p.stat().st_size for _,p in mounts}}
 (O/'dependency-inputs.json').write_text(json.dumps(result,indent=2)+'\n');print('SOURCE_DEPENDENCIES',len(records),'UNRESOLVED',result['unresolved_by_flat_source_scan'])
finally:
 for m in reversed(active):subprocess.run(['umount',str(m)],check=True)

from pathlib import Path
import hashlib,json,re,shutil,subprocess
O=Path(__file__).resolve().parent;A=O.parent;F=Path('/var/tmp/marble-mink-probe/rootfs');V=Path('/mnt/marble-vendor-original/lib64');T=Path('/var/tmp/marble-rpc-loader')
for node in ['smcinvoke','qseecom','tee0','binder','hwbinder']:assert not (F/'dev'/node).exists()
old=A/'inputs/lib64/libminkdescriptor.so';new=A/'pixel-libminkdescriptor.so';shutil.copyfile(old,F/'vendor/lib64/libminkdescriptor.so');shutil.copyfile(new,F/'vendor/lib64/libminkdescriptor_native_candidate.so')
impl=A/'inputs/lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so';(F/'vendor/lib64/hw').mkdir(exist_ok=True);shutil.copyfile(impl,F/'vendor/lib64/hw'/impl.name);todo=[impl,new];seen=set();dependency_hashes={}
while todo:
 p=todo.pop()
 if p.name in seen:continue
 seen.add(p.name)
 for name in re.findall(r'\(NEEDED\).*\[(.*?)\]',subprocess.check_output(['readelf','-dW',str(p)],text=True)):
  if (V/name).exists():
   dependency_hashes[name]=hashlib.sha256((V/name).read_bytes()).hexdigest()
   if not (F/'vendor/lib64'/name).exists():shutil.copyfile(V/name,F/'vendor/lib64'/name)
   todo.append(V/name)
results={}
for kind in ['stock','native']:
 binary=F/'vendor/bin'/('mink_'+kind+'_alternative_probe')
 cmd=['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-fPIC','-pie','-O2','-Wall','-Wextra','-Werror','-Wl,-e,_start','-Wl,-E','-Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64','-Wl,-z,relro,-z,now,-z,noexecstack','-L'+str(T/'namespaces/system'),'-lc','-ldl','-o',str(binary),str(O/'native_probe.c')]
 if kind=='native':cmd.append('-DNATIVE')
 subprocess.run(cmd,check=True)
 assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0;subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
 try:r=subprocess.run(['chroot',str(F),'/qemu','/apex/com.android.runtime/bin/linker64','/vendor/bin/'+binary.name],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
 finally:subprocess.run(['umount',str(F/'proc')],check=True)
 results[kind]={'exit_code':r.returncode,'output':r.stdout};print(kind,r.returncode,r.stdout)
result={'status':'OFFLINE_COMPARISON_ONLY_NOT_FOR_INTEGRATION','libraries_sha256':{n:hashlib.sha256(p.read_bytes()).hexdigest() for n,p in [('stock',old),('native',new),('original_qtee_impl',impl)]},'results':results,'stock_vendor_dependency_hashes':dependency_hashes,'phone_or_images_modified':False,'limits':'Bionic exported Object API error propagation and RTLD_NOW load only; no real TEE/DSP/binder, no AT_SECURE namespace acceptance yet, no original GP session/callback success or native ACK validation. Test Object API has a controlled ioctl boundary, library CFI remains active.'}
(O/'android-probe.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));raise SystemExit(0 if all(x['exit_code']==0 for x in results.values()) else 1)

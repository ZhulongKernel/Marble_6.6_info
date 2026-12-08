from pathlib import Path
import hashlib,json,re,shutil,subprocess
O=Path(__file__).resolve().parent;A=O.parent;F=Path('/var/tmp/marble-mink-probe/rootfs');T=Path('/var/tmp/marble-rpc-loader');V=Path('/mnt/marble-vendor-original/lib64');F.parent.mkdir(exist_ok=True)
if not F.exists():subprocess.run(['cp','-a','--reflink=auto',str(T/'rootfs'),str(F)],check=True)
source=A/'inputs/lib64/libminkdescriptor.so';assert hashlib.sha256(source.read_bytes()).hexdigest()=='b4202c8ceb649a829f00d8d5bfd548de7bfbb42d9370056be77791e88b234c63'
shutil.copyfile(source,F/'vendor/lib64/libminkdescriptor.so');todo=[source];seen=set()
while todo:
 p=todo.pop()
 if p.name in seen:continue
 seen.add(p.name)
 d=subprocess.check_output(['readelf','-dW',str(p)],text=True)
 for name in re.findall(r'\(NEEDED\).*\[(.*?)\]',d):
  if (V/name).exists():
   if not (F/'vendor/lib64'/name).exists():shutil.copyfile(V/name,F/'vendor/lib64'/name)
   todo.append(V/name)
subprocess.run(['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-fPIC','-pie','-O2','-Wall','-Wextra','-Werror','-Wl,-e,_start','-Wl,-E','-Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64','-Wl,-z,relro,-z,now,-z,noexecstack','-L'+str(T/'namespaces/system'),'-lc','-ldl','-o',str(F/'vendor/bin/mink_abi_probe'),str(O/'original_mink_probe.c')],check=True)
assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0;subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
try:r=subprocess.run(['chroot',str(F),'/qemu','/apex/com.android.runtime/bin/linker64','/vendor/bin/mink_abi_probe'],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
finally:subprocess.run(['umount',str(F/'proc')],check=True)
out={'exit_code':r.returncode,'original_lib_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'output':r.stdout,'real_execution':'original libminkdescriptor invoke_over_ioctl @0x5d1c under stock Bionic','controlled_boundary':'synthetic inactive context fd99, zero arguments, ioctl models ENOTTY or backend nonzero123; no TEE session called'};(O/'original-mink-probe.json').write_text(json.dumps(out,indent=2)+'\n');(O/'original-mink-probe.log').write_text(r.stdout);print(r.stdout);assert r.returncode==0

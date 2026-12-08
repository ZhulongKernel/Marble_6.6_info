from pathlib import Path
import hashlib,json,shutil,subprocess
O=Path(__file__).resolve().parent;A=O.parent;T=Path('/var/tmp/marble-rpc-loader');F=Path('/var/tmp/marble-rpc-session-compat/rootfs')
manifest=json.loads((O/'manifest.json').read_text());prepared=json.loads((A/'prepared-rpc-manifest.json').read_text())
inputs={}
for logical,meta in prepared['artifacts'].items():
 name=Path(logical).name;src=O/name if name=='libcdsprpc.so' else A/'prepared-rpc'/name
 digest=hashlib.sha256(src.read_bytes()).hexdigest();expected=manifest['output_sha256'] if name=='libcdsprpc.so' else meta['sha256'];assert digest==expected
 shutil.copyfile(src,F/logical.lstrip('/'));inputs[logical]=digest
for name,meta in json.loads((O/'snpe-inputs.json').read_text()).items():
 src=Path('/mnt/marble-vendor-original/lib64')/name;assert hashlib.sha256(src.read_bytes()).hexdigest()==meta['sha256'];shutil.copyfile(src,F/'vendor/lib64'/name);inputs['/vendor/lib64/'+name]=meta['sha256']
config=A.parents[1]/'device-test/attempt-4/confirmed-resume-failure-143951Z/ld.config.txt'
assert (F/'linkerconfig/ld.config.txt').read_bytes()==config.read_bytes()
inputs['/linkerconfig/ld.config.txt']=hashlib.sha256(config.read_bytes()).hexdigest()
inputs['/apex/com.android.runtime/bin/linker64']=hashlib.sha256((F/'apex/com.android.runtime/bin/linker64').read_bytes()).hexdigest()
source=(A/'rpc_sphal_probe.c').read_text().replace('"libadsprpc.so","libcdsprpc.so","libsdsprpc.so"','"libcdsprpc.so","libadsprpc.so","libsdsprpc.so","libSnpeHtpV68Stub.so","libSnpeHtpV69Stub.so"').replace('i<3','i<5').replace('dlsym(h,"remote_handle_open")','dlsym(h,i<3?"remote_handle_open":"stubLoadMemAllocFuncs")')
probe=F.parent/'secure_probe.c';probe.write_text(source)
subprocess.run(['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-fPIC','-pie','-O2','-Wall','-Wextra','-Werror','-DREQUIRE_SECURE=1','-Wl,-e,_start','-Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64','-Wl,-z,relro,-z,now,-z,noexecstack','-L'+str(T/'namespaces/system'),'-lc','-ldl','-o',str(F/'system/bin/rpc_session_secure_probe'),str(probe)],check=True)
assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0
subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
out={};hidden=None
try:
 subprocess.run(['setcap','cap_net_bind_service=ep',str(F/'qemu')],check=True)
 for missing in [None,'libmrpc_heap.so','android.hardware.common-V2-ndk.so']:
  if missing:
   hidden=F/'vendor/lib64'/missing;hidden.rename(str(hidden)+'.session-negative')
  r=subprocess.run(['chroot','--userspec=65534:65534',str(F),'/qemu','/apex/com.android.runtime/bin/linker64','/system/bin/rpc_session_secure_probe'],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
  key=missing or 'positive';out[key]={'exit_code':r.returncode,'output':r.stdout};(O/f'secure-{key}.log').write_text(r.stdout)
  print(key,'exit',r.returncode);print(r.stdout)
  if missing:
   assert r.returncode==71 and f'library "{missing}" not found' in r.stdout
   Path(str(hidden)+'.session-negative').rename(hidden);hidden=None
  else:assert r.returncode==0 and 'AT_SECURE=1' in r.stdout and r.stdout.count('actual SPHAL RTLD_NOW export PASS')==5
finally:
 if hidden:Path(str(hidden)+'.session-negative').rename(hidden)
 subprocess.run(['setcap','-r',str(F/'qemu')],check=True);subprocess.run(['umount',str(F/'proc')],check=True)
(O/'secure-loader-results.json').write_text(json.dumps({'inputs':inputs,'cases':out,'limit':'actual Bionic secure namespace loading only; SELinux, DSP, camera service and firmware not emulated'},indent=2)+'\n')
print('CANDIDATE_SECURE_SPHAL_5ELF_AND_TWO_DEPENDENCY_NEGATIVES_PASS')

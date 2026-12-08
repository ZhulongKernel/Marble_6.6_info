from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;F=Path('/var/tmp/marble-mink-probe/rootfs');T=Path('/var/tmp/marble-rpc-loader');lib=F/'vendor/lib64/libminkdescriptor.so'
assert hashlib.sha256(lib.read_bytes()).hexdigest()=='b4202c8ceb649a829f00d8d5bfd548de7bfbb42d9370056be77791e88b234c63'
cmd=['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-fPIC','-pie','-O2','-Wall','-Wextra','-Werror','-Wl,-e,_start','-Wl,-E','-Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64','-Wl,-z,relro,-z,now,-z,noexecstack','-L'+str(T/'namespaces/system'),'-lc','-ldl','-o',str(F/'vendor/bin/mink_callback_probe'),str(O/'original_mink_callback_probe.c')];subprocess.run(cmd,check=True)
assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0;subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
try:r=subprocess.run(['chroot',str(F),'/qemu','/apex/com.android.runtime/bin/linker64','/vendor/bin/mink_callback_probe'],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
finally:subprocess.run(['umount',str(F/'proc')],check=True)
result={'exit_code':r.returncode,'original_lib_sha256':hashlib.sha256(lib.read_bytes()).hexdigest(),'probe_source_sha256':hashlib.sha256((O/'original_mink_callback_probe.c').read_bytes()).hexdigest(),'real_execution':'Original stock callback worker @0x75ac under Bionic/QEMU','controlled_boundaries':'Synthetic serverfd99 ACCEPT, getLocalObj/marshalRequestIn and test object dispatch/CFI; object method returns123. No real TEE, no production CFI changes.','output':r.stdout,'limits':'Shows accepted OI and target release after dispatched method failure. Does not establish remote OI ownership before ACCEPT or secure caller rollback on errors.'}
(O/'original-callback-probe.json').write_text(json.dumps(result,indent=2)+'\n');(O/'original-callback-probe.log').write_text(r.stdout);print(json.dumps(result,indent=2));raise SystemExit(r.returncode)

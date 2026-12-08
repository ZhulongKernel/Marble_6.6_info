from pathlib import Path
import hashlib,json,re,subprocess
O=Path(__file__).resolve().parent;F=Path('/var/tmp/marble-mink-probe/rootfs');T=Path('/var/tmp/marble-rpc-loader');config=O.parents[2]/'device-test/attempt-4/confirmed-resume-failure-143951Z/ld.config.txt'
assert (F/'linkerconfig/ld.config.txt').read_bytes()==config.read_bytes()
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
inputs={'ld.config.txt':sha(config),'linker64':sha(F/'apex/com.android.runtime/bin/linker64')};results={};binaries={}
for kind,src in [('stock',O.parent/'inputs/lib64/libminkdescriptor.so'),('native',O.parent/'pixel-libminkdescriptor.so')]:
 slots={}
 for line in subprocess.check_output(['readelf','-rW',str(src)],text=True).splitlines():
  f=line.split()
  if len(f)>=5 and f[2]=='R_AARCH64_JUMP_SLOT' and f[4].split('@')[0] in ['ioctl','__open_2']:slots[f[4].split('@')[0]]=int(f[0],16)
 assert len(slots)==2;inputs[kind]={'sha256':sha(src),'io_got_offsets':slots}
 for ns in ['vendor','sphal']:
  logical=('/vendor/bin/' if ns=='vendor' else '/system/bin/')+f'mink_secure_{ns}_{kind}_probe';binary=F/logical.lstrip('/');binaries[ns,kind]=logical
  cmd=['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-fPIC','-pie','-O2','-Wall','-Wextra','-Werror','-DREQUIRE_SECURE','-DIOCTL_GOT='+hex(slots['ioctl']),'-DOPEN_GOT='+hex(slots['__open_2']),'-Wl,-e,_start','-Wl,-E','-Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64','-Wl,-z,relro,-z,now,-z,noexecstack','-L'+str(T/'namespaces/system'),'-lc','-ldl','-o',str(binary),str(O/'native_probe.c')]
  if kind=='native':cmd.append('-DNATIVE')
  if ns=='sphal':cmd+=['-DUSE_SPHAL','-DLOAD_MINK_ONLY']
  subprocess.run(cmd,check=True)
hidden=None
assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0;subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
try:
 subprocess.run(['setcap','cap_net_bind_service=ep',str(F/'qemu')],check=True)
 for missing in [False,True]:
  if missing:
   hidden=F/'vendor/lib64/libqcbor.so';assert hidden.exists();hidden.rename(hidden.with_suffix('.so.hidden-native-probe'))
  for ns in ['vendor','sphal']:
   for kind in ['stock','native']:
    r=subprocess.run(['chroot','--userspec=65534:65534',str(F),'/qemu','/apex/com.android.runtime/bin/linker64',binaries[ns,kind]],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
    key=ns+'-'+kind+('-missing-qcbor' if missing else '-positive');results[key]={'exit_code':r.returncode,'output':r.stdout};(O/(key+'.log')).write_text(r.stdout);print(key,r.returncode,r.stdout)
    assert 'AT_SECURE=1' in r.stdout
    if missing:assert r.returncode==71 and 'libqcbor.so' in r.stdout
    else:assert r.returncode==0
  if hidden:hidden.with_suffix('.so.hidden-native-probe').rename(hidden);hidden=None
finally:
 if hidden:hidden.with_suffix('.so.hidden-native-probe').rename(hidden)
 subprocess.run(['setcap','-r',str(F/'qemu')],check=True);subprocess.run(['umount',str(F/'proc')],check=True)
result={'status':'SECURE_LINKER_AND_ERROR_PATH_COMPARISON_NOT_INTEGRATION_APPROVAL','inputs':inputs,'cases':results,'namespace_scope':'Original TAL/qteeconnector runs in vendor default namespace. Mink also separately tested in exported system SPHAL namespace. qteeconnector implementation itself is not SPHAL-loadable under original policy (libxml2 not allowed), equally for stock/native; policy unchanged.','limits':'Actual Bionic AT_SECURE, original namespace configuration and library CFI. Controlled IO GOT hooks only in SPHAL test; vendor uses exported interposition. No production binary/code/CFI or namespace changes. No real TEE sessions, accepted callback success, native ACK acceptance or wallet recovery.'};(O/'secure-android-probe.json').write_text(json.dumps(result,indent=2)+'\n');print('ALL_8_SECURE_NAMESPACE_ERROR_AND_DEPENDENCY_CASES_PASS')

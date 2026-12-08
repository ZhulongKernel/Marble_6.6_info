"""Independent re-execution; never changes the author's test rootfs or candidate."""
from pathlib import Path
import hashlib,json,shutil,subprocess
O=Path(__file__).resolve().parent;A=O.parent
source=Path('/var/tmp/marble-ir-lirc-offline/rootfs');F=Path('/var/tmp/marble-ir-independent/rootfs')
assert subprocess.call(['mountpoint','-q',str(source/'proc')])!=0
F.parent.mkdir(exist_ok=True)
if not F.exists():subprocess.run(['cp','-a','--reflink=auto',str(source),str(F)],check=True)
candidate=A/'consumerir.qcom.lirc-candidate.so';harness=A/'ir_android_harness'
shutil.copyfile(candidate,F/'vendor/lib64/consumerir.qcom.so');shutil.copyfile(harness,F/'vendor/bin/ir_android_harness')
inputs={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in [candidate,harness,A/'consumerir_lirc.c',A/'ir_hal_abi.h',A/'ir_android_harness.c',F/'vendor/lib64/consumerir.qcom.so',F/'apex/com.android.runtime/bin/linker64',F/'linkerconfig/ld.config.txt']}
assert inputs[str(candidate)]==inputs[str(F/'vendor/lib64/consumerir.qcom.so')]
assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0
(F/'proc').mkdir(exist_ok=True)
subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
try:
 r=subprocess.run(['chroot',str(F),'/qemu','/apex/com.android.runtime/bin/linker64','/vendor/bin/ir_android_harness'],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
finally:subprocess.run(['umount',str(F/'proc')],check=True)
(O/'replay.log').write_text(r.stdout)
out={'status':'independent_existing_harness_replay','exit_code':r.returncode,'inputs_sha256':inputs,'output':r.stdout,'device_or_image_writes':False,'limits':['ioctl/write/open/close/sleep boundaries are mocked','No actual IR waveform, enforcing SELinux or entire HIDL service execution']}
(O/'replay.json').write_text(json.dumps(out,indent=2)+'\n')
print(r.stdout);assert r.returncode==0 and 'IR_ANDROID_EXACT_CANDIDATE_BOUNDARY_TESTS_PASS' in r.stdout

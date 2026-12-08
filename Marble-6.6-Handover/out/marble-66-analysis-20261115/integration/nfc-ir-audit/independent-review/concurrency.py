from pathlib import Path
import argparse,hashlib,json,shutil,subprocess
O=Path(__file__).resolve().parent;A=O.parent;F=Path('/var/tmp/marble-ir-independent/rootfs')
parser=argparse.ArgumentParser();parser.add_argument('--negative-no-lock',action='store_true');args=parser.parse_args()
source=A/'consumerir.qcom.lirc-candidate.so';shutil.copyfile(source,F/'vendor/lib64/consumerir.qcom.so')
if args.negative_no_lock:
 text=(A/'consumerir_lirc.c').read_text();needle='while(__atomic_exchange_n(&tx_busy,1,__ATOMIC_ACQUIRE))sched_yield();';assert text.count(needle)==1
 negative=F.parent/'negative-no-lock.c';negative.write_text(text.replace(needle,'/* Test negative: serialization intentionally absent. */').replace('#include "ir_hal_abi.h"','#include "'+str(A/'ir_hal_abi.h')+'"'))
 subprocess.run(['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-shared','-fPIC','-O2','-Wall','-Wextra','-Werror','-fvisibility=hidden','-Wl,-soname,consumerir.qcom.so','-L'+str(F/'system/lib64'),str(negative),'-lc','-o',str(F/'vendor/lib64/consumerir.qcom.so')],check=True)
tested_sha=hashlib.sha256((F/'vendor/lib64/consumerir.qcom.so').read_bytes()).hexdigest()
subprocess.run(['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-fPIC','-pie','-O2','-Wall','-Wextra','-Werror','-Wl,-e,_start','-Wl,-E','-Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64','-Wl,-z,relro,-z,now,-z,noexecstack','-L'+str(F/'system/lib64'),'-lc','-ldl','-o',str(F/'vendor/bin/ir_concurrency_probe'),str(O/'concurrency.c')],check=True)
assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0;subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
try:r=subprocess.run(['chroot',str(F),'/qemu','/apex/com.android.runtime/bin/linker64','/vendor/bin/ir_concurrency_probe'],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=30)
finally:
 subprocess.run(['umount',str(F/'proc')],check=True)
 shutil.copyfile(source,F/'vendor/lib64/consumerir.qcom.so')
key='concurrency-negative-no-lock' if args.negative_no_lock else 'concurrency'
(O/f'{key}.log').write_text(r.stdout);out={'exit_code':r.returncode,'negative_without_lock':args.negative_no_lock,'tested_elf_sha256':tested_sha,'candidate_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'harness_source_sha256':hashlib.sha256((O/'concurrency.c').read_bytes()).hexdigest(),'output':r.stdout,'real_runtime':'actual stock Android linker, Bionic pthread_create/join and candidate HMI callbacks','controlled_boundaries':'device open/ioctl/write/close, tail nanosleep gate, and sched_yield counter wrapping real AArch64 syscall124','limit':'same-process serialization verified; not cross-process, cancellation or real device scheduling/waveform'};(O/f'{key}.json').write_text(json.dumps(out,indent=2)+'\n');print(r.stdout);assert r.returncode==(90 if args.negative_no_lock else 0)

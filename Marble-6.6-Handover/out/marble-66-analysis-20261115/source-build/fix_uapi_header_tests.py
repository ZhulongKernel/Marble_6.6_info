"""Minimal UAPI self-containment fixes; same-width fields retain ABI layout."""
import hashlib,json,re,subprocess
from pathlib import Path
K=Path('<WSL_HOME>/marble66-root-build-20261116/sm8450');R=Path(__file__).resolve().parent
changes=[]
def edit(rel,convert):
 p=K/rel;before=p.read_text();after=convert(before);assert before!=after
 p.write_text(after);changes.append({'path':rel,'before_sha256':hashlib.sha256(before.encode()).hexdigest(),'after_sha256':hashlib.sha256(after.encode()).hexdigest()})
edit('include/uapi/media/ispv3_defs.h',lambda t:re.sub(r'\b(uint32_t|int32_t|uint64_t)\b',lambda m:{'uint32_t':'__u32','int32_t':'__s32','uint64_t':'__u64'}[m[0]],t))
def video(t):
 old='#ifndef __KERNEL__\n#include <sys/time.h>\n#endif';assert t.count(old)==1
 return t.replace(old,'#ifndef __KERNEL__\n#include <sys/time.h>\n#include <time.h>\n#endif')
edit('include/uapi/linux/videodev2.h',video)
patch=subprocess.check_output(['git','-C',str(K),'diff','--','include/uapi/media/ispv3_defs.h','include/uapi/linux/videodev2.h'])
(R/'uapi-self-containment.patch').write_bytes(patch)
(R/'uapi-self-containment-fix.json').write_text(json.dumps({'reason':'Original standalone installed-header test failed: undefined fixed-width C typedefs and timespec omitted by host sys/time.h','changes':changes,'abi_intent':'uint32_t -> __u32, int32_t -> __s32, uint64_t -> __u64 retain widths/signedness; userspace time.h include only; actual cross-target layout check required','security_config_unchanged':True},indent=2)+'\n')
print('Two UAPI headers repaired; standalone-header and actual kernel build must be rerun')

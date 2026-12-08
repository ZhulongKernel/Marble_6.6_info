#!/usr/bin/env python3
"""Record real host/payload binaries and unchanged upstream linker assertions."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess

HERE=Path(__file__).resolve().parent
OUT=HERE/'kpm-gcc15-artifacts'
repo=HERE/'SukiSU_KernelPatch_patch'
pin='1c5b608916357ac86a94cc736e235db1fac4a29d'
assert subprocess.check_output(['git','-C',str(repo),'rev-parse','HEAD'],text=True).strip()==pin
assert not subprocess.check_output(['git','-C',str(repo),'status','--porcelain'],text=True).strip()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert struct.unpack_from('<H',(OUT/'kpimg.elf').read_bytes(),18)[0]==183
assert struct.unpack_from('<H',(OUT/'kptools').read_bytes(),18)[0]==62
report={'status':'REAL_KPM_PAYLOAD_AND_HOST_TOOL_BUILD_PASS_RUNTIME_PENDING','source_commit':pin,
        'payload_compiler':(OUT/'compiler-version.txt').read_text().splitlines()[0],
        'payload_flags':'freestanding upstream flags + -fno-pie -fno-pic -fno-stack-protector; AArch64 binutils',
        'upstream_linker_script_sha256':sha(repo/'kernel/kpimg.lds'),
        'upstream_linker_assertions':'unchanged; map<4KiB and zero GOT/PLT/RELRO/RELRDYN all passed',
        'files':{name:sha(OUT/name) for name in ['kpimg','kpimg.elf','kptools','build.log']},
        'main_kernel':'NOT BUILT; payload compiler does not replace mandatory Android Clang18 for main kernel'}
(OUT/'BUILD-PROVENANCE.json').write_text(json.dumps(report,indent=2)+'\n')
print(report['status'])

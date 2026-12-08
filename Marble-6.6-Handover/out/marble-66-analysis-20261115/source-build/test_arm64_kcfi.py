import hashlib,json,subprocess,sys
from pathlib import Path
R=Path(__file__).resolve().parent;sys.path.insert(0,str(R/'root-support'))
from arm64_kcfi import inspect,verify_module
B=Path('<WSL_HOME>/marble66-root-build-20261116/build/kcfi-fixture');B.mkdir(exist_ok=True)
T=Path('<WSL_HOME>/marble66-toolchain-r510928/bin/clang')
source=B/'fixture.c';source.write_text('int init_module(void) { return 0; }\nvoid cleanup_module(void) {}\n')
for name,flags in [('protected',['-fsanitize=kcfi']),('unprotected',[])]:subprocess.run([str(T),'--target=aarch64-linux-gnu','-O2','-ffreestanding',*flags,'-c',str(source),'-o',str(B/(name+'.o'))],check=True)
data,prefixes=inspect(B/'protected.o');expected={k:prefixes[k]['hash'] for k in ['init_module','cleanup_module']};positive=verify_module(B/'protected.o',expected)
negative={}
def rejects(label,path,hashes=expected):
 try:verify_module(path,hashes)
 except AssertionError as e:negative[label]=str(e)
 else:raise AssertionError('Negative was wrongly accepted: '+label)
rejects('same compiler without KCFI',B/'unprotected.o')
bad=bytearray(data);start=prefixes['init_module']['file_offset'];bad[start:start+4]=b'\0'*4;(B/'zero-hash.o').write_bytes(bad);rejects('zeroed actual CFI hash',B/'zero-hash.o')
rejects('wrong function type hash',B/'protected.o',{**expected,'init_module':expected['init_module']^1})
report={'passed':True,'compiler_sha256':hashlib.sha256(T.resolve().read_bytes()).hexdigest(),'expected_entry_hashes':expected,'positive':positive,'negative_rejections':negative,'kernel_source_basis':'include/linux/cfi.h cfi_get_offset() returns4 and cfi_get_func_hash reads that preceding u32; no ARM64 override','scope':'Real ARM64 ELF prefix metadata; proves neither runtime behavior nor every indirect-call path'}
data_source=B/'data-only.c';data_source.write_text('const unsigned int qmi_data[] = {1,2,3};\n')
subprocess.run([str(T),'--target=aarch64-linux-gnu','-O2','-ffreestanding','-fsanitize=kcfi','-c',str(data_source),'-o',str(B/'data-only.o')],check=True)
report['data_only_positive']=verify_module(B/'data-only.o',expected)
(R/'arm64-kcfi-fixture.json').write_text(json.dumps(report,indent=2)+'\n');print('AArch64 KCFI positive + three negative tests PASS',expected)

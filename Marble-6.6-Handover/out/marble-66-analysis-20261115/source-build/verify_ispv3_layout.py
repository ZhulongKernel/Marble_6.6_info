"""Compare original/repaired ISPV3 record ABI for the actual AArch64 target."""
import hashlib,json,re,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent;K=Path('<WSL_HOME>/marble66-root-build-20261116/sm8450');B=K.parent/'build';D=B/'uapi-layout-check';D.mkdir(exist_ok=True)
rel='include/uapi/media/ispv3_defs.h'
old=subprocess.check_output(['git','-C',str(K),'show','HEAD:'+rel],text=True);new=(K/rel).read_text()
fields={'ispv3_control':['op_code','size','handle'],'ispv3_mfnr_capture_info':['full_keyframe_fd','full_refframe_fd','ds_keyframe_fd','ds_refframe_fd','result_fd','is_transfer_ds'],'ispv3_reg_array':['reg_addr','reg_data'],'ispv3_reg_burst_setting':['reg_addr','data_buf'],'ispv3_config_setting':['bus_type','access_mode','data_num','reg_array_buf','reg_burst_setting','reg_array'],'ispv3_info':['ispv3_fd','fd_mem','ispv3_miport_reg_pointer','ispv3_mitop_reg_pointer','ispv3_mitop_ocram_pointer','ispv3_ddr_pointer']}
terms=[]
for struct,names in fields.items():terms+=['sizeof(struct '+struct+')','_Alignof(struct '+struct+')']+['__builtin_offsetof(struct '+struct+','+n+')' for n in names]
values={}
for label,text in [('original',old),('repaired',new)]:
 # The original assumes stdint typedefs supplied by its includer. This prefix
 # supplies the standard target typedefs without importing host libc headers.
 text='#include <stdint.h>\n#include <linux/types.h>\n'+re.sub(r'^#include.*\n','',text,flags=re.M)+'\nconst unsigned long ABI[] = {'+','.join(terms)+'};\n'
 src=D/(label+'.c');out=D/(label+'.ll');src.write_text(text)
 subprocess.run(['<WSL_HOME>/marble66-toolchain-r510928/bin/clang','--target=aarch64-linux-gnu','-ffreestanding','-I'+str(B/'usr/include'),'-S','-emit-llvm',str(src),'-o',str(out)],check=True)
 data=out.read_text();line=next(x for x in data.splitlines() if x.startswith('@ABI ='));values[label]=[int(x) for x in re.findall(r'i64 (\d+)',line)]
assert values['original']==values['repaired']
report={'passed':True,'target':'aarch64-linux-gnu','structures':fields,'ordered_size_alignment_field_offset_expressions':terms,'original_and_repaired_values':values['repaired'],'scope':'ISPV3 type-layout equality; no device validation'}
(R/'uapi-layout-verification.json').write_text(json.dumps(report,indent=2)+'\n');print('AArch64 ISPV3 sizes, alignments, all field offsets identical:',len(terms),'values')

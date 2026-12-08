from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;V=O.parent/'legacy-smci-candidate'
s=(V/'source/smcinvoke/compat/smcinvoke.c').read_text();functions=[]
for name in ['get_fd_for_obj_pending','get_fd_for_obj','get_uhandle_from_tzhandle','smci_get_uhandle_pending','marshal_in_tzcb_req','marshal_out_invoke_req']:
 a=s.index('static int '+name+'(');b=s.index('{',a);depth=1;e=b+1
 while depth:
  if s[e]=='{':depth+=1
  if s[e]=='}':depth-=1
  e+=1
 functions.append(s[a:e])
prefix=(V/'test_marshal_prefix.c').read_text()
prefix=prefix.replace('#include "smcinvoke_legacy_abi.h"','#include "../legacy-smci-candidate/smcinvoke_legacy_abi.h"').replace('#include "smcinvoke_legacy_resources.h"','#include "../legacy-smci-candidate/smcinvoke_legacy_resources.h"')
prefix=prefix.replace('static void fput(struct file*f){frees++;','static int secure_refs;\nstatic void fput(struct file*f){if(f->cxt->tzhandle==5)secure_refs--;frees++;')
suffix=r'''
int main(void){
 for(int callback=0;callback<2;callback++)for(int allocation=0;allocation<2;allocation++){
  copies=allocations=reserves=unreserves=installs=frees=cbrefs=files_created=0;
  fail_copy=allocation?0:1;fail_allocation=allocation?4:0;secure_refs=2;
  unsigned char wire[256]={0},user[256]={0};struct smci_pending_handles pending={0};int ret;
  if(callback){struct smcinvoke_tzcb_req*r=(void*)wire;r->hdr.tzhandle=(int32_t)0x80020010U;r->hdr.counts=(1<<4)|(2<<8);r->args[0].b.size=3;r->args[1].handle=r->args[2].handle=5;struct smcinvoke_cb_txn tx={r,sizeof(wire),9};struct smcinvoke_accept req={.argsize=16,.buf_len=sizeof(user),.buf_addr=(uintptr_t)user};ret=marshal_in_tzcb_req(&tx,&req,16,&pending);}
  else {struct smcinvoke_cmd_req req={.counts=(1<<4)|(2<<12)};union smcinvoke_tz_args*a=(void*)(wire+sizeof(struct smcinvoke_msg_hdr));a[0].b.offset=128;a[0].b.size=3;a[1].handle=a[2].handle=5;union smcinvoke_arg args[3]={0};args[0].b.addr=(uintptr_t)user;ret=marshal_out_invoke_req(wire,sizeof(wire),&req,args,0,&pending);}
  assert(ret);smci_pending_finish(&pending,false);assert(secure_refs==(allocation?1:2)&&!installs);printf("V1_%s_%s_UNCLAIMED_REMOTE_REFS_%d_REPRODUCED\n",callback?"CALLBACK_OI":"INVOKE_OO",allocation?"SECOND_FILE_ALLOC_FAIL":"BUFFER_COPY_FAIL",secure_refs);
 }
 return 0;
}
'''
generated=O/'test_v1_negative_generated.c';generated.write_text(prefix+'\n'+'\n'.join(functions)+'\n'+suffix)
cmd=['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-Wno-unused-function','-fsanitize=address,undefined',str(generated),'-o','/var/tmp/marble-smci-v1-negative'];subprocess.run(cmd,check=True)
r=subprocess.run([cmd[-1]],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
result={'test_exit_code':r.returncode,'candidate_verdict':'V1_REJECTED_UNCLAIMED_REMOTE_REFERENCE_LEAK','v1_source_sha256':hashlib.sha256((V/'source/smcinvoke/compat/smcinvoke.c').read_bytes()).hexdigest(),'modeled_contract':'Each delivered remote OO/OI reference must be owned by a live file, retained cleanup record, or released once. Model credits fput for references that reached a file. Secure-world implementation not executed.','output':r.stdout}
(O/'v1-secure-ref-negative.json').write_text(json.dumps(result,indent=2)+'\n');(O/'v1-secure-ref-negative.log').write_text(r.stdout);print(json.dumps(result,indent=2));raise SystemExit(r.returncode)

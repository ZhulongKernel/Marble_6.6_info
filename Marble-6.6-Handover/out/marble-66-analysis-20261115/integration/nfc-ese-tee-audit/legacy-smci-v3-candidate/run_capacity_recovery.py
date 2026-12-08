from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;s=(O/'source/smcinvoke/compat/smcinvoke.c').read_text();a=s.index('static int smci_reserve_next_callback_locked(');b=s.index('{',a);depth=1;e=b+1
while depth:
 if s[e]=='{':depth+=1
 if s[e]=='}':depth-=1
 e+=1
actual=s[a:e]
prefix=(O/'test_marshal_prefix.c').read_text()
boundary=r'''
struct smcinvoke_server_info {struct smcinvoke_cb_txn*reqs_table;};
#define hash_for_each(table,bucket,txn,member) for((bucket)=0,(txn)=(table);((void)(bucket),(txn));(txn)=NULL)
'''
suffix=r'''
static unsigned callback_oi,callback_calls;
static int gate(void){
 struct {int32_t result;struct {int32_t handle;uint32_t op,counts;}hdr;} request={0};request.hdr.counts=callback_oi<<8;
 struct smcinvoke_cb_txn txn={.cb_req=(void*)&request};struct smcinvoke_server_info server={&txn};struct smci_pending_handles p={0};callback_calls++;
 int ret=smci_reserve_next_callback_locked(&p,&server);smci_pending_finish(&p,false);return ret;
}
static void run(unsigned n,unsigned oi,bool progress){
 assert(!module_refs&&!smci_remote_owner_count&&list_empty(&smci_remote_ready)&&list_empty(&smci_remote_quarantine));
 secure_refs[5]=n;secure_releases[5]=0;backend_ack=true;backend_ret=backend_result=0;smc_calls=shm_calls=shm_fail=fail_allocation=0;callback_oi=oi;callback_calls=0;callback_gate=gate;
 unsigned remaining=n;while(remaining){struct smci_pending_handles p={0};unsigned k=remaining>16?16:remaining;assert(!smci_pending_reserve_owners(&p,k));for(unsigned i=0;i<k;i++)smci_owner_adopt(&p,i,5,0);smci_pending_finish(&p,false);remaining-=k;}
 assert((unsigned)module_refs==n);smci_remote_worker(NULL);assert(callback_calls==n);
 if(progress){assert(!secure_refs[5]&&!module_refs&&!smci_remote_owner_count&&secure_releases[5]==(int)n);struct smci_pending_handles p={0};assert(!smci_pending_reserve_owners(&p,15));smci_pending_finish(&p,false);printf("V3_OWNERS_%u_CALLBACK_OI_%u_EXACT_RESERVATION_DRAIN_AND_READMISSION_PASS\n",n,oi);}
 else {assert(secure_refs[5]==(int)n&&module_refs==(int)n&&!secure_releases[5]&&list_empty(&smci_remote_ready));printf("V3_OWNERS_%u_CALLBACK_OI_%u_RESOURCE_BOUNDARY_QUARANTINE_NO_RECOVERY_CONFIRMED\n",n,oi);/* Test-only external resolution; production deliberately has no discard path. */while(!list_empty(&smci_remote_quarantine)){struct smci_remote_owner*o=list_first_entry(&smci_remote_quarantine,struct smci_remote_owner,list);list_del_init(&o->list);secure_refs[5]--;smci_owner_free(o);}}
 callback_gate=NULL;
}
int main(void){(void)g_smcinvoke_fops;run(4082,0,true);run(4082,14,true);run(4082,15,false);run(4096,0,true);run(4096,1,false);return 0;}
'''
p=O/'test_capacity_generated.c';p.write_text(prefix+'\n'+boundary+'\n'+actual+'\n'+suffix)
cmd=['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-Wno-unused-function','-fsanitize=address,undefined','-pthread',str(p),'-o','/var/tmp/marble-smci-v3-capacity'];subprocess.run(cmd,check=True);r=subprocess.run([cmd[-1]],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
result={'exit_code':r.returncode,'candidate_source_sha256':hashlib.sha256((O/'source/smcinvoke/compat/smcinvoke.c').read_bytes()).hexdigest(),'actual_reservation_helper_sha256':hashlib.sha256(actual.encode()).hexdigest(),'owner_header_sha256':hashlib.sha256((O/'smcinvoke_legacy_owner.h').read_bytes()).hexdigest(),'output':r.stdout,'conclusion':'Exact OI reservation permits zero-OI cleanup at full owner cap; nonzero OI still needs genuine free capacity. Quarantine is retained, not automatically recovered.','limits':'Exact production reserve helper and owner worker with controlled kernel hash, callback/SCM and ref-transfer boundary model, not secure-world execution. External resolution in failing cases is harness-only teardown.'}
(O/'capacity-recovery-test.json').write_text(json.dumps(result,indent=2)+'\n');(O/'capacity-recovery-test.log').write_text(r.stdout);print(json.dumps(result,indent=2));raise SystemExit(r.returncode)

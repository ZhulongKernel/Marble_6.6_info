from pathlib import Path
import hashlib,json,re,subprocess,tempfile
O=Path(__file__).resolve().parent;C=O.parent/'legacy-smci-v2-candidate';S=O/'snapshot-v2'
model=(C/'owner_test_kernel_model.h').read_text();start=model.index('static int prepare_send_scm_msg(');end=model.index('static void process_piggyback_data',start)
proto='static int prepare_send_scm_msg(const uint8_t*,uintptr_t,size_t,void*,uintptr_t,size_t,struct smcinvoke_cmd_req*,void*,bool*,uint32_t,struct qtee_shm*,struct qtee_shm*,bool,struct smci_pending_handles*);\n'
model=model[:start]+proto+model[end:];(S/'capacity_kernel_model.h').write_text(model)
code=r'''
#include <assert.h>
#include <errno.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define GFP_KERNEL 0
#define kzalloc(n,f) calloc(1,n)
#define kfree(p) free(p)
#define SMCI_PENDING_MAX 60
#define TZHANDLE_IS_REMOTE(h) ((h)!=0&&!((uint32_t)(h)&0x80000000U))
struct smci_remote_owner;
struct smci_pending_handles {struct smci_remote_owner*owner[60];unsigned nr_owners;};
struct smcinvoke_cmd_req {int32_t result;};
struct smcinvoke_msg_hdr {int32_t tzhandle;uint32_t op,counts;};
#include "capacity_kernel_model.h"
#include "smcinvoke_legacy_owner.h"
static unsigned callback_reserve_denials;
static int prepare_send_scm_msg(const uint8_t*in,uintptr_t ip,size_t is,void*out,uintptr_t op,size_t os,struct smcinvoke_cmd_req*req,void*args,bool*acked,uint32_t context,struct qtee_shm*i,struct qtee_shm*o,bool retry,struct smci_pending_handles*p){
 (void)in;(void)ip;(void)is;(void)out;(void)op;(void)os;(void)req;(void)args;(void)context;(void)i;(void)o;assert(!retry&&!p);
 /* Boundary model: RELEASE enters a callback. Legacy ACCEPT reserves 15 even
  * for a zero-OI callback. Model non-suspended callback timeout on ENOMEM. */
 struct smci_pending_handles cb={0};
 assert(smci_remote_owner_count==4082);
 assert(smci_pending_reserve_owners(&cb,15)==-ENOMEM);
 assert(!cb.nr_owners);callback_reserve_denials++;smc_calls++;*acked=false;return -ETIMEDOUT;
}
int main(void){
 for(unsigned i=0;i<4082;i++){
  struct smci_pending_handles p={0};assert(!smci_pending_reserve_owners(&p,1));
  smci_owner_adopt(&p,0,2,0);smci_pending_finish_owners(&p);
 }
 assert(smci_remote_owner_count==4082&&module_refs==4082);
 smci_remote_worker(NULL);
 assert(callback_reserve_denials==4082&&smc_calls==4082);
 assert(list_empty(&smci_remote_ready)&&!list_empty(&smci_remote_quarantine));
 assert(smci_remote_owner_count==4082&&module_refs==4082);
 struct smci_pending_handles cb={0};assert(smci_pending_reserve_owners(&cb,15)==-ENOMEM);
 /* Test-only externally resolved teardown, absent from production. */
 while(!list_empty(&smci_remote_quarantine)){
  struct smci_remote_owner*n=list_first_entry(&smci_remote_quarantine,struct smci_remote_owner,list);
  list_del_init(&n->list);smci_owner_free(n);
 }
 assert(!smci_remote_owner_count&&!module_refs);
 puts("EXACT_OWNER_4082_LIMIT_BLOCKS_RESERVE15_CALLBACK_BOUNDARY_ALL4082_QUARANTINED_NO_PROGRESS_REPRODUCED");
}
'''
(S/'test_capacity_callback.c').write_text(code)
with tempfile.TemporaryDirectory(prefix='marble-independent-capacity-') as t:
 exe=Path(t)/'test'
 subprocess.run(['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-Wno-unused-function','-Wno-unused-variable','-fsanitize=address,undefined','-pthread',str(S/'test_capacity_callback.c'),'-o',str(exe)],check=True)
 r=subprocess.run([str(exe)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=30);assert r.returncode==0,r.stdout
report={'status':'REPRODUCED_MODELED_CALLBACK_CAPACITY_NO_PROGRESS','owner_header_sha256':hashlib.sha256((S/'smcinvoke_legacy_owner.h').read_bytes()).hexdigest(),'test_sha256':hashlib.sha256((S/'test_capacity_callback.c').read_bytes()).hexdigest(),'production_accept_reservation':15,'held_remote_nodes':4082,'owner_limit':4096,'callback_reservation_denied':4082,'retained_quarantine_nodes':4082,'retained_module_refs':4082,'output':r.stdout,'limits':'Exact production reserve/adopt/queue/worker functions with modeled kernel boundaries and callback timeout. Does not execute actual process_tzcb_req or secure world; establishes possible capacity cycle, not observed device behavior. Test-only teardown externally resolves quarantine and is absent from production.'}
(O/'v2-capacity-callback-replay.json').write_text(json.dumps(report,indent=2)+'\n');print(report['status'])

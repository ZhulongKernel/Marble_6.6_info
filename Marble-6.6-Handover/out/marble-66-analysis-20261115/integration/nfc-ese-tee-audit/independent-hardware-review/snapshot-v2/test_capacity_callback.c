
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

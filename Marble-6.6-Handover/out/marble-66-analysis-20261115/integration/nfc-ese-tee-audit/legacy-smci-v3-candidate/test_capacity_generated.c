/* Host fault-injection boundary model. Production functions are appended by
 * run_marshal_tests.py directly from the hashed candidate, without rewrites. */
#include <assert.h>
#include <errno.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#define __user
#define u64_to_user_ptr(x) ((void *)(uintptr_t)(x))
#include "../new-driver/include/uapi/linux/smcinvoke.h"
static int copies, fail_copy, allocations, fail_allocation, reserves, unreserves, installs, frees, cbrefs, files_created;
static unsigned long copy_from_user(void*d,const void*s,unsigned long n){memcpy(d,s,n);return 0;}
static unsigned long copy_to_user(void*d,const void*s,unsigned long n){if(++copies==fail_copy)return 1;memcpy(d,s,n);return 0;}
#include "smcinvoke_legacy_abi.h"
#define GFP_KERNEL 0
#define kzalloc(n,f) ((++allocations==fail_allocation)?NULL:calloc(1,n))
#define kfree(p) free(p)
#define IS_ERR(p) ((intptr_t)(p)<0)
#define SMCINVOKE_DEV "smcinvoke"
#define SMCINVOKE_OBJ_TYPE_TZ_OBJ 0
#define SMCINVOKE_OBJ_TYPE_SERVER 1
#define SMCINVOKE_OBJ_TYPE_TZ_OBJ_FOR_KERNEL 2
#define SMCINVOKE_MEM_RGN_OBJ 1
#define TAKE_LOCK true
#define NO_LOCK false
#define MUTEX_LOCK(x) do{(void)(x);}while(0);
#define MUTEX_UNLOCK(x) do{(void)(x);}while(0);
#define pr_err(...) do{}while(0)
#define trace_marshal_in_tzcb_req_handle(...) do{}while(0)
#define trace_marshal_in_tzcb_req_fd(...) do{}while(0)
#define trace_marshal_out_invoke_req(...) do{}while(0)
#define OBJECT_COUNTS_NUM_BI(c) ((c)&15)
#define OBJECT_COUNTS_NUM_BO(c) (((c)>>4)&15)
#define OBJECT_COUNTS_NUM_OI(c) (((c)>>8)&15)
#define OBJECT_COUNTS_NUM_OO(c) (((c)>>12)&15)
#define OBJECT_COUNTS_INDEX_BI(c) 0
#define OBJECT_COUNTS_INDEX_BO(c) OBJECT_COUNTS_NUM_BI(c)
#define OBJECT_COUNTS_INDEX_OI(c) (OBJECT_COUNTS_NUM_BI(c)+OBJECT_COUNTS_NUM_BO(c))
#define OBJECT_COUNTS_INDEX_OO(c) (OBJECT_COUNTS_INDEX_OI(c)+OBJECT_COUNTS_NUM_OI(c))
#define OBJECT_COUNTS_TOTAL(c) (OBJECT_COUNTS_NUM_BI(c)+OBJECT_COUNTS_NUM_BO(c)+OBJECT_COUNTS_NUM_OI(c)+OBJECT_COUNTS_NUM_OO(c))
#define FOR_ARGS(i,c,s) for(i=OBJECT_COUNTS_INDEX_##s(c);i<(int)(OBJECT_COUNTS_INDEX_##s(c)+OBJECT_COUNTS_NUM_##s(c));i++)
#define UHANDLE_NULL (-1)
#define UHANDLE_MAKE_CB_OBJ(o) (-2-(o))
#define TZHANDLE_GET_SERVER(h) ((uint16_t)((h)&0xffff))
#define TZHANDLE_GET_OBJID(h) (((h)>>16)&0x7fff)
#define TZHANDLE_IS_NULL(h) ((h)==0)
#define TZHANDLE_IS_LOCAL(h) ((h)&0x80000000U)
#define TZHANDLE_IS_REMOTE(h) (!TZHANDLE_IS_NULL(h)&&!TZHANDLE_IS_LOCAL(h))
#define TZHANDLE_IS_CB_OBJ(h) (TZHANDLE_IS_LOCAL(h)&&TZHANDLE_GET_SERVER(h)>=16)
#define TZHANDLE_IS_MEM_RGN_OBJ(h) (TZHANDLE_IS_LOCAL(h)&&TZHANDLE_GET_SERVER(h)==1)
#define SMCINVOKE_ARGS_ALIGN_SIZE 8
static size_t size_align(size_t n,size_t a){return (n+a-1)&~(a-1);}
struct smcinvoke_file_data {struct smci_remote_owner *remote_owner;uint32_t context_type;union {uint32_t tzhandle;uint32_t server_id;};};
struct file {int fd;struct smcinvoke_file_data*cxt;};
static int g_smcinvoke_fops;
static struct file *installed_files[16];
static void smci_owner_queue(struct smci_remote_owner*owner);
static int get_unused_fd_flags(int flags){(void)flags;if(++allocations==fail_allocation)return -EMFILE;return 100+reserves++;}
static struct file *anon_inode_getfile(const char*n,const void*ops,void*cxt,int flags){(void)n;(void)ops;(void)flags;if(++allocations==fail_allocation)return (void*)(intptr_t)-ENOMEM;struct file*f=malloc(sizeof(*f));assert(f);files_created++;*f=(struct file){100+reserves-1,cxt};return f;}
static void fd_install(int fd,struct file*f){assert(fd==f->fd);installs++;installed_files[fd-100]=f;}
static void put_unused_fd(int fd){assert(fd>=100);unreserves++;}
static bool defer_fput;
static struct file *deferred_files[16];
static unsigned nr_deferred;
static void release_file(struct file*f){frees++;if(f->cxt->remote_owner)smci_owner_queue(f->cxt->remote_owner);free(f->cxt);free(f);}
static void fput(struct file*f){if(defer_fput){assert(nr_deferred<16);deferred_files[nr_deferred++]=f;}else release_file(f);}
static int get_pending_cbobj_locked(int s,int o){assert(s==16&&o>=0);cbrefs++;return 0;}
struct smcinvoke_mem_obj {int mem_obj_user_fd;};
static struct smcinvoke_mem_obj borrowed={77};
static struct smcinvoke_mem_obj *find_mem_obj_locked(int id,int type){assert(id==4&&type==1);return &borrowed;}
static void release_tzhandles(const int32_t*v,size_t n){for(size_t i=0;i<n;i++)assert(TZHANDLE_IS_CB_OBJ(v[i]));cbrefs-=(int)n;assert(cbrefs>=0);}

union smcinvoke_tz_args {struct {uint32_t offset,size;}b;int32_t handle;};
struct smcinvoke_msg_hdr {int32_t tzhandle;uint32_t op,counts;};
struct smcinvoke_tzcb_req {int32_t result;struct {int32_t tzhandle;uint32_t op,counts;}hdr;union smcinvoke_tz_args args[];};
struct smcinvoke_cb_txn {struct smcinvoke_tzcb_req*cb_req;size_t cb_req_bytes;uint64_t txn_id;};
#define TZCB_BUF_OFFSET(r) (sizeof((r)->result)+sizeof((r)->hdr)+sizeof(union smcinvoke_tz_args)*OBJECT_COUNTS_TOTAL((r)->hdr.counts))

#include "owner_test_kernel_model.h"
#include "smcinvoke_legacy_owner.h"
#include "smcinvoke_legacy_resources.h"


struct smcinvoke_server_info {struct smcinvoke_cb_txn*reqs_table;};
#define hash_for_each(table,bucket,txn,member) for((bucket)=0,(txn)=(table);((void)(bucket),(txn));(txn)=NULL)

static int smci_reserve_next_callback_locked(struct smci_pending_handles *pending,
		struct smcinvoke_server_info *server)
{
	struct smcinvoke_cb_txn *txn;
	int bucket;
	hash_for_each(server->reqs_table, bucket, txn, hash)
		return smci_pending_reserve_owners(pending,
			OBJECT_COUNTS_NUM_OI(txn->cb_req->hdr.counts));
	return 0;
}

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

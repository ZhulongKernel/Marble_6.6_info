/* Exact production publication helper with real pthread synchronization.
 * Kernel hash/refcount/descriptor and copy boundaries are controlled models. */
#include <assert.h>
#include <errno.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <pthread.h>
#include <sched.h>
#include <stdatomic.h>
#define __user
#define u64_to_user_ptr(x) ((void *)(uintptr_t)(x))
#include "<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/new-driver/include/uapi/linux/smcinvoke.h"
static atomic_int seen,attempt,consumed;
static int fault,race,negative,found,installed,freed,unreserved,cbrefs,wakes;
static unsigned long copy_from_user(void*d,const void*s,unsigned long n){memcpy(d,s,n);return 0;}
static unsigned long copy_to_user(void*d,const void*s,unsigned long n){
 if(fault){memcpy(d,s,n/2);return n-n/2;}memcpy(d,s,n);
 if(race){atomic_store(&seen,1);while(!atomic_load(&attempt))sched_yield();if(negative)while(!atomic_load(&consumed))sched_yield();}return 0;
}
#include "smcinvoke_legacy_abi.h"
struct file{int id;};
static void fd_install(int fd,struct file*f){assert(fd==100+f->id);installed++;}
static void fput(struct file*f){assert(f->id==0||f->id==1);freed++;}
static void put_unused_fd(int fd){assert(fd==100||fd==101);unreserved++;}
static void release_tzhandles(const int32_t*p,size_t n){for(size_t i=0;i<n;i++)assert(p[i]==-12);cbrefs-=n;}
static void smci_pending_finish_owners(struct smci_pending_handles *p){assert(!p->nr_owners);}
#include "smcinvoke_legacy_resources.h"
static pthread_mutex_t g_smcinvoke_lock=PTHREAD_MUTEX_INITIALIZER;
struct link{int linked;};struct request{int result;};
struct smcinvoke_cb_txn{struct link hash;uint64_t txn_id;int state,ref_cnt;struct request*cb_req;};
struct smcinvoke_server_info{int responses_table,rsp_wait_q;};
#define OBJECT_ERROR_UNAVAIL -96
#define SMCINVOKE_REQ_PROCESSED 3
#define hash_add(table,node,id) do{(void)(table);(void)(id);assert(!(node)->linked);(node)->linked=1;}while(0)
#define hash_del(node) do{(node)->linked=0;}while(0)
#define mutex_lock(m) pthread_mutex_lock(m)
#define mutex_unlock(m) pthread_mutex_unlock(m)
static void delete_cb_txn_locked(int*r){(void)r;assert(0);}
static void kref_put(int*r,void(*fn)(int*)){(void)fn;assert(*r==2);(*r)--;}
static void wake_up_interruptible(int*q){(void)q;wakes++;}
#include "smcinvoke_legacy_publish.h"
static struct smcinvoke_cb_txn *current_txn;
static void *consumer(void*unused){(void)unused;while(!atomic_load(&seen))sched_yield();atomic_store(&attempt,1);pthread_mutex_lock(&g_smcinvoke_lock);found=current_txn->hash.linked;assert(!found||installed==2);pthread_mutex_unlock(&g_smcinvoke_lock);atomic_store(&consumed,1);return 0;}
static void run(bool old_order,bool fail){
 struct smcinvoke_server_info server={0};struct request req={0};struct smcinvoke_cb_txn txn={.txn_id=7,.ref_cnt=2,.cb_req=&req};struct smcinvoke_accept args={.txn_id=7,.argsize=16};
 struct {struct smci_legacy_accept header;unsigned char canary[8];} user;memset(&user,0xa5,sizeof(user));struct file files[2]={{0},{1}};struct smci_pending_handles p={.nr_fds=2,.nr_cbrefs=1,.fd={100,101},.file={files,files+1},.cbref={-12}};
 atomic_store(&seen,0);atomic_store(&attempt,0);atomic_store(&consumed,0);installed=freed=unreserved=wakes=found=0;cbrefs=1;fault=fail;negative=old_order;race=!fail;current_txn=&txn;
 pthread_t t;if(!fail)assert(!pthread_create(&t,0,consumer,0));int result;
 if(old_order){result=smci_put_accept(&user.header,&args,true);assert(!result);smci_pending_finish(&p,true);pthread_mutex_lock(&g_smcinvoke_lock);hash_add(server.responses_table,&txn.hash,txn.txn_id);kref_put(&txn.ref_cnt,delete_cb_txn_locked);pthread_mutex_unlock(&g_smcinvoke_lock);}
 else result=smci_publish_legacy_callback(&server,&txn,&args,&user.header,&p);
 if(!fail)assert(!pthread_join(t,0));
 for(unsigned i=0;i<sizeof(user.canary);i++)assert(user.canary[i]==0xa5);
 if(fail)assert(result==-EFAULT&&!txn.hash.linked&&req.result==-96&&txn.state==3&&!installed&&freed==2&&unreserved==2&&cbrefs==0&&wakes==1);
 else if(old_order)assert(!found&&installed==2&&!freed&&!unreserved&&cbrefs==1);
 else assert(!result&&found&&installed==2&&!freed&&!unreserved&&cbrefs==1&&txn.hash.linked);
 assert(txn.ref_cnt==1&&!p.nr_fds&&!p.nr_cbrefs);
}
int main(void){run(true,false);puts("NEGATIVE_COPY_HEADER_BEFORE_HASH_LOSES_CONCURRENT_RESPONSE_REPRODUCED");for(unsigned i=0;i<200;i++){run(false,false);run(false,true);}puts("EXACT_PUBLICATION_HELPER_200_REAL_PTHREAD_REENTRY_AND_COPY_FAULT_ROLLBACKS_PASS");return 0;}

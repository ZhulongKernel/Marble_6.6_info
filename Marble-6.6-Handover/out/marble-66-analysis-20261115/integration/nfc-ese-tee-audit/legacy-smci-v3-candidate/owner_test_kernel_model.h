/* Host models of kernel boundaries; the ownership and worker implementation
 * included after this file is the exact production candidate header. */
#include <stddef.h>
#include <pthread.h>
struct list_head {struct list_head*next,*prev;};
#define LIST_HEAD(n) struct list_head n={&n,&n}
static void list_add_tail(struct list_head*n,struct list_head*h){n->prev=h->prev;n->next=h;h->prev->next=n;h->prev=n;}
static void list_del_init(struct list_head*n){n->prev->next=n->next;n->next->prev=n->prev;n->next=n->prev=n;}
static int list_empty(struct list_head*h){return h->next==h;}
#define list_first_entry(h,t,m) ((t*)((char*)((h)->next)-offsetof(t,m)))
#define DEFINE_MUTEX(n) pthread_mutex_t n=PTHREAD_MUTEX_INITIALIZER
#define mutex_lock(n) assert(!pthread_mutex_lock(n))
#define mutex_unlock(n) assert(!pthread_mutex_unlock(n))
struct work_struct {int unused;};
struct delayed_work {struct work_struct work;};
#define DECLARE_DELAYED_WORK(n,fn) struct delayed_work n
static int scheduled,module_refs,shm_calls,shm_fail,smc_calls,backend_ret,backend_result;
static bool backend_ack=true;
static int secure_refs[128],secure_releases[128];
static int (*callback_gate)(void);
typedef int atomic_t;
#define ATOMIC_INIT(x) (x)
static int atomic_inc_return(atomic_t*p){return __atomic_add_fetch(p,1,__ATOMIC_SEQ_CST);}
static void atomic_dec(atomic_t*p){assert(__atomic_sub_fetch(p,1,__ATOMIC_SEQ_CST)>=0);}
#define THIS_MODULE NULL
#define __module_get(m) ((void)(m),(void)__atomic_add_fetch(&module_refs,1,__ATOMIC_SEQ_CST))
#define module_put(m) ((void)(m),assert(__atomic_sub_fetch(&module_refs,1,__ATOMIC_SEQ_CST)>=0))
#define system_unbound_wq NULL
#define msecs_to_jiffies(x) (x)
static void mod_delayed_work(void*q,struct delayed_work*w,unsigned delay){(void)q;(void)w;(void)delay;__atomic_add_fetch(&scheduled,1,__ATOMIC_SEQ_CST);}
#define SMCINVOKE_TZ_ROOT_OBJ 1
#define SMCINVOKE_TZ_MIN_BUF_SIZE 4096
#define OBJECT_OP_RELEASE 0xffff
#define smci_err_ratelimited(...) do{}while(0)
struct qtee_shm {void*vaddr;uintptr_t paddr;};
static int qtee_shmbridge_allocate_shm(size_t n,struct qtee_shm*s){if(++shm_calls==shm_fail)return -ENOMEM;s->vaddr=calloc(1,n);assert(s->vaddr);s->paddr=(uintptr_t)s->vaddr;return 0;}
static void qtee_shmbridge_free_shm(struct qtee_shm*s){free(s->vaddr);s->vaddr=NULL;}
static int prepare_send_scm_msg(const uint8_t*in,uintptr_t ip,size_t is,void*out,uintptr_t op,size_t os,struct smcinvoke_cmd_req*req,void*args,bool*acked,uint32_t context,struct qtee_shm*i,struct qtee_shm*o,bool retry,struct smci_pending_handles*p){
 (void)ip;(void)is;(void)out;(void)op;(void)os;(void)args;(void)i;(void)o;(void)retry;assert(!p&&context==0);
 const struct smcinvoke_msg_hdr*h=(const void*)in;assert(h->op==OBJECT_OP_RELEASE&&!h->counts&&h->tzhandle>1&&h->tzhandle<128);
 smc_calls++;if(callback_gate&&callback_gate()){*acked=true;req->result=-96;return 0;}*acked=backend_ack;req->result=backend_result;
 if(!backend_ret&&backend_ack&&!backend_result){assert(secure_refs[h->tzhandle]>0);secure_refs[h->tzhandle]--;secure_releases[h->tzhandle]++;}
 return backend_ret;
}
static void process_piggyback_data(void*out,size_t n){(void)out;(void)n;}

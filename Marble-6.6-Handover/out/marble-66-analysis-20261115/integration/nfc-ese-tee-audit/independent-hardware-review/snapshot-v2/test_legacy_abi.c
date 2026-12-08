/* Unit verification of the actual translation helpers, without a TEE backend. */
#include <assert.h>
#include <errno.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <stddef.h>
#define __user
#define u64_to_user_ptr(x) ((void *)(uintptr_t)(x))
#include "<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/new-driver/include/uapi/linux/smcinvoke.h"
static int fault;
static unsigned long copy_from_user(void*d,const void*s,unsigned long n){if(fault)return 1;memcpy(d,s,n);return 0;}
static unsigned long copy_to_user(void*d,const void*s,unsigned long n){if(fault)return 1;memcpy(d,s,n);return 0;}
#include "smcinvoke_legacy_abi.h"
struct file {int id;};
static int installed[16],freed[16],unreserved[16],released_refs;
static void fd_install(int fd,struct file*f){assert(fd>=100&&fd<116&&f->id==fd-100);installed[f->id]++;}
static void fput(struct file*f){assert(f->id>=0&&f->id<16);freed[f->id]++;}
static void put_unused_fd(int fd){assert(fd>=100&&fd<116);unreserved[fd-100]++;}
static void release_tzhandles(const int32_t *v,size_t n){for(size_t i=0;i<n;i++)assert(v[i]==-(int32_t)i-10);released_refs+=n;}
static void smci_pending_finish_owners(struct smci_pending_handles *p){assert(!p->nr_owners);}
#include "smcinvoke_legacy_resources.h"
int main(void){
 _Static_assert(sizeof(struct smcinvoke_cmd_req)==32,"native req32");
 _Static_assert(sizeof(struct smcinvoke_accept)==56,"native accept56");
 _Static_assert(sizeof(union smcinvoke_arg)==24,"native arg24");
 _Static_assert(offsetof(struct smci_legacy_accept,txn_id)==4,"old txn4");
 _Static_assert(offsetof(struct smci_legacy_accept,cbobj_id)==12,"old obj12");
 _Static_assert(offsetof(struct smci_legacy_accept,buf_len)==32,"old buflen32");
 assert(SMCI_LEGACY_INVOKE==0xc0189801UL&&SMCI_LEGACY_ACCEPT==0xc0309802UL&&SMCI_LEGACY_SERVER==0xc0049803UL&&SMCI_LEGACY_ACK==0xc0049804UL);
 assert(SMCINVOKE_IOCTL_INVOKE_REQ==0xc0209801UL&&SMCINVOKE_IOCTL_ACCEPT_REQ==0xc0389802UL&&SMCINVOKE_IOCTL_SERVER_REQ==0xc0109803UL&&SMCINVOKE_IOCTL_ACK_LOCAL_OBJ==0xc0089804UL);
 struct {struct smci_legacy_req r;unsigned char canary[16];} oldreq;
 memset(&oldreq,0xa5,sizeof(oldreq));oldreq.r=(struct smci_legacy_req){7,0x1234,-65536,16,0x1122334455667788ULL};
 struct smcinvoke_cmd_req nr={0},nr2={0};assert(!smci_get_req(&nr,&oldreq.r,true));assert(nr.op==7&&nr.counts==0x1234&&nr.result==-65536&&nr.argsize==16&&nr.args==0x1122334455667788ULL&&nr.reserved==0);assert(!smci_put_req(&oldreq.r,&nr,true));for(unsigned i=0;i<16;i++)assert(oldreq.canary[i]==0xa5);
 nr.reserved=123;assert(!smci_get_req(&nr2,&nr,false)&&!memcmp(&nr,&nr2,sizeof(nr)));assert(!smci_put_req(&nr2,&nr,false)&&!memcmp(&nr,&nr2,sizeof(nr)));
 struct {struct smci_legacy_accept a;unsigned char canary[16];} oa;memset(&oa,0x5a,sizeof(oa));
 oa.a=(struct smci_legacy_accept){.has_resp=1,.txn_id=0xffffffffU,.result=-7,.cbobj_id=-27,.op=42,.counts=0x1234,.reserved=0,.argsize=16,.buf_len=0x1122334455ULL,.buf_addr=0x123456789abcULL};
 struct smcinvoke_accept na={0},na2={0};assert(!smci_get_accept(&na,&oa.a,true));assert(na.txn_id==0xffffffffU&&na.cbobj_id==-27&&na.result==-7&&na.op==42&&na.argsize==16&&na.buf_len==oa.a.buf_len&&na.buf_addr==oa.a.buf_addr);assert(!smci_put_accept(&oa.a,&na,true));for(unsigned i=0;i<16;i++)assert(oa.canary[i]==0x5a);
 assert(!smci_get_accept(&na2,&na,false)&&!memcmp(&na2,&na,sizeof(na)));assert(!smci_put_accept(&na2,&na,false));
 na.txn_id=0x100000000ULL;assert(smci_put_accept(&oa.a,&na,true)==-EOVERFLOW);na.txn_id=1;na.cbobj_id=0x80000000LL;assert(smci_put_accept(&oa.a,&na,true)==-EOVERFLOW);
 union smci_legacy_arg lo={.o={.fd=-2,.cb_server_fd=-3,.reserved=0x55555555}},round={0};union smcinvoke_arg no={0},nn={0};
 assert(!smci_get_arg(&no,&lo,true,16)&&no.o.fd==-2&&no.o.cb_server_fd==-3&&no.o.reserved==0);assert(!smci_put_arg(&round,&no,true,16)&&round.o.fd==-2&&round.o.cb_server_fd==-3&&round.o.reserved==0);
 no.o.cb_server_fd=0x80000000LL;assert(smci_put_arg(&round,&no,true,16)==-EOVERFLOW);
 lo.b.addr=0x123456789abcdef0ULL;lo.b.size=0xfedcba9876543210ULL;assert(!smci_get_arg(&no,&lo,false,16)&&no.b.addr==lo.b.addr&&no.b.size==lo.b.size);assert(!smci_put_arg(&round,&no,false,16)&&!memcmp(&round,&lo,16));
 no.o.reserved=0x123456789LL;assert(!smci_get_arg(&nn,&no,true,24)&&!memcmp(&nn,&no,24));assert(!smci_put_arg(&nn,&no,true,24));assert(smci_get_arg(&no,&lo,false,8)==-EINVAL&&smci_put_arg(&lo,&no,false,8)==-EINVAL);
 struct smci_legacy_server ls={0xffffffffU};struct smcinvoke_server ns={0},ns2={0};assert(!smci_get_server(&ns,&ls,true)&&ns.cb_buf_size==0xffffffffULL&&ns.reserved==0);ns.reserved=17;assert(!smci_get_server(&ns2,&ns,false)&&!memcmp(&ns2,&ns,sizeof(ns)));
 union smci_legacy_arg cb[2]={0};struct smcinvoke_accept cbr={.argsize=16,.buf_len=sizeof(cb),.buf_addr=(uintptr_t)cb};void*p=0;
 assert(!smci_cb_arg_address(&cbr,1,&p)&&p==&cb[1]);assert(smci_cb_arg_address(&cbr,2,&p)==-EINVAL);no.b.addr=123;no.b.size=456;assert(!smci_put_cb_arg(&cbr,1,&no,false));assert(!smci_get_cb_arg(&nn,&cbr,1,false)&&nn.b.addr==123&&nn.b.size==456);
 cbr.buf_len=31;assert(smci_put_cb_arg(&cbr,1,&no,false)==-EINVAL);cbr.buf_len=64;cbr.buf_addr=UINT64_MAX-8;assert(smci_cb_arg_address(&cbr,1,&p)==-EINVAL);
 cbr.buf_addr=(uintptr_t)cb;cbr.buf_len=32;cbr.argsize=16;assert(!smci_callback_preflight(&cbr,2));assert(smci_callback_preflight(&cbr,3)==-EINVAL);
 cbr.buf_addr=UINT64_MAX-16;cbr.buf_len=32;assert(smci_callback_preflight(&cbr,1)==-EINVAL);cbr.buf_len=16;assert(!smci_callback_preflight(&cbr,1));cbr.argsize=0;assert(smci_callback_preflight(&cbr,1)==-EINVAL);
 fault=1;assert(smci_get_req(&nr,&oldreq.r,true)==-EFAULT&&smci_put_req(&oldreq.r,&nr,true)==-EFAULT);assert(smci_get_accept(&na,&oa.a,true)==-EFAULT);na.cbobj_id=1;assert(smci_put_accept(&oa.a,&na,true)==-EFAULT);assert(smci_get_arg(&no,&lo,false,16)==-EFAULT&&smci_put_arg(&lo,&no,false,16)==-EFAULT&&smci_get_server(&ns,&ls,true)==-EFAULT);fault=0;
 for(unsigned i=0;i<10000;i++){lo.o.fd=(int64_t)(int32_t)(i*1223345U);lo.o.cb_server_fd=(int32_t)(i*53117U);lo.o.reserved=0;assert(!smci_get_arg(&no,&lo,true,16));assert(!smci_put_arg(&round,&no,true,16));assert(!memcmp(&round,&lo,16));}
 for(unsigned fail_after=0;fail_after<=16;fail_after++){
  struct smci_pending_handles pending={0};struct file file[16];memset(installed,0,sizeof(installed));memset(freed,0,sizeof(freed));memset(unreserved,0,sizeof(unreserved));released_refs=0;
  for(unsigned i=0;i<fail_after;i++){file[i].id=i;pending.fd[i]=100+i;pending.file[i]=&file[i];pending.cbref[i]=-(int32_t)i-10;pending.nr_fds++;pending.nr_cbrefs++;}
  smci_pending_finish(&pending,false);assert(!pending.nr_fds&&!pending.nr_cbrefs&&released_refs==(int)fail_after);
  smci_pending_finish(&pending,false);assert(released_refs==(int)fail_after);
  for(unsigned i=0;i<16;i++)assert(!installed[i]&&freed[i]==(int)(i<fail_after)&&unreserved[i]==(int)(i<fail_after));
 }
 struct smci_pending_handles pending={0};struct file file[16];memset(installed,0,sizeof(installed));memset(freed,0,sizeof(freed));memset(unreserved,0,sizeof(unreserved));released_refs=0;
 for(unsigned i=0;i<16;i++){file[i].id=i;pending.fd[i]=100+i;pending.file[i]=&file[i];pending.cbref[i]=-(int32_t)i-10;}pending.nr_fds=pending.nr_cbrefs=16;smci_pending_finish(&pending,true);smci_pending_finish(&pending,false);assert(!released_refs);
 for(unsigned i=0;i<16;i++)assert(installed[i]==1&&!freed[i]&&!unreserved[i]);
 puts("LEGACY_AND_NATIVE_LAYOUT_ROUNDTRIP_CANARIES_FAULTS_BOUNDS_OVERFLOW_10000_CASES_PASS");
 puts("CALLBACK_FULL_EXTENT_AND_TABLE_PREFLIGHT_AND_17_PARTIAL_RESOURCE_ROLLBACKS_PASS");return 0;
}

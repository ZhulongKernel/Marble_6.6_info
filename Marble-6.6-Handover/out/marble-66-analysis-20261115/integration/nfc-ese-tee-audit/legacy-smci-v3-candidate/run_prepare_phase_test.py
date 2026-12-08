from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;s=(O/'source/smcinvoke/compat/smcinvoke.c').read_text()
a=s.index('static int prepare_send_scm_msg(',s.index('static int prepare_send_scm_msg(')+1);b=s.index('{',a);n=1;e=b+1
while n:
 if s[e]=='{':n+=1
 if s[e]=='}':n-=1
 e+=1
actual=s[a:e]
prefix=r'''
#include <assert.h>
#include <errno.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stddef.h>
#include "../new-driver/include/uapi/linux/smcinvoke.h"
typedef uint64_t phys_addr_t;
typedef uint64_t u64;
struct qtee_shm{int unused;};struct file{int unused;};struct smci_pending_handles{int unused;};
#define PAGE_SIZE 4096
#define OBJECT_COUNTS_MAX_OO 15
#define SMCINVOKE_SCM_EBUSY_WAIT_MS 30
#define SMCINVOKE_SCM_EBUSY_MAX_RETRY 200
#define SMCINVOKE_CB_RSP_CMD 0x32000601
#define SMCINVOKE_RESULT_INBOUND_REQ_NEEDED 3
#define QSEOS_RESULT_INCOMPLETE 1
#define QSEOS_RESULT_BLOCKED_ON_LISTENER 2
static int invoke_cmd=0x32000602,calls,callbacks,accepted,mode;
#define smci_err_ratelimited(...) do{}while(0)
#define trace_prepare_send_scm_msg(...) do{}while(0)
#define trace_status(...) do{}while(0)
static void msleep(int ms){assert(ms==30);}
static int invoke_cmd_handler(int cmd,phys_addr_t ip,size_t il,uint8_t*out,phys_addr_t op,size_t ol,int32_t*result,u64*type,unsigned*data,struct qtee_shm*is,struct qtee_shm*os){(void)ip;(void)il;(void)out;(void)op;(void)ol;(void)data;(void)is;(void)os;calls++;*result=0;if(mode==0){assert(cmd==invoke_cmd&&calls==1);*type=0;return -EBUSY;}if(calls==1){assert(cmd==invoke_cmd);accepted++;*type=3;return 0;}assert(calls==2&&cmd==SMCINVOKE_CB_RSP_CMD);*type=3;return -EBUSY;}
static bool is_inbound_req(int v){return v==1||v==2||v==3;}
static int marshal_out_invoke_req(const uint8_t*b,uint32_t size,struct smcinvoke_cmd_req*r,union smcinvoke_arg*a,uint32_t c,struct smci_pending_handles*p){(void)b;(void)size;(void)r;(void)a;(void)c;(void)p;assert(0);return 0;}
static void release_filp(struct file**f,size_t n){(void)f;assert(n==15);}
static int qseecom_process_listener_from_smcinvoke(int32_t*r,u64*t,unsigned*d){(void)r;(void)t;(void)d;assert(0);return 0;}
static void process_piggyback_cb_data(uint8_t*b,size_t n){(void)b;(void)n;}
static void process_tzcb_req(void*b,size_t n,struct file**files){(void)b;(void)n;(void)files;callbacks++;}
'''
suffix=r'''
int main(void){
 uint8_t in[4096]={0},out[4096]={0};struct smcinvoke_cmd_req req={0};struct qtee_shm i={0},o={0};bool ack;
 for(mode=0;mode<2;mode++){calls=callbacks=accepted=0;int ret=prepare_send_scm_msg(in,0,sizeof(in),out,0,sizeof(out),&req,NULL,&ack,0,&i,&o,false,NULL);assert(ret==-EBUSY&&!ack);assert(calls==mode+1&&callbacks==mode&&accepted==mode);}
 puts("EXACT_PREPARE_INITIAL_EBUSY_AND_ACCEPTED_RELEASE_CALLBACK_RESPONSE_EBUSY_BOTH_ACK_FALSE_REPRODUCED");return 0;
}
'''
p=O/'test_prepare_phase_generated.c';p.write_text(prefix+'\n'+actual+'\n'+suffix)
cmd=['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-fsanitize=address,undefined',str(p),'-o','/var/tmp/marble-smci-prepare-phase'];subprocess.run(cmd,check=True);r=subprocess.run([cmd[-1]],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
result={'exit_code':r.returncode,'actual_prepare_function_sha256':hashlib.sha256(actual.encode()).hexdigest(),'candidate_source_sha256':hashlib.sha256((O/'source/smcinvoke/compat/smcinvoke.c').read_bytes()).hexdigest(),'output':r.stdout,'conclusion':'acked=false is not evidence that the original operation was not accepted. No automatic resend after prepare is permitted by V2 owner worker.','limits':'Exact prepare function with controlled SCM/callback boundaries; no real secure-world invocation.'}
(O/'prepare-phase-test.json').write_text(json.dumps(result,indent=2)+'\n');(O/'prepare-phase-test.log').write_text(r.stdout);print(json.dumps(result,indent=2));raise SystemExit(r.returncode)

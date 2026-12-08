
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

static int prepare_send_scm_msg(const uint8_t *in_buf, phys_addr_t in_paddr,
		size_t in_buf_len,
		uint8_t *out_buf, phys_addr_t out_paddr,
		size_t out_buf_len,
		struct smcinvoke_cmd_req *req,
		union smcinvoke_arg *args_buf,
		bool *tz_acked, uint32_t context_type,
		struct qtee_shm *in_shm, struct qtee_shm *out_shm,
		bool retry,
		struct smci_pending_handles *pending)
{
	int ret = 0, cmd, retry_count = 0;
	u64 response_type;
	unsigned int data;
	struct file *arr_filp[OBJECT_COUNTS_MAX_OO] = {NULL};

	*tz_acked = false;
	/* buf size should be page aligned */
	if ((in_buf_len % PAGE_SIZE) != 0 || (out_buf_len % PAGE_SIZE) != 0)
		return -EINVAL;

	cmd = invoke_cmd;

	while (1) {
		do {
			ret = invoke_cmd_handler(cmd, in_paddr, in_buf_len, out_buf,
					out_paddr, out_buf_len, &req->result,
					&response_type, &data, in_shm, out_shm);

			if (ret == -EBUSY) {
				smci_err_ratelimited("Secure side is busy, retry_count = %d\n",
						retry_count);
				msleep(SMCINVOKE_SCM_EBUSY_WAIT_MS);
			}

		} while (retry && (ret == -EBUSY) &&
				(retry_count++ < SMCINVOKE_SCM_EBUSY_MAX_RETRY));

		if (!ret && !is_inbound_req(response_type)) {
			/* dont marshal if Obj returns an error */
			if (!req->result) {
				if (args_buf != NULL)
					ret = marshal_out_invoke_req(in_buf,
							in_buf_len, req, args_buf,
							context_type, pending);
			}
			*tz_acked = true;
		}

		if (cmd == SMCINVOKE_CB_RSP_CMD)
			release_filp(arr_filp, OBJECT_COUNTS_MAX_OO);

		if (ret || !is_inbound_req(response_type))
			break;

		/* process listener request */
		if (response_type == QSEOS_RESULT_INCOMPLETE ||
				response_type == QSEOS_RESULT_BLOCKED_ON_LISTENER) {
			ret = qseecom_process_listener_from_smcinvoke(
					&req->result, &response_type, &data);

			trace_prepare_send_scm_msg(response_type, req->result);

			if (!req->result &&
			response_type != SMCINVOKE_RESULT_INBOUND_REQ_NEEDED) {
				ret = marshal_out_invoke_req(in_buf,
						in_buf_len, req, args_buf,
						context_type, pending);
			}
			*tz_acked = true;
		}

		/*
		 * qseecom does not understand smcinvoke's callback object &&
		 * erringly sets ret value as -EINVAL :( We need to handle it.
		 */
		if (response_type != SMCINVOKE_RESULT_INBOUND_REQ_NEEDED)
			break;

		if (response_type == SMCINVOKE_RESULT_INBOUND_REQ_NEEDED) {
			trace_status(__func__, "looks like inbnd req reqd");
			process_piggyback_cb_data(out_buf, out_buf_len);
			process_tzcb_req(out_buf, out_buf_len, arr_filp);
			cmd = SMCINVOKE_CB_RSP_CMD;
		}
	}
	return ret;
}

int main(void){
 uint8_t in[4096]={0},out[4096]={0};struct smcinvoke_cmd_req req={0};struct qtee_shm i={0},o={0};bool ack;
 for(mode=0;mode<2;mode++){calls=callbacks=accepted=0;int ret=prepare_send_scm_msg(in,0,sizeof(in),out,0,sizeof(out),&req,NULL,&ack,0,&i,&o,false,NULL);assert(ret==-EBUSY&&!ack);assert(calls==mode+1&&callbacks==mode&&accepted==mode);}
 puts("EXACT_PREPARE_INITIAL_EBUSY_AND_ACCEPTED_RELEASE_CALLBACK_RESPONSE_EBUSY_BOTH_ACK_FALSE_REPRODUCED");return 0;
}

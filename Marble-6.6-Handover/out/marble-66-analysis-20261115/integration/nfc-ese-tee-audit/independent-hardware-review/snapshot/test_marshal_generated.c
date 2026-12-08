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
#include "<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/new-driver/include/uapi/linux/smcinvoke.h"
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
struct smcinvoke_file_data {uint32_t context_type;union {uint32_t tzhandle;uint32_t server_id;};};
struct file {int fd;struct smcinvoke_file_data*cxt;};
static int g_smcinvoke_fops;
static int get_unused_fd_flags(int flags){(void)flags;if(++allocations==fail_allocation)return -EMFILE;return 100+reserves++;}
static struct file *anon_inode_getfile(const char*n,const void*ops,void*cxt,int flags){(void)n;(void)ops;(void)flags;if(++allocations==fail_allocation)return (void*)(intptr_t)-ENOMEM;struct file*f=malloc(sizeof(*f));assert(f);files_created++;*f=(struct file){100+reserves-1,cxt};return f;}
static void fd_install(int fd,struct file*f){assert(fd==f->fd);installs++;free(f->cxt);free(f);}
static void put_unused_fd(int fd){assert(fd>=100);unreserves++;}
static void fput(struct file*f){frees++;free(f->cxt);free(f);}
static int get_pending_cbobj_locked(int s,int o){assert(s==16&&o>=0);cbrefs++;return 0;}
struct smcinvoke_mem_obj {int mem_obj_user_fd;};
static struct smcinvoke_mem_obj borrowed={77};
static struct smcinvoke_mem_obj *find_mem_obj_locked(int id,int type){assert(id==4&&type==1);return &borrowed;}
static void release_tzhandles(const int32_t*v,size_t n){for(size_t i=0;i<n;i++)assert(TZHANDLE_IS_CB_OBJ(v[i]));cbrefs-=(int)n;assert(cbrefs>=0);}
#include "smcinvoke_legacy_resources.h"
union smcinvoke_tz_args {struct {uint32_t offset,size;}b;int32_t handle;};
struct smcinvoke_msg_hdr {int32_t tzhandle;uint32_t op,counts;};
struct smcinvoke_tzcb_req {int32_t result;struct {int32_t tzhandle;uint32_t op,counts;}hdr;union smcinvoke_tz_args args[];};
struct smcinvoke_cb_txn {struct smcinvoke_tzcb_req*cb_req;size_t cb_req_bytes;uint64_t txn_id;};
#define TZCB_BUF_OFFSET(r) (sizeof((r)->result)+sizeof((r)->hdr)+sizeof(union smcinvoke_tz_args)*OBJECT_COUNTS_TOTAL((r)->hdr.counts))

static int get_fd_for_obj_pending(uint32_t obj_type, uint32_t obj, int32_t *fd,
		struct smci_pending_handles *pending)
{
	int unused_fd = -1, ret = -EINVAL;
	struct file *f = NULL;
	struct smcinvoke_file_data *cxt = NULL;

	if (pending && pending->nr_fds >= SMCI_PENDING_MAX)
		return -EMFILE;
	cxt = kzalloc(sizeof(*cxt), GFP_KERNEL);
	if (!cxt) {
		ret = -ENOMEM;
		goto out;
	}
	if (obj_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ ||
		obj_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ_FOR_KERNEL) {
		cxt->context_type = obj_type;
		cxt->tzhandle = obj;
	} else if (obj_type == SMCINVOKE_OBJ_TYPE_SERVER) {
		cxt->context_type = SMCINVOKE_OBJ_TYPE_SERVER;
		cxt->server_id = obj;
	} else {
		goto out;
	}

	unused_fd = get_unused_fd_flags(O_RDWR);
	if (unused_fd < 0)
		goto out;

	if (fd == NULL)
		goto out;

	f = anon_inode_getfile(SMCINVOKE_DEV, &g_smcinvoke_fops, cxt, O_RDWR);
	if (IS_ERR(f))
		goto out;

	*fd = unused_fd;
	if (pending) {
		pending->fd[pending->nr_fds] = *fd;
		pending->file[pending->nr_fds++] = f;
	} else
		fd_install(*fd, f);
	return 0;
out:
	if (unused_fd >= 0)
		put_unused_fd(unused_fd);
	kfree(cxt);

	return ret;
}

static int get_fd_for_obj(uint32_t obj_type, uint32_t obj, int32_t *fd)
{
	return get_fd_for_obj_pending(obj_type, obj, fd, NULL);
}

static int get_uhandle_from_tzhandle(int32_t tzhandle, int32_t srvr_id,
		int32_t *uhandle, bool lock, uint32_t context_type)
{
	int ret = -1;

	if (TZHANDLE_IS_NULL(tzhandle)) {
		*uhandle = UHANDLE_NULL;
		ret = 0;
	} else if (TZHANDLE_IS_CB_OBJ(tzhandle)) {
		if (srvr_id != TZHANDLE_GET_SERVER(tzhandle))
			goto out;
		*uhandle = UHANDLE_MAKE_CB_OBJ(TZHANDLE_GET_OBJID(tzhandle));
		MUTEX_LOCK(lock)
		ret = get_pending_cbobj_locked(TZHANDLE_GET_SERVER(tzhandle),
				TZHANDLE_GET_OBJID(tzhandle));
		MUTEX_UNLOCK(lock)
	} else if (TZHANDLE_IS_MEM_RGN_OBJ(tzhandle)) {
		struct smcinvoke_mem_obj *mem_obj = NULL;

		MUTEX_LOCK(lock)
		mem_obj = find_mem_obj_locked(TZHANDLE_GET_OBJID(tzhandle),
				SMCINVOKE_MEM_RGN_OBJ);

		if (mem_obj != NULL) {
			int fd;

			fd = mem_obj->mem_obj_user_fd;
			if (fd < 0)
				goto exit_lock;
			*uhandle = fd;
			ret = 0;
		}
exit_lock:
		MUTEX_UNLOCK(lock)
	} else if (TZHANDLE_IS_REMOTE(tzhandle)) {
		/* if execution comes here => tzhandle is an unsigned int */
		ret = get_fd_for_obj(context_type,
				(uint32_t)tzhandle, uhandle);
	}
out:
	return ret;
}

static int smci_get_uhandle_pending(int32_t tzhandle, int32_t srvr_id,
		int32_t *uhandle, bool lock, uint32_t context_type,
		struct smci_pending_handles *pending)
{
	int ret;
	if (pending && !TZHANDLE_IS_NULL(tzhandle) && TZHANDLE_IS_REMOTE(tzhandle))
		return get_fd_for_obj_pending(context_type, (uint32_t)tzhandle,
				uhandle, pending);
	if (pending && TZHANDLE_IS_CB_OBJ(tzhandle) &&
		pending->nr_cbrefs >= SMCI_PENDING_MAX)
		return -EMFILE;
	ret = get_uhandle_from_tzhandle(tzhandle, srvr_id, uhandle, lock, context_type);
	if (!ret && pending && TZHANDLE_IS_CB_OBJ(tzhandle))
		pending->cbref[pending->nr_cbrefs++] = tzhandle;
	return ret;
}

static int marshal_in_tzcb_req(const struct smcinvoke_cb_txn *cb_txn,
				struct smcinvoke_accept *user_req, int srvr_id,
		struct smci_pending_handles *pending)
{
	int ret = 0, i = 0;
	int32_t temp_fd = UHANDLE_NULL;
	union smcinvoke_arg tmp_arg;
	struct smcinvoke_tzcb_req *tzcb_req = cb_txn->cb_req;
	union smcinvoke_tz_args *tz_args = tzcb_req->args;
	size_t tzcb_req_len = cb_txn->cb_req_bytes;
	size_t tz_buf_offset = TZCB_BUF_OFFSET(tzcb_req);
	size_t user_req_buf_offset = user_req->argsize *
			OBJECT_COUNTS_TOTAL(tzcb_req->hdr.counts);

	if (smci_callback_preflight(user_req,
			OBJECT_COUNTS_TOTAL(tzcb_req->hdr.counts)) ||
			tz_buf_offset > tzcb_req_len) {
		ret = -EINVAL;
		goto out;
	}

	user_req->txn_id = cb_txn->txn_id;
	if (smci_get_uhandle_pending(tzcb_req->hdr.tzhandle, srvr_id,
			(int32_t*)(&user_req->cbobj_id), TAKE_LOCK,
			SMCINVOKE_OBJ_TYPE_TZ_OBJ, pending)) {
		ret = -EINVAL;
		goto out;
	}
	user_req->op = tzcb_req->hdr.op;
	user_req->counts = tzcb_req->hdr.counts;
	/* Keep the caller's validated legacy/native argument stride. */
	if (user_req->argsize == sizeof(union smci_legacy_arg))
		user_req->cbobj_id = (__s32)user_req->cbobj_id;

	trace_marshal_in_tzcb_req_handle(tzcb_req->hdr.tzhandle, srvr_id,
			user_req->cbobj_id, user_req->op, user_req->counts);

	FOR_ARGS(i, tzcb_req->hdr.counts, BI) {
		user_req_buf_offset = size_align(user_req_buf_offset,
				SMCINVOKE_ARGS_ALIGN_SIZE);
		tmp_arg.b.size = tz_args[i].b.size;
		if ((tz_args[i].b.offset > tzcb_req_len) ||
				(tz_args[i].b.size > tzcb_req_len - tz_args[i].b.offset) ||
				(user_req_buf_offset > user_req->buf_len) ||
				(tmp_arg.b.size >
				user_req->buf_len - user_req_buf_offset)) {
			ret = -EINVAL;
			pr_err("%s: buffer overflow detected\n", __func__);
			goto out;
		}
		tmp_arg.b.addr = user_req->buf_addr + user_req_buf_offset;

		if (smci_put_cb_arg(user_req, i, &tmp_arg, false) ||
				copy_to_user(u64_to_user_ptr(tmp_arg.b.addr),
				(uint8_t *)(tzcb_req) + tz_args[i].b.offset,
				tz_args[i].b.size)) {
			ret = -EFAULT;
			goto out;
		}
		user_req_buf_offset += tmp_arg.b.size;
	}
	FOR_ARGS(i, tzcb_req->hdr.counts, BO) {
		user_req_buf_offset = size_align(user_req_buf_offset,
				SMCINVOKE_ARGS_ALIGN_SIZE);

		tmp_arg.b.size = tz_args[i].b.size;
		if ((user_req_buf_offset > user_req->buf_len) ||
				(tmp_arg.b.size >
				user_req->buf_len - user_req_buf_offset)) {
			ret = -EINVAL;
			pr_err("%s: buffer overflow detected\n", __func__);
			goto out;
		}
		tmp_arg.b.addr = user_req->buf_addr + user_req_buf_offset;

		if (smci_put_cb_arg(user_req, i, &tmp_arg, false)) {
			ret = -EFAULT;
			goto out;
		}
		user_req_buf_offset += tmp_arg.b.size;
	}
	FOR_ARGS(i, tzcb_req->hdr.counts, OI) {
		/*
		 * create a new FD and assign to output object's
		 * context
		 */
		temp_fd = UHANDLE_NULL;

		ret = smci_get_uhandle_pending(tz_args[i].handle, srvr_id,
				&temp_fd, TAKE_LOCK, SMCINVOKE_OBJ_TYPE_TZ_OBJ, pending);

		tmp_arg = (union smcinvoke_arg){0};
		tmp_arg.o.fd = temp_fd;

		if (ret) {
			ret = -EINVAL;
			goto out;
		}
		if (smci_put_cb_arg(user_req, i, &tmp_arg, true)) {
			ret = -EFAULT;
			goto out;
		}

		trace_marshal_in_tzcb_req_fd(i, tz_args[i].handle, srvr_id, temp_fd);
	}
out:
	return ret;
}

static int marshal_out_invoke_req(const uint8_t *buf, uint32_t buf_size,
		struct smcinvoke_cmd_req *req,
		union smcinvoke_arg *args_buf,
		uint32_t context_type, struct smci_pending_handles *pending)
{
	int ret = -EINVAL, i = 0;
	int32_t temp_fd = UHANDLE_NULL;
	union smcinvoke_tz_args *tz_args = NULL;
	size_t offset = sizeof(struct smcinvoke_msg_hdr) +
			OBJECT_COUNTS_TOTAL(req->counts) *
			sizeof(union smcinvoke_tz_args);

	if (offset > buf_size)
		goto out;

	tz_args = (union smcinvoke_tz_args *)
			(buf + sizeof(struct smcinvoke_msg_hdr));

	tz_args += OBJECT_COUNTS_NUM_BI(req->counts);

	if (args_buf == NULL)
		return 0;

	FOR_ARGS(i, req->counts, BO) {
		args_buf[i].b.size = tz_args->b.size;
		if ((buf_size - tz_args->b.offset < tz_args->b.size) ||
				tz_args->b.offset > buf_size) {
			pr_err("%s: buffer overflow detected\n", __func__);
			goto out;
		}
		if (context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ) {
			if (copy_to_user((void __user *)
					(uintptr_t)(args_buf[i].b.addr),
					(uint8_t *)(buf) + tz_args->b.offset,
					tz_args->b.size)) {
				pr_err("Error %d copying ctxt to user\n", ret);
				goto out;
			}
		} else {
			memcpy((uint8_t *)(args_buf[i].b.addr),
					(uint8_t *)(buf) + tz_args->b.offset,
					tz_args->b.size);
		}
		tz_args++;
	}
	tz_args += OBJECT_COUNTS_NUM_OI(req->counts);

	FOR_ARGS(i, req->counts, OO) {
		/*
		 * create a new FD and assign to output object's context.
		 * We are passing cb_server_fd from output param in case OO
		 * is a CBObj. For CBObj, we have to ensure that it is sent
		 * to server who serves it and that info comes from USpace.
		 */
		temp_fd = UHANDLE_NULL;

		ret = smci_get_uhandle_pending(tz_args->handle,
				TZHANDLE_GET_SERVER(tz_args->handle),
				&temp_fd, NO_LOCK, context_type, pending);

		args_buf[i].o.fd = temp_fd;

		if (ret)
			goto out;

		trace_marshal_out_invoke_req(i, tz_args->handle,
				TZHANDLE_GET_SERVER(tz_args->handle), temp_fd);

		tz_args++;
	}
	ret = 0;
out:
	return ret;
}
static void reset(int fc,int fa){copies=allocations=reserves=unreserves=installs=frees=cbrefs=files_created=0;fail_copy=fc;fail_allocation=fa;}
static int32_t local_handle(unsigned server,unsigned obj){return (int32_t)(0x80000000U|(obj<<16)|server);}
static void one(unsigned stride,int fc,int fa,bool commit){
 unsigned char tzbuf[256]={0},userbuf[1024];memset(userbuf,0xa5,sizeof(userbuf));
 struct smcinvoke_tzcb_req*r=(void*)tzbuf;
 r->hdr.tzhandle=local_handle(16,2);r->hdr.op=42;r->hdr.counts=1|(1<<4)|(5<<8);
 r->args[0].b.offset=160;r->args[0].b.size=3;memcpy(tzbuf+160,"abc",3);
 r->args[1].b.size=7;r->args[2].handle=5;r->args[3].handle=6;
 r->args[4].handle=local_handle(1,4);r->args[5].handle=local_handle(16,3);r->args[6].handle=0;
 struct smcinvoke_cb_txn tx={r,sizeof(tzbuf),123};
 struct smcinvoke_accept req={.argsize=stride,.buf_len=sizeof(userbuf)-32,.buf_addr=(uintptr_t)(userbuf+16)};
 struct smci_pending_handles pending={0};reset(fc,fa);
 int ret=marshal_in_tzcb_req(&tx,&req,16,&pending);
 for(unsigned i=0;i<16;i++)assert(userbuf[i]==0xa5&&userbuf[sizeof(userbuf)-1-i]==0xa5);
 if(!ret){union smcinvoke_arg arg={0};assert(req.txn_id==123&&(int32_t)req.cbobj_id==-4&&req.op==42);if(stride==16)assert(req.cbobj_id==-4);assert(!smci_get_cb_arg(&arg,&req,0,false));assert(arg.b.size==3&&!memcmp((void*)(uintptr_t)arg.b.addr,"abc",3));assert(!smci_get_cb_arg(&arg,&req,4,true)&&arg.o.fd==77);assert(!smci_get_cb_arg(&arg,&req,5,true)&&arg.o.fd==-5);assert(!smci_get_cb_arg(&arg,&req,6,true)&&arg.o.fd==-1);assert(pending.nr_fds==2&&pending.nr_cbrefs==2&&!installs);}
 smci_pending_finish(&pending,!ret&&commit);smci_pending_finish(&pending,false);
 assert(reserves==unreserves+installs&&files_created==frees+installs);
 if(ret||!commit)assert(!installs&&!cbrefs);else assert(installs==2&&cbrefs==2);
}
static void invoke_one(int fail,bool commit){
 unsigned char wire[256]={0};union smcinvoke_tz_args*a=(void*)(wire+sizeof(struct smcinvoke_msg_hdr));
 struct smcinvoke_cmd_req req={.counts=5<<12};union smcinvoke_arg args[5]={0};
 a[0].handle=5;a[1].handle=6;a[2].handle=local_handle(1,4);a[3].handle=local_handle(16,3);a[4].handle=0;
 struct smci_pending_handles pending={0};reset(0,fail);
 int ret=marshal_out_invoke_req(wire,sizeof(wire),&req,args,SMCINVOKE_OBJ_TYPE_TZ_OBJ,&pending);
 if(!ret){assert(args[0].o.fd==100&&args[1].o.fd==101&&args[2].o.fd==77&&args[3].o.fd==-5&&args[4].o.fd==-1);assert(pending.nr_fds==2&&pending.nr_cbrefs==1&&!installs);}
 smci_pending_finish(&pending,!ret&&commit);smci_pending_finish(&pending,false);
 assert(reserves==unreserves+installs&&files_created==frees+installs);
 if(ret||!commit)assert(!installs&&!cbrefs);else assert(installs==2&&cbrefs==1);
}
static void native_success(void){
 unsigned char wire[256]={0},user[256]={0};struct smcinvoke_tzcb_req*r=(void*)wire;
 r->hdr.tzhandle=local_handle(16,2);r->hdr.counts=1<<8;r->args[0].handle=5;
 struct smcinvoke_cb_txn tx={r,sizeof(wire),11};struct smcinvoke_accept req={.argsize=24,.buf_len=sizeof(user),.buf_addr=(uintptr_t)user};
 reset(0,0);assert(!marshal_in_tzcb_req(&tx,&req,16,NULL)&&installs==1&&cbrefs==1&&reserves==1&&!unreserves&&!frees);
 memset(wire,0,sizeof(wire));union smcinvoke_tz_args*a=(void*)(wire+sizeof(struct smcinvoke_msg_hdr));a[0].handle=5;
 struct smcinvoke_cmd_req invoke={.counts=1<<12};union smcinvoke_arg arg={0};reset(0,0);
 assert(!marshal_out_invoke_req(wire,sizeof(wire),&invoke,&arg,SMCINVOKE_OBJ_TYPE_TZ_OBJ,NULL)&&installs==1&&arg.o.fd==100);
}
int main(void){
 for(unsigned stride=16;stride<=24;stride+=8){
  one(stride,0,0,true);one(stride,0,0,false);
  /* Eight argument/data copy sites; six allocation sites for two remote FDs. */
  for(int fail=1;fail<=8;fail++)one(stride,fail,0,false);
  for(int fail=1;fail<=6;fail++)one(stride,0,fail,false);
  unsigned char tzbuf[64]={0};struct smcinvoke_tzcb_req*r=(void*)tzbuf;r->hdr.tzhandle=local_handle(16,2);r->hdr.counts=1<<8;r->args[0].handle=5;
  struct smcinvoke_cb_txn tx={r,sizeof(tzbuf),9};struct smcinvoke_accept req={.argsize=stride,.buf_len=stride-1,.buf_addr=100};struct smci_pending_handles pending={0};reset(0,0);assert(marshal_in_tzcb_req(&tx,&req,16,&pending)==-EINVAL&&!allocations&&!cbrefs);
  req.buf_len=stride;req.buf_addr=UINT64_MAX-stride+1;assert(marshal_in_tzcb_req(&tx,&req,16,&pending)==-EINVAL&&!allocations&&!cbrefs);
 }
 invoke_one(0,true);invoke_one(0,false);for(int i=1;i<=6;i++)invoke_one(i,false);
 native_success();
 puts("EXACT_CALLBACK_AND_INVOKE_MARSHALLERS_LEGACY_FAULT_ROLLBACK_BORROWED_FD_NATIVE_SUCCESS_CANARIES_PASS");return 0;
}

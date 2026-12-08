from pathlib import Path
import difflib,hashlib,json,shutil,re
O=Path(__file__).resolve().parent;A=O.parent
source=A/'new-driver/smcinvoke/compat/smcinvoke.c';assert hashlib.sha256(source.read_bytes()).hexdigest()=='50e015ca4b632a3bafb49f73a78b435223f106cc0d64429c610347acfc814661';before=source.read_text();s=before
def replace_once(text,a,b):
 assert text.count(a)==1,(a[:100],text.count(a));return text.replace(a,b,1)
def section(start,end,fn):
 global s
 a=s.index(start);b=s.index(end,a);s=s[:a]+fn(s[a:b])+s[b:]
s=replace_once(s,'#include "smcinvoke_object.h"','#include "smcinvoke_object.h"\n#include "smcinvoke_legacy_abi.h"')
def cb_in(t):
 t=t.replace('size_t user_req_buf_offset = sizeof(union smcinvoke_arg) *','size_t user_req_buf_offset = user_req->argsize *')
 t=replace_once(t,'user_req->argsize = sizeof(union smcinvoke_arg);','/* Keep the caller\'s validated legacy/native argument stride. */\n\tif (user_req->argsize == sizeof(union smci_legacy_arg))\n\t\tuser_req->cbobj_id = (__s32)user_req->cbobj_id;')
 old='copy_to_user(u64_to_user_ptr\n\t\t\t\t(user_req->buf_addr + i * sizeof(tmp_arg)),\n\t\t\t\t&tmp_arg, sizeof(tmp_arg))'
 assert t.count(old)==3
 for obj in ['false','false','true']:t=t.replace(old,f'smci_put_cb_arg(user_req, i, &tmp_arg, {obj})',1)
 # The object case must not copy stale buffer bytes as server fd/reserved.
 t=replace_once(t,'tmp_arg.o.fd = temp_fd;','tmp_arg = (union smcinvoke_arg){0};\n\t\ttmp_arg.o.fd = temp_fd;')
 return t
section('static int marshal_in_tzcb_req(','static int marshal_out_tzcb_req(',cb_in)
def cb_out(t):
 old='copy_from_user((uint8_t *)&tmp_arg, u64_to_user_ptr(\n\t\t\t\tuser_req->buf_addr + i * sizeof(union smcinvoke_arg)),\n\t\t\t\tsizeof(union smcinvoke_arg))'
 assert t.count(old)==2
 for obj in ['false','true']:t=t.replace(old,f'smci_get_cb_arg(&tmp_arg, user_req, i, {obj})',1)
 return t
section('static int marshal_out_tzcb_req(','static void set_tz_version',cb_out)
def server(t):
 t=replace_once(t,'_IOC_SIZE(cmd) != sizeof(server_req)','_IOC_SIZE(cmd) != (cmd == SMCI_LEGACY_SERVER ?\n\t\t\tsizeof(struct smci_legacy_server) : sizeof(server_req))')
 t=replace_once(t,'copy_from_user(&server_req, (void __user *)(uintptr_t)arg,\n\t\t\t\t\tsizeof(server_req))','smci_get_server(&server_req, (void __user *)(uintptr_t)arg,\n\t\t\tcmd == SMCI_LEGACY_SERVER)')
 return t
section('static long process_server_req(','static long process_accept_req(',server)
def accept(t):
 t=replace_once(t,'_IOC_SIZE(cmd) != sizeof(struct smcinvoke_accept)','_IOC_SIZE(cmd) != (cmd == SMCI_LEGACY_ACCEPT ?\n\t\t\tsizeof(struct smci_legacy_accept) : sizeof(struct smcinvoke_accept))')
 t=replace_once(t,'copy_from_user(&user_args, (void __user *)arg,\n\t\t\tsizeof(struct smcinvoke_accept))','smci_get_accept(&user_args, (void __user *)arg,\n\t\t\tcmd == SMCI_LEGACY_ACCEPT)')
 t=replace_once(t,'user_args.argsize != sizeof(union smcinvoke_arg)','user_args.argsize != (cmd == SMCI_LEGACY_ACCEPT ?\n\t\t\tsizeof(union smci_legacy_arg) : sizeof(union smcinvoke_arg))')
 t=replace_once(t,'copy_to_user((void __user *)arg, &user_args,\n\t\t\t\t\tsizeof(struct smcinvoke_accept))','smci_put_accept((void __user *)arg, &user_args,\n\t\t\t\t\tcmd == SMCI_LEGACY_ACCEPT)')
 return t
section('static long process_accept_req(','static long process_invoke_req(',accept)
def invoke(t):
 t=replace_once(t,'uint32_t context_type = tzobj->context_type;','uint32_t context_type = tzobj->context_type;\n\tbool legacy = context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ &&\n\t\tcmd == SMCI_LEGACY_INVOKE;\n\tint i, copy_ret;')
 t=replace_once(t,'_IOC_SIZE(cmd) != sizeof(req)','_IOC_SIZE(cmd) != (legacy ? sizeof(struct smci_legacy_req) : sizeof(req))')
 t=replace_once(t,'copy_from_user(&req, (void __user *)arg, sizeof(req))','smci_get_req(&req, (void __user *)arg, legacy)')
 t=replace_once(t,'req.argsize != sizeof(union smcinvoke_arg)','req.argsize != (legacy ? sizeof(union smci_legacy_arg) :\n\t\t\tsizeof(union smcinvoke_arg))')
 t=replace_once(t,'kcalloc(nr_args_cnt, req.argsize, GFP_KERNEL)','kcalloc(nr_args_cnt, sizeof(*args_buf), GFP_KERNEL)')
 a='''ret = copy_from_user(args_buf,
					u64_to_user_ptr(req.args),
					nr_args * req.argsize);'''
 b='''ret = 0;
			if (req.args > ~(__u64)0 - (__u64)nr_args * req.argsize) {
				ret = -EINVAL;
				goto out;
			}
			for (i = 0; i < nr_args; i++) {
				ret = smci_get_arg(&args_buf[i], u64_to_user_ptr(
					req.args + (__u64)i * req.argsize),
					i >= OBJECT_COUNTS_NUM_buffers(req.counts), req.argsize);
				if (ret)
					break;
			}'''
 t=replace_once(t,a,b)
 a='''if (context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ)
			ret |= copy_to_user(u64_to_user_ptr(req.args),
					args_buf, nr_args * req.argsize);
		else'''
 b='''if (context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ) {
			for (i = 0; i < nr_args; i++) {
				copy_ret = smci_put_arg(u64_to_user_ptr(
					req.args + (__u64)i * req.argsize), &args_buf[i],
					i >= OBJECT_COUNTS_NUM_buffers(req.counts), req.argsize);
				if (copy_ret && !ret)
					ret = copy_ret;
			}
		} else'''
 t=replace_once(t,a,b)
 t=replace_once(t,'ret |= copy_to_user((void __user *)arg, &req, sizeof(req));','copy_ret = smci_put_req((void __user *)arg, &req, legacy);\n\t\tif (copy_ret && !ret)\n\t\t\tret = copy_ret;')
 return t
section('static long process_invoke_req(struct file *filp','static long process_log_info(',invoke)
for native,old in [('INVOKE_REQ','INVOKE'),('ACCEPT_REQ','ACCEPT'),('SERVER_REQ','SERVER'),('ACK_LOCAL_OBJ','ACK')]:
 s=replace_once(s,f'case SMCINVOKE_IOCTL_{native}:',f'case SMCI_LEGACY_{old}:\n\tcase SMCINVOKE_IOCTL_{native}:')

# Legacy outputs defer fd_install until both argument table and response header
# have been copied. Native callers keep their existing publication behavior.
def fd_factory(t):
 t=t.replace('get_fd_for_obj(uint32_t obj_type, uint32_t obj, int32_t *fd)','get_fd_for_obj_pending(uint32_t obj_type, uint32_t obj, int32_t *fd,\n\t\tstruct smci_pending_handles *pending)',1)
 t=replace_once(t,'cxt = kzalloc(sizeof(*cxt), GFP_KERNEL);','if (pending && pending->nr_fds >= SMCI_PENDING_MAX)\n\t\treturn -EMFILE;\n\tcxt = kzalloc(sizeof(*cxt), GFP_KERNEL);')
 t=replace_once(t,'fd_install(*fd, f);','if (pending) {\n\t\tpending->fd[pending->nr_fds] = *fd;\n\t\tpending->file[pending->nr_fds++] = f;\n\t} else\n\t\tfd_install(*fd, f);')
 return '#include "smcinvoke_legacy_resources.h"\n\n'+t+'''static int get_fd_for_obj(uint32_t obj_type, uint32_t obj, int32_t *fd)
{
	return get_fd_strlen_unused_placeholder;
}

'''.replace('return get_fd_strlen_unused_placeholder;','return get_fd_for_obj_pending(obj_type, obj, fd, NULL);')
section('static int get_fd_for_obj(','static int get_uhandle_from_tzhandle(',fd_factory)
addition='''static int smci_get_uhandle_pending(int32_t tzhandle, int32_t srvr_id,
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

'''
s=replace_once(s,'static int32_t smcinvoke_release_mem_obj_locked(',addition+'static int32_t smcinvoke_release_mem_obj_locked(')
def deferred_cb(t):
 t=replace_once(t,'struct smcinvoke_accept *user_req, int srvr_id)','struct smcinvoke_accept *user_req, int srvr_id,\n\t\tstruct smci_pending_handles *pending)')
 t=replace_once(t,'if (tz_buf_offset > tzcb_req_len) {','if (smci_callback_preflight(user_req,\n\t\t\tOBJECT_COUNTS_TOTAL(tzcb_req->hdr.counts)) ||\n\t\t\ttz_buf_offset > tzcb_req_len) {')
 t=t.replace('get_uhandle_from_tzhandle(', 'smci_get_uhandle_pending(')
 t=replace_once(t,'SMCINVOKE_OBJ_TYPE_TZ_OBJ))','SMCINVOKE_OBJ_TYPE_TZ_OBJ, pending))')
 t=replace_once(t,'&temp_fd, TAKE_LOCK, SMCINVOKE_OBJ_TYPE_TZ_OBJ);','&temp_fd, TAKE_LOCK, SMCINVOKE_OBJ_TYPE_TZ_OBJ, pending);')
 return t
section('static int marshal_in_tzcb_req(','static int marshal_out_tzcb_req(',deferred_cb)
def deferred_accept(t):
 t=replace_once(t,'struct smcinvoke_server_info *server_info = NULL;','struct smcinvoke_server_info *server_info = NULL;\n\tbool legacy = cmd == SMCI_LEGACY_ACCEPT;\n\tstruct smci_pending_handles pending = {0};')
 t=replace_once(t,'/* ACCEPT is available only on server obj */','if (smci_callback_preflight(&user_args, 0))\n\t\treturn -EINVAL;\n\n\t/* ACCEPT is available only on server obj */')
 t=replace_once(t,'server_obj->server_id);\n\t\t\tif (ret) {','server_obj->server_id, legacy ? &pending : NULL);\n\t\t\tif (ret) {\n\t\t\t\tsmci_pending_finish(&pending, false);')
 stage='''			if (legacy) {
				ret = smci_publish_legacy_callback(server_info, cb_txn,
						&user_args, (void __user *)arg, &pending);
				if (ret)
					goto out;
			} else {
'''
 t=replace_once(t,'\t\t\tmutex_lock(&g_smcinvoke_lock);\n\t\t\thash_add(server_info->responses_table',stage+'\t\t\tmutex_lock(&g_smcinvoke_lock);\n\t\t\thash_add(server_info->responses_table')
 t=replace_once(t,'mutex_unlock(&g_smcinvoke_lock);\n\n\t\t\ttrace_process_accept_req_placed','mutex_unlock(&g_smcinvoke_lock);\n\t\t\t}\n\n\t\t\ttrace_process_accept_req_placed')
 t=replace_once(t,'ret = smci_put_accept((void __user *)arg, &user_args,\n\t\t\t\t\tcmd == SMCI_LEGACY_ACCEPT)','ret = legacy ? 0 : smci_put_accept((void __user *)arg, &user_args,\n\t\t\t\t\tcmd == SMCI_LEGACY_ACCEPT)')
 return t
section('static long process_accept_req(','static long process_invoke_req(',deferred_accept)
s=replace_once(s,'static long process_accept_req(','#include "smcinvoke_legacy_publish.h"\n\nstatic long process_accept_req(')
def deferred_marshal(t):
 t=replace_once(t,'uint32_t context_type)','uint32_t context_type, struct smci_pending_handles *pending)')
 t=replace_once(t,'get_uhandle_from_tzhandle(','smci_get_uhandle_pending(')
 t=replace_once(t,'&temp_fd, NO_LOCK, context_type);','&temp_fd, NO_LOCK, context_type, pending);')
 return t
section('static int marshal_out_invoke_req(','static bool is_inbound_req(',deferred_marshal)
pattern=r'(static int prepare_send_scm_msg\(.*?)(\))(?=;|\n\{)'
s,n=re.subn(pattern,lambda m:m[1]+',\n\t\tstruct smci_pending_handles *pending'+m[2],s,flags=re.S);assert n==2
s=replace_once(s,'context_type, in_shm, out_shm, false);','context_type, in_shm, out_shm, false, NULL);')
def deferred_prepare(t):
 t,n=re.subn(r'(ret = marshal_out_invoke_req\(.*?context_type)(\);)',r'\1, pending\2',t,flags=re.S);assert n==2
 return t
# Select the definition rather than its earlier prototype.
start=s.index('static int prepare_send_scm_msg(',s.index('static int prepare_send_scm_msg(')+1);end=s.index('static int marshal_in_tzcb_req(',start);s=s[:start]+deferred_prepare(s[start:end])+s[end:]
def deferred_invoke(t):
 t=replace_once(t,'int i, copy_ret;','int i, copy_ret;\n\tstruct smci_pending_handles pending = {0};')
 t=replace_once(t,'&in_shm, &out_shm, true);','&in_shm, &out_shm, true, legacy ? &pending : NULL);')
 t=replace_once(t,'out:\n\ttrace_process_invoke_req_result','out:\n\tsmci_pending_finish(&pending, !ret);\n\ttrace_process_invoke_req_result')
 return t
section('static long process_invoke_req(struct file *filp','static long process_log_info(',deferred_invoke)
dest=O/'source/smcinvoke/compat/smcinvoke.c';dest.parent.mkdir(parents=True,exist_ok=True);dest.write_text(s,newline='\n')
header=O/'smcinvoke_legacy_abi.h';shutil.copyfile(header,dest.parent/header.name)
resources=O/'smcinvoke_legacy_resources.h';shutil.copyfile(resources,dest.parent/resources.name)
publish=O/'smcinvoke_legacy_publish.h';shutil.copyfile(publish,dest.parent/publish.name)
diff=''.join(difflib.unified_diff(before.splitlines(True),s.splitlines(True),fromfile='a/smcinvoke/compat/smcinvoke.c',tofile='b/smcinvoke/compat/smcinvoke.c'))
diff+=''.join(difflib.unified_diff([],header.read_text().splitlines(True),fromfile='/dev/null',tofile='b/smcinvoke/compat/smcinvoke_legacy_abi.h'))
diff+=''.join(difflib.unified_diff([],resources.read_text().splitlines(True),fromfile='/dev/null',tofile='b/smcinvoke/compat/smcinvoke_legacy_resources.h'))
diff+=''.join(difflib.unified_diff([],publish.read_text().splitlines(True),fromfile='/dev/null',tofile='b/smcinvoke/compat/smcinvoke_legacy_publish.h'))
(O/'legacy-smcinvoke.patch').write_text(diff,newline='\n')
out={'status':'OFFLINE_SOURCE_CANDIDATE_REQUIRES_COMPILATION_AND_REVIEW','baseline_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'patched_sha256':hashlib.sha256(dest.read_bytes()).hexdigest(),'header_sha256':hashlib.sha256(header.read_bytes()).hexdigest(),'native_build_tree_modified':False,'source':str(dest),'patch':str(O/'legacy-smcinvoke.patch'),'preserved_security':'context type, rootenv op restrictions, credentials object check, object handles, FD and buffer validation, permission checks and secure-world operations unchanged','native_ack_limit':'existing native ACK ioctl size8 still encounters existing size4 check; legacy size4 now dispatches to existing validated handler. Native ACK bug intentionally not bundled.'}
(O/'manifest.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

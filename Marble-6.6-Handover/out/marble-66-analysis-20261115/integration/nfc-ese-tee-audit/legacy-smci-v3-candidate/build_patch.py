from pathlib import Path
import difflib,hashlib,json,runpy,shutil
O=Path(__file__).resolve().parent
runpy.run_path(str(O/'build_base.py'))
p=O/'source/smcinvoke/compat/smcinvoke.c';s=p.read_text()
def replace(a,b):
 global s
 assert s.count(a)==1,(a[:100],s.count(a));s=s.replace(a,b,1)
replace('#include <linux/kthread.h>','#include <linux/kthread.h>\n#include <linux/workqueue.h>')
replace('struct smcinvoke_file_data {\n','struct smcinvoke_file_data {\n\tstruct smci_remote_owner *remote_owner;\n')
replace('#include "smcinvoke_legacy_resources.h"','#include "smcinvoke_legacy_owner.h"\n#include "smcinvoke_legacy_resources.h"')
# A file takes exactly the owner for its current OO/OI slot; equal handles do
# not alias ownership. Failed file construction leaves the node in pending.
replace('if (pending && pending->nr_fds >= SMCI_PENDING_MAX)\n\t\treturn -EMFILE;',
 '''if (pending && (pending->nr_fds >= SMCI_PENDING_MAX ||
		pending->active_owner >= pending->nr_owners ||
		!pending->owner[pending->active_owner] ||
		pending->owner[pending->active_owner]->handle != obj))
		return -EMFILE;''')
replace('if (pending) {\n\t\tpending->fd[pending->nr_fds]', '''if (pending) {
		cxt->remote_owner = pending->owner[pending->active_owner];
		pending->owner[pending->active_owner] = NULL;
		pending->fd[pending->nr_fds]''')
# INVOKE: request bytes and OO table have been bounds checked before reading.
replace('tz_args += OBJECT_COUNTS_NUM_BI(req->counts);\n\n\tif (args_buf == NULL)', '''if (pending) {
		FOR_ARGS(i, req->counts, OO)
			smci_owner_adopt(pending, i - OBJECT_COUNTS_INDEX_OO(req->counts),
				tz_args[i].handle, context_type);
	}
	tz_args += OBJECT_COUNTS_NUM_BI(req->counts);

	if (args_buf == NULL)''')
replace('ret = smci_get_uhandle_pending(tz_args->handle,', '''if (pending)
			pending->active_owner = i - OBJECT_COUNTS_INDEX_OO(req->counts);
		ret = smci_get_uhandle_pending(tz_args->handle,''')
# Callback: register remote OI before any user copy/preflight failure.
replace('if (smci_callback_preflight(user_req,\n\t\t\tOBJECT_COUNTS_TOTAL(tzcb_req->hdr.counts)) ||\n\t\t\ttz_buf_offset > tzcb_req_len) {', '''if (tz_buf_offset > tzcb_req_len)
		return -EINVAL;
	if (pending) {
		FOR_ARGS(i, tzcb_req->hdr.counts, OI)
			smci_owner_adopt(pending, i - OBJECT_COUNTS_INDEX_OI(tzcb_req->hdr.counts),
				tz_args[i].handle, SMCINVOKE_OBJ_TYPE_TZ_OBJ);
	}
	if (smci_callback_preflight(user_req,
			OBJECT_COUNTS_TOTAL(tzcb_req->hdr.counts))) {''')
replace('ret = smci_get_uhandle_pending(tz_args[i].handle,', '''if (pending)
			pending->active_owner = i - OBJECT_COUNTS_INDEX_OI(tzcb_req->hdr.counts);
		ret = smci_get_uhandle_pending(tz_args[i].handle,''')
replace('mutex_lock(&g_smcinvoke_lock);\n\t\tcb_txn = find_cbtxn_locked(server_info,\n\t\t\t\tSMCINVOKE_NEXT_AVAILABLE_TXN,', '''mutex_lock(&g_smcinvoke_lock);
		if (legacy) {
			ret = smci_reserve_next_callback_locked(&pending, server_info);
			if (ret) {
				mutex_unlock(&g_smcinvoke_lock);
				goto out;
			}
		}
		cb_txn = find_cbtxn_locked(server_info,
				SMCINVOKE_NEXT_AVAILABLE_TXN,''')
replace('#include "smcinvoke_legacy_publish.h"', '''#include "smcinvoke_legacy_publish.h"

/* Called with g_smcinvoke_lock, before find_cbtxn_locked removes the request.
 * Reserve exactly its OI count: zero-OI cleanup callbacks need no owner nodes.
 * Allocation may sleep under this mutex, as existing CB object allocation does.
 * Keeping the mutex across peek/reserve/claim prevents another ACCEPT consumer
 * from substituting a different transaction with a larger OI count. */
static int smci_reserve_next_callback_locked(struct smci_pending_handles *pending,
		struct smcinvoke_server_info *server)
{
	struct smcinvoke_cb_txn *txn;
	int bucket;
	hash_for_each(server->reqs_table, bucket, txn, hash)
		return smci_pending_reserve_owners(pending,
			OBJECT_COUNTS_NUM_OI(txn->cb_req->hdr.counts));
	return 0;
}''')
replace('out:\n\tif (server_info) {','out:\n\tsmci_pending_finish(&pending, false);\n\tif (server_info) {')
replace('ret = prepare_send_scm_msg(in_msg, in_shm.paddr, inmsg_size,', '''if (legacy) {
		ret = smci_pending_reserve_owners(&pending, OBJECT_COUNTS_NUM_OO(req.counts));
		if (ret)
			goto out;
	}
	ret = prepare_send_scm_msg(in_msg, in_shm.paddr, inmsg_size,''')
replace('tzhandle = file_data->tzhandle;\n\t/* Root object', '''if (file_data->remote_owner) {
		smci_owner_queue(file_data->remote_owner);
		file_data->remote_owner = NULL;
		goto out;
	}
	tzhandle = file_data->tzhandle;
	/* Root object''')
# Queued owners hold THIS_MODULE; an unload can only occur with no owners.
# Cancellation also synchronizes the last worker after its final module_put.
start=s.index('static void smcinvoke_exit(void)');brace=s.index('{',start)
s=s[:brace+1]+'\n\tcancel_delayed_work_sync(&smci_remote_work);'+s[brace+1:]
p.write_text(s,newline='\n')
headers=['smcinvoke_legacy_abi.h','smcinvoke_legacy_resources.h','smcinvoke_legacy_publish.h','smcinvoke_legacy_owner.h']
for h in headers:shutil.copyfile(O/h,p.parent/h)
baseline=(O.parent/'new-driver/smcinvoke/compat/smcinvoke.c').read_text()
diff=''.join(difflib.unified_diff(baseline.splitlines(True),s.splitlines(True),fromfile='a/smcinvoke/compat/smcinvoke.c',tofile='b/smcinvoke/compat/smcinvoke.c'))
for h in headers:diff+=''.join(difflib.unified_diff([], (O/h).read_text().splitlines(True),fromfile='/dev/null',tofile='b/smcinvoke/compat/'+h))
(O/'legacy-smcinvoke.patch').write_text(diff,newline='\n')
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
result={'status':'UNREVIEWED_V3_EXACT_CALLBACK_RESERVATION_NOT_FOR_INTEGRATION','source_sha256':sha(p),'headers_sha256':{h:sha(O/h) for h in headers},'patch_sha256':sha(O/'legacy-smcinvoke.patch'),'shared_native_build_modified':False,'limits':'Zero-OI cleanup callbacks reserve no owner nodes. Nonzero-OI resource pressure, quarantine recovery and prequeue ref transfer remain unproven. No secure-world acceptance.'}
(O/'manifest.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))

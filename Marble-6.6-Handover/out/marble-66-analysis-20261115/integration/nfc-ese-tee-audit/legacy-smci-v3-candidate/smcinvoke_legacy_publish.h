/* SPDX-License-Identifier: GPL-2.0-only */
/* find_cbtxn_locked() uses the same mutex: userspace can observe its copied
 * header early, but cannot consume the response before its FDs are installed.
 * Rollback/fput happens after unlocking to avoid secure-release re-entry. */
static int smci_publish_legacy_callback(struct smcinvoke_server_info *server,
		struct smcinvoke_cb_txn *txn, const struct smcinvoke_accept *args,
		void __user *user, struct smci_pending_handles *pending)
{
	int ret;
	mutex_lock(&g_smcinvoke_lock);
	hash_add(server->responses_table, &txn->hash, txn->txn_id);
	ret = smci_put_accept(user, args, true);
	if (ret) {
		hash_del(&txn->hash);
		txn->cb_req->result = OBJECT_ERROR_UNAVAIL;
		txn->state = SMCINVOKE_REQ_PROCESSED;
	} else {
		smci_pending_finish(pending, true);
	}
	kref_put(&txn->ref_cnt, delete_cb_txn_locked);
	mutex_unlock(&g_smcinvoke_lock);
	if (ret) {
		smci_pending_finish(pending, false);
		wake_up_interruptible(&server->rsp_wait_q);
	}
	return ret;
}

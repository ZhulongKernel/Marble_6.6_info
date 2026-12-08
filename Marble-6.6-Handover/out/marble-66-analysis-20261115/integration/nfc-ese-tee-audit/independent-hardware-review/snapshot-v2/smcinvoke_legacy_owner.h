/* SPDX-License-Identifier: GPL-2.0-only */
/* One node per transferred reference, including repeated equal handles.
 * Allocation happens before INVOKE or before removing an ACCEPT transaction.
 * Nodes outlive files and failed conversions; a failed release never discards
 * an owned reference. No secure result is converted into success. */
struct smci_remote_owner {
	struct list_head list;
	uint32_t handle, context_type;
};
static LIST_HEAD(smci_remote_ready);
static LIST_HEAD(smci_remote_quarantine);
static DEFINE_MUTEX(smci_remote_lock);
#define SMCI_REMOTE_OWNER_LIMIT 4096
static atomic_t smci_remote_owner_count = ATOMIC_INIT(0);
static void smci_remote_worker(struct work_struct *work);
static DECLARE_DELAYED_WORK(smci_remote_work, smci_remote_worker);

static void smci_owner_free(struct smci_remote_owner *owner)
{
	kfree(owner);
	atomic_dec(&smci_remote_owner_count);
	module_put(THIS_MODULE);
}

static void smci_owner_queue(struct smci_remote_owner *owner)
{
	if (!owner)
		return;
	if (!owner->handle || owner->handle == SMCINVOKE_TZ_ROOT_OBJ) {
		smci_owner_free(owner);
		return;
	}
	mutex_lock(&smci_remote_lock);
	list_add_tail(&owner->list, &smci_remote_ready);
	mutex_unlock(&smci_remote_lock);
	mod_delayed_work(system_unbound_wq, &smci_remote_work, 0);
}

static int smci_pending_reserve_owners(struct smci_pending_handles *pending,
		unsigned int count)
{
	unsigned int i;
	if (count > SMCI_PENDING_MAX)
		return -EINVAL;
	if (pending->nr_owners)
		return 0;
	for (i = 0; i < count; i++) {
		if (atomic_inc_return(&smci_remote_owner_count) <= SMCI_REMOTE_OWNER_LIMIT)
			pending->owner[i] = kzalloc(sizeof(*pending->owner[i]), GFP_KERNEL);
		if (!pending->owner[i]) {
			atomic_dec(&smci_remote_owner_count);
			while (i)
				smci_owner_free(pending->owner[--i]);
			memset(pending->owner, 0, sizeof(pending->owner));
			return -ENOMEM;
		}
		__module_get(THIS_MODULE);
	}
	pending->nr_owners = count;
	return 0;
}

static void smci_owner_adopt(struct smci_pending_handles *pending,
		unsigned int slot, int32_t handle, uint32_t context_type)
{
	if (pending && TZHANDLE_IS_REMOTE(handle)) {
		/* count and slot are bounded by the four-bit OO/OI count. */
		pending->owner[slot]->handle = handle;
		pending->owner[slot]->context_type = context_type;
	}
}

static void smci_pending_finish_owners(struct smci_pending_handles *pending)
{
	unsigned int i;
	for (i = 0; i < pending->nr_owners; i++) {
		smci_owner_queue(pending->owner[i]);
		pending->owner[i] = NULL;
	}
	pending->nr_owners = 0;
}

/* Empty and known-completed nodes are freed. SHM OOM before the first secure
 * call leaves the queue untouched and is retried. Once prepare is entered,
 * every uncertain result is quarantined, even EBUSY with acked=false: an earlier
 * phase may already have entered a callback. Never resend that release.
 * Quarantine retains a module reference and does not mean secure release. */
static void smci_remote_worker(struct work_struct *work)
{
	struct qtee_shm in = {0}, out = {0};
	struct smci_remote_owner *owner;
	struct smcinvoke_cmd_req req;
	struct smcinvoke_msg_hdr hdr;
	bool acked;
	int ret;
	bool retry = false;
	(void)work;
	if (qtee_shmbridge_allocate_shm(SMCINVOKE_TZ_MIN_BUF_SIZE, &in) ||
		qtee_shmbridge_allocate_shm(SMCINVOKE_TZ_MIN_BUF_SIZE, &out)) {
		retry = true;
		goto out;
	}
	for (;;) {
		mutex_lock(&smci_remote_lock);
		if (list_empty(&smci_remote_ready)) {
			mutex_unlock(&smci_remote_lock);
			break;
		}
		owner = list_first_entry(&smci_remote_ready, struct smci_remote_owner, list);
		list_del_init(&owner->list);
		mutex_unlock(&smci_remote_lock);
		req = (struct smcinvoke_cmd_req){0};
		hdr = (struct smcinvoke_msg_hdr){owner->handle, OBJECT_OP_RELEASE, 0};
		*(struct smcinvoke_msg_hdr *)in.vaddr = hdr;
		acked = false;
		ret = prepare_send_scm_msg(in.vaddr, in.paddr, SMCINVOKE_TZ_MIN_BUF_SIZE,
			out.vaddr, out.paddr, SMCINVOKE_TZ_MIN_BUF_SIZE,
			&req, NULL, &acked, owner->context_type, &in, &out, false, NULL);
		if (acked)
			process_piggyback_data(out.vaddr, SMCINVOKE_TZ_MIN_BUF_SIZE);
		if (!ret && acked && !req.result) {
			smci_owner_free(owner);
			continue;
		}
		mutex_lock(&smci_remote_lock);
		list_add_tail(&owner->list, &smci_remote_quarantine);
		smci_err_ratelimited("legacy remote release incomplete; ownership quarantined\n");
		mutex_unlock(&smci_remote_lock);
	}
out:
	qtee_shmbridge_free_shm(&in);
	qtee_shmbridge_free_shm(&out);
	if (retry)
		mod_delayed_work(system_unbound_wq, &smci_remote_work, msecs_to_jiffies(100));
}

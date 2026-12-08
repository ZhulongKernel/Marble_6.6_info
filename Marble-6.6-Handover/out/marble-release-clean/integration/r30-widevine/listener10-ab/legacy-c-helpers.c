/* The factory 5.10 userspace ABI predates the widened request headers. */
struct smcinvoke_legacy_accept {
	u32 has_resp;
	u32 txn_id;
	s32 result;
	s32 cbobj_id;
	u32 op;
	u32 counts;
	u32 reserved;
	u32 argsize;
	u64 buf_len;
	u64 buf_addr;
};

union smcinvoke_legacy_arg {
	struct smcinvoke_buf b;
	struct {
		s64 fd;
		s64 cb_server_fd;
	} o;
};

#define SMCINVOKE_LEGACY_INVOKE_SIZE offsetof(struct smcinvoke_cmd_req, reserved)
#define SMCINVOKE_IOCTL_LEGACY_INVOKE_REQ \
	_IOC(_IOC_READ | _IOC_WRITE, SMCINVOKE_IOC_MAGIC, 1, SMCINVOKE_LEGACY_INVOKE_SIZE)
#define SMCINVOKE_IOCTL_LEGACY_ACCEPT_REQ \
	_IOWR(SMCINVOKE_IOC_MAGIC, 2, struct smcinvoke_legacy_accept)
#define SMCINVOKE_IOCTL_LEGACY_ACK_LOCAL_OBJ \
	_IOWR(SMCINVOKE_IOC_MAGIC, 4, s32)

static_assert(SMCINVOKE_LEGACY_INVOKE_SIZE == 24);
static_assert(sizeof(struct smcinvoke_legacy_accept) == 48);
static_assert(offsetof(struct smcinvoke_legacy_accept, buf_addr) == 40);
static_assert(sizeof(union smcinvoke_legacy_arg) == 16);

static int legacy_accept_from_user(struct smcinvoke_accept *req, void __user *ptr)
{
	struct smcinvoke_legacy_accept old;

	if (copy_from_user(&old, ptr, sizeof(old)))
		return -EFAULT;
	*req = (struct smcinvoke_accept) {
		.has_resp = old.has_resp,
		.result = old.result,
		.op = old.op,
		.counts = old.counts,
		.reserved = old.reserved,
		.argsize = old.argsize,
		.txn_id = old.txn_id,
		.cbobj_id = old.cbobj_id,
		.buf_len = old.buf_len,
		.buf_addr = old.buf_addr,
	};
	return 0;
}

static int legacy_accept_to_user(void __user *ptr, const struct smcinvoke_accept *req)
{
	const struct smcinvoke_legacy_accept old = {
		.has_resp = req->has_resp,
		.txn_id = req->txn_id,
		.result = req->result,
		.cbobj_id = (s32)req->cbobj_id,
		.op = req->op,
		.counts = req->counts,
		.reserved = req->reserved,
		.argsize = sizeof(union smcinvoke_legacy_arg),
		.buf_len = req->buf_len,
		.buf_addr = req->buf_addr,
	};

	/* Callback transaction IDs are generated as u32 by the server. */
	return copy_to_user(ptr, &old, sizeof(old)) ? -EFAULT : 0;
}

static size_t smcinvoke_user_arg_size(bool legacy)
{
	return legacy ? sizeof(union smcinvoke_legacy_arg) : sizeof(union smcinvoke_arg);
}

static int smcinvoke_arg_from_user(union smcinvoke_arg *arg, u64 addr, bool buffer, bool legacy)
{
	union smcinvoke_legacy_arg old;

	if (!legacy)
		return copy_from_user(arg, u64_to_user_ptr(addr), sizeof(*arg)) ? -EFAULT : 0;

	if (copy_from_user(&old, u64_to_user_ptr(addr), sizeof(old)))
		return -EFAULT;
	if (buffer)
		arg->b = old.b;
	else
		arg->o = (struct smcinvoke_obj) {
			.fd = old.o.fd,
			.cb_server_fd = old.o.cb_server_fd,
		};
	return 0;
}

static int smcinvoke_arg_to_user(u64 addr, const union smcinvoke_arg *arg, bool buffer, bool legacy)
{
	union smcinvoke_legacy_arg old;

	if (!legacy)
		return copy_to_user(u64_to_user_ptr(addr), arg, sizeof(*arg)) ? -EFAULT : 0;

	if (buffer)
		old.b = arg->b;
	else {
		old.o.fd = arg->o.fd;
		old.o.cb_server_fd = arg->o.cb_server_fd;
	}
	return copy_to_user(u64_to_user_ptr(addr), &old, sizeof(old)) ? -EFAULT : 0;
}

static bool legacy_callback_bounds(const struct smcinvoke_accept *req, u32 counts)
{
	return req->buf_addr <= U64_MAX - req->buf_len &&
		OBJECT_COUNTS_TOTAL(counts) * sizeof(union smcinvoke_legacy_arg) <= req->buf_len;
}

static int legacy_invoke_args(const struct smcinvoke_cmd_req *req,
			      union smcinvoke_arg *args, unsigned int nr_args, bool write)
{
	size_t stride = sizeof(union smcinvoke_legacy_arg);
	unsigned int buffers = OBJECT_COUNTS_NUM_buffers(req->counts);
	unsigned int i;
	int ret;

	if (req->args > U64_MAX - nr_args * stride)
		return -EFAULT;
	for (i = 0; i < nr_args; i++) {
		u64 addr = req->args + i * stride;

		if (write)
			ret = smcinvoke_arg_to_user(addr, &args[i], i < buffers, true);
		else
			ret = smcinvoke_arg_from_user(&args[i], addr, i < buffers, true);
		if (ret)
			return ret;
	}
	return 0;
}




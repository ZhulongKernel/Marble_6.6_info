/* SPDX-License-Identifier: GPL-2.0-only */
/* Marble legacy user ABI translation. Include after the native UAPI and
 * OBJECT_COUNTS definitions. No secure-world operation or permission is changed.
 * Historical ABI: Android msm commit a14b31bcb4b26e8f232ff0c85b07872d1c9f6632,
 * verified against the shipped stock libminkdescriptor machine code.
 */
#ifndef MARBLE_SMCINVOKE_LEGACY_ABI_H
#define MARBLE_SMCINVOKE_LEGACY_ABI_H
struct file;
struct smci_remote_owner;
#define SMCI_PENDING_MAX 16
struct smci_pending_handles {
	unsigned int nr_fds, nr_cbrefs;
	int fd[SMCI_PENDING_MAX]; struct file *file[SMCI_PENDING_MAX];
	__s32 cbref[SMCI_PENDING_MAX];
	unsigned int nr_owners, active_owner;
	struct smci_remote_owner *owner[SMCI_PENDING_MAX];
};
struct smci_legacy_obj { __s64 fd; __s32 cb_server_fd; __s32 reserved; };
union smci_legacy_arg { struct smcinvoke_buf b; struct smci_legacy_obj o; };
struct smci_legacy_req {
	__u32 op, counts; __s32 result; __u32 argsize; __u64 args;
};
struct smci_legacy_accept {
	__u32 has_resp, txn_id; __s32 result, cbobj_id;
	__u32 op, counts; __s32 reserved; __u32 argsize;
	__u64 buf_len, buf_addr;
};
struct smci_legacy_server { __u32 cb_buf_size; };
#define SMCI_LEGACY_INVOKE _IOWR(0x98, 1, struct smci_legacy_req)
#define SMCI_LEGACY_ACCEPT _IOWR(0x98, 2, struct smci_legacy_accept)
#define SMCI_LEGACY_SERVER _IOWR(0x98, 3, struct smci_legacy_server)
#define SMCI_LEGACY_ACK    _IOWR(0x98, 4, __s32)
_Static_assert(sizeof(union smci_legacy_arg) == 16, "legacy argument size");
_Static_assert(sizeof(struct smci_legacy_req) == 24, "legacy invoke size");
_Static_assert(sizeof(struct smci_legacy_accept) == 48, "legacy accept size");
_Static_assert(sizeof(struct smci_legacy_server) == 4, "legacy server size");

static int smci_get_req(struct smcinvoke_cmd_req *n, const void __user *p,
		bool legacy)
{
	struct smci_legacy_req o;
	if (!legacy)
		return copy_from_user(n, p, sizeof(*n)) ? -EFAULT : 0;
	if (copy_from_user(&o, p, sizeof(o)))
		return -EFAULT;
	*n = (struct smcinvoke_cmd_req){ .op=o.op, .counts=o.counts,
		.result=o.result, .argsize=o.argsize, .args=o.args };
	return 0;
}
static int smci_put_req(void __user *p, const struct smcinvoke_cmd_req *n,
		bool legacy)
{
	struct smci_legacy_req o = { n->op, n->counts, n->result,
		n->argsize, n->args };
	return copy_to_user(p, legacy ? (const void *)&o : (const void *)n,
		legacy ? sizeof(o) : sizeof(*n)) ? -EFAULT : 0;
}
static int smci_get_accept(struct smcinvoke_accept *n, const void __user *p,
		bool legacy)
{
	struct smci_legacy_accept o;
	if (!legacy)
		return copy_from_user(n, p, sizeof(*n)) ? -EFAULT : 0;
	if (copy_from_user(&o, p, sizeof(o)))
		return -EFAULT;
	*n = (struct smcinvoke_accept){ .has_resp=o.has_resp,
		.result=o.result, .op=o.op, .counts=o.counts,
		.reserved=o.reserved, .argsize=o.argsize, .txn_id=o.txn_id,
		.cbobj_id=o.cbobj_id, .buf_len=o.buf_len, .buf_addr=o.buf_addr };
	return 0;
}
static int smci_put_accept(void __user *p, const struct smcinvoke_accept *n,
		bool legacy)
{
	struct smci_legacy_accept o;
	if (!legacy)
		return copy_to_user(p, n, sizeof(*n)) ? -EFAULT : 0;
	if (n->txn_id > (__u64)~(__u32)0 || n->cbobj_id != (__s64)(__s32)n->cbobj_id)
		return -EOVERFLOW;
	o = (struct smci_legacy_accept){ .has_resp=n->has_resp,
		.txn_id=n->txn_id, .result=n->result, .cbobj_id=n->cbobj_id,
		.op=n->op, .counts=n->counts, .reserved=n->reserved,
		.argsize=n->argsize, .buf_len=n->buf_len, .buf_addr=n->buf_addr };
	return copy_to_user(p, &o, sizeof(o)) ? -EFAULT : 0;
}
static int smci_get_server(struct smcinvoke_server *n, const void __user *p,
		bool legacy)
{
	struct smci_legacy_server o;
	if (!legacy)
		return copy_from_user(n, p, sizeof(*n)) ? -EFAULT : 0;
	if (copy_from_user(&o, p, sizeof(o)))
		return -EFAULT;
	*n = (struct smcinvoke_server){ .cb_buf_size=o.cb_buf_size };
	return 0;
}
static int smci_get_arg(union smcinvoke_arg *n, const void __user *p,
		bool object, __u32 stride)
{
	union smci_legacy_arg o;
	if (stride == sizeof(*n))
		return copy_from_user(n, p, sizeof(*n)) ? -EFAULT : 0;
	if (stride != sizeof(o))
		return -EINVAL;
	if (copy_from_user(&o, p, sizeof(o)))
		return -EFAULT;
	*n = (union smcinvoke_arg){0};
	if (object) { n->o.fd=o.o.fd; n->o.cb_server_fd=o.o.cb_server_fd; }
	else n->b=o.b;
	return 0;
}
static int smci_put_arg(void __user *p, const union smcinvoke_arg *n,
		bool object, __u32 stride)
{
	union smci_legacy_arg o = {0};
	if (stride == sizeof(*n))
		return copy_to_user(p, n, sizeof(*n)) ? -EFAULT : 0;
	if (stride != sizeof(o))
		return -EINVAL;
	if (object) {
		if (n->o.cb_server_fd != (__s64)(__s32)n->o.cb_server_fd)
			return -EOVERFLOW;
		o.o.fd=n->o.fd; o.o.cb_server_fd=n->o.cb_server_fd;
	} else o.b=n->b;
	return copy_to_user(p, &o, sizeof(o)) ? -EFAULT : 0;
}
/* Header and payload are already protected by the existing callback checks.
 * Also enforce argument-table bounds and checked user address arithmetic. */
static int smci_cb_arg_address(const struct smcinvoke_accept *r, unsigned int i,
		void __user **p)
{
	__u64 off = (__u64)i * r->argsize;
	if (off > r->buf_len || r->argsize > r->buf_len-off ||
		r->buf_addr > ~(__u64)0-off)
		return -EINVAL;
	*p = u64_to_user_ptr(r->buf_addr+off);
	return 0;
}
static int smci_callback_preflight(const struct smcinvoke_accept *r,
		unsigned int count)
{
	if ((r->argsize != sizeof(union smci_legacy_arg) &&
		r->argsize != sizeof(union smcinvoke_arg)) ||
		r->buf_addr > ~(__u64)0-r->buf_len ||
		(__u64)count > r->buf_len/r->argsize)
		return -EINVAL;
	return 0;
}
static int smci_get_cb_arg(union smcinvoke_arg *n,
		const struct smcinvoke_accept *r, unsigned int i, bool object)
{
	void __user *p; int ret=smci_cb_arg_address(r,i,&p);
	return ret ? ret : smci_get_arg(n,p,object,r->argsize);
}
static int smci_put_cb_arg(const struct smcinvoke_accept *r, unsigned int i,
		const union smcinvoke_arg *n, bool object)
{
	void __user *p; int ret=smci_cb_arg_address(r,i,&p);
	return ret ? ret : smci_put_arg(p,n,object,r->argsize);
}
#endif

"""Apply the factory SMCInvoke layouts to the A-only source."""
import difflib
from pathlib import Path
import sys

root = Path(__file__).resolve().parent
driver, output = map(Path, sys.argv[1:])
source = driver.read_text()
code = source


def replace(old, new):
    global code
    if code.count(old) != 1:
        raise SystemExit(f"unexpected source context: {old[:100]!r}")
    code = code.replace(old, new)


replace("static int marshal_in_tzcb_req(", (root / "legacy-c-helpers.c").read_text() +
        "static int marshal_in_tzcb_req(")
replace("struct smcinvoke_accept *user_req, int srvr_id)", 
        "struct smcinvoke_accept *user_req, int srvr_id, bool legacy)")
replace("union smcinvoke_arg tmp_arg;\n\tstruct smcinvoke_tzcb_req *tzcb_req",
        "union smcinvoke_arg tmp_arg = {0};\n\tstruct smcinvoke_tzcb_req *tzcb_req")
replace("""size_t user_req_buf_offset = sizeof(union smcinvoke_arg) *
			OBJECT_COUNTS_TOTAL(tzcb_req->hdr.counts);

	if (tz_buf_offset > tzcb_req_len) {""",
        """size_t stride = smcinvoke_user_arg_size(legacy);
	size_t user_req_buf_offset = stride * OBJECT_COUNTS_TOTAL(tzcb_req->hdr.counts);

	if (tz_buf_offset > tzcb_req_len ||
	    (legacy && !legacy_callback_bounds(user_req, tzcb_req->hdr.counts))) {""")
replace("""if (copy_to_user(u64_to_user_ptr
				(user_req->buf_addr + i * sizeof(tmp_arg)),
				&tmp_arg, sizeof(tmp_arg)) ||
				copy_to_user(u64_to_user_ptr(tmp_arg.b.addr),""",
        """if (smcinvoke_arg_to_user(user_req->buf_addr + i * stride,
					 &tmp_arg, true, legacy) ||
				copy_to_user(u64_to_user_ptr(tmp_arg.b.addr),""")
old = """if (copy_to_user(u64_to_user_ptr
				(user_req->buf_addr + i * sizeof(tmp_arg)),
				&tmp_arg, sizeof(tmp_arg))) {"""
assert code.count(old) == 2
code = code.replace(old, """if (smcinvoke_arg_to_user(user_req->buf_addr + i * stride,
					 &tmp_arg, true, legacy)) {""", 1)
replace(old, """if (legacy)
			tmp_arg.o.cb_server_fd = 0;
		if (smcinvoke_arg_to_user(user_req->buf_addr + i * stride,
					 &tmp_arg, false, legacy)) {""")
replace("struct smcinvoke_cb_txn *cb_txn,\n\t\tstruct file **arr_filp)\n{",
        "struct smcinvoke_cb_txn *cb_txn, struct file **arr_filp, bool legacy)\n{")
replace("""uint32_t buffer_size_max_offset = 0;
	void* async_buf_begin;""",
        """uint32_t buffer_size_max_offset = 0;
	size_t stride = smcinvoke_user_arg_size(legacy);
	void* async_buf_begin;""")
replace("tzcb_req->result = user_req->result;",
        """tzcb_req->result = user_req->result;
	if (legacy && !tzcb_req->result &&
	    !legacy_callback_bounds(user_req, tzcb_req->hdr.counts))
		goto out;""")
old = """if (copy_from_user((uint8_t *)&tmp_arg, u64_to_user_ptr(
				user_req->buf_addr + i * sizeof(union smcinvoke_arg)),
				sizeof(union smcinvoke_arg))) {"""
assert code.count(old) == 2
code = code.replace(old, """if (smcinvoke_arg_from_user(&tmp_arg, user_req->buf_addr + i * stride,
					   true, legacy)) {""", 1)
replace(old, """if (smcinvoke_arg_from_user(&tmp_arg, user_req->buf_addr + i * stride,
					   false, legacy)) {""")
replace("""if (_IOC_SIZE(cmd) != sizeof(struct smcinvoke_accept))""",
        """bool legacy = cmd == SMCINVOKE_IOCTL_LEGACY_ACCEPT_REQ;

	if (!legacy && _IOC_SIZE(cmd) != sizeof(struct smcinvoke_accept))""")
replace("""if (copy_from_user(&user_args, (void __user *)arg,
			sizeof(struct smcinvoke_accept))) {""",
        """if (legacy ? legacy_accept_from_user(&user_args, (void __user *)arg) :
	    copy_from_user(&user_args, (void __user *)arg, sizeof(user_args))) {""")
replace("if (user_args.argsize != sizeof(union smcinvoke_arg))", 
        "if (user_args.argsize != smcinvoke_user_arg_size(legacy))")
replace("cb_txn->filp_to_release);\n\t\t/*",
        "cb_txn->filp_to_release, legacy);\n\t\t/*")
replace("if (ret && OBJECT_COUNTS_NUM_OO(user_args.counts))",
        "if (ret && (legacy || OBJECT_COUNTS_NUM_OO(user_args.counts)))")
replace("""server_obj->server_id);
			if (ret) {""",
        """server_obj->server_id, legacy);
			if (!ret && legacy)
				ret = legacy_accept_to_user((void __user *)arg, &user_args);
			if (ret) {""")
replace("""wake_up_interruptible(&server_info->rsp_wait_q);
				continue;""",
        """wake_up_interruptible(&server_info->rsp_wait_q);
				if (legacy)
					goto out;
				continue;""")
replace("""			ret = copy_to_user((void __user *)arg, &user_args,
					sizeof(struct smcinvoke_accept));""",
        """			if (!legacy)
				ret = copy_to_user((void __user *)arg, &user_args, sizeof(user_args));""")
replace("""uint32_t context_type = tzobj->context_type;

	if (context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ &&
			_IOC_SIZE(cmd) != sizeof(req))""",
        """uint32_t context_type = tzobj->context_type;
	bool legacy = context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ &&
		cmd == SMCINVOKE_IOCTL_LEGACY_INVOKE_REQ;
	size_t header_size = legacy ? SMCINVOKE_LEGACY_INVOKE_SIZE : sizeof(req);

	if (context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ &&
			_IOC_SIZE(cmd) != header_size)""")
replace("copy_from_user(&req, (void __user *)arg, sizeof(req));",
        "copy_from_user(&req, (void __user *)arg, header_size);")
replace("if (req.argsize != sizeof(union smcinvoke_arg)) {",
        "if (req.argsize != smcinvoke_user_arg_size(legacy)) {")
replace("args_buf = kcalloc(nr_args_cnt, req.argsize, GFP_KERNEL);",
        "args_buf = kcalloc(nr_args_cnt, sizeof(*args_buf), GFP_KERNEL);")
replace("""ret = copy_from_user(args_buf,
					u64_to_user_ptr(req.args),
					nr_args * req.argsize);""",
        """if (legacy)
				ret = legacy_invoke_args(&req, args_buf, nr_args, false);
			else
				ret = copy_from_user(args_buf, u64_to_user_ptr(req.args),
						     nr_args * req.argsize);""")
replace("""if (context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ)
			ret |= copy_to_user(u64_to_user_ptr(req.args),""",
        """if (legacy) {
			if (legacy_invoke_args(&req, args_buf, nr_args, true))
				ret = -EFAULT;
		} else if (context_type == SMCINVOKE_OBJ_TYPE_TZ_OBJ)
			ret |= copy_to_user(u64_to_user_ptr(req.args),""")
replace("""ret |= copy_to_user((void __user *)arg, &req, sizeof(req));""",
        """if (copy_to_user((void __user *)arg, &req, header_size))
			ret = legacy ? -EFAULT : ret | 1;""")
# Keep native's exact copy-to-user return convention.
replace("""if (copy_to_user((void __user *)arg, &req, header_size))
			ret = legacy ? -EFAULT : ret | 1;""",
        """if (legacy) {
			if (copy_to_user((void __user *)arg, &req, header_size))
				ret = -EFAULT;
		} else {
			ret |= copy_to_user((void __user *)arg, &req, sizeof(req));
		}""")
for command in ("INVOKE_REQ", "ACCEPT_REQ", "ACK_LOCAL_OBJ"):
    replace(f"\tcase SMCINVOKE_IOCTL_{command}:",
            f"\tcase SMCINVOKE_IOCTL_LEGACY_{command}:\n\tcase SMCINVOKE_IOCTL_{command}:")

replace("""FOR_ARGS(i, tzcb_req->hdr.counts, OO) {
		union smcinvoke_arg tmp_arg;

		if (smcinvoke_arg_from_user""",
        """FOR_ARGS(i, tzcb_req->hdr.counts, OO) {
		union smcinvoke_arg tmp_arg;
		int slot = i;

		if (legacy)
			slot -= OBJECT_COUNTS_TOTAL(tzcb_req->hdr.counts) -
				OBJECT_COUNTS_NUM_OO(tzcb_req->hdr.counts);

		if (smcinvoke_arg_from_user""")
replace("""tmp_arg.o.cb_server_fd, &arr_filp[i],
				&(tz_args[i].handle), &l_mem_objs_pending_async);""",
        """tmp_arg.o.cb_server_fd, &arr_filp[slot],
				&(tz_args[i].handle), &l_mem_objs_pending_async);""")
replace("tzhandles_to_release[i] = tz_args[i].handle;", 
        "tzhandles_to_release[slot] = tz_args[i].handle;")

assert code != source
driver.write_text(code)
out = "smcinvoke/compat/smcinvoke.c"
output.write_text("".join(difflib.unified_diff(source.splitlines(True),
        code.splitlines(True), "a/"+out, "b/"+out)))



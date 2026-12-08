"""Apply the narrow SERVER_REQ ABI adapter and emit the reviewable source diff."""
from difflib import unified_diff
from pathlib import Path
import sys


def replace_once(text, old, new):
    if text.count(old) != 1:
        raise ValueError(f"Unexpected source around {old!r}")
    return text.replace(old, new)


source, output = map(Path, sys.argv[1:])
before = source.read_text()
after = replace_once(before, "#define SMCINVOKE_DEV", r"""/* The original vendor ABI passes only a 32-bit callback buffer length. */
#define SMCINVOKE_IOCTL_LEGACY_SERVER_REQ \
	_IOWR(SMCINVOKE_IOC_MAGIC, 3, __u32)

#define SMCINVOKE_DEV""")
after = replace_once(after, r"""	if (_IOC_SIZE(cmd) != sizeof(server_req)) {
		pr_err("invalid command size received for server request\n");
		return -EINVAL;
	}
	ret = copy_from_user(&server_req, (void __user *)(uintptr_t)arg,
					sizeof(server_req));
	if (ret) {
		pr_err("copying server request from user failed\n");
		return -EFAULT;
	}""", r"""	if (cmd == SMCINVOKE_IOCTL_LEGACY_SERVER_REQ) {
		__u32 legacy_cb_buf_size;

		if (copy_from_user(&legacy_cb_buf_size, (void __user *)arg,
				   sizeof(legacy_cb_buf_size)))
			return -EFAULT;
		server_req.cb_buf_size = legacy_cb_buf_size;
	} else {
		if (_IOC_SIZE(cmd) != sizeof(server_req)) {
			pr_err("invalid command size received for server request\n");
			return -EINVAL;
		}
		if (copy_from_user(&server_req, (void __user *)arg,
				   sizeof(server_req))) {
			pr_err("copying server request from user failed\n");
			return -EFAULT;
		}
	}""")
after = replace_once(after, "	case SMCINVOKE_IOCTL_SERVER_REQ:\n",
                     "	case SMCINVOKE_IOCTL_LEGACY_SERVER_REQ:\n	case SMCINVOKE_IOCTL_SERVER_REQ:\n")
start = "static long process_ack_local_obj("
stop = "static long process_server_req("
assert before.split(start)[1].split(stop)[0] == after.split(start)[1].split(stop)[0]
name = "smcinvoke/compat/smcinvoke.c"
patch = unified_diff(before.splitlines(keepends=True), after.splitlines(keepends=True),
                     "a/" + name, "b/" + name)
output.write_text("".join(patch))
source.write_text(after)


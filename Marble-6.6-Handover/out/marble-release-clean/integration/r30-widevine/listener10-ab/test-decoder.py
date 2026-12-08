"""Execute the exact production copy-in block with a bounded user-copy fixture."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

src = Path(sys.argv[1]).read_text()
start = "static long process_server_req("
end = "	server_info = kzalloc(sizeof(*server_info), GFP_KERNEL);"
region = src.split(start, 1)[1].split(end, 1)[0]
decode = region[region.index("\tif (cmd =="):]
assert "\tcase SMCINVOKE_IOCTL_LEGACY_SERVER_REQ:\n\tcase SMCINVOKE_IOCTL_SERVER_REQ:" in src
assert "copy_to_user" not in decode
assert "server_fd" not in decode
assert "reserved" not in decode

fixture = r"""
#include <assert.h>
#include <errno.h>
#include <stdint.h>
#include <string.h>
#include <sys/ioctl.h>
typedef uint32_t __u32;
#define __user
#define pr_err(...) ((void)0)
struct smcinvoke_server { uint64_t cb_buf_size; int64_t reserved; };
#define SMCINVOKE_IOCTL_LEGACY_SERVER_REQ _IOWR(0x98, 3, __u32)
#define SMCINVOKE_IOCTL_SERVER_REQ _IOWR(0x98, 3, struct smcinvoke_server)
static size_t user_len;
static size_t bytes_read;
static size_t copy_from_user(void *out, const void *in, size_t count) {
    bytes_read = count;
    if (!in || count > user_len) return count;
    memcpy(out, in, count);
    return 0;
}
static int decode(unsigned cmd, const void *ptr, struct smcinvoke_server *out) {
    struct smcinvoke_server server_req = {0};
    unsigned long arg = (uintptr_t)ptr;
""" + decode + r"""
    *out = server_req;
    return 0;
}
int main(void) {
    struct smcinvoke_server out = {0};
    uint32_t old = UINT32_MAX;
    _Static_assert(SMCINVOKE_IOCTL_LEGACY_SERVER_REQ == 0xc0049803U, "legacy code");
    _Static_assert(SMCINVOKE_IOCTL_SERVER_REQ == 0xc0109803U, "native code");
    user_len = sizeof(old);
    assert(decode(SMCINVOKE_IOCTL_LEGACY_SERVER_REQ, &old, &out) == 0);
    assert(bytes_read == 4 && out.cb_buf_size == UINT32_MAX && out.reserved == 0);
    assert(decode(SMCINVOKE_IOCTL_LEGACY_SERVER_REQ, 0, &out) == -EFAULT);
    user_len--;
    assert(decode(SMCINVOKE_IOCTL_LEGACY_SERVER_REQ, &old, &out) == -EFAULT);
    struct smcinvoke_server native = {UINT64_C(0x100000100), 17};
    user_len = sizeof(native);
    assert(decode(SMCINVOKE_IOCTL_SERVER_REQ, &native, &out) == 0);
    assert(bytes_read == 16 && out.cb_buf_size == native.cb_buf_size && out.reserved == 17);
    user_len = sizeof(native)-1;
    assert(decode(SMCINVOKE_IOCTL_SERVER_REQ, &native, &out) == -EFAULT);
    assert(decode(_IOWR(0x98, 3, uint64_t), &native, &out) == -EINVAL);
}
"""
with TemporaryDirectory(prefix="marble-server-abi-", dir="/var/tmp") as temp:
    root = Path(temp)
    source, exe = root / "test.c", root / "test"
    source.write_text(fixture)
    subprocess.run(["/usr/bin/gcc", "-Wall", "-Wextra", "-Werror", "-fsanitize=undefined",
                    str(source), "-o", str(exe)], check=True)
    subprocess.run([str(exe)], check=True)
print("PASS actual decoder: 4B zero extension, native 16B field preservation, bounds and EFAULT")


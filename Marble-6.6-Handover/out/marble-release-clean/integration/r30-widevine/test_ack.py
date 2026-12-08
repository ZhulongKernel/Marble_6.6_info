"""Exercise the production ACK decoder without reaching a TEE device."""

from pathlib import Path
import subprocess
import sys
import tempfile


source = Path(sys.argv[1]).read_text()
start = source.index("static long process_ack_local_obj(")
end = source.index("static long process_server_req(", start)
with tempfile.TemporaryDirectory(prefix="marble-ack-") as folder:
    directory = Path(folder)
    program = directory / "ack.c"
    program.write_text(r"""
#include <assert.h>
#include <errno.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>

typedef int64_t s64;
typedef int32_t s32;
struct smcinvoke_file_data { int server_id; };
struct file { struct smcinvoke_file_data *private_data; };
#define __user
#define SMCINVOKE_USERSPACE_OBJ_NULL 0
#define _IOC_SIZE(cmd) (((cmd) >> 16) & 0x3fff)
#define UHANDLE_IS_CB_OBJ(id) ((id) < 0)
#define UHANDLE_GET_CB_OBJ(id) (-(int64_t)(id))
static size_t readable;
static int delivered;
static int g_smcinvoke_lock;
static void mutex_lock(int *lock) { assert(!(*lock)++); }
static void mutex_unlock(int *lock) { assert((*lock)-- == 1); }
static int copy_from_user(void *dst, const void *src, size_t len) {
    if (len > readable) return 1;
    memcpy(dst, src, len);
    return 0;
}
static int put_pending_cbobj_locked(int server, int64_t object) {
    assert(g_smcinvoke_lock == 1 && server == 19 && object == 7);
    ++delivered;
    return 123;
}
""" + source[start:end] + r"""
int main(void) {
    struct smcinvoke_file_data ctx = { .server_id = 19 };
    struct file file = { .private_data = &ctx };
    int64_t handle = -7;
    readable = sizeof(handle);
    assert(process_ack_local_obj(&file, 0xc0089804, (uintptr_t)&handle) == 123);
    assert(delivered == 1 && g_smcinvoke_lock == 0);
    handle = INT64_C(0x1fffffff9);
    assert(process_ack_local_obj(&file, 0xc0089804, (uintptr_t)&handle) == -EOVERFLOW);
    readable = sizeof(int32_t);
    assert(process_ack_local_obj(&file, 0xc0089804, (uintptr_t)&handle) == -EFAULT);
    assert(process_ack_local_obj(&file, 0xc0049804, (uintptr_t)&handle) == -EINVAL);
    assert(delivered == 1 && g_smcinvoke_lock == 0);
}
""")
    subprocess.run(["cc", "-std=c11", "-Wall", "-Wextra", "-Werror", program, "-o", directory / "ack"], check=True)
    subprocess.run([directory / "ack"], check=True)
print("Native ACK and bounds regression checks passed")

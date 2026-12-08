"""Test production legacy layouts and transfer helpers with bounded user copies."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

src, uapi = [Path(p).read_text() for p in sys.argv[1:]]
helpers = src[src.index("struct smcinvoke_legacy_accept {"):
              src.index("static int marshal_in_tzcb_req(")]
assert "copy_from_user(&req, (void __user *)arg, header_size)" in src
assert "copy_to_user((void __user *)arg, &req, header_size)" in src
assert "legacy_accept_to_user((void __user *)arg, &user_args)" in src
assert "SMCINVOKE_IOCTL_LEGACY_ACK_LOCAL_OBJ:\n\tcase SMCINVOKE_IOCTL_ACK_LOCAL_OBJ:" in src
assert "SMCINVOKE_IOCTL_LEGACY_ACCEPT_REQ:\n\tcase SMCINVOKE_IOCTL_ACCEPT_REQ:" in src
assert "SMCINVOKE_IOCTL_LEGACY_INVOKE_REQ:\n\tcase SMCINVOKE_IOCTL_INVOKE_REQ:" in src

fixture = r"""
#include <assert.h>
#include <errno.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <linux/types.h>
#include <sys/ioctl.h>
typedef uint32_t u32;
typedef uint64_t u64;
typedef int32_t s32;
typedef int64_t s64;
#define __user
#define U64_MAX UINT64_MAX
#define u64_to_user_ptr(p) ((void *)(uintptr_t)(p))
#undef static_assert
#define static_assert(x) _Static_assert(x, #x)
#define OBJECT_COUNTS_NUM_buffers(c) (((c)&15)+(((c)>>4)&15))
#define OBJECT_COUNTS_TOTAL(c) (OBJECT_COUNTS_NUM_buffers(c)+(((c)>>8)&15)+(((c)>>12)&15))
static const void *user_base;
static size_t user_length, accessed;
static bool readonly;
static bool user_range(const void *p, size_t n) {
    uintptr_t off = (uintptr_t)p - (uintptr_t)user_base;
    return off <= user_length && n <= user_length - off;
}
static size_t copy_from_user(void *d, const void *s, size_t n) {
    accessed=n;
    if (!user_range(s,n)) return n;
    memcpy(d,s,n);
    return 0;
}
static size_t copy_to_user(void *d, const void *s, size_t n) {
    accessed=n;
    if (readonly || !user_range(d,n)) return n;
    memcpy(d,s,n);
    return 0;
}
""" + uapi + "\n" + helpers + r"""
static void user(void *p, size_t n, bool ro) {
    user_base = p;
    user_length = n;
    readonly = ro;
}
int main(void) {
    static_assert(SMCINVOKE_IOCTL_LEGACY_INVOKE_REQ == 0xc0189801U);
    static_assert(SMCINVOKE_IOCTL_LEGACY_ACCEPT_REQ == 0xc0309802U);
    static_assert(SMCINVOKE_IOCTL_LEGACY_ACK_LOCAL_OBJ == 0xc0049804U);
    static_assert(SMCINVOKE_IOCTL_INVOKE_REQ == 0xc0209801U);
    static_assert(SMCINVOKE_IOCTL_ACCEPT_REQ == 0xc0389802U);
    static_assert(SMCINVOKE_IOCTL_LOG == 0xc06498ffU);
    static_assert(offsetof(struct smcinvoke_legacy_accept, txn_id) == 4);
    static_assert(offsetof(struct smcinvoke_legacy_accept, cbobj_id) == 12);
    static_assert(offsetof(struct smcinvoke_legacy_accept, argsize) == 28);
    assert(smcinvoke_user_arg_size(true) == 16 && smcinvoke_user_arg_size(false) == 24);

    struct smcinvoke_legacy_accept old = {1, UINT32_MAX, -15, -102,
        42, 0x1101, 7, 16, 4096, UINT64_C(0x200000000)};
    struct smcinvoke_accept a = {0};
    user(&old, sizeof(old), false);
    assert(!legacy_accept_from_user(&a, &old) && accessed == 48);
    assert(a.has_resp == 1 && a.txn_id == UINT32_MAX && a.cbobj_id == -102);
    assert(a.result == -15 && a.op == 42 && a.counts == 0x1101);
    assert(a.reserved == 7 && a.argsize == 16 && a.buf_len == 4096);
    assert(a.buf_addr == UINT64_C(0x200000000));
    a.txn_id = 81; a.cbobj_id = -9; a.result = -4; a.op = 53; a.counts = 0x102; a.argsize = 24;
    assert(!legacy_accept_to_user(&old, &a) && accessed == 48);
    assert(old.txn_id == 81 && old.cbobj_id == -9 && old.result == -4 &&
           old.op == 53 && old.counts == 0x102 && old.argsize == 16 && old.has_resp == 1 &&
           old.buf_len == 4096 && old.buf_addr == UINT64_C(0x200000000));
    user(&old, sizeof(old)-1, false);
    assert(legacy_accept_from_user(&a, &old) == -EFAULT);
    assert(legacy_accept_to_user(&old, &a) == -EFAULT);
    user(&old, sizeof(old), true);
    assert(legacy_accept_to_user(&old, &a) == -EFAULT);

    assert(legacy_callback_bounds(&a, 0x1101));
    a.buf_len = 47;
    assert(!legacy_callback_bounds(&a, 0x1101));
    a.buf_len = 48; a.buf_addr = U64_MAX - 47;
    assert(!legacy_callback_bounds(&a, 0x1101));

    union smcinvoke_legacy_arg slots[] = {
        {.b = {UINT64_C(0x123456789), 32}}, {.b = {UINT64_C(0x234567891), 64}},
        {.o = {-7, 88}}, {.o = {-1, 17}}};
    union smcinvoke_arg args[4] = {0};
    struct smcinvoke_cmd_req i = {.op=125, .counts=0x1111, .argsize=16,
        .args=(uintptr_t)slots, .reserved=0};
    user(slots, sizeof(slots), false);
    assert(!legacy_invoke_args(&i, args, 4, false) && accessed == 16);
    assert(args[0].b.addr == slots[0].b.addr && args[1].b.size == 64);
    assert(args[2].o.fd == -7 && args[2].o.cb_server_fd == 88 && args[2].o.reserved == 0);
    assert(args[3].o.fd == -1 && args[3].o.cb_server_fd == 17);
    args[1].b.size = 11; args[3].o.fd = 191;
    assert(!legacy_invoke_args(&i, args, 4, true) && accessed == 16);
    assert(slots[1].b.size == 11 && slots[3].o.fd == 191 && slots[3].o.cb_server_fd == 17);
    user(slots, sizeof(slots)-1, false);
    assert(legacy_invoke_args(&i, args, 4, false) == -EFAULT);
    assert(legacy_invoke_args(&i, args, 4, true) == -EFAULT);
    i.args = U64_MAX - 32;
    assert(legacy_invoke_args(&i, args, 4, false) == -EFAULT);

    union smcinvoke_arg native = {.o={-19, 22, 453}}, readback = {0};
    user(&native, sizeof(native), false);
    assert(!smcinvoke_arg_from_user(&readback, (uintptr_t)&native, false, false) && accessed == 24);
    assert(!memcmp(&native, &readback, sizeof(native)));
    readback.o.fd = 55;
    assert(!smcinvoke_arg_to_user((uintptr_t)&native, &readback, false, false) && accessed == 24);
    assert(native.o.fd == 55 && native.o.reserved == 453);

    /* Emulate kernel entry copy with the two exact lengths used by the production handler. */
    struct smcinvoke_cmd_req inv = {.op=63, .argsize=16, .args=UINT64_C(0x230000000),
        .reserved=123}, decoded = {0};
    user(&inv, 24, false);
    assert(!copy_from_user(&decoded, &inv, SMCINVOKE_LEGACY_INVOKE_SIZE));
    assert(decoded.op == 63 && decoded.args == inv.args && decoded.reserved == 0);
    assert(copy_from_user(&decoded, &inv, sizeof(inv)) != 0);
    user(&inv, 23, false);
    assert(copy_from_user(&decoded, &inv, SMCINVOKE_LEGACY_INVOKE_SIZE) != 0);
    user(&inv, sizeof(inv), false);
    assert(!copy_from_user(&decoded, &inv, sizeof(inv)) && decoded.reserved == 123);
    user(&a, sizeof(a), false);
    struct smcinvoke_accept n;
    assert(!copy_from_user(&n, &a, sizeof(n)) && accessed == 56);
    assert(n.txn_id == a.txn_id && n.cbobj_id == a.cbobj_id);
}
"""
with TemporaryDirectory(prefix="marble-group-c-abi-", dir="/var/tmp") as td:
    source, binary = Path(td)/"fixture.c", Path(td)/"fixture"
    source.write_text(fixture)
    subprocess.run(["gcc", "-std=gnu11", "-Wall", "-Wextra", "-Werror",
                    "-fsanitize=undefined", "-fno-sanitize-recover=all",
                    str(source), "-o", str(binary)], check=True)
    subprocess.run([binary], check=True)
print("PASS legacy 24/48 and vector 16, signed handles, bidirectional copying, EFAULT, native 32/56 and vector 24")



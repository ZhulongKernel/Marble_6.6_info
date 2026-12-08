"""Test the production listener loop with a scripted SCM transport."""
from pathlib import Path
import subprocess
import sys
import tempfile


source = Path(sys.argv[1]).read_text()
start = source.index("static int __qseecom_process_reentrancy_blocked_on_listener(")
end = source.index("static int __qseecom_reentrancy_process_incomplete_cmd(", start)
fixture = r"""
#include <assert.h>
#include <errno.h>
#include <signal.h>
#include <stdbool.h>
#include <stdint.h>
#include <string.h>

#define QSEOS_RESULT_BLOCKED_ON_LISTENER 2
#define QSEOS_RESULT_INCOMPLETE 1
#define QSEOS_CONTINUE_BLOCKED_REQ_COMMAND 0x19
#define SCM_SVC_TZSCHEDULER 7
#define QSEECOM_LISTENER_CONTINUE_LIMIT 128
#define QSEECOM_LISTENER_CONTINUE_DELAY_MS 20
struct qseecom_command_scm_resp { uint32_t result, resp_type, data; };
struct qseecom_continue_blocked_request_ireq { uint32_t qsee_cmd_id, app_or_session_id; };
struct qseecom_dev_handle {
    struct { bool from_smcinvoke, from_loadapp; unsigned app_id; const char *app_name; } client;
};
struct qseecom_registered_app_list {
    struct { void *next; } list;
    unsigned app_id, blocked_on_listener_id;
    const char *app_name;
    bool app_blocked;
};
struct qseecom_registered_listener_list { bool listener_in_use; int listener_block_app_wq; };
static struct qseecom_registered_listener_list listener;
static struct { bool smcinvoke_support; int app_block_ref_cnt; } qseecom;
static int listener_access_lock, app_access_lock;
static unsigned calls, delays, mode;
static struct qseecom_registered_app_list *current_app;

#define pr_debug(...) ((void)0)
#define pr_warn(...) ((void)0)
#define pr_err(...) ((void)0)
#define pr_err_ratelimited(...) ((void)0)
#define spin_lock_irqsave(lock, flags) ((flags) = 0)
#define spin_unlock_irqrestore(lock, flags) ((void)(flags))
#define list_for_each_entry(ptr, list, field) for ((ptr) = NULL; (ptr) != NULL; (ptr) = NULL)
#define wait_event_interruptible(queue, condition) assert(condition)
static void mutex_lock(int *lock) { assert(*lock == 0); *lock = 1; }
static void mutex_unlock(int *lock) { assert(*lock == 1); *lock = 0; }
static void msleep(unsigned interval) {
    assert(interval == 20 && !app_access_lock && !listener_access_lock);
    assert(current_app->app_blocked && qseecom.app_block_ref_cnt == 1);
    ++delays;
}
static struct qseecom_registered_listener_list *__qseecom_find_svc(unsigned id) {
    return id == 10 ? &listener : NULL;
}
static int qseecom_scm_call(unsigned service, unsigned id,
        struct qseecom_continue_blocked_request_ireq *in, size_t ilen,
        struct qseecom_command_scm_resp *out, size_t olen) {
    assert(service == 7 && id == 1 && app_access_lock && listener_access_lock);
    assert(in->qsee_cmd_id == 0x19 && ilen == sizeof(*in) && olen == sizeof(*out));
    ++calls;
    out->data = 10;
    out->resp_type = 800 + calls;
    out->result = mode == 1 && calls < 140 ? 2 : 1;
    if (mode == 2 || (mode == 3 && calls == 1))
        return -EIO;
    return 0;
}
static void reset(unsigned new_mode) {
    mode = new_mode;
    calls = delays = 0;
    qseecom.smcinvoke_support = new_mode == 3;
    assert(qseecom.app_block_ref_cnt == 0);
}
"""
checks = r"""
int main(void) {
    struct qseecom_registered_app_list app = { 0 };
    struct qseecom_dev_handle client = { 0 };
    struct qseecom_command_scm_resp resp = { 2, 800, 10 };
    current_app = &app;
    app_access_lock = 1;
    reset(0);
    assert(__qseecom_process_reentrancy_blocked_on_listener(&resp, &app, &client) == 0);
    assert(calls == 1 && delays == 0 && resp.result == 1);
    reset(1);
    resp = (struct qseecom_command_scm_resp){ 2, 800, 10 };
    assert(__qseecom_process_reentrancy_blocked_on_listener(&resp, &app, &client) == -ETIMEDOUT);
    assert(calls == 128 && delays == 127 && resp.result == 2);
    reset(2);
    resp = (struct qseecom_command_scm_resp){ 2, 800, 10 };
    assert(__qseecom_process_reentrancy_blocked_on_listener(&resp, &app, &client) == -EIO);
    assert(calls == 1 && resp.result == 2 && resp.resp_type == 800);
    reset(3);
    assert(__qseecom_process_reentrancy_blocked_on_listener(&resp, &app, &client) == 0);
    assert(calls == 2 && resp.result == 1 && qseecom.smcinvoke_support);
    assert(app_access_lock && !listener_access_lock && !app.app_blocked && qseecom.app_block_ref_cnt == 0);
}
"""
with tempfile.TemporaryDirectory(prefix="marble-listener-test-") as scratch:
    path = Path(scratch)
    (path / "test.c").write_text(fixture + source[start:end] + checks)
    subprocess.run(["cc", "-D_GNU_SOURCE", "-Wall", "-Wextra", str(path / "test.c"),
                    "-o", str(path / "test")], check=True)
    subprocess.run([path / "test"], check=True)
print("Listener progress, retry bound, error propagation and legacy fallback passed")

"""Exercise the real QSEECom retry loop with simulated kernel waiters."""
import ast
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory


HERE = Path(__file__).resolve().parent
tests = ast.parse((HERE.parent / "tee-listener-fix/test_listener.py").read_text())
fixture = next(ast.literal_eval(node.value) for node in tests.body
               if isinstance(node, ast.Assign) and isinstance(node.targets[0], ast.Name)
               and node.targets[0].id == "fixture")
fixture = fixture.replace("int app_block_ref_cnt;", "int app_block_ref_cnt, app_block_wq;")
fixture = fixture.replace("static unsigned calls, delays, mode;",
                          "static unsigned calls, delays, mode, other_blocks;")
fixture = fixture.replace("qseecom.app_block_ref_cnt == 1",
                          "qseecom.app_block_ref_cnt == 1 + (int)other_blocks")
fixture += r"""
#include <stdio.h>

static struct { int pid; } task;
#define current (&task)
#define pr_notice(...) ((void)0)
#define pr_notice_ratelimited(...) ((void)0)
static unsigned wakeups;
static bool os_waiter_awake, app_waiter_awake;

static void wake_up_interruptible_all(int *queue)
{
    assert(queue == &qseecom.app_block_wq);
    assert(app_access_lock && !listener_access_lock);
    assert(!current_app->app_blocked && !current_app->blocked_on_listener_id);
    ++wakeups;
    os_waiter_awake = qseecom.app_block_ref_cnt == 0;
    app_waiter_awake = qseecom.app_block_ref_cnt <= 1;
}

static int qseecom_scm_continue(const struct qseecom_continue_blocked_request_ireq *req,
                                struct qseecom_command_scm_resp *resp, bool trace)
{
    struct qseecom_continue_blocked_request_ireq copy = *req;
    (void)trace;
    return qseecom_scm_call(7, 1, &copy, sizeof(copy), resp, sizeof(*resp));
}
"""

checks = r"""
static int exercise(unsigned transport, unsigned listener_id, unsigned concurrent)
{
    struct qseecom_registered_app_list app = {0};
    struct qseecom_dev_handle client = {0};
    struct qseecom_command_scm_resp resp = {2, 800, listener_id};
    current_app = &app;
    reset(transport);
    other_blocks = concurrent;
    qseecom.app_block_ref_cnt = concurrent;
    wakeups = 0;
    os_waiter_awake = app_waiter_awake = false;
    app_access_lock = 1;

    int ret = __qseecom_process_reentrancy_blocked_on_listener(&resp, &app, &client);
    assert(!app.app_blocked && !app.blocked_on_listener_id);
    assert(qseecom.app_block_ref_cnt == (int)concurrent);
    assert(app_access_lock && !listener_access_lock);
    assert(calls == (listener_id == 99 ? 0 : transport == 1 ? 128 : transport == 3 ? 2 : 1));
    assert(delays == (transport == 1 ? 127 : 0));
    if (transport == 1) {
        assert(resp.result == 2 && resp.resp_type == 928 && resp.data == 10);
    } else if (transport == 2) {
        assert(resp.result == 2 && resp.resp_type == 800);
    }
    qseecom.app_block_ref_cnt = 0;
    current_app = NULL;
    return ret;
}

int main(void)
{
    assert(exercise(1, 10, 0) == -ETIMEDOUT);
    if (wakeups != 1 || !os_waiter_awake || !app_waiter_awake) {
        fputs("FAIL: continuation timed out with both eligible waiters still asleep\n", stderr);
        return 1;
    }
    assert(exercise(2, 10, 1) == -EIO);
    assert(wakeups == 1 && !os_waiter_awake && app_waiter_awake);
    assert(exercise(0, 99, 0) == -ENODATA);
    assert(wakeups == 0);
    assert(exercise(0, 10, 0) == 0);
    assert(wakeups == 0);
    assert(exercise(3, 10, 0) == 0);
    assert(wakeups == 0 && qseecom.smcinvoke_support);
    puts("PASS: timeout wakes eligible 0-ref waiters, transport error wakes eligible 1-ref waiters");
    puts("PASS: no extra SCM, response unchanged, no spurious notification on rejected listener/success/fallback");
}
"""

source = Path(sys.argv[1]).read_text()
start = source.index("static int __qseecom_process_reentrancy_blocked_on_listener(")
end = source.index("static int __qseecom_reentrancy_process_incomplete_cmd(", start)
with TemporaryDirectory(prefix="marble-waiter-test-", dir="/var/tmp") as tmp:
    unit = Path(tmp) / "listener.c"
    output = unit.with_suffix("")
    unit.write_text(fixture + source[start:end] + checks)
    subprocess.run(["cc", "-D_GNU_SOURCE", "-Wall", "-Wextra", unit, "-o", output], check=True)
    subprocess.run([output], check=True)

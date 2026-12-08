"""Run the real QSEECom continuation against a scripted SCM transport."""
import ast
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory


HERE = Path(__file__).resolve().parent
original = ast.parse((HERE.parent / "tee-listener-fix/test_listener.py").read_text())
fixture = next(ast.literal_eval(node.value) for node in original.body
               if isinstance(node, ast.Assign) and isinstance(node.targets[0], ast.Name)
               and node.targets[0].id == "fixture")
fixture = fixture.replace("int app_block_ref_cnt;", "int app_block_ref_cnt, app_block_wq;")
fixture += "\n#define QSEECOM_LISTENER_TRACE_CHECKPOINT 128\n"
fixture = fixture.replace("if (mode == 2", "if (mode == 4 && calls == 130) return -ETIMEDOUT;\n    if (mode == 2")
fixture = fixture.replace("mode == 1 && calls < 140", "(mode == 1 || mode == 4) && calls < 140")
fixture += r"""
#include <stdio.h>

static unsigned wakeups, traced_128, traced_129;
static struct { int pid; } task __attribute__((unused));
#define current (&task)
#define pr_notice(...) ((void)0)
#define pr_notice_ratelimited(...) ((void)0)
static void wake_up_interruptible_all(int *queue)
{
    assert(queue == &qseecom.app_block_wq);
    assert(app_access_lock && !listener_access_lock);
    assert(!current_app->app_blocked && !current_app->blocked_on_listener_id);
    ++wakeups;
}
static int qseecom_scm_continue(const struct qseecom_continue_blocked_request_ireq *req,
                                struct qseecom_command_scm_resp *resp, bool trace)
{
    struct qseecom_continue_blocked_request_ireq copy = *req;
    if (trace && calls == 127) ++traced_128;
    if (trace && calls == 128) ++traced_129;
    if (mode == 1) assert(req->app_or_session_id == 800 + calls);
    return qseecom_scm_call(7, 1, &copy, sizeof(copy), resp, sizeof(*resp));
}
"""

checks = r"""
static int exercise(unsigned transport)
{
    struct qseecom_registered_app_list app = {0};
    struct qseecom_dev_handle client = {0};
    struct qseecom_command_scm_resp response = {2, 800, 10};
    current_app = &app;
    reset(transport);
    if (transport == 1) qseecom.smcinvoke_support = true;
    wakeups = traced_128 = traced_129 = 0;
    app_access_lock = 1;
    int ret = __qseecom_process_reentrancy_blocked_on_listener(&response, &app, &client);
    assert(app_access_lock && !listener_access_lock);
    assert(!app.app_blocked && !app.blocked_on_listener_id && qseecom.app_block_ref_cnt == 0);
    if (ret == 0) assert(response.result == 1 && response.data == 10);
    current_app = NULL;
    return ret;
}
int main(void)
{
    if (exercise(1) || calls != 140 || delays != 139) {
        fprintf(stderr, "FAIL: mock SCM must advance past 128 to its real response, calls=%u\n", calls);
        return 1;
    }
    assert(traced_128 == 1 && traced_129 == 1 && wakeups == 0);
    assert(exercise(0) == 0 && calls == 1 && !wakeups);
    assert(exercise(2) == -EIO && calls == 1 && wakeups == 1);
    assert(exercise(3) == 0 && calls == 2 && qseecom.smcinvoke_support && !wakeups);
    assert(exercise(4) == -ETIMEDOUT && calls == 130 && wakeups == 1);
    puts("PASS: 140 continuations, traces at 128 and 129, existing pacing and normal completion");
    puts("PASS: actual SCM errno, legacy fallback and waiter notifications preserved");
}
"""
source = Path(sys.argv[1]).read_text()
start = source.index("static int __qseecom_process_reentrancy_blocked_on_listener(")
end = source.index("static int __qseecom_reentrancy_process_incomplete_cmd(", start)
with TemporaryDirectory(prefix="marble-continuation-test-", dir="/var/tmp") as directory:
    code = Path(directory) / "continuation.c"
    binary = code.with_suffix("")
    code.write_text(fixture + source[start:end] + checks)
    subprocess.run(["cc", "-D_GNU_SOURCE", "-Wall", "-Wextra",
                    "-Wno-missing-field-initializers", code, "-o", binary], check=True)
    subprocess.run([binary], check=True)

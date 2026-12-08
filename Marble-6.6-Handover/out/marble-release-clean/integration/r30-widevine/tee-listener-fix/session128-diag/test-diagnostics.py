"""Run the existing SCM simulation with the diagnostic listener function."""
import ast
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
original = ast.parse((HERE.parent / "test_listener.py").read_text())
parts = {
    node.targets[0].id: ast.literal_eval(node.value)
    for node in original.body
    if isinstance(node, ast.Assign) and isinstance(node.targets[0], ast.Name)
    and node.targets[0].id in ("fixture", "checks")
}
source, watchdog = (Path(path).read_text() for path in sys.argv[1:])
start = source.index("static int __qseecom_process_reentrancy_blocked_on_listener(")
end = source.index("static int __qseecom_reentrancy_process_incomplete_cmd(", start)

fixture = parts["fixture"] + r"""
#include <stdarg.h>
#include <stdio.h>

static char events[8192];
static size_t used;
static struct { int pid; } task = { 42 };
#define current (&task)
static void pr_notice(const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    int length = vsnprintf(events + used, sizeof(events) - used, fmt, ap);
    va_end(ap);
    assert(length >= 0 && (size_t)length < sizeof(events) - used);
    used += (size_t)length;
}
static int qseecom_scm_continue(const struct qseecom_continue_blocked_request_ireq *in,
        struct qseecom_command_scm_resp *out, bool trace) {
    if (trace)
        assert(calls == 0 || mode == 3 || calls >= 124);
    struct qseecom_continue_blocked_request_ireq request = *in;
    return qseecom_scm_call(7, 1, &request, sizeof(request), out, sizeof(*out));
}
static void clear_events(void) {
    used = 0;
    events[0] = 0;
}
"""
checks = parts["checks"].replace("    reset(1);", "    clear_events();\n    reset(1);").replace(
    "    reset(2);", r"""
    const char *last = strstr(events, "retry=128");
    assert(last && strstr(last, "phase=scm-enter"));
    assert(strstr(last, "phase=scm-exit") && strstr(last, "tz_result=2"));
    const char *timeout = strstr(last, "phase=timeout");
    assert(timeout && strstr(timeout, "phase=helper-exit"));
    assert(strstr(timeout, "blocked=0") && strstr(timeout, "refs=0"));
    clear_events();
    reset(2);
""").replace("    reset(3);", r"""
    assert(strstr(events, "phase=scm-error") && !strstr(events, "tz_result="));
    clear_events();
    reset(3);
""").replace("    assert(calls == 2", r"""
    assert(strstr(events, "phase=legacy-enter") && strstr(events, "phase=legacy-exit"));
    assert(calls == 2""")

with TemporaryDirectory(prefix="marble-qsee-diag-test-") as tmp:
    generated = Path(tmp) / "listener.c"
    binary = Path(tmp) / "listener"
    generated.write_text(fixture + source[start:end] + checks)
    subprocess.run(["cc", "-D_GNU_SOURCE", "-Wall", "-Wextra", generated, "-o", binary], check=True)
    subprocess.run([binary], check=True)

def in_order(text, *needles):
    pos = 0
    for needle in needles:
        pos = text.index(needle, pos) + len(needle)

raw = source[source.index("static int __qseecom_scm_call2_locked"):
             source.index("static char *__qseecom_alloc_tzbuf")]
in_order(raw, "phase=raw-enter", "ret = qcom_scm_qseecom_call", "phase=raw-exit", "ret != -EBUSY")
assert "else if (trace)" in raw and "phase=raw-error" in raw
in_order(source, "phase=ioctl-unlock-enter", "mutex_unlock(&app_access_lock);", "phase=ioctl-unlock-exit")
in_order(watchdog, "phase=ipi-enter", "smp_call_function_single", "phase=ipi-exit")
in_order(watchdog, "phase=pet-enter", "pet_ret = wdog_dd->ops->reset_wdt", "phase=pet-exit")
in_order(watchdog, "phase=bite-enter", "compute_irq_count();", "set_bite_time(1, wdog_data)")
assert all("phase=" + name in watchdog for name in ("bark", "panic", "restart", "armed"))
print("PASS listener behavior, diagnostic order, SCM error/fallback and watchdog call-site coverage")

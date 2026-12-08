"""Check the CWB regression using code extracted from the patched source."""

import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / "r30-standby-sixzone"
WB_SOURCE = Path("msm/sde/sde_encoder_phys_wb.c")


def first(pattern, source):
    match = re.search(pattern, source, re.M | re.S)
    if not match:
        raise ValueError(f"Missing tested driver context: {pattern}")
    return match.group(0)


def host_test(source, temporary):
    atomic_check = source.split("static int sde_encoder_phys_wb_atomic_check(", 1)[1]
    validate = first(r"^\tfb = sde_wb_connector_state_get_output_fb\(conn_state\);\n"
                     r"\tif \(!fb\) \{.*?^\t\}", atomic_check)
    setup = first(r"^\tif \(!fb\) \{\n\t\t/\* Do not leave.*?^\t\}", source)
    wait = first(r"^\tif \(!force_wait && phys_enc->in_clone_mode.*?^\t\treturn 0;", source)
    flush = first(r"^\t_sde_encoder_phys_wb_update_cwb_flush\(phys_enc, wb_enc->wb_fb != NULL\);", source)
    program = temporary / "cwb.c"
    program.write_text("""
#include <assert.h>
#include <errno.h>
#include <stdbool.h>
#include <stddef.h>
#define SDE_ERROR(...) do { } while (0)
#define atomic_read(p) (*(p))
struct wb { void *wb_fb; };
struct cstate { unsigned int cwb_enc_mask; };
struct encoder { bool in_clone_mode; int pending_kickoff_cnt; };
static int disable_calls, flush_calls;
static bool enabled;
static void *sde_wb_connector_state_get_output_fb(void *target) { return target; }
static void _sde_encoder_phys_wb_setup_cwb(struct encoder *enc, bool enable)
{ assert(enc->in_clone_mode && !enable); ++disable_calls; }
static void _sde_encoder_phys_wb_update_cwb_flush(struct encoder *enc, bool enable)
{ assert(enc->in_clone_mode); ++flush_calls; enabled = enable; }

static int validate(void *conn_state, unsigned int mask)
{
    struct cstate inner = {mask}, *cstate = &inner;
    void *fb;
""" + validate + """
    return 1; /* continue through the real format and geometry checks */
}
static void setup(struct encoder *phys_enc, void *fb)
{
""" + setup + """
}
static int wait_path(struct encoder *phys_enc, struct wb *wb_enc, bool force_wait)
{
""" + wait + """
    return 1; /* continue through completion or wait handling */
}
static void flush(struct encoder *phys_enc, struct wb *wb_enc)
{
""" + flush + """
}
int main(void)
{
    int framebuffer;
    struct encoder clone = {true, 1}, standalone = {false, 1};
    struct wb empty = {NULL}, queued = {&framebuffer};
    assert(validate(NULL, 4) == 0);
    assert(validate(NULL, 0) == -EINVAL);
    assert(validate(&framebuffer, 4) == 1);
    assert(validate(&framebuffer, 0) == 1);
    setup(&clone, NULL);
    assert(disable_calls == 1);
    setup(&standalone, NULL);
    setup(&clone, &framebuffer);
    assert(disable_calls == 1);
    flush(&clone, &empty);
    assert(!enabled && flush_calls == 1);
    flush(&clone, &queued);
    assert(enabled && flush_calls == 2);
    assert(wait_path(&clone, &empty, false) == 1);
    assert(wait_path(&clone, &queued, false) == 0);
    assert(wait_path(&clone, &queued, true) == 1);
    assert(wait_path(&standalone, &queued, false) == 1);
}
""")
    subprocess.run(["cc", "-std=c11", "-Wall", "-Wextra", "-Werror", program, "-o", temporary / "cwb"],
                   check=True)
    subprocess.run([temporary / "cwb"], check=True)


def main():
    assert __debug__
    package = Path(sys.argv[1])
    spec = importlib.util.spec_from_file_location("verify_sixzone", PREVIOUS / "verify.py")
    baseline = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(baseline)
    sys.path.insert(0, str(PREVIOUS))
    report = {"standby": baseline.check_standby()}
    baseline.HERE = HERE
    toolchain = "<WSL_HOME>/marble66-toolchain-r510928/bin"
    os.environ["PATH"] = toolchain + os.pathsep + os.environ["PATH"]
    with tempfile.TemporaryDirectory(prefix="marble-cwb-verify-") as folder:
        work = Path(folder)
        path = work / WB_SOURCE
        path.parent.mkdir(parents=True)
        shutil.copyfile(baseline.DISPLAY / WB_SOURCE, path)
        subprocess.run(["patch", "-s", "-p1", "-i", HERE / "cwb-idle.patch"], cwd=work, check=True)
        host_test(path.read_text(), work)
        report["cwb"] = {
            "no_output_clone_accepted": True,
            "no_output_standalone_rejected": True,
            "valid_output_checks_retained": True,
            "no_output_clone_route_disabled": True,
            "no_output_clone_continues_to_completion_handling": True,
            "hardware_tested": False,
        }
        report["sixzone"] = baseline.check_layout(work)
        report["module"] = baseline.check_module(package, work)
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()

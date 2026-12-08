import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

sources = Path(sys.argv[1])
host = (sources / "ufs-qcom.c").read_text()
ice = (sources / "ice.c").read_text()

def function(text, declaration):
    start = text.index(declaration)
    end = text.index("\n}", start) + 2
    return text[start:end]

stub = r"""
#include <assert.h>
#include <stdbool.h>
#include <stdio.h>
#include <string.h>
#define BIT_CRYPTO 1
#define UFSHCD_CAP_CRYPTO BIT_CRYPTO
#define UFS_PM_LVL_2 2
#define UFS_PM_LVL_3 3
#define dev_err(device, ...) ((void)(device))
#define dev_info(...) ((void)0)
#define ufs_qcom_log_str(...) ((void)0)
#define trace_ufs_qcom_resume(...) ((void)0)
struct device_node {};
struct device { struct device_node *of_node; };
struct qcom_ice { struct device *dev; bool handle_clks; void *core_clk; };
enum ufs_pm_op { UFS_SYSTEM_PM };
struct ufs_hba {
    struct device *dev;
    void *variant;
    unsigned int caps, rpm_lvl, spm_lvl, uic_link_state, curr_dev_pwr_mode;
};
struct ufs_qcom_host {
    struct ufs_hba *hba;
    struct qcom_ice *ice;
    bool is_lane_clks_enabled, dbg_en;
    void *vddp_ref_clk, *parent_vreg;
};
static int clk_err, bist_err, ref_err, parent_err, lane_err;
static int clk_gets, clk_puts, ice_calls;
static struct device_node root;
static const char *model;
static bool compatible = true;
static int clk_prepare_enable(void *clock) { clk_gets++; return clk_err; }
static void clk_disable_unprepare(void *clock) { clk_puts++; }
static void qcom_ice_enable_standard_mode(struct qcom_ice *ice) { ice_calls++; }
static void qcom_ice_hwkm_init(struct qcom_ice *ice) { }
static int qcom_ice_wait_bist_status(struct qcom_ice *ice) { return bist_err; }
static void *ufshcd_get_variant(struct ufs_hba *hba) { return hba->variant; }
static int ufs_qcom_enable_vreg(struct device *dev, void *supply) { return supply == (void *)1 ? ref_err : parent_err; }
static int ufs_qcom_enable_lane_clks(struct ufs_qcom_host *host)
{
    if (!lane_err) host->is_lane_clks_enabled = true;
    return lane_err;
}
static void ufs_qcom_disable_lane_clks(struct ufs_qcom_host *host) { host->is_lane_clks_enabled = false; }
static struct device_node *of_find_node_by_path(const char *path) { return &root; }
static bool of_device_is_compatible(struct device_node *node, const char *name) { return compatible; }
static int of_property_read_string(struct device_node *node, const char *name, const char **value) { *value = model; return model ? 0 : -1; }
static void of_node_put(struct device_node *node) { }
enum ufs_pm_level { UFS_PM_LVL_MAX = 8 };
static int of_property_read_u32(struct device_node *np, const char *name, enum ufs_pm_level *level)
{
    *level = UFS_PM_LVL_3;
    return 0;
}
static bool ufshcd_is_valid_pm_lvl(unsigned int level) { return level < UFS_PM_LVL_MAX; }
"""
main = r"""
int main(void)
{
    struct device dev = { .of_node = &root };
    struct qcom_ice ice = { .dev = &dev, .handle_clks = true };
    struct ufs_hba hba = { .dev = &dev, .caps = BIT_CRYPTO, .rpm_lvl = 4 };
    struct ufs_qcom_host host = { .hba = &hba, .ice = &ice, .vddp_ref_clk = (void *)1, .parent_vreg = (void *)2 };
    hba.variant = &host;

    ref_err = -5;
    assert(ufs_qcom_resume(&hba, UFS_SYSTEM_PM) == -5 && ice_calls == 0);
    ref_err = 0;
    parent_err = -6;
    assert(ufs_qcom_resume(&hba, UFS_SYSTEM_PM) == -6 && ice_calls == 0);
    parent_err = 0;
    lane_err = -7;
    assert(ufs_qcom_resume(&hba, UFS_SYSTEM_PM) == -7 && ice_calls == 0);
    lane_err = 0;
    clk_err = -19;
    assert(ufs_qcom_resume(&hba, UFS_SYSTEM_PM) == -19 && ice_calls == 0 && clk_puts == 0);
    assert(!host.is_lane_clks_enabled && hba.caps == BIT_CRYPTO);
    clk_err = 0;
    bist_err = -110;
    assert(ufs_qcom_resume(&hba, UFS_SYSTEM_PM) == -110 && ice_calls == 1 && clk_puts == 1);
    assert(!host.is_lane_clks_enabled && hba.caps == BIT_CRYPTO);
    host.is_lane_clks_enabled = true;
    assert(ufs_qcom_resume(&hba, UFS_SYSTEM_PM) == -110 && ice_calls == 2 && clk_puts == 2);
    assert(host.is_lane_clks_enabled && hba.caps == BIT_CRYPTO);
    ice.handle_clks = false;
    assert(ufs_qcom_resume(&hba, UFS_SYSTEM_PM) == -110 && ice_calls == 3 && clk_puts == 2);
    bist_err = 0;
    assert(ufs_qcom_resume(&hba, UFS_SYSTEM_PM) == 0 && ice_calls == 4 && clk_puts == 2);
    puts("PASS resume prerequisites, ICE error propagation, clock ownership, retry");

    model = "Marble based on Qualcomm Technologies, Inc SM7475";
    ufs_qcom_parse_pm_levels(&hba);
    assert(hba.rpm_lvl == 3 && hba.spm_lvl == 2);
    compatible = false;
    ufs_qcom_parse_pm_levels(&hba);
    assert(hba.rpm_lvl == 3 && hba.spm_lvl == 3);
    compatible = true;
    model = "Other SM7475 board";
    ufs_qcom_parse_pm_levels(&hba);
    assert(hba.rpm_lvl == 3 && hba.spm_lvl == 3);
    model = NULL;
    ufs_qcom_parse_pm_levels(&hba);
    assert(hba.rpm_lvl == 3 && hba.spm_lvl == 3);
    puts("PASS level 2 applies to Marble system PM only");
}
"""
tests = [
    function(ice, "int qcom_ice_resume("),
    function(host, "static inline int ufs_qcom_ice_resume("),
    function(host, "static int ufs_qcom_resume("),
    function(host, "static bool ufs_qcom_is_marble("),
    function(host, "static void ufs_qcom_parse_pm_levels("),
]
with TemporaryDirectory(prefix="marble-ufs-test-") as scratch:
    source = Path(scratch) / "test.c"
    binary = Path(scratch) / "test"
    source.write_text("\n".join([stub, *tests, main]))
    subprocess.run(["cc", "-DMARBLE_UFS_SPM_LEVEL2", "-Wall", "-Wextra", "-Wno-unused-parameter", "-Werror", source, "-o", binary], check=True)
    subprocess.run([binary], check=True)



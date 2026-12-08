import difflib
import sys
from pathlib import Path

linux, work, published = (Path(arg) for arg in sys.argv[1:])
host = "drivers/ufs/host/ufs-qcom.c"
ice = "drivers/soc/qcom/ice.c"
original = {name: (linux / name).read_text() for name in (host, ice)}
updated = original.copy()

def replace(name, before, after):
    if updated[name].count(before) != 1:
        raise ValueError(f"Expected one exact match in {name}: {before[:70]}")
    updated[name] = updated[name].replace(before, after)

replace(host, '''		if (err) {
			dev_warn(
				host->hba->dev,
				"ICE could not be resumed err=%d. Disabling inline encryption support.\\n",
				err);
			host->hba->caps &= ~UFSHCD_CAP_CRYPTO;
		}
		return err;''', '''		if (err)
			dev_err(host->hba->dev, "ICE resume failed: %d\\n", err);
		return err;''')
replace(host, '''	int err;

	if (host->vddp_ref_clk && (hba->rpm_lvl > UFS_PM_LVL_3 ||
				   hba->spm_lvl > UFS_PM_LVL_3))
		ufs_qcom_enable_vreg(hba->dev,
				      host->vddp_ref_clk);

	if (host->parent_vreg)
		ufs_qcom_enable_vreg(hba->dev, host->parent_vreg);

	ufs_qcom_ice_resume(host);
	err = ufs_qcom_enable_lane_clks(host);
	if (err)
		return err;

	ufs_qcom_log_str(host, "$,%d,%d,%d,%d,%d,%d\\n",''', '''	bool lanes_were_enabled = host->is_lane_clks_enabled;
	int err;

	if (host->vddp_ref_clk && (hba->rpm_lvl > UFS_PM_LVL_3 ||
				   hba->spm_lvl > UFS_PM_LVL_3)) {
		err = ufs_qcom_enable_vreg(hba->dev, host->vddp_ref_clk);
		if (err) {
			dev_err(hba->dev, "UFS resume ref-clock supply: %d\\n", err);
			return err;
		}
	}

	if (host->parent_vreg) {
		err = ufs_qcom_enable_vreg(hba->dev, host->parent_vreg);
		if (err) {
			dev_err(hba->dev, "UFS resume parent supply: %d\\n", err);
			return err;
		}
	}

	err = ufs_qcom_enable_lane_clks(host);
	if (err)
		return err;

	err = ufs_qcom_ice_resume(host);
	if (err && !lanes_were_enabled)
		ufs_qcom_disable_lane_clks(host);

	ufs_qcom_log_str(host, "$,%d,%d,%d,%d,%d,%d\\n",''')
replace(host, '''			hba->uic_link_state, hba->curr_dev_pwr_mode, err);
	return 0;
}

static int ufs_qcom_icc_set_bw''', '''			hba->uic_link_state, hba->curr_dev_pwr_mode, err);
	return err;
}

static int ufs_qcom_icc_set_bw''')
replace(host, '''				if (!err)
					host->ref_clki->enabled = on;
				else
					dev_err(hba->dev, "%s: Fail dev-ref-clk enabled, ret=%d\\n",
						__func__, err);
''', '''				if (err) {
					dev_err(hba->dev, "%s: Fail dev-ref-clk enabled, ret=%d\\n",
						__func__, err);
					return err;
				}
				host->ref_clki->enabled = true;
''')
replace(host, '''static void ufs_qcom_parse_pm_levels(struct ufs_hba *hba)
''', '''#ifdef MARBLE_UFS_SPM_LEVEL2
static bool ufs_qcom_is_marble(void)
{
	struct device_node *root;
	const char *model;
	bool marble;

	root = of_find_node_by_path("/");
	if (!root)
		return false;

	marble = of_device_is_compatible(root, "qcom,ukee") &&
		 !of_property_read_string(root, "model", &model) &&
		 !strcmp(model, "Marble based on Qualcomm Technologies, Inc SM7475");
	of_node_put(root);
	return marble;
}
#endif

static void ufs_qcom_parse_pm_levels(struct ufs_hba *hba)
''')
replace(host, '''		hba->spm_lvl = spm_lvl;

}
''', '''		hba->spm_lvl = spm_lvl;

#ifdef MARBLE_UFS_SPM_LEVEL2
	/* Keep the UniPro link active during system suspend for the A/B test. */
	if (ufs_qcom_is_marble()) {
		hba->spm_lvl = UFS_PM_LVL_2;
		dev_info(dev, "Marble UFS diagnostic: system PM level 2\\n");
	}
#endif
}
''')
replace(ice, '''	qcom_ice_enable_standard_mode(ice);
	qcom_ice_hwkm_init(ice);
	return qcom_ice_wait_bist_status(ice);
}
EXPORT_SYMBOL_GPL(qcom_ice_resume);''', '''	qcom_ice_enable_standard_mode(ice);
	qcom_ice_hwkm_init(ice);

	err = qcom_ice_wait_bist_status(ice);
	if (err && ice->handle_clks)
		clk_disable_unprepare(ice->core_clk);
	return err;
}
EXPORT_SYMBOL_GPL(qcom_ice_resume);''')

patch = []
for path in (host, ice):
    patch.extend(difflib.unified_diff(original[path].splitlines(keepends=True), updated[path].splitlines(keepends=True), "a/" + path, "b/" + path))
    (work / Path(path).name).write_text(updated[path])
(published / "ufs-resume.patch").write_text("".join(patch))






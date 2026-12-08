"""Allow an idle clone writeback to accompany a physical display commit."""

from difflib import unified_diff
from pathlib import Path
import sys


source, patch = map(Path, sys.argv[1:])
relative = Path("msm/sde/sde_encoder_phys_wb.c")
path = source / relative
original = path.read_text()
updated = original
changes = (
    (
        """	/* bypass check if commit with no framebuffer */
	fb = sde_wb_connector_state_get_output_fb(conn_state);
	if (!fb) {
		SDE_ERROR("[enc:%d wb:%d] no out fb\\n", DRMID(phys_enc->parent), WBID(wb_enc));
		return -EINVAL;
	}
""",
        """	fb = sde_wb_connector_state_get_output_fb(conn_state);
	if (!fb) {
		/* A CWB connector may remain attached between capture requests. */
		if (cstate->cwb_enc_mask)
			return 0;

		SDE_ERROR("[enc:%d wb:%d] no out fb\\n", DRMID(phys_enc->parent), WBID(wb_enc));
		return -EINVAL;
	}
""",
    ),
    (
        """	if (!fb) {
		SDE_DEBUG("[enc:%d wb:%d] no out fb\\n", DRMID(phys_enc->parent), WBID(wb_enc));
		return;
	}
""",
        """	if (!fb) {
		/* Do not leave an earlier CWB destination routed to scanout. */
		if (phys_enc->in_clone_mode)
			_sde_encoder_phys_wb_setup_cwb(phys_enc, false);
		return;
	}
""",
    ),
    (
        """	if (!force_wait && phys_enc->in_clone_mode
			&& (atomic_read(&phys_enc->pending_kickoff_cnt) <= 1))
""",
        """	if (!force_wait && phys_enc->in_clone_mode && wb_enc->wb_fb
			&& (atomic_read(&phys_enc->pending_kickoff_cnt) <= 1))
""",
    ),
    (
        """	_sde_encoder_phys_wb_update_cwb_flush(phys_enc, true);
""",
        """	/* An idle CWB frame must flush the disabled route, never start DMA. */
	_sde_encoder_phys_wb_update_cwb_flush(phys_enc, wb_enc->wb_fb != NULL);
""",
    ),
)
for before, after in changes:
    if updated.count(before) != 1:
        raise ValueError(f"Unexpected writeback source context: {before.strip()}")
    updated = updated.replace(before, after)
path.write_text(updated)
patch.write_text("".join(unified_diff(
    original.splitlines(keepends=True), updated.splitlines(keepends=True),
    f"a/{relative}", f"b/{relative}",
)))

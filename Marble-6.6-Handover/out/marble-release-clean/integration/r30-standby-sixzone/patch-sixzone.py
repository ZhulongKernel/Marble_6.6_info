"""Apply the Sixzone 1.7 ABI fix to the audited Qualcomm display sources."""
from difflib import unified_diff
from pathlib import Path
import sys

source, output = map(Path, sys.argv[1:])
directory = source / "msm/sde"
originals = {}


def edit(filename, before, after):
    path = directory / filename
    original = path.read_text()
    if original.count(before) != 1:
        raise ValueError(f"Unexpected source at {filename}")
    originals.setdefault(path, original)
    path.write_text(original.replace(before, after))


header = directory / "sde_sixzone_abi.h"
if header.exists():
    raise ValueError(f"Unexpected existing file {header}")
header_text = """/* SPDX-License-Identifier: GPL-2.0-only */
#ifndef _SDE_SIXZONE_ABI_H_
#define _SDE_SIXZONE_ABI_H_

#include <linux/align.h>
#include <linux/build_bug.h>
#include <linux/stddef.h>
#include <drm/msm_drm_pp.h>
#include "sde_hw_catalog.h"

/* Sixzone 1.7 consumes the original HSV curve and qualifier fields only. */
#define SDE_SIXZONE_V17_BLOB_SIZE \\
	ALIGN(offsetof(struct drm_msm_sixzone, sat_adjust_p0), sizeof(__u64))

static_assert(SDE_SIXZONE_V17_BLOB_SIZE == 3104);
static_assert(sizeof(struct drm_msm_sixzone) == 4648);

static inline bool sde_sixzone_blob_len_valid(u32 version, size_t len)
{
	return len == sizeof(struct drm_msm_sixzone) ||
		(version == SDE_COLOR_PROCESS_VER(1, 7) &&
		 len == SDE_SIXZONE_V17_BLOB_SIZE);
}

#endif
"""
originals[header] = None
header.write_text(header_text)
for filename in ("sde_color_processing.c", "sde_hw_reg_dma_v1_color_proc.c"):
    include = '#include "sde_hw_color_proc_common_v4.h"\n'
    edit(filename, include, include + '#include "sde_sixzone_abi.h"\n')
edit("sde_color_processing.c",
     """	if (blob->length != prop_node->prop_blob_sz) {
		DRM_ERROR("invalid blob len""",
     """	if (blob->length != prop_node->prop_blob_sz &&
	    !(prop_node->feature == SDE_CP_CRTC_DSPP_SIXZONE &&
	      sde_sixzone_blob_len_valid(
		      get_kms(crtc)->catalog->dspp[0].sblk->sixzone.version,
		      blob->length))) {
		DRM_ERROR("invalid blob len""")
edit("sde_hw_color_processing_v1_7.c", '#include "sde_hw_color_processing_v1_7.h"\n',
     '#include "sde_hw_color_processing_v1_7.h"\n#include "sde_sixzone_abi.h"\n')
legacy_size_check = "	if (hw_cfg->len != sizeof(struct drm_msm_sixzone)) {"
edit("sde_hw_color_processing_v1_7.c", legacy_size_check,
     """	if (!sde_sixzone_blob_len_valid(SDE_COLOR_PROCESS_VER(1, 7), hw_cfg->len)) {""")
edit("sde_hw_reg_dma_v1_color_proc.c", legacy_size_check,
     """	if (!sde_sixzone_blob_len_valid(ctx->cap->sblk->sixzone.version, hw_cfg->len)) {""")
patch = []
for path, original in sorted(originals.items()):
    relative = path.relative_to(source)
    patch.extend(unified_diff(
        (original or "").splitlines(keepends=True), path.read_text().splitlines(keepends=True),
        "/dev/null" if original is None else f"a/{relative}", f"b/{relative}",
    ))
output.write_text("".join(patch))

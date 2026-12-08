from pathlib import Path


def replace(path, old, new):
    source = path.read_text()
    assert source.count(old) == 1, (path, old)
    path.write_text(source.replace(old, new))


kbuild = Path("msm/Kbuild")
replace(kbuild, "msm_drm-$(CONFIG_DSI_PARSER)", """ifeq ($(MARBLE_LEGACY_ALS),y)
CFLAGS_dsi/dsi_display_mi.o += -DMARBLE_LEGACY_ALS
msm_drm-y += dsi/dsi_display_legacy_als.o
endif

msm_drm-$(CONFIG_DSI_PARSER)""")
mi = Path("msm/dsi/dsi_display_mi.c")
replace(mi, '#include "dsi_display_mi.h"', '''#include "dsi_display_mi.h"
#ifdef MARBLE_LEGACY_ALS
#include "dsi_display_legacy_als.h"
#endif''')
replace(mi, """\t\t\t\tdsi_display_mi_state_names[state]);
}""", """\t\t\t\tdsi_display_mi_state_names[state]);
#ifdef MARBLE_LEGACY_ALS
\tdsi_legacy_als_notify(display, state, value);
#endif
}""")
replace(mi, """\tif (!display->panel->mi.lhbm)
\t\treturn;""", """#ifdef MARBLE_LEGACY_ALS
\tdsi_legacy_als_init(display);
#endif

\tif (!display->panel->mi.lhbm)
\t\treturn;""")
replace(mi, """\tsysfs_remove_group(&display->pdev->dev.kobj,
\t\t\t&dsi_display_mi_state_group);""", """#ifdef MARBLE_LEGACY_ALS
\tdsi_legacy_als_deinit(display);
#endif
\tsysfs_remove_group(&display->pdev->dev.kobj,
\t\t\t&dsi_display_mi_state_group);""")


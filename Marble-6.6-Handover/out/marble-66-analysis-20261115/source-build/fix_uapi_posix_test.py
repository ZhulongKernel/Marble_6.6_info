"""Keep C90+POSIX ISPV3 header tests enabled without broad V4L2 changes."""
import json,subprocess
from pathlib import Path
K=Path('<WSL_HOME>/marble66-root-build-20261116/sm8450');R=Path(__file__).resolve().parent
v=K/'include/uapi/linux/videodev2.h';text=v.read_text();assert text.count('#include <time.h>')==1;v.write_text(text.replace('#include <time.h>\n',''))
p=K/'include/uapi/media/ispv3_defs.h';text=p.read_text();assert text.count('#include <linux/videodev2.h>')==1
p.write_text(text.replace('#include <linux/videodev2.h>','#ifndef __KERNEL__\n#include <time.h>\n#endif\n#include <linux/videodev2.h>'))
m=K/'usr/include/Makefile';text=m.read_text();anchor='UAPI_CFLAGS := -std=c90 -Wall -Werror=implicit-function-declaration\n';assert text.count(anchor)==1
m.write_text(text.replace(anchor,anchor+'\n# ISPV3 includes the POSIX V4L2 event timestamp API. Test it with that API\n# visible, rather than adding this header to the no-header-test blacklist.\n$(obj)/media/ispv3_defs.hdrtest: UAPI_CFLAGS += -D_POSIX_C_SOURCE=199309L\n'))
patch=subprocess.check_output(['git','-C',str(K),'diff','--','include/uapi/media/ispv3_defs.h','include/uapi/linux/videodev2.h','usr/include/Makefile'])
(R/'uapi-self-containment.patch').write_bytes(patch)
print('Narrowed time.h to ISPV3 userspace; retained its C90 syntax test with POSIX API enabled')

#!/usr/bin/env python3
"""Abort before compilation if olddefconfig loses a requested/retained option."""
import argparse
import json
import re
from verify_root_build import config

p=argparse.ArgumentParser()
p.add_argument('--baseline',required=True);p.add_argument('--effective',required=True)
p.add_argument('--fragment',action='append',required=True);p.add_argument('--report',required=True)
a=p.parse_args()
from pathlib import Path
base=config(Path(a.baseline)); effective=config(Path(a.effective))
expected={}
for path in a.fragment:expected.update(config(Path(path)))
for key,value in base.items():
    if re.match(r'CONFIG_(CFI_|SHADOW_CALL_STACK$|LTO_|MODVERSIONS$|MODULE_SIG|SECURITY_SELINUX|FS_ENCRYPTION|BLK_INLINE_ENCRYPTION|DM_DEFAULT_KEY$|DM_CRYPT$|F2FS_FS|EXT4_FS|SCSI_UFS_CRYPTO$)',key):
        expected[key]=value
differences={key:{'expected':value,'effective':effective.get(key,'n')}
             for key,value in expected.items() if effective.get(key,'n')!=value}
report={'status':'FAIL' if differences else 'EFFECTIVE_CONFIG_PASS_NOT_COMPILED',
        'checked_options':len(expected),'differences':differences}
Path(a.report).write_text(json.dumps(report,indent=2)+'\n')
print(report['status'])
raise SystemExit(bool(differences))

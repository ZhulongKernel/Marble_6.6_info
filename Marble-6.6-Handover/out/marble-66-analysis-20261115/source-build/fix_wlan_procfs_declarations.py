import difflib,hashlib,json
from pathlib import Path
R=Path(__file__).resolve().parent;P=Path('<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/wlan/qcacld-3.0/cmn/hif/src/ath_procfs.c')
old=P.read_text();needle='#else\nint athdiag_procfs_init(void *scn)\n';assert old.count(needle)==1
new=old.replace(needle,'#else\n/* Match hif_main.h when diagnostic includes are compiled out. */\nint athdiag_procfs_init(void *scn);\nvoid athdiag_procfs_remove(void);\n\nint athdiag_procfs_init(void *scn)\n');P.write_text(new)
(R/'wlan-procfs-stub-prototypes.patch').write_text(''.join(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/qcom/opensource/wlan/qcacld-3.0/cmn/hif/src/ath_procfs.c',tofile='b/qcom/opensource/wlan/qcacld-3.0/cmn/hif/src/ath_procfs.c')))
(R/'wlan-procfs-stub-prototypes.json').write_text(json.dumps({'reason':'CONFIG_ATH_PROCFS_DIAG_SUPPORT-disabled stubs lacked prior prototypes because hif_main.h is included only in enabled branch','before_sha256':hashlib.sha256(old.encode()).hexdigest(),'after_sha256':hashlib.sha256(new.encode()).hexdigest(),'runtime_code_changed':False,'warnings_and_CFI_preserved':True},indent=2)+'\n')
print('Added exact existing API prototypes for disabled diagnostic stubs; no warning suppression')

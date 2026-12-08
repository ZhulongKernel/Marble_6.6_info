#!/usr/bin/env python3
"""Compare retained debug/crypto configs and source interfaces; never claim decryption."""
import json
from pathlib import Path
import re
from verify_root_build import config

HERE=Path(__file__).resolve().parent
BASE=HERE.parent.parent
stock=config(BASE/'stock/kernel-config.txt'); donor=config(BASE/'pixel/kernel-config.txt')
groups={
 'debug':['PRINTK','PRINTK_TIME','PRINTK_CALLER','IKCONFIG','IKCONFIG_PROC','KALLSYMS','KALLSYMS_ALL',
          'PSTORE','PSTORE_CONSOLE','PSTORE_PMSG','PSTORE_RAM','DYNAMIC_DEBUG_CORE','DYNAMIC_DEBUG'],
 'crypto':['FS_ENCRYPTION','FS_ENCRYPTION_ALGS','FS_ENCRYPTION_INLINE_CRYPT','BLK_INLINE_ENCRYPTION',
           'BLK_INLINE_ENCRYPTION_FALLBACK','DM_CRYPT','DM_DEFAULT_KEY','SCSI_UFSHCD','SCSI_UFS_CRYPTO',
           'F2FS_FS','F2FS_FS_COMPRESSION','EXT4_FS'],
 'security':['CFI_CLANG','SHADOW_CALL_STACK','MODVERSIONS','MODULE_SIG','MODULE_SIG_PROTECT','MODULE_SIG_FORCE','SECURITY_SELINUX']}
comparison={group:{key:{'stock':stock.get('CONFIG_'+key,'n'),'donor':donor.get('CONFIG_'+key,'n')}
                   for key in keys} for group,keys in groups.items()}
fstab=BASE/'stock/platform/first_stage_ramdisk/fstab.qcom'
data_line=next(line for line in fstab.read_text().splitlines() if not line.startswith('#') and re.search(r'\s/data\s',line))
tokens=['fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized+wrappedkey_v0',
        'metadata_encryption=aes-256-xts:wrappedkey_v0','keydirectory=/metadata/vold/metadata_encryption','inlinecrypt']
interfaces={
 'include/linux/blk-crypto.h':['BLK_CRYPTO_KEY_TYPE_HW_WRAPPED','blk_crypto_derive_sw_secret'],
 'drivers/md/dm-default-key.c':['wrappedkey_v0','BLK_CRYPTO_KEY_TYPE_HW_WRAPPED'],
 'drivers/ufs/host/ufshcd-crypto-qti.c':['BLK_CRYPTO_KEY_TYPE_HW_WRAPPED','qcom_ice_derive_sw_secret'],
 'drivers/soc/qcom/ice.c':['qcom_scm_derive_sw_secret','qcom_scm_is_available'],
 'drivers/firmware/qcom_scm.c':['qcom_scm_derive_sw_secret'],
 'drivers/ufs/host/ufs-qcom.c':['ufshcd_qti_hba_init_crypto_capabilities','ufs_crypto_probe_check']}
source={path:{token:token in (HERE/'kernel-audit-subset'/path).read_text() for token in expected}
        for path,expected in interfaces.items()}
early=BASE/'pixel/early-modules/lib/modules'
load=[line.strip() for line in (early/'modules.load').read_text().splitlines() if line.strip() and not line.startswith('#')]
dep={}
for line in (early/'modules.dep').read_text().splitlines():
    name,dependencies=line.split(':',1)
    dep[Path(name).name]=[Path(x).name for x in dependencies.split()]
storage_chain={name:{'direct_load_line':next((i+1 for i,x in enumerate(load) if x.replace('-','_').removesuffix('.ko')==name.replace('-','_').removesuffix('.ko')),None),
                     'declared_dependencies':dep.get(name,[])}
               for name in ['qcom-scm.ko','tmecom-intf.ko','qcom_ice.ko','ufshcd-crypto-qti.ko','ufs-qcom.ko']}
report={'status':'STATIC_CONFIG_AND_SOURCE_INTERFACES_PRESENT_RUNTIME_DECRYPTION_UNVERIFIED',
        'config_comparison':comparison,'config_differences':{group:{key:vals for key,vals in rows.items() if vals['stock']!=vals['donor']}
                                                          for group,rows in comparison.items()},
        'stock_fstab_data_line':data_line,'stock_crypto_policy_tokens':{x:x in data_line for x in tokens},
        'pinned_source_interfaces':source,
        'donor_early_storage_module_chain':storage_chain,
        'module_chain_limit':'dependency metadata/direct load order only; new-kernel ABI, signing trust and successful probe are not proved',
        'pending':['exact compiled modules+symbol CRC/signing trust for SCM/ICE/UFS/QTI stack',
                   'board DT ICE/UFS phandles, reserved memory and probe/load ordering',
                   'original vendor keymaster/gatekeeper/TEE and metadata/data preservation',
                   'real stock-ROM Data unlock and encrypted-file I/O after explicit device-test handoff'],
        'pstore_note':'CONFIG_PSTORE_RAM=y only provides driver; matched DT reserved-memory must be verified separately; no arbitrary address added',
        'logging_policy':'retain existing pstore/printk time/caller/config symbols; do not globally flood dynamic debug or enable KSU debug by default'}
(HERE/'config-and-data-audit.json').write_text(json.dumps(report,indent=2)+'\n')
assert all(v for row in source.values() for v in row.values()),'Missing source interface'
assert all(x in data_line for x in tokens),'Stock encryption policy drift'
assert all(donor.get('CONFIG_'+key)=='y' for key in groups['crypto']),'Missing donor crypto config'
print(report['status'])

from pathlib import Path
import hashlib,json,os,stat
from image_layout import *
O=Path(__file__).resolve().parent;R=O.parent;B=R/'candidate-v7-combined-hal'
sha=lambda b:hashlib.sha256(b).hexdigest()
vendor=Path(os.environ['VENDOR']);dlkm=Path(os.environ['DLKM']);system=Path(os.environ['SYSTEM'])
boot=(B/'boot.img').read_bytes();vb=(B/'vendor_boot.img').read_bytes();h,kernel,ram=boot_parts(boot);vh,vr,dtb,table,bc=vendor_parts(vb);entries=parse_cpio(raw_cpio(vr))
early={n:sha(v[1]) for n,v in entries.items() if n.endswith('.ko')};modules={p.name:sha(p.read_bytes()) for p in (dlkm/'lib/modules').glob('*.ko')}
assert len(modules)==441
baseline=json.loads((R/'source-build/donor-441-module-baseline.json').read_text());assert set(modules)=={e['name'] for e in baseline['modules']}
assert all(modules[e['name']]==e['sha256'] for e in baseline['modules'])
assert all(Path(n).name in modules and modules[Path(n).name]==v for n,v in early.items())
metadata={n:v[1].decode() for n,v in entries.items() if n.startswith('lib/modules/') and Path(n).name.startswith('modules.')}
dlkm_metadata={p.name:p.read_text() for p in (dlkm/'lib/modules').glob('modules.*') if p.is_file()}
loader=(vendor/'bin/vendor_modprobe.sh').read_text()
fstab={n:{'sha256':sha(v[1]),'cpio_fields':v[0],'userdata_lines':[x for x in v[1].decode().splitlines() if '/data ' in x]} for n,v in entries.items() if 'fstab' in n and stat.S_ISREG(v[0][1])}
assert any('wrappedkey_v0' in x for v in fstab.values() for x in v['userdata_lines'])
assert '/vendor_dlkm/lib/modules/modules.load.gki' in loader
assert not any((system/'system').glob('lib/modules/*.ko'))
path=vendor/'lib/modules';link=os.readlink(path) if path.is_symlink() else None
lpdump=(R/'device-readonly/lpdump.txt').read_text();assert 'system_dlkm' not in lpdump
report={'status':'ACTUAL_SIGNED_BASE_LAYOUT_INSPECTED','base':B.name,'images':json.loads((B/'manifest.json').read_text())['images'],'boot':{'kernel_bytes':len(kernel),'ramdisk_bytes':len(ram),'header_sha256':sha(h),'ramdisk_sha256':sha(ram)},'vendor_boot':{'entries':len(entries),'early_ko_count':len(early),'all_early_ko_identical_to_dlkm_by_name':True,'early_module_paths':early,'metadata':metadata,'dtb_sha256':sha(dtb),'table_sha256':sha(table),'bootconfig_sha256':sha(bc),'fstab':fstab},'dlkm':{'ko_count':len(modules),'generic79_and_vendor362_colocated':True,'ko_hashes':modules,'metadata':dlkm_metadata},'vendor_lib_modules_symlink':link,'vendor_modprobe_sha256':sha(loader.encode()),'vendor_modprobe_text':loader,'actual_device_lpdump_sha256':sha(lpdump.encode()),'actual_device_has_system_dlkm_partition':False,'actual_device_lpdump_partitions':[x.strip() for x in lpdump.splitlines() if 'Name:' in x],'dynamic_group_max':json.loads((B/'manifest.json').read_text())['dynamic_group_max'],'preserve_all_fstab_data_bytes_and_cpio_fields':True,'expected_changed_images':['boot.img','vendor_boot.img','vendor_dlkm.img','vbmeta.img','super.img'],'preserve_images':['vendor.img','system.img','system_ext.img','product.img','odm.img','mi_ext.img','dtbo.img','recovery.img','vbmeta_system.img']}
(O/'baseline-layout.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({'early_ko_count':len(early),'dlkm_ko_count':len(modules),'vendor_link':link,'system_dlkm_partition':False,'fstab_entries':list(fstab)},indent=2))

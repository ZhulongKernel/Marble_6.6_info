"""Read captured files only; no adb/fastboot, writes limited to local audit JSON."""
from pathlib import Path
import sys,json,hashlib
R=Path(__file__).resolve().parent.parent;sys.path.insert(0,str(R/'tools'));import avbtool
A=avbtool.Avb();B=R/'device-readonly/boot-backups/20261115T114714Z'
manifest=json.loads((B/'manifest.json').read_text());result={};blobs={};keys={};descs={}
for p in [B/'vbmeta_a.img',R/'stock/vbmeta.img',B/'vbmeta_system_a.img',R/'stock/vbmeta_system.img',B/'recovery_a.img',R/'stock/recovery.img']:
 with p.open('rb') as f:digest=hashlib.file_digest(f,'sha256').hexdigest()
 if p.parent==B:assert digest==manifest['images'][p.name]['sha256'] and p.stat().st_size==manifest['images'][p.name]['bytes']
 im=avbtool.ImageHandler(str(p),read_only=True);ft,h,ds,_=A._parse_image(im);off=ft.vbmeta_offset if ft else 0
 im.seek(off);blob=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size);ko=h.SIZE+h.authentication_data_block_size+h.public_key_offset;key=blob[ko:ko+h.public_key_size]
 name=str(p.relative_to(R));blobs[name]=blob;keys[name]=key;descs[name]=ds
 result[name]={'image_bytes':p.stat().st_size,'image_sha256':digest,'effective_vbmeta_bytes':len(blob),'effective_vbmeta_sha256':hashlib.sha256(blob).hexdigest(),'signature_valid':avbtool.verify_vbmeta_signature(h,blob),'algorithm_type':h.algorithm_type,'flags':h.flags,'rollback_index':h.rollback_index,'rollback_location':h.rollback_index_location,'key_bytes':len(key),'key_sha1':hashlib.sha1(key).hexdigest(),'key_sha256':hashlib.sha256(key).hexdigest(),'descriptors':[{'type':type(d).__name__,'partition':getattr(d,'partition_name',None),'chain_rollback_location':getattr(d,'rollback_index_location',None)} for d in ds]}
sn='stock/vbmeta_system.img';bn=str((B/'vbmeta_system_a.img').relative_to(R));rn=str((B/'recovery_a.img').relative_to(R));rootn=str((B/'vbmeta_a.img').relative_to(R))
assert result[rn]['signature_valid'] and result[rn]['rollback_index']==1
chain={d.partition_name:d for d in descs[rootn] if isinstance(d,avbtool.AvbChainPartitionDescriptor)}
diffs={}
for before,official in [(bn,sn),(rootn,'stock/vbmeta.img')]:
 b=blobs[before];s=blobs[official];assert len(b)==len(s)
 offsets=[i for i,(x,y) in enumerate(zip(b,s)) if x!=y]
 restored=b[:120]+s[120:124]+b[124:]
 restored_header=avbtool.AvbVBMetaHeader(restored[:256])
 diffs[before]={'different_effective_byte_offsets':offsets,'difference_only_header_flags':restored==s,'signature_valid_after_flags_restored_IN_MEMORY_ONLY':avbtool.verify_vbmeta_signature(restored_header,restored),'backup_not_modified':True}
summary={'backup_files_match_capture_manifest':True,'vbmeta_system_effective_bytes_identical_to_official':blobs[sn]==blobs[bn],'vbmeta_system_key_identical_to_official':keys[sn]==keys[bn],'vbmeta_system_signature_valid':result[bn]['signature_valid'],'TWRP_recovery_own_signature_valid':True,'current_root_recovery_chain_key_matches_TWRP':chain['recovery'].public_key==keys[rn],'current_root_system_chain_key_matches_backup':chain['vbmeta_system'].public_key==keys[bn],'backup_root_signature_valid':result[rootn]['signature_valid'],'physical_capacities':{n.removesuffix('_a.img'):v['bytes'] for n,v in manifest['images'].items()},'scope':'offline captured-file audit; no phone access and no deployment authorization'}
report={'summary':summary,'effective_byte_differences_from_official':diffs,'images':result}
(R/'integration/current-device-chain-audit.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))

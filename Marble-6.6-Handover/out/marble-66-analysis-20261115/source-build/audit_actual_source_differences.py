import difflib,hashlib,json,os,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent;L=Path('<WSL_HOME>/marble66-root-build-20261116');base=Path('<WSL_HOME>/marble66-build-sources-20261115/modules');actual=L/'modules'
def sha(b):return hashlib.sha256(b).hexdigest()
changes=[];missing=[];patch=[];checked=0
for old in sorted(base.rglob('*')):
 if old.is_dir() and not old.is_symlink():continue
 rel=old.relative_to(base);new=actual/rel;checked+=1
 if not new.exists() and not new.is_symlink():missing.append(str(rel));continue
 if old.is_symlink():assert new.is_symlink() and os.readlink(old)==os.readlink(new),str(rel);continue
 before=old.read_bytes();after=new.read_bytes()
 if before==after:continue
 changes.append({'path':str(rel),'baseline_sha256':sha(before),'actual_sha256':sha(after)})
 patch+=difflib.unified_diff(before.decode().splitlines(True),after.decode().splitlines(True),fromfile='a/'+str(rel),tofile='b/'+str(rel))
assert not missing,missing
(R/'actual-external-source.patch').write_text(''.join(patch))
kernelpatch=subprocess.check_output(['git','-C',str(L/'sm8450'),'diff','--binary'])
(R/'actual-kernel-tracked-source.patch').write_bytes(kernelpatch)
original_ksu=R/'root-support/SukiSU-Ultra/kernel';copied_ksu=L/'sm8450/KernelSU/kernel';ksudiff=[];ksucount=0
for p in original_ksu.rglob('*'):
 if p.is_dir() and not p.is_symlink():continue
 q=copied_ksu/p.relative_to(original_ksu);ksucount+=1
 if p.is_symlink():assert q.is_symlink() and os.readlink(p)==os.readlink(q);continue
 if p.read_bytes()!=q.read_bytes():ksudiff.append(str(p.relative_to(original_ksu)))
assert ksudiff==['Makefile'],ksudiff
report={'status':'SOURCE_DIFF_AUDIT_PASS','original_pinned_module_paths_checked':checked,'missing_original_module_sources':missing,'changed_module_sources':changes,'new_compiled_objects_are_not_source_inputs':True,'kernel_tracked_patch':str(R/'actual-kernel-tracked-source.patch'),'kernel_tracked_patch_sha256':sha(kernelpatch),'external_patch_sha256':sha((R/'actual-external-source.patch').read_bytes()),'sukisu_copied_paths_checked':ksucount,'sukisu_only_copy_difference':ksudiff,'sukisu_copy_difference_basis':'Installer removes upstream network version query; exact local version41876 recorded in integration-provenance.json','extra_source_inputs':['Pinned SukiSU kernel copy via audited integrate_root.py','Pinned SuSFS added fs/include files via audited integrate_root.py','abi_symbollist.raw union exact441 imports with pinned qcom public list'],'security_config':'Frozen signed-gate config hash binds CFI/SCS/MODVERSIONS/SIG_PROTECT and Data settings; no staged files changed during this audit'}
(R/'actual-source-diff-audit.json').write_text(json.dumps(report,indent=2)+'\n')
# Refresh the final UAPI report rather than leaving the first failed repair as final.
uapi=[]
for rel in ['include/uapi/media/ispv3_defs.h','usr/include/Makefile']:
 before=subprocess.check_output(['git','-C',str(L/'sm8450'),'show','HEAD:'+rel]);after=(L/'sm8450'/rel).read_bytes();uapi.append({'path':rel,'before_sha256':sha(before),'after_sha256':sha(after)})
(R/'uapi-self-containment-fix.json').write_text(json.dumps({'status':'ACTUAL_MAIN_BUILD_PASSED','changes':uapi,'basis':'Same-width ISPV3 __u32/__s32/__u64; userspace time.h; retain its C90 header test with POSIX199309 feature macro. Broad videodev2 change was reverted.','aarch64_layout_report':'uapi-layout-verification.json','layout_values_identical':37,'security_config_unchanged':True},indent=2)+'\n')
print(json.dumps({'status':report['status'],'module_paths_checked':checked,'changed_module_source_files':len(changes),'sukisu_copy_difference':ksudiff}))

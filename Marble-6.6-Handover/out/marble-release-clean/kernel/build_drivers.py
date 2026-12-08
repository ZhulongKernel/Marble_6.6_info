"""Cold compile external module sources for the r20 hardware recipe (WSL only).
Uses no old generated .o/.ko or symvers; recovery's separate DRM is compiled first.
"""
import argparse,json,os,shutil,subprocess as sp,sys
from pathlib import Path
from build_kernel import W,H,P,T,gate,sha,storage,guarded
A=P.parent.parent/'marble-66-analysis-20261115';S=A/'source-build';OLD=H/'marble66-root-build-20261116';B=H/'marble66-build-sources-20261115';SOFT=H/'marble66-softdep-revision-20261116';Q=Path('qcom/opensource');ISOL=A/'als-wallet-verified-20261119/als-isolated-component';ALS=A/'als-wallet-offline-20261119';
def read(p):return json.loads(p.read_text())
def main():
 ap=argparse.ArgumentParser();ap.add_argument('rootless_label');ap.add_argument('--jobs',type=int,default=5,choices=range(1,8));ap.add_argument('--resume',action='store_true');args=ap.parse_args();label=args.rootless_label;gate(label.isascii() and label.isalnum(),'invalid label');d=W/('rootless-'+label);src=d/'src';out=d/'out';m=d/'modules';tmp=d/'tmp';result=read(P/('rootless-'+label+'-result.json'));gate(result['module_symvers_sha256']==sha(out/'Module.symvers'),'in-tree first');storage()
 if args.resume:
  import time
  gate(m.is_dir() and m.resolve()==m and (d/'sm8450').resolve()==src and (d/'driver-logs/copy.log').is_file() and not any(p.exists() for p in (d/'driver-build-map.json',m/Q/'display-als',m/Q/'audio-marble')), 'not an early driver checkpoint')
  logs=d/('driver-logs-resume-'+str(time.time_ns()))
 else:
  gate(not m.exists(),'never overwrite existing module work');logs=d/'driver-logs'
 logs.mkdir()
 e={'HOME':str(d),'TMPDIR':str(tmp),'PATH':str(T)+':/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin','LC_ALL':'C','SOURCE_DATE_EPOCH':'1795089600','TZ':'UTC','KBUILD_BUILD_USER':'build','KBUILD_BUILD_HOST':'marble','PYTHONDONTWRITEBYTECODE':'1','GIT_OPTIONAL_LOCKS':'0','GIT_NO_LAZY_FETCH':'1'}
 maps=' '.join(f'-ffile-prefix-map={p}={v}' for p,v in [(H,'/build'),(d,'/build/marble'),(src,'/src/kernel'),(out,'/build/kernel'),(m,'/src/modules'),(tmp,'/build/tmp')])+' -fdebug-compilation-dir=/build/kernel';e['KCFLAGS']=e['KAFLAGS']=maps
 original_diffs={x['path']:x for x in read(S/'actual-source-diff-audit.json')['changed_module_sources']}
 soft={r['path']:r for r in read(S/'softdep-source-revision.json')['changes']}
 pin=d/'pinctrl';pin_files=[SOFT/'pinctrl/pinctrl-waipio.c',SOFT/'pinctrl/Kbuild',*(SOFT/'pinctrl').glob('*.h')]
 if args.resume:
  overlays={k:v['actual_sha256'] for k,v in original_diffs.items()}
  overlays.update({k.removeprefix('modules/'):v['after_sha256'] for k,v in soft.items() if k.startswith('modules/')})
  for source in (B/'modules').rglob('*'):
   rel=source.relative_to(B/'modules'); target=m/rel
   if source.is_symlink():gate(target.is_symlink() and os.readlink(source)==os.readlink(target),'checkpoint symlink differs '+str(rel))
   elif source.is_file():gate(not target.is_symlink() and sha(target)==(overlays.get(rel.as_posix()) or sha(source)),'checkpoint source differs '+str(rel))
  for source in pin_files:gate(sha(pin/source.name)==sha(source),'checkpoint pinctrl source changed '+source.name)
  print('checked pinned driver source files before resuming',flush=True)
 else:
  guarded(['cp','-a',str(B/'modules'),str(m)],e,logs/'copy.log',d);gate(not list(m.rglob('*.ko')),'module tree includes unverified binaries');(d/'sm8450').symlink_to(src.name,target_is_directory=True)
  for rel,x in original_diffs.items():
   gate(sha(m/rel)==x['baseline_sha256'] and sha(OLD/'modules'/rel)==x['actual_sha256'],'external source mismatch '+rel);shutil.copy2(OLD/'modules'/rel,m/rel)
  for rel,x in soft.items():
   gate(sha(SOFT/rel)==x['after_sha256'],'softdep mismatch '+rel)
   if rel.startswith('modules/'):shutil.copy2(SOFT/rel,d/rel)
  pin.mkdir()
  for source in pin_files:shutil.copy2(source,pin/source.name)
 records={}
 required_targets={r['new_build_source'] for r in read(S/'actual-signed-module-gate.json')['modules']};plan=read(S/'actual-external-build-state.json')['steps'];gate(len(plan)==28,'unexpected build-group count');base=['make','-C',str(src),'O='+str(out),'ARCH=arm64','LLVM=1','LLVM_IAS=1','CC='+str(T/'clang'),'LD='+str(T/'ld.lld'),'LOCALVERSION=','-j'+str(args.jobs)]
 def opts(step):
  r={}
  for s in step['command']:
   if '=' not in s:continue
   k,v=s.split('=',1)
   if k in ('ARCH','LLVM','LLVM_IAS','O','M','KERNEL_SRC'):continue
   v=v.replace(str(OLD/'modules'),str(m)).replace(str(OLD/'sm8450'),str(src));gate(str(OLD) not in v,'stale old build argument');r[k]=v
  for p in r['KBUILD_EXTRA_SYMBOLS'].split():gate(Path(p).is_relative_to(m) and Path(p).is_file(),'missing freshly generated symvers '+p)
  return r
 def compile(step,root,tag,add=None):
  values=opts(step);values.update(add or {});values['KCFLAGS']=values.get('KCFLAGS','')+' '+maps;values.update(M=os.path.relpath(root,src),KERNEL_SRC=str(src));cmd=base+[k+'='+v for k,v in values.items()]+['modules'];guarded(cmd,e,logs/(tag+'.log'),d);return cmd
 for i,step in enumerate(plan):
  rel=step['path'];root=m/rel;extra={}
  if rel==str(Q/'camera-kernel'):
   syn=m/Q/'synx-kernel-v1';extra={'CONFIG_MSM_GLOBAL_SYNX':'y','KCFLAGS':'-DCONFIG_MSM_GLOBAL_SYNX=1 '+' '.join('-I'+str(syn/p) for p in ('msm/synx','include','include/uapi','include/uapi/synx'))}
  compile(step,root,'%02d'%i,extra)
  for x in step['modules']:
   if x['path'] not in required_targets:continue  # Never demand stale extras (e.g. qca_cld3.ko) from a cold target.
   f=d/Path(x['path']).relative_to(OLD);gate(f.is_file(),'expected output absent '+str(f));records[f.name]=f
 # Base objects and Kbuild recipe for the six hardware modules are deliberately kept separate.
 display_step=next(s for s in plan if s['path']==str(Q/'display-drivers'));orig=m/Q/'display-drivers';sibling=m/Q/'display-als';shutil.copytree(B/'modules'/Q/'display-drivers',sibling,symlinks=True)
 sp.run([sys.executable,'-B',str(ALS/'apply-display-hooks.py')],cwd=sibling,env=e,check=True)
 for f in ('dsi_display_legacy_als.c','dsi_display_legacy_als.h','dsi_display_legacy_als_abi.h'):shutil.copy2((ISOL if f.endswith('.c') else ALS)/f,sibling/'msm/dsi'/f)
 compile(display_step,sibling,'28-display-als',{'DISPLAY_ROOT':str(sibling),'MARBLE_LEGACY_ALS':'y'})
 audstep=next(s for s in plan if s['path']==str(Q/'audio-kernel'));audio=m/Q/'audio-marble';shutil.copytree(B/'modules'/Q/'audio-kernel',audio,symlinks=True)
 for x in read(S/'actual-source-diff-audit.json')['changed_module_sources']:
  rel=Path(x['path']);base_rel=Q/'audio-kernel'
  if rel.is_relative_to(base_rel):shutil.copy2(m/rel,audio/rel.relative_to(base_rel))
 compile(audstep,audio,'29-machine-aw',{'AUDIO_ROOT':str(audio),'MODNAME':'audio_dlkm','TARGET_PRODUCT':'marble','KCFLAGS':'-I'+str(m/Q/'mm-drivers/msm_ext_display/include')});gate('CONFIG_TARGET_PRODUCT_MARBLE' in (audio/'asoc/.waipio.o.cmd').read_text(),'machine variant missing')
 guarded(base+['M='+str(pin),'KCFLAGS='+maps,'modules'],e,logs/'30-pinctrl.log',d)
 # Build gate resolves all 441 outputs through original compiled paths; replace exactly the documented variants.
 chosen={};source_gate=read(S/'actual-signed-module-gate.json')
 for r in source_gate['modules']:
  old=Path(r['new_build_source']);name=r['name'];f=out/old.relative_to(OLD/'build') if old.is_relative_to(OLD/'build') else m/old.relative_to(OLD/'modules');chosen[name]=f
 chosen.update({'machine_dlkm.ko':audio/'asoc/machine_dlkm.ko','pinctrl-waipio.ko':pin/'pinctrl-waipio.ko','msm_drm.ko':sibling/'msm/msm_drm.ko'});recovery_display=orig/'msm/msm_drm.ko';gate(all(p.is_file() and p.is_relative_to(d) for p in chosen.values()) and len(chosen)==441 and recovery_display.is_file(),'incomplete outputs')
 manifest={'android':{n:str(p.relative_to(d)) for n,p in sorted(chosen.items())},'recovery_base_display':str(recovery_display.relative_to(d)),'symvers':[str(p.relative_to(d)) for p in [out/'Module.symvers',*[m/s['path']/'Module.symvers' for s in plan],audio/'Module.symvers',sibling/'Module.symvers',pin/'Module.symvers'] if p.is_file()]};(d/'driver-build-map.json').write_text(json.dumps(manifest,indent=2));print('441 compiled target paths plus independent Recovery DRM; not yet signed or accepted.')
if __name__=='__main__':main()

"""WSL-only reproducibility preflight. No writes except exclusive new named report. No target device IO."""
import argparse, hashlib, json, os, subprocess, sys
from collections import Counter
from pathlib import Path
P=Path(__file__).resolve().parent
A=P.parent.parent/'marble-66-analysis-20261115'
S=A/'source-build'; R=A/'als-wallet-verified-20261119/repair-20261119/marble-release-r1'
H=Path('<WSL_HOME>'); O=H/'marble66-root-build-20261116'; D=H/'marble66-softdep-revision-20261116'
B=H/'marble66-build-sources-20261115'; T=H/'marble66-toolchain-r510928/bin'; BASE='225ffe72c6f3d2a285bb682b33157d9b85daf52b'
def j(p): return json.loads(p.read_text())
def sha(p):
 with p.open('rb') as f: return hashlib.file_digest(f,'sha256').hexdigest()
def cmd(*args,cwd=None):
 r=subprocess.run(args,cwd=cwd,stdout=subprocess.PIPE,stderr=subprocess.PIPE,env={**os.environ,'GIT_OPTIONAL_LOCKS':'0','GIT_TERMINAL_PROMPT':'0','GIT_NO_LAZY_FETCH':'1'})
 if r.returncode: raise RuntimeError(f'{args[0]} exit {r.returncode}: {r.stderr.decode(errors="replace")[:350]}')
 return r.stdout
issues=[]; data={}
def check(n,ok):
 if not ok: issues.append(n)
 return bool(ok)
def audit():
 r20=j(P.parent/'integration/r20-baseline-audit.json'); gate=j(S/'actual-signed-module-gate.json'); soft=j(S/'SOFTDEP-REVISION-FROZEN.json'); full=j(S/'actual-source-diff-audit.json')
 rows={m['name']:m for m in gate['modules']}; so={m['module']:m['signed_sha256'] for m in soft['source_provenance']}
 changed={n:(so[n],'softdep-source-revision.patch') for n in soft['changed_signed_modules']}
 for nm,rel,k in [('camera.ko','camera-synx-20261116','sha256'),('machine_dlkm.ko','audio-marble-machine-20261116','sha256'),('msm_drm.ko','als-wallet-verified-20261119/als-isolated-component','candidate_sha256')]:
  binary=A/rel/nm; changed[nm]=(sha(binary),rel); check('known post-base output '+nm,sha(binary)==j(A/rel/('display-module-verification.json' if nm=='msm_drm.ko' else 'verification.json')).get(k))
 placements={}; tally=Counter()
 for p,m in r20['modules'].items():
  nm=Path(p).name; h=m['sha256']; old=rows.get(nm,{}); orig=old.get('signed_sha256'); isstock=any(v.startswith('5.10.') for v in m['vermagic']); lane='stock-pass-through' if isstock else 'base' if h==orig else changed[nm][1] if nm in changed and h==changed[nm][0] else 'MISSING'; check('no known module source '+p,lane!='MISSING'); tally[(p.split('/')[0],lane)]+=1
  placements[p]={'sha256':h,'source_basis':lane,'initial_compile_target':old.get('new_build_source','').replace(str(O),'$INITIAL') if not isstock else None}
 data['placements']=placements; data['placement_summary']={':'.join(k):v for k,v in sorted(tally.items())};check('vendor_dlkm count',sum(p.startswith('vendor_dlkm/') for p in placements)==441)
 for r in {x['path']:x for x in j(S/'softdep-source-revision.json')['changes']}.values(): check('softdep '+r['path'],sha(D/r['path'])==r['after_sha256'])
 # Inspect the entire pinned external module base, not just the six newer outputs.
 extchanges={x['path']:x['actual_sha256'] for x in full['changed_module_sources']}; count=0; drift=[]
 for src in (B/'modules').rglob('*'):
  rel=src.relative_to(B/'modules'); dst=O/'modules'/rel
  if '.git' in rel.parts or (not src.is_symlink() and src.is_dir()):continue
  count+=1; ok=dst.is_symlink() and os.readlink(src)==os.readlink(dst) if src.is_symlink() else dst.is_file() and sha(dst)==(extchanges.get(rel.as_posix()) or sha(src));
  if not ok: drift.append(rel.as_posix())
 data['external_source_count']=count;data['external_drift']=drift;check('all 9168 baseline module files persist',count==9168 and not drift)
 # Detect all drift of the original clean kernel source against pinned Git blobs.
 gitfile=H/'marble66-object-cache/kernel.git'; lines=cmd('git','--git-dir='+str(gitfile),'ls-tree','-rz',BASE).split(b'\0'); variants={}; violations=[]; canonical=B/'sm8450'; vpaths={v:Path((R/(v+'-wsl-path.txt')).read_text().strip()) for v in ('rootless','nova')}; diff={v:{} for v in vpaths};n=0
 for ln in lines:
  if not ln:continue
  meta,rel=ln.split(b'\t',1); mode,typ,oid=meta.split(); rel=os.fsdecode(rel)
  if typ!=b'blob':continue
  n+=1; s=canonical/rel
  def read(p):return os.fsencode(os.readlink(p)) if p.is_symlink() else p.read_bytes()
  b=read(s); obj=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest();
  if obj!=oid.decode(): violations.append(rel)
  for v,root in vpaths.items():
   entry=root/'src'/rel
   if not (entry.is_file() or entry.is_symlink()): diff[v][rel]='absent';continue
   vb=read(entry)
   if vb!=b:diff[v][rel]=hashlib.sha256(vb).hexdigest()
 data['kernel_baseline_count']=n;data['kernel_base_drift']=violations;data['variant_delta_vs_pinned']=diff;check('pinned kernel blobs',n==78455 and not violations)
 for v,root in vpaths.items():
  old=j(R/(v+'-offline-verification.json')); c=(root/'out/.config').read_text(); checked={}
  for label,f,exp in [('image',root/'out/arch/arm64/boot/Image',old['compiled_image_sha256']),('config',root/'out/.config',sha(R/(v+'.config'))),('certificate',root/'out/certs/signing_key.x509',old['module_signing_certificate'])]:checked[label]=check(v+' '+label,sha(f)==exp)
  checked['ksu']=check(v+' KSU selection',('CONFIG_KSU=y' in c.splitlines())==(v=='nova'));checked['modversions']=check(v+' modversions','CONFIG_MODVERSIONS=y' in c.splitlines());checked['release']=check(v+' release',(root/'out/include/config/kernel.release').read_text().strip()==old['release']);checked['signing_key_present_no_export']=(root/'out/certs/signing_key.pem').is_file();checked['seccomp_helper']='seccomp_release_detached_filter' in (root/'src/kernel/seccomp.c').read_text();variants[v]=checked
 data['variants']=variants;data['toolchain']=cmd(str(T/'clang'),'--version').decode().splitlines()[0];check('r510928 toolchain','r510928' in data['toolchain']);data['status']='REQUIRES_MANUAL_REVIEW' if not issues else 'BLOCKED'
if __name__=='__main__':
 parser=argparse.ArgumentParser();parser.add_argument('new_report_name');a=parser.parse_args();assert Path(a.new_report_name).name==a.new_report_name and a.new_report_name.endswith('.json');out=P/a.new_report_name
 if out.exists():sys.exit('Refusing to overwrite report')
 try:audit()
 except Exception as e:issues.append(type(e).__name__+': '+str(e));data['status']='BLOCKED'
 data['issues']=issues
 with out.open('x',encoding='utf-8') as f:json.dump(data,f,indent=2,ensure_ascii=False)
 print(data.get('status'),len(data.get('placements',{})),'placements;',issues[:15]);sys.exit(bool(issues))

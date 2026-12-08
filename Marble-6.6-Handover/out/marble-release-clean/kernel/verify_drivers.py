"""Publish only if both real kernels, all Android modules and independent Recovery DRM pass. WSL only."""
import argparse,hashlib,json,os,re,shutil,subprocess as sp,sys,tempfile
from pathlib import Path
from build_kernel import H,W,P,T,gate,sha,storage,release,cert
from build_drivers import S,A,OLD,SOFT,ISOL
sys.path.insert(0,str(S/'root-support'));from verify_sign_modules import cfg,split_signature,versions,certificate_in_vmlinux,verify_module
sys.path.insert(0,str(P.parent/'integration'));from elf_paths import unpack_sections
LOCAL_PATH=re.compile(rb'/home/[\w.-]+/|/mnt/[a-z]/users/|[a-z]:[/\\]users[/\\]',re.I)

def j(p):return json.loads(p.read_text())
def run(*x):return sp.check_output(list(map(str,x)),stderr=sp.STDOUT)
def meta(p,field):return sorted(run('modinfo','-F',field,p).decode().strip().splitlines())
def module_exports(p):
 r=sp.run(['modprobe','--show-exports',str(p)],capture_output=True,env={**os.environ,'LC_ALL':'C'})
 if r.returncode==0:return sorted(r.stdout.splitlines())
 if r.returncode==1 and r.stderr.rstrip().endswith(b': No data available') and not r.stdout:
  gate(not re.search(rb'\s_*(?:k?symtab|kcrctab)(?:\s|_)',run('llvm-readelf','-SW',p)),f'{p}: kmod could not decode a present exports table')
  return []
 raise RuntimeError(f'{p}: modprobe export check failed: {r.stderr.decode(errors="replace")}')
def exp(paths):
 d={}
 for p in paths:
  for l in p.read_text().splitlines():
   cols=l.split();k=cols[1];v=(int(cols[0],16),Path(cols[2]).name.replace('-','_'));gate(k not in d or d[k]==v,'conflicting export '+k);d[k]=v
 return d

def main():
 parser=argparse.ArgumentParser();parser.add_argument('rootless_label');parser.add_argument('nova_label');args=parser.parse_args();gate(__debug__,'must not optimize away inherited ELF gate assertions');os.environ['PATH']=str(T)+':/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin';os.umask(0o077)
 runs={v:W/(v+'-'+l) for v,l in [('rootless',args.rootless_label),('nova',args.nova_label)] if l.isalnum() and l.isascii()};gate(len(runs)==2,'invalid label');d=runs['rootless'];maps=j(d/'driver-build-map.json');pre=j(P/'preflight-01.json');gate(not pre['issues'],'source audit not clean');baseline=pre['placements'];byname=maps['android'];gate(len(byname)==441,'441 Android names required');root=d/'out';os.environ['TMPDIR']=str(d/'tmp');tempfile.tempdir=str(d/'tmp');storage()
 final=W/'outputs';gate(not final.exists(),'refuse replacing previous outputs');stage=Path(tempfile.mkdtemp(prefix='outputs.verifying-',dir=W));(stage/'android').mkdir();(stage/'recovery').mkdir();certificate=root/'certs/signing_key.x509';private=root/'certs/signing_key.pem';trust={};exports={};details={};mset={n.removesuffix('.ko').replace('-','_') for n in byname};ext=[d/p for p in maps['symvers'] if p!='out/Module.symvers'];gate(all(p.is_file() and p.is_relative_to(d) for p in ext),'stale external symbol source')
 for v,r in runs.items():
  o=r/'out';c=cfg(o/'.config');gate(all(c.get(x)=='y' for x in ('CONFIG_MODULE_SIG','CONFIG_MODULE_SIG_PROTECT','CONFIG_MODVERSIONS','CONFIG_CFI_CLANG','CONFIG_SHADOW_CALL_STACK')) and (c.get('CONFIG_KSU')=='y')==(v=='nova'),'config gate '+v);gate((o/'include/config/kernel.release').read_text().strip()==release and sha(o/'certs/signing_key.x509')==cert,'release/cert '+v);trust[v]=certificate_in_vmlinux(o/'vmlinux',o/'certs/signing_key.x509');exports[v]=exp([o/'Module.symvers',*ext])
 initial=j(S/'ACTUAL-BUILD-FROZEN.json');soft=j(S/'SOFTDEP-REVISION-FROZEN.json');softrows={m['module']:m for m in soft['source_provenance']};frozen_dir=Path(initial['stage'])/'lib/modules'/initial['kernel_release'];specials={'camera.ko':A/'camera-synx-20261116/camera.ko','machine_dlkm.ko':A/'audio-marble-machine-20261116/machine_dlkm.ko','msm_drm.ko':ISOL/'msm_drm.ko'};stock={};cache={}
 with tempfile.TemporaryDirectory(dir=d/'tmp') as td:
  td=Path(td);pem=td/'cert.pem';pem.write_bytes(run('openssl','x509','-inform','DER','-in',certificate,'-outform','PEM'));gate(run('openssl','pkey','-in',private,'-pubout')==run('openssl','x509','-in',pem,'-pubkey','-noout'),'wrong signing key')
  for place,prior in sorted(baseline.items(),key=lambda x:(not x[0].startswith('vendor_dlkm/'),x[0])):
   part=place.split('/')[0];name=Path(place).name
   if prior['source_basis']=='stock-pass-through':stock[place]=prior['sha256'];continue
   old=frozen_dir/name
   if prior['source_basis']=='softdep-source-revision.patch':old=SOFT/'staged-441/lib/modules'/initial['kernel_release']/name
   elif prior['source_basis']!='base':old=specials[name]
   gate(sha(old)==prior['sha256'],'reference SHA '+place)
   new=d/(maps['recovery_base_display'] if part=='recovery' and name=='msm_drm.ko' else byname[name]);gate(new.is_file() and new.resolve().is_relative_to(d),'invalid compiled file '+name);key=(new,prior['sha256']);dest=stage/('android' if part.startswith('vendor_') else 'recovery')/name
   if key in cache:
    r,prev=cache[key];
    if prev!=dest:os.link(prev,dest)
    details[place]=dict(r);continue
   im=versions(new);gate(versions(old)==im,'r20 imported symbol/CRC delta: '+place);gate(module_exports(old)==module_exports(new),'r20 exported symbol/CRC delta: '+place)
   for f in ('name','depends','softdep','alias','firmware','parm','license'):gate(meta(old,f)==meta(new,f),'r20 '+f+' delta: '+place)
   vm=meta(new,'vermagic');gate(len(vm)==1 and vm[0].split()[0]==release and vm[0].split()[1:]==meta(old,'vermagic')[0].split()[1:],'wrong real vermagic for '+place)
   strong={l.split()[-1] for l in run('llvm-nm','--undefined-only',new).decode().splitlines() if len(l.split())>=2 and l.split()[-2]=='U'};gate(not strong-im.keys(),'unversioned strong import '+place)
   for v,x in exports.items():
    bad=[n for n,c in im.items() if n not in x or x[n][0]!=c or x[n][1] not in mset|{'vmlinux'}];gate(not bad,f'{v}: provider/CRC mismatch {place}: {bad[:15]}')
   cf=verify_module(new);body,_=split_signature(new.read_bytes());gate(not LOCAL_PATH.search(body),'personal path '+place);compressed=[]
   for section,expanded in unpack_sections(body):
    gate(not LOCAL_PATH.search(expanded),'personal path in '+section+': '+place);compressed.append(section)
   gate(not dest.exists(),'multiple sources selected for one role: '+place);dest.write_bytes(body);run(root/'scripts/sign-file',cfg(root/'.config')['CONFIG_MODULE_SIG_HASH'].strip('"'),private,certificate,dest);b,sig=split_signature(dest.read_bytes());gate(b==body and sig,'signing changed ELF '+place);(td/'content').write_bytes(b);(td/'sig').write_bytes(sig);run('openssl','cms','-verify','-binary','-inform','DER','-in',td/'sig','-content',td/'content','-certfile',pem,'-nointern','-noverify','-out',os.devnull);r={'new_signed_sha256':sha(dest),'old_signed_sha256':prior['sha256'],'checked_imports':len(im),'strong_imports':len(strong),'audited_compressed_sections':compressed,'kcfi_functions':cf['typed_functions'],'source_basis':prior['source_basis'],'generated_release':vm[0],'signed_by_shared_embedded_certificate':True};details[place]=r;cache[key]=(r,dest)
 gate(len(details)==598 and len(stock)==6 and len(list((stage/'android').glob('*.ko')))==441 and len(list((stage/'recovery').glob('*.ko')))==71,'incomplete final placement set');gate(sha(stage/'android/msm_drm.ko')!=sha(stage/'recovery/msm_drm.ko'),'different display roles were collapsed');report={'status':'OFFLINE_DUAL_KERNEL_SIGNATURE_KCFI_CRC_PASS_NO_DEVICE_TEST','release':release,'trust':trust,'count_placements':len(details),'stock_unmodified_expected':stock,'placements':details};(stage/'verified.json').write_text(json.dumps(report,indent=2));storage();os.rename(stage,final);out=P/'drivers-verified.json';
 with out.open('x') as f:json.dump(report,f,indent=2)
 print(report['status'],len(details),'self-built placements,',len(stock),'OEM pass-through')
if __name__=='__main__':main()

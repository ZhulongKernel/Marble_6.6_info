"""Resume audited isolated main build with exclusively pinned LLVM tools."""
import hashlib,json,os,subprocess,time
from pathlib import Path
R=Path(__file__).resolve().parent
K=Path('<WSL_HOME>/marble66-root-build-20261116/sm8450')
B=K.parent/'build';T=Path('<WSL_HOME>/marble66-toolchain-r510928')
ENV={**os.environ,'PATH':str(T/'bin')+':/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin','KBUILD_BUILD_USER':'marble-offline','KBUILD_BUILD_HOST':'pinned-r510928'}
REPORT=R/'actual-main-build-state.json'
state={'source':str(K),'build':str(B),'toolchain':str(T),'status':'PREFLIGHT','steps':[]}
def save():REPORT.write_text(json.dumps(state,indent=2)+'\n')
def command(name,args):
 state.update(status='RUNNING',current_step=name);save();start=time.time();log=B/(name+'.log')
 if log.exists():log.rename(B/(name+'.previous-'+str(time.time_ns())+'.log'))
 with log.open('wb') as f:p=subprocess.run([str(x) for x in args],env=ENV,stdout=f,stderr=subprocess.STDOUT)
 state['steps'].append({'name':name,'returncode':p.returncode,'seconds':round(time.time()-start,2),'log':str(log)})
 if p.returncode:state['status']='FAILED';save();raise RuntimeError(str(log))
 save()
def main():
 assert (K/'integration-provenance.json').is_file()
 toolinfo={}
 for name in ['clang','ld.lld','llvm-ar','llvm-nm','llvm-objcopy','llvm-objdump','llvm-ranlib','llvm-readelf','llvm-readobj','llvm-strip']:
  p=T/'bin'/name;assert p.is_file() and p.resolve().is_relative_to(T),(name,str(p))
  version=subprocess.check_output([str(p),'--version'],env=ENV,text=True,stderr=subprocess.STDOUT)
  assert '18.0.0' in version,(name,version)
  toolinfo[name]={'realpath':str(p.resolve()),'sha256':hashlib.sha256(p.resolve().read_bytes()).hexdigest(),'version':version}
 assert 'r510928' in toolinfo['clang']['version']
 state['tool_versions']=toolinfo;save()
 make=['make','-C',K,'O='+str(B),'ARCH=arm64','LLVM=1','LLVM_IAS=1','CC='+str(T/'bin/clang'),'LD='+str(T/'bin/ld.lld')]
 command('olddefconfig-pinned',make+['olddefconfig'])
 command('effective-config-pinned',['python3',R/'root-support/verify_effective_config.py','--baseline',R/'../pixel/kernel-config.txt','--effective',B/'.config','--fragment',R/'root-support/root-support.config','--fragment',R/'root-support/debug.config','--fragment',B/'retained-security-data.config','--report',B/'effective-config-pinned.json'])
 conf=(B/'.config').read_text();assert 'CONFIG_LLD_VERSION=180000' in conf
 state['config_sha256']=hashlib.sha256((B/'.config').read_bytes()).hexdigest();save()
 command('headers-install',make+['headers_install','INSTALL_HDR_PATH='+str(B/'usr')]);assert (B/'usr/include/linux/unistd.h').is_file()
 command('build',make+['-j8','Image','modules'])
 state['artifacts']={str(p.relative_to(B)):{'bytes':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()} for p in [B/'arch/arm64/boot/Image',B/'vmlinux',B/'Module.symvers']}
 state['status']='MAIN_COMPILED_EXTERNAL_MODULES_AND_KPM_PENDING';save();print(state['status'])
try:main()
except Exception as e:state.update(status='FAILED',error=repr(e));save();raise

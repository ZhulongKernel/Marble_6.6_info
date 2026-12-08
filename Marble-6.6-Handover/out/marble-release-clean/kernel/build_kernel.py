"""Build only a kernel Image and its in-tree modules in a fresh exclusive directory. Not an installer."""
import argparse, hashlib,json,os,shutil,signal,subprocess as sp,time
from pathlib import Path
P=Path(__file__).resolve().parent; H=Path('<WSL_HOME>'); W=H/'marble-release-clean/kernel'; T=H/'marble66-toolchain-r510928/bin'
R=P.parent.parent/'marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/marble-release-r1'
GiB=1<<30; release='6.6.144-4k-marble-r1'; cert='390ae2ce5b05f9cef460a454b383b16dc0fc89acdade92eae066012f6fefab67'
def sha(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def gate(ok,msg):
 if not ok:raise RuntimeError(msg)
def storage():
 # Kbuild may unlink generated temporary headers during the measurement.
 # Retry only that transient condition; never ignore a failed final measurement.
 for i in range(4):
  m=sp.run(['du','-sx','-B1',str(W)],capture_output=True,env={**os.environ,'LC_ALL':'C'})
  if m.returncode==0:break
  lines=m.stderr.splitlines()
  gate(lines and all(b'No such file or directory' in x for x in lines),f'cannot measure WSL build scope: {m.stderr.decode(errors="replace")}')
  if i!=3:time.sleep(.2)
 gate(m.returncode==0,'cannot measure WSL build scope consistently')
 used=int(m.stdout.split()[0]);free=shutil.disk_usage('/mnt/c').free
 gate(used<15*GiB and free>31*GiB,f'budget stop: scope={used}, host free={free}')
def guarded(cmd,env,log,cwd):
 storage(); print('starting:',cmd[0],cmd[-1],flush=True)
 with log.open('xb') as f:
  proc=sp.Popen(cmd,cwd=cwd,env=env,stdout=f,stderr=sp.STDOUT,start_new_session=True)
  try:
   while True:
    try: rc=proc.wait(timeout=20);break
    except sp.TimeoutExpired:storage()
  except BaseException:
   os.killpg(proc.pid,signal.SIGTERM);proc.wait();raise
 gate(rc==0,f'{cmd[0]} exited {rc}: {log}');storage()
def main():
 a=argparse.ArgumentParser();a.add_argument('variant',choices=('rootless','nova'));a.add_argument('fresh_label');a.add_argument('--resume',action='store_true',help='Resume this exact incomplete private checkpoint only');s=a.parse_args();v=s.variant;label=s.fresh_label
 gate(label.isascii() and label.isalnum() and len(label)<=12,'simple run label required');report=json.loads((P/'preflight-01.json').read_text());gate(not report['issues'] and len(report['placements'])==604 and all(report['variants'][v].values()),'preflight incomplete');old=Path((R/(v+'-wsl-path.txt')).read_text().strip());os.umask(0o077)
 W.mkdir(parents=True,exist_ok=True);gate(W.resolve()==W and sp.check_output(['findmnt','-T',str(W),'-no','FSTYPE']).strip()==b'ext4','exclusive ext4 path required');storage();run=W/(v+'-'+label);out=run/'out';src=run/'src';tmp=run/'tmp';gate(run.resolve()==run,'symlinked run path');
 if s.resume:
  gate(run.is_dir() and all(x.is_dir() and x.resolve()==x for x in (out,src,tmp)) and (run/'config.log').is_file() and (run/'make.log').is_file() and not (P/(v+'-'+label+'-Image')).exists(),'not a resumable incomplete checkpoint');storage()
 else:
  run.mkdir();tmp.mkdir();(out/'certs').mkdir(parents=True)
 e={'PATH':str(T)+':/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin','HOME':str(run),'TMPDIR':str(tmp),'LC_ALL':'C','TZ':'UTC','KBUILD_BUILD_USER':'build','KBUILD_BUILD_HOST':'marble','KBUILD_BUILD_VERSION':'3','KBUILD_BUILD_TIMESTAMP':'Thu Nov 19 12:00:00 UTC 2026','SOURCE_DATE_EPOCH':'1795089600','GIT_OPTIONAL_LOCKS':'0','GIT_NO_LAZY_FETCH':'1','GIT_TERMINAL_PROMPT':'0','PYTHONDONTWRITEBYTECODE':'1'}
 if not s.resume:guarded(['cp','-a','--reflink=auto',str(old/'src'),str(src)],e,run/'copy.log',run)
 else:
  # Compare every ordinary file, executable bit and symlink in both trees. Git indices can refresh stat data; tracked source, nested repos and untracked inputs may not drift.
  def tree(base):
   rows={}
   for top,ds,fs in os.walk(base,followlinks=False):
    here=Path(top);ds[:]=[n for n in ds if n!='.git'];files=[here/n for n in fs if n!='.git']+[here/n for n in ds if (here/n).is_symlink()]
    for p in files:rows[str(p.relative_to(base))]=('link',os.readlink(p)) if p.is_symlink() else (p.stat().st_mode & 0o111,sha(p))
   return rows
  gate(tree(src)==tree(old/'src'),'checkpoint source differs from verified historical variant');gate(sha(out/'.config')==sha(R/(v+'.config')),'config checkpoint changed');gate(sha(out/'certs/signing_key.pem')==sha(old/'out/certs/signing_key.pem'),'private signing input mismatch');gate(sha(out/'certs/signing_key.x509')==cert,'checkpoint public cert changed')
  tracked=sp.check_output(['git','-C',str(src),'rev-parse','HEAD'],env=e).decode().strip();gate(tracked=='225ffe72c6f3d2a285bb682b33157d9b85daf52b','wrong checkpoint source revision')
 gate(not (src/'.config').exists(),'source tree already configured');gate((src/'abi_symbollist.raw').is_file(),'missing ABI whitelist');gate((src/'drivers/kernelsu').resolve().is_relative_to(src),'KSU path escapes snapshot');gate('seccomp_release_detached_filter' in (src/'kernel/seccomp.c').read_text(),'missing seccomp repair')
 if v=='nova':
  gate(sp.check_output(['git','-C',str(src/'Nova'),'rev-parse','HEAD'],env=e).strip()==b'1439545f12bffe0263690ba862139b70ee5f20cf','wrong Nova commit');gate(sp.check_output(['git','-C',str(src/'Nova'),'diff','--','kernel'],env=e)==(R/'nova-maintenance-source.patch').read_bytes(),'Nova maintenance patch drift')
 # Same signer for both variants; private key stays on ext4, inaccessible to public outputs. Copying the cmd and genkey reproduces the original recipe.
 gate(sha(old/'out/certs/signing_key.x509')==cert,'unexpected certificate');
 if not s.resume:
  shutil.copy2(R/(v+'.config'),out/'.config')
  for f in ('x509.genkey','.signing_key.pem.cmd','signing_key.pem'):shutil.copy2(old/'out/certs'/f,out/'certs'/f)
 (out/'certs/signing_key.pem').chmod(0o600)
 flags=' '.join(f'-ffile-prefix-map={p}={to}' for p,to in [(H,'/build'),(W,'/build/marble'),(src,'/src/kernel'),(out,'/build/kernel'),(tmp,'/build/tmp')]);flags+=' -fdebug-compilation-dir=/build/kernel';e.update(KCFLAGS=flags,KAFLAGS=flags)
 base=['make','-C',str(src),'O='+str(out),'ARCH=arm64','LLVM=1','LLVM_IAS=1','CC='+str(T/'clang'),'LD='+str(T/'ld.lld'),'LOCALVERSION='];
 if not s.resume:guarded(base+['olddefconfig'],e,run/'config.log',run)
 else:
  exemplar=out/'init/.main.o.cmd';gate(exemplar.is_file(),'no cold-build command receipt');record=exemplar.read_text();gate(str(T/'clang') in record and all(x in record for x in flags.split()),'checkpoint was not compiled with the same compiler/path mapping')
 gate(sha(out/'.config')==sha(R/(v+'.config')),'effective .config changed');log=run/('make-resume-'+str(time.time_ns())+'.log' if s.resume else 'make.log');guarded(base+['-j7','Image','modules'],e,log,run)
 gate(sha(out/'certs/signing_key.x509')==cert,'built certificate changed');gate((out/'include/config/kernel.release').read_text().strip()==release,'real generated release mismatch');dst=P/(v+'-'+label+'-Image');img=out/'arch/arm64/boot/Image';b=img.read_bytes();gate(all(s not in b.lower() for s in (b'<WSL_HOME>',b'desktop/for_marble',b'<WIN_HOME>')), 'personal path in resulting Image');
 with dst.open('xb') as f:f.write(b)
 result={'variant':v,'scope':'Image and in-tree modules only; not a standalone release','release':release,'compile_time':'2026-11-19T12:00:00Z','sha256':sha(dst),'config_sha256':sha(out/'.config'),'certificate_sha256':cert,'module_symvers_sha256':sha(out/'Module.symvers'),'build_id':sp.check_output(['readelf','-n',str(out/'vmlinux')]).decode().split('Build ID: ')[1].split()[0],'kcflags':'source=/src/kernel, output=/build/kernel, temporary=/build/tmp, debug cwd=/build/kernel','ksu':v=='nova'}
 with (P/(v+'-'+label+'-result.json')).open('x') as f:json.dump(result,f,indent=2)
 print(json.dumps(result),flush=True)
if __name__=='__main__':main()

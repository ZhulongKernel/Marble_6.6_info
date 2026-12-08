"""Offline r22 reconstruction. Only inputs anchored to the audited release and rebuilt project outputs. No device interfaces."""
import os,sys,json,shutil,subprocess as sp,hashlib,re,struct,tarfile,io,zipfile,tempfile,stat,socket
from pathlib import Path
if not __debug__: raise SystemExit('Do not disable assertions')
sys.dont_write_bytecode=True
D=Path(__file__).resolve().parent; A=D.parents[1]/'marble-66-analysis-20261115'; B=A/'skyward-marble-20261117/build'; old=B/'marble-ota-r20/recovery-skyward-marble-6.6-ota-r20-AOSP-CHAIN-OFFLINE.img'; r21=B/'marble-logs-r21/recovery-skyward-marble-6.6-logs-r21-OFFLINE.img'; U=B/'marble-bash-r22'; r22=U/'recovery-skyward-marble-6.6-bash-r22.img'; H=Path('<WSL_HOME>'); W=H/'marble-release-clean/recovery-r22'; K=W.parent/'kernel/outputs'; P=U/'verification.json'; debdir=Path('/var/tmp/marble-bash-r22.3mu2WR'); ARCH=debdir/'bash-static_5.3-2ubuntu1_arm64.deb'; SIZE=104857600
sys.path[:0]=[str(A/'tools'),str(A/'final-kernel-pipeline')];import avbtool as av
from image_layout import boot_parts,make_cpio,parse_cpio,raw_cpio,pad
sha=lambda b:hashlib.sha256(b).hexdigest(); dig=lambda p:hashlib.file_digest(p.open('rb'),'sha256').hexdigest()
def run(*args,**kw):return sp.check_output([str(s) for s in args],stderr=sp.STDOUT,**kw)
def avcmd(*args):return run(sys.executable,'-B',A/'tools/avbtool.py',*args)
def avinfo(path):
 im=av.ImageHandler(str(path),read_only=True)
 try:
  f,h,ds,_=av.Avb()._parse_image(im);im.seek((f.vbmeta_offset if f else 0)+h.SIZE+h.authentication_data_block_size+h.public_key_offset);return f,h,ds,im.read(h.public_key_size)
 finally:im._image.close()
def save(n,data):
 with (D/n).open('x') as f:json.dump(data,f,indent=2);f.write('\n')
def parts(p):
 h,k,r=boot_parts(p.read_bytes());assert not k and r[:4]==bytes.fromhex('02214c18');return h,parse_cpio(raw_cpio(r))
def scan(data):
 vals=['<WSL_HOME>','zeroarch','<WIN_HOME>','<WIN_HOME>','For_Marble','marble-release-clean','skyward-cargo',socket.gethostname(),os.environ.get('WINDOWS_COMPUTERNAME','')];d=data.lower()
 return sorted({v for v in vals if v and any(s.lower().encode(enc) in d for s in (v,v.replace('/','\\')) for enc in ('utf-8','utf-16le','utf-16be'))})
def elflayout(b):
 fd=os.memfd_create('audit',0);os.write(fd,b)
 try:t=run('readelf','-hldWs',f'/proc/self/fd/{fd}',pass_fds=(fd,)).decode()
 finally:os.close(fd)
 interp=re.findall(r'\[Requesting program interpreter: (.*?)\]',t);deps=sorted(re.findall(r'\(NEEDED\).*?\[([^\]]+)\]',t));imports=sorted(set(re.findall(r'^\s*\d+:\s+\S+\s+\d+\s+\w+\s+\w+\s+\w+\s+UND\s+(\S+)',t,re.M)));return {'elf_ident':b[:20].hex(),'interp':interp,'needed':deps,'import_count':len(imports),'imports_sha256':sha('\n'.join(imports).encode())}
def bash_smoke(root,b):
 root.mkdir();(root/'sbin').mkdir();(root/'tmp').mkdir();exe=root/'sbin/bash';exe.write_bytes(b);exe.chmod(0o755)
 with zipfile.ZipFile(U/'bash-smoke.zip') as z:s=z.read('META-INF/com/google/android/update-binary')
 assert sha(s)==SMOKE_HASH and s.startswith(b'#!/sbin/bash\n');script=root/'tmp/update-binary';script.write_bytes(s);script.chmod(0o755)
 # stdout is descriptor 1. Fixture must execute via /sbin/bash shebang in empty unprivileged user namespace.
 msg=run('unshare','--user','--map-root-user','chroot',root,'/tmp/update-binary','3','1','/fixture.zip',timeout=20).decode();assert msg=='ui_print bash=5.3.9(1)-release ok\nui_print\n';return msg
SMOKE_SCRIPT=b'#!/sbin/bash\nset -eu\nitems=(offline ok)\n[[ $1 == 3 && $3 == /fixture.zip ]]\nprintf "ui_print bash=%s %s\\nui_print\\n" "$BASH_VERSION" "${items[1]}" >&"$2"\n';SMOKE_HASH=sha(SMOKE_SCRIPT)

def main():
 assert sys.argv[1:] in (['--baseline'],['--candidate']);os.environ['TMPDIR']=str(W/'tmp');tempfile.tempdir=str(W/'tmp');os.environ['LC_ALL']='C';pub=D.parent/'recovery/aosp-fixture-public.pem';pv=av.RSAPublicKey(str(pub)).encode();assert sha(pv)=='7728e30f50bfa5cea165f473175a08803f6a8346642b5aa10913e9d9e6defef6'
 assert dig(r22)=='b47b08359b890e714b2f10fedd92825de6855c5ddd44e559e0b10b7ae3489ec2' and dig(r21)=='5084b6e22aaad1436f78848ac4dfd3f95ba7c7023fdcc834bcc6d554d5133549' and dig(old)=='ff80e20a70eb8f44dc01c7963338156f19a13b2acd0461fde83f296fa5ab96d0';fo,head,ds,pk=avinfo(r22);leaf,=ds;assert pk==pv and head.algorithm_type==2 and head.rollback_index==1 and head.flags==0 and head.rollback_index_location==0 and leaf.partition_name=='recovery' and leaf.hash_algorithm=='sha256' and not leaf.flags
 parent_info={}
 for m in (B/'marble-ota-r18/recovery-only-preflight/vbmeta_a.img',U/'device-test-20261120/vbmeta_a.img'):
  _,hh,descs,_=avinfo(m);chain,=[d for d in descs if isinstance(d,av.AvbChainPartitionDescriptor) and d.partition_name=='recovery'];assert chain.public_key==pv and chain.rollback_index_location==1 and hh.flags==0;parent_info[str(m.relative_to(B))]=dig(m)
 h20,e20=parts(old);h21,e21=parts(r21);h22,entries=parts(r22);assert set(e20)==set(e21) and set(entries)-set(e21)=={'sbin','sbin/bash'} and e21.keys()<=entries.keys();assert [n for n in e20 if e20[n][1]!=e21[n][1]]==['system/bin/recovery'];assert all(entries[n]==e21[n] for n in e21)
 def tree(p):return {f.relative_to(p).as_posix():dig(f) for f in p.rglob('*') if '.git' not in f.relative_to(p).parts and f.is_file()}
 s21=(H/'marble-skyward-r21.vZxDqz/source');s20=H/'marble-skyward-r20.eZck8i/source';a=tree(s20);b=tree(s21);assert a.keys()==b.keys() and b==tree(W/'source-r21');diff=sorted(n for n in a if a[n]!=b[n]);assert diff==['crates/skyward-install/src/logs.rs','crates/skyward-sys/src/lib.rs'];assert tree(H/'skyward-src')==tree(W/'source-r14')
 for file in diff:assert (s20/file).read_bytes().replace(b'"/tmp/skyward-',b'"/dev/skyward-')==(s21/file).read_bytes()
 with tempfile.TemporaryDirectory(dir=W/'tmp') as td:
  t=Path(td);alias=t/'recovery.img';alias.symlink_to(r22);assert b'Successfully verified sha256 hash' in avcmd('verify_image','--image',alias,'--key',pub)
  lists=debdir/'lists';rels=next(lists.glob('*InRelease'));pack=next(lists.glob('*arm64_Packages'));sig=run('gpgv','--keyring','/usr/share/keyrings/ubuntu-archive-keyring.gpg',rels).decode();assert 'Good signature' in sig; rel=rels.read_text();idx=pack.read_bytes();assert re.search(r'(?m)^\s*'+sha(idx)+r'\s+'+str(len(idx))+r'\s+universe/binary-arm64/Packages$',rel);para,=[p for p in idx.split(b'\n\n') if p.startswith(b'Package: bash-static\n')];fields=dict(line.split(b': ',1) for line in para.splitlines() if not line.startswith(b' ') and b': ' in line);assert fields[b'Architecture']==b'arm64' and fields[b'Version']==b'5.3-2ubuntu1' and fields[b'SHA256'].decode()==dig(ARCH)=='f035c6b3990592de4df92ec79465c22cd7cb814a15987fca091abd8a27f5e74b';del idx
  with tarfile.open(fileobj=io.BytesIO(run('dpkg-deb','--fsys-tarfile',ARCH))) as tar:
   bash=tar.extractfile('./usr/bin/bash-static').read();copyright=tar.extractfile('./usr/share/doc/bash-static/copyright').read()
  assert bash==entries['sbin/bash'][1] and sha(bash)=='51ba778ca51d3931bb0362c361e91ad04c149182cbc06848b5b93915b2bbac19' and not scan(bash) and copyright==(U/'Bash-COPYRIGHT').read_bytes();bl=elflayout(bash);assert not bl['interp'] and not bl['needed'] and bash[18:20]==b'\xb7\0';smoke=bash_smoke(t/'empty',bash)
 report={'r20_to_r21_content_changed':['system/bin/recovery'],'r21_source_files_changed':diff,'r21_source_hashes_verified':len(b),'r21_to_r22_additions':['sbin','sbin/bash'],'r21_entries_identical_count':len(e21),'r22_entries':len(entries),'r22_original_sha256':dig(r22),'avb_public_sha256':sha(pv),'parent_snapshots':parent_info,'ubuntu_deb':ARCH.name,'deb_sha256':dig(ARCH),'ubuntu_inrelease_verified':True,'ubuntu_index_sha256':dig(pack),'ubuntu_pkg_source':fields[b'Source'].decode(),'bash_sha256':sha(bash),'bash_all_known_workstation_hits':scan(bash),'bash_generic_path_samples':sorted(set(x.decode('ascii','replace') for x in re.findall(rb'/(?:home|build|mnt/c|Users)/[A-Za-z0-9._/@+\-]{1,200}',bash)))[:30],'bash_linkage':bl,'shebang_empty_root_offline_smoke':smoke}
 KREP=K/'verified.json';assert dig(KREP)=='a1bf3b73aa20ccd56e7f7af5dc0037f10a539e6977dfb79eb2297b04733a849b';proof=json.loads(KREP.read_bytes());assert proof['status']=='OFFLINE_DUAL_KERNEL_SIGNATURE_KCFI_CRC_PASS_NO_DEVICE_TEST' and all(proof['trust'][x]['compiled_trust_list_exact_match'] for x in ('nova','rootless'));pre='lib/skyward-fastboot/modules/';ko=sorted(n for n in entries if n.startswith(pre) and n.endswith('.ko'));assert len(ko)==71;assert set(ko)=={n.removeprefix('recovery/ramdisk/') for n in proof['placements'] if n.startswith('recovery/ramdisk/')};mods={};
 for n in ko:
  row=proof['placements']['recovery/ramdisk/'+n];data=(K/'recovery'/Path(n).name).read_bytes();assert sha(entries[n][1])==row['old_signed_sha256'] and sha(data)==row['new_signed_sha256'] and data.endswith(b'~Module signature appended~\n') and not scan(data);mods[n]=data
 for n,v in proof['stock_unmodified_expected'].items():assert sha(entries[n.removeprefix('recovery/ramdisk/')][1])==v
 report.update(recovery_module_layout_same_as_r20=True,rebuilt_module_inputs_verified=len(ko),kernel_acceptance_sha256=dig(KREP),recovery_msm_drm_sha256=sha(mods[pre+'msm_drm.ko']))
 if sys.argv[1]=='--baseline':save('baseline.json',report);return
 log=(D/'tests.log').read_text();tests=re.findall(r'^test result: ok\. (\d+) passed; (\d+) failed; (\d+) ignored;',log,re.M);counts=[sum(int(v[i]) for v in tests) for i in range(3)];assert counts==[881,0,0] and 'test result: FAILED' not in log
 new=entries.copy();abi={}
 for n in ['system/bin/recovery','skyward/system-init']:
  oldbin = entries[n][1]
  b = (D/'components'/Path(n).name).read_bytes()
  a, rebuilt = elflayout(oldbin), elflayout(b)
  assert not scan(b), (n, 'workstation path audit', scan(b))
  assert a == rebuilt, (n, 'ELF linkage differs', a, rebuilt)
  abi[n] = {'baseline':sha(oldbin),'rebuilt':sha(b),'bytes':len(b),'linkage':a,'workstation_hits':scan(b)}
  new[n] = (entries[n][0],b)
 for s in (b'skyward-recovery.log',b'skyward-update-engine.log'):
  assert b'/dev/'+s in new['system/bin/recovery'][1] and b'/tmp/'+s not in new['system/bin/recovery'][1]
 assert b'overall progress ' in new['system/bin/recovery'][1];assert b'fastbootd' in new['system/bin/recovery'][1]
 for n,b in mods.items():new[n]=(entries[n][0],b)
 key=W.parent/'integration/upstream-avb-test-fixture.pem';kb=key.read_bytes();assert hashlib.sha1(b'blob '+str(len(kb)).encode()+b'\0'+kb).hexdigest()=='26db5c3c06ee75de106e07ca47d7b26d7a1d7c6a' and av.RSAPublicKey(str(key)).encode()==pk;del kb
 changed=sorted(n for n in new if new[n][1]!=entries[n][1]);assert set(changed)==set(ko)|{'system/bin/recovery','skyward/system-init'};raw=make_cpio(new);ram=run('lz4','-l','-9','-c',input=raw);hdr=bytearray(h22);struct.pack_into('<I',hdr,12,len(ram));payload=bytes(hdr)+pad(ram);assert len(payload)<SIZE-131072;fn='recovery-skyward-r22-clean-OFFLINE.img';assert not (W/fn).exists() and not (D/fn).exists()
 with tempfile.TemporaryDirectory(dir=W/'tmp') as td:
  t=Path(td);image=t/'recovery.img';image.write_bytes(payload);avcmd('add_hash_footer','--image',image,'--partition_size',SIZE,'--partition_name','recovery','--algorithm','SHA256_RSA4096','--key',key,'--rollback_index',1,'--rollback_index_location',0,'--flags',0,'--hash_algorithm',leaf.hash_algorithm,'--salt',leaf.salt.hex(),'--internal_release_string',head.release_string);assert b'Successfully verified sha256 hash' in avcmd('verify_image','--image',image,'--key',pub)
  nf,nh,desc,np=avinfo(image);nl,=desc;assert (np,nh.flags,nh.rollback_index,nh.rollback_index_location,nh.algorithm_type,nh.release_string)==(pk,0,1,0,2,head.release_string) and (nl.hash_algorithm,nl.partition_name,nl.flags,nl.salt)==(leaf.hash_algorithm,leaf.partition_name,leaf.flags,leaf.salt);assert nf.original_image_size==len(payload) and image.stat().st_size==SIZE;hout,final=parts(image);assert hout==bytes(hdr) and list(final)==list(entries)
  for n,(f,b) in final.items():
   ff=list(entries[n][0]);ff[6]=len(new[n][1]);assert f==ff and b==new[n][1],n
  assert bash_smoke(t/'final-empty',final['sbin/bash'][1])==smoke;report.update(candidate=fn,bytes=SIZE,sha256=dig(image),modules_sha256={n:sha(b) for n,b in mods.items()},release_tests=counts,rebuilt_elf=abi,unchanged_members=len(entries)-len(changed),changed_member_count=len(changed),new_signature_and_hash_verified=True,device_accessed=False,flags=0,rollback_index=1);os.link(image,W/fn)
 # Preserve a separate user-facing Windows file, never overwrite.
 with (W/fn).open('rb') as src,(D/fn).open('xb') as dst:shutil.copyfileobj(src,dst)
 assert dig(D/fn)==report['sha256'];save('candidate.json',report)
if __name__=='__main__':main()

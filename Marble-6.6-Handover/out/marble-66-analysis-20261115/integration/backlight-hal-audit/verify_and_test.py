import hashlib,json,os,resource,struct,subprocess
from pathlib import Path
r=Path(__file__).resolve().parent
H=lambda b:hashlib.sha256(b).hexdigest()
def elf(b):
 assert b[:6]==b"\x7fELF\x02\x01"
 ph=struct.unpack_from("<Q",b,32)[0];es,n=struct.unpack_from("<HH",b,54)
 ps=[struct.unpack_from("<IIQQQQQQ",b,ph+i*es) for i in range(n)]
 dyn=next(p for p in ps if p[0]==2)
 entries=[(i,*struct.unpack_from("<QQ",b,i)) for i in range(dyn[2],dyn[2]+dyn[5],16)]
 tags={t:v for i,t,v in entries}
 st=next(p[2]+tags[5]-p[3] for p in ps if p[0]==1 and p[3]<=tags[5]<p[3]+p[5])
 needed=[bytes(b[st+v:b.index(0,st+v)]).decode() for i,t,v in entries if t==1]
 return ps,entries,tags,needed
src=(r/"libsdmcore.so").read_bytes();patched=(r/"libsdmcore.nodelete.so").read_bytes()
assert H(src)=="58850fb4ddfd874803b3f430981c36ebc252dd1130245b923b36ea3272244e0d"
srcelf=elf(src);patelf=elf(patched)
assert len(src)==len(patched) and srcelf[0]==patelf[0]
assert [(i,t,v|8 if t==0x6ffffffb else v) for i,t,v in srcelf[1]]==patelf[1]
assert (srcelf[2]|{0x6ffffffb:srcelf[2][0x6ffffffb]|8})==patelf[2]
assert patelf[3]==["libmb_blfix.so" if x=="libhidltransport.so" else x for x in srcelf[3]]
b=bytearray((r/"libmb_blfix.so").read_bytes());prod=bytes(b)
ps,en,tags,needed=elf(b)
assert needed==["libhidltransport.so","libsdmutils.so"]
assert all(not(p[1]&1 and p[1]&2) for p in ps if p[0]==1)
assert next(p for p in ps if p[0]==0x6474e551)[1]&1==0
assert any(p[0]==0x6474e552 for p in ps) and tags[30]&8
assert tags[0x6ffffffb]&8, "DF_1_NODELETE required for saved process-global pointer"
assert not any(t in (0x6fffe000,0x6fffe001) for i,t,v in en)
changes=[]
for i,t,v in en:
 if t==1:struct.pack_into("<Q",b,i,21);changes.append(i)
assert len(changes)==2
(r/"libmb_blfix.test-deps.so").write_bytes(b)
(r/"test-derivative.json").write_text(json.dumps({"production_sha256":H(prod),"test_sha256":H(b),"changed_DT_NEEDED_to_DT_DEBUG_tag_offsets":changes,"all_other_bytes_including_code_and_CFI_identical":True,"test_only_never_package":True},indent=2)+"\n")
resource.setrlimit(resource.RLIMIT_CORE,(0,0))
p=subprocess.run(["qemu-aarch64","-L","/usr/aarch64-linux-gnu",str(r/"native_harness"),str(r/"libmb_blfix.test-deps.so")],text=True,capture_output=True)
(r/"aarch64-test.stderr.txt").write_text(p.stderr)
assert p.returncode==0,(p.returncode,p.stdout,p.stderr)
result=json.loads(p.stdout)
assert result["status"]=="PASS"
result.update({"production_adapter_sha256":H(prod),"private_core_sha256":H(patched),"test_derivative_only_needed_tags_changed":True,"elf_wx_noexecstack_relro_bindnow_pass":True,"Android_secure_linker_tested":False,"Android_runtime_tested":False})
(r/"aarch64-test-result.json").write_text(json.dumps(result,indent=2)+"\n")
for name,args in [("adapter-elf.txt",["llvm-readelf","-h","-l","-d","-n","-Ws"]),("adapter.asm",["llvm-objdump","-d","--demangle"])]:
 q=subprocess.run(args+[str(r/"libmb_blfix.so")],text=True,capture_output=True,check=True);(r/name).write_text(q.stdout)
print(json.dumps(result))

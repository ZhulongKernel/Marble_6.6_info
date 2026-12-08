from pathlib import Path
import hashlib,json,re,struct,subprocess
O=Path(__file__).resolve().parent;p=O/'unsigned-smcinvoke_dlkm.ko';data=p.read_bytes();build=json.loads((O/'isolated-build.json').read_text());assert hashlib.sha256(data).hexdigest()==build['module_sha256']
assert data[:6]==b'\x7fELF\x02\x01' and struct.unpack_from('<H',data,18)[0]==183
shoff=struct.unpack_from('<Q',data,40)[0];sz,num,strings=struct.unpack_from('<HHH',data,58);raw=[struct.unpack_from('<IIQQQQIIQQ',data,shoff+i*sz) for i in range(num)];names=data[raw[strings][4]:raw[strings][4]+raw[strings][5]]
cstr=lambda b,o:b[o:b.index(b'\0',o)].decode()
sections={cstr(names,x[0]):x for x in raw}
get=lambda n:data[sections[n][4]:sections[n][4]+sections[n][5]]
info={}
for line in get('.modinfo').split(b'\0'):
 if b'=' in line:
  k,v=line.decode().split('=',1);info.setdefault(k,[]).append(v)
versions=get('__versions');assert len(versions)%64==0
imports={cstr(versions,i+8):struct.unpack_from('<Q',versions,i)[0] for i in range(0,len(versions),64)}
symvers={}
for line in Path('/var/tmp/marble-smci-legacy-kbuild/build/Module.symvers').read_text().splitlines():
 fields=line.split();symvers[fields[1]]=int(fields[0],16)
mismatch={n:hex(v) for n,v in imports.items() if n not in symvers or symvers[n]!=v};assert not mismatch,mismatch
sym=sections['.symtab'];strs=raw[sym[6]];strdata=data[strs[4]:strs[4]+strs[5]];functions={}
for i in range(sym[4],sym[4]+sym[5],sym[9]):
 name,kind,other,index,value,size=struct.unpack_from('<IBBHQQ',data,i)
 if kind&15==2 and name:functions[cstr(strdata,name)]=(value,size)
addr,size=functions['smcinvoke_ioctl'];tool='<WSL_HOME>/marble66-toolchain-r510928/bin/llvm-objdump'
asm=subprocess.check_output([tool,'-d','--no-show-raw-insn','--start-address='+str(addr),'--stop-address='+str(addr+size),str(p)],text=True);(O/'compiled-ioctl-dispatch.asm').write_text(asm)
registers={};constants=set();expected={0xc0189801,0xc0209801,0xc0309802,0xc0389802,0xc0049803,0xc0109803,0xc0049804,0xc0089804,0xc06498ff}
for line in asm.splitlines():
 m=re.search(r'\bmov\s+(w\d+), #0x([a-f0-9]+)\b',line)
 if m:registers[m[1]]=int(m[2],16)
 m=re.search(r'\bmovk\s+(w\d+), #0x([a-f0-9]+), lsl #16',line)
 if m:
  val=(int(m[2],16)<<16)|(registers.get(m[1],0)&0xffff);registers[m[1]]=val
  if val in expected:constants.add(val)
result={'module_sha256':build['module_sha256'],'elf':'AARCH64 ELF64 little endian REL','modinfo':info,'import_crc_count':len(imports),'all_import_crcs_match_copied_kernel_symvers':not mismatch,'ioctl_constants_visible_in_actual_dispatch':[hex(v) for v in sorted(constants)],'ioctl_constants_not_reconstructed_by_simple_linear_scan':[hex(v) for v in sorted(expected-constants)],'module_signature_appended':b'~Module signature appended~\n' in data[-16384:],'integration_allowed':False,'limits':'Compilation/CRC consistency is for the copied build inputs, not final-image signature trust, provider closure, loaded code identity, or runtime acceptance.'}
(O/'compiled-elf-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))

"""Offline ELF identity, linkage, and workstation path regression gates (no target execution)."""
from pathlib import Path
import hashlib,json,os,re,socket,subprocess,sys,zipfile
out=Path(__file__).resolve().parent;base=out.parents[1]/'marble-66-analysis-20261115';sys.path.insert(0,str(base/'final-kernel-pipeline'))
from image_layout import boot_parts,raw_cpio,parse_cpio
with zipfile.ZipFile(base/'marble-dynamic-cardzip/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip') as z: _,_,r=boot_parts(z.read('recovery/skyward-v4'))
old=parse_cpio(raw_cpio(r)); report={}
patterns=['/home/','/Users/','/mnt/c/users/','C:/Users/','/c/Users/','\\Users\\','For_Marble','zeroarch','marble-release-clean','skyward-cargo','skyward-target',socket.gethostname(),*sys.argv[1:]]
patterns=set(x for x in patterns if len(x)>3); pats={x:[re.compile(re.escape(z.encode(enc)),re.I) for z in {x,x.replace('/','\\')} for enc in ['utf-8','utf-16le','utf-16be']] for x in patterns}
def check(b):
 fd=os.memfd_create('inspect-elf',0); os.write(fd,b); name=f'/proc/self/fd/{fd}'
 try:s=subprocess.run(['readelf','-hlWds',name],stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=True,text=True,pass_fds=(fd,)).stdout
 finally:os.close(fd)
 val=lambda *q: next((line.split(':',1)[1].strip() for line in s.splitlines() if any(line.strip().startswith(x+':') for x in q)),None)
 inter=re.search(r'\[Requesting program interpreter: ([^\]]+)\]',s); deps=sorted(re.findall(r'\(NEEDED\).*?\[([^\]]+)\]',s)); undefined=sorted(set(re.findall(r'^\s*\d+:\s+\S+\s+\d+\s+\w+\s+\w+\s+\w+\s+UND\s+(\S+)',s,re.M)))
 return {'size':len(b),'sha256':hashlib.sha256(b).hexdigest(),'class':val('Class'),'machine':val('Machine'),'type':val('Type'),'interpreter':inter.group(1) if inter else None,'needed':deps,'undefined_symbols_sha256':hashlib.sha256('\n'.join(undefined).encode()).hexdigest(),'undefined_symbol_names':len(undefined),'path_hits':sorted(x if x!=socket.gethostname() else '<hostname>' for x,p in pats.items() if any(q.search(b) for q in p))}
passed=True
for name,member in [('recovery','system/bin/recovery'),('system-init','skyward/system-init')]:
 a=check(old[member][1]); b=check((out/'components'/name).read_bytes()); eq={k:(a[k]==b[k]) for k in ['class','machine','type','interpreter','needed','undefined_symbols_sha256']}; ok=all(eq.values()) and b['class']=='ELF64' and b['machine']=='AArch64' and not b['path_hits'] and '/home/' in a['path_hits'] and ((bool(b['interpreter']) and bool(b['needed'])) if name=='recovery' else not b['interpreter'] and not b['needed']);passed&=ok;report[name]={'original':a,'rebuilt':b,'ABI_comparison':eq,'passed':ok}
print(json.dumps({'passed':passed,'encoding_checks':['UTF-8','UTF-16LE','UTF-16BE'],'components':report},indent=2));sys.exit(not passed)

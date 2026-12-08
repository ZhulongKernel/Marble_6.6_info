from pathlib import Path
import hashlib,json,re,subprocess
O=Path(__file__).resolve().parent;A=O/'native-mink-assessment';A.mkdir(exist_ok=True)
old=O/'inputs/lib64/libminkdescriptor.so';new=O/'pixel-libminkdescriptor.so'
def elf(p):
 d=subprocess.check_output(['readelf','-dW',str(p)],text=True);sy=subprocess.check_output(['readelf','--dyn-syms','-W',str(p)],text=True);exports=set();imports=set()
 for line in sy.splitlines():
  f=line.split()
  if len(f)>=8 and f[0].endswith(':'):
   name=f[7].split('@')[0]
   if f[6]=='UND':imports.add(name)
   elif f[4] in ['GLOBAL','WEAK']:exports.add(name)
 return {'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'needed':re.findall(r'\(NEEDED\).*\[(.*?)\]',d),'exports':sorted(exports),'imports':sorted(imports)}
a,b=elf(old),elf(new);missing=sorted(set(a['exports'])-set(b['exports']));callers={}
for path in (O/'inputs').rglob('*.so'):
 if path==old:continue
 x=elf(path);used=sorted(set(x['imports'])&set(a['exports']))
 if used:callers[str(path.relative_to(O))]={'sha256':x['sha256'],'imported_mink_symbols':used,'missing_from_native_candidate':sorted(set(used)-set(b['exports']))}
result={'status':'READ_ONLY_ALTERNATIVE_PREFLIGHT_NOT_INTEGRATION_APPROVAL','stock':a,'native_abi_donor':b,'same_dt_needed_set':set(a['needed'])==set(b['needed']),'stock_exports_missing_from_donor':missing,'direct_stock_caller_symbols':callers,'limits':['Symbol-name coverage does not establish Object layout, callback/CFI or secure protocol behavior','Native ACK size8 versus existing handler size4 mismatch remains a separate gate','No library or phone replaced; candidate must undergo real Android secure namespace and caller error-path tests']}
(A/'symbol-preflight.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps({k:v for k,v in result.items() if k not in ['stock','native_abi_donor']},indent=2))

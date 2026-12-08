from pathlib import Path
import hashlib,json,re,shutil,subprocess
O=Path(__file__).resolve().parent;V=Path('/mnt/marble-vendor-original');out={}
logical=['lib64/libGPTEE_vendor.so','lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so','lib64/libQSEEComAPI.so','bin/hw/vendor.qti.hardware.qteeconnector@1.0-service','lib64/vendor.qti.hardware.qteeconnector@1.0.so']
for rel in logical:
 src=V/rel;p=O/'inputs'/rel;p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,p)
 dynamic=subprocess.check_output(['readelf','-dW',str(p)],text=True);symbols=subprocess.check_output(['readelf','-sW',str(p)],text=True);strings=subprocess.check_output(['strings','-a',str(p)],text=True)
 asm=subprocess.check_output(['llvm-objdump-21','-d',str(p)],text=True);(O/(p.name+'.asm')).write_text(asm)
 selected=[s for s in strings.splitlines() if s.startswith('/dev/') or 'TEEC_' in s or 'qsee' in s.lower() or 'smcinvoke' in s.lower() or ('open' in s.lower() and ('session' in s.lower() or 'device' in s.lower()))]
 out[rel]={'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'size':p.stat().st_size,'needed':re.findall(r'\(NEEDED\).*\[(.*?)\]',dynamic),'selected_strings':selected,'selected_symbols':[l for l in symbols.splitlines() if re.search('TEEC_|qsee|smcinvoke|ioctl| open|_open|dlopen',l,re.I)]}
summary=O/'inputs-summary.json'
previous=json.loads(summary.read_text()) if summary.exists() else {};previous.update(out)
summary.write_text(json.dumps(previous,indent=2)+'\n');print(json.dumps(out,indent=2))

import argparse,json,pathlib,subprocess
p=argparse.ArgumentParser();p.add_argument('baseline');p.add_argument('candidate');p.add_argument('--report',required=True);a=p.parse_args()
def run(*cmd):return subprocess.check_output(cmd,text=True)
def info(path):
    def field(k):return run('modinfo','-F',k,path).strip()
    crc=dict(line.split()[::-1] for line in run('modprobe','--show-modversions',path).splitlines())
    symbols=run('readelf','-sW',path)
    return {'vermagic':field('vermagic'),'depends':field('depends'),'name':field('name'),'crcs':crc,'cfi_symbols':[l.split()[-1] for l in symbols.splitlines() if '__cfi_' in l or '__kcfi_typeid_' in l]}
b,c=info(a.baseline),info(a.candidate)
errors=[]
for k in ('vermagic','depends','name'):
    if b[k]!=c[k]:errors.append(k+' mismatch')
for name,value in b['crcs'].items():
    if c['crcs'].get(name)!=value:errors.append('import CRC mismatch or missing: '+name)
for name in c['crcs']:
    if name not in b['crcs']:errors.append('new import requires independent export verification: '+name)
if bool(b['cfi_symbols'])!=bool(c['cfi_symbols']):errors.append('CFI symbol presence mismatch')
r={'baseline':b,'candidate':c,'errors':errors,'passed':not errors,'limits':'Necessary static checks only. Does not validate type/layout semantics, module signing policy, runtime functionality or full kernel KMI.'}
pathlib.Path(a.report).write_text(json.dumps(r,indent=2));print(json.dumps({'passed':not errors,'errors':errors}));raise SystemExit(bool(errors))

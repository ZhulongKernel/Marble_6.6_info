import subprocess as sp, pathlib, json, collections, re
A=['adb','-s','<DEVICE_SERIAL_1>','shell','-T','su','-c','sh']
def read(s):
 p=sp.run(A,input=s+'\n',capture_output=True,encoding='utf-8',errors='replace',timeout=240);return p.stdout.replace('\r',''),p.stderr.strip(),p.returncode
D=pathlib.Path('marble-readonly-20261120-1641');D.mkdir(exist_ok=True)
s='''for dir in /vendor_dlkm /system_dlkm /odm_dlkm /vendor /system /odm /system_ext /product /lib/modules /vendor_ramdisk /first_stage_ramdisk; do [ ! -d "$dir" ] || find "$dir" -type f \\( -name '*.ko' -o -name '*.ko.xz' -o -name '*.ko.gz' -o -name '*.ko.zst' \\); done | sort -u | while IFS= read -r f; do
 echo "@@FILE:$f"; readelf -p .modinfo "$f"; readelf -p .comment "$f"; readelf -n "$f" | grep -A4 'note.gnu.build-id'; printf 'SIGMARK:'; tail -c 28 "$f" | grep -ao 'Module signature appended'; echo
 done'''
out,err,rc=read(s);mods={}; section=''; f=None
for line in out.splitlines():
 if line.startswith('@@FILE:'): f=line[7:];mods[f]={'modinfo':{},'comment':[],'notes':[]};section='';continue
 if not f:continue
 if 'String dump of section' in line:section='modinfo' if '.modinfo' in line else 'comment';continue
 if 'Displaying notes' in line:section='notes';continue
 if line.startswith('SIGMARK:'):mods[f]['signature_marker']=bool(line[8:]);section='';continue
 m=re.match(r'\s*\[\s*[0-9a-fA-F]+\]\s+(.*)',line)
 if m and section=='modinfo' and '=' in m[1]: k,v=m[1].split('=',1);mods[f]['modinfo'].setdefault(k,[]).append(v)
 elif m and section=='comment':mods[f]['comment'].append(m[1])
 elif section=='notes' and line.strip():mods[f]['notes'].append(line.strip())
sl,es,rs=read('''while read -r n sz refs deps state addr flags; do d=/sys/module/$n; printf '%s|%s|%s|%s|%s|' "$n" "$sz" "$refs" "$deps" "$state"; for k in version srcversion scmversion taint; do [ ! -r "$d/$k" ] || cat "$d/$k" | tr -d '\\n'; printf '|'; done; echo; done < /proc/modules'''); loaded={}
for line in sl.splitlines():
 v=line.split('|');
 if len(v)>=9: loaded[v[0]]=dict(zip(['size','refs','deps','state','version','srcversion','scmversion','taint'],v[1:9]))
config,ec,rcfg=read('zcat /proc/config.gz');(D/'running-kernel.config').write_text(config,encoding='utf8')
k,ek,rk=read('''date -Iseconds; uname -a; cat /proc/version; for key in tainted osrelease ostype version; do printf '/proc/sys/kernel/%s: ' "$key"; cat /proc/sys/kernel/$key; done; for key in ro.build.version.incremental ro.boot.slot_suffix ro.boot.verifiedbootstate ro.boot.vbmeta.device_state ro.boot.flash.locked ro.boot.veritymode ro.build.tags ro.build.type persist.vendor.sys.pay.widevine; do echo "$key=$(getprop "$key")"; done; grep -Ei 'androidboot.(verifiedbootstate|vbmeta.device_state|flash.locked|veritymode|vbmeta.avb_version)' /proc/bootconfig; lshal 2>/dev/null | grep -E 'android.hardware.drm@1.4::(ICryptoFactory|IDrmFactory)/widevine' | grep -v Warning; dumpsys media.drm 2>&1; ps -A | grep -E 'qseecomd$|service.widevine$'; dmesg | grep -Ei 'module verification failed|loading out-of-tree module' | head -12''');(D/'device-evidence.txt').write_text(k,encoding='utf8')
(D/'module-inventory.json').write_text(json.dumps({'disk':mods,'loaded':loaded,'errors':{'module_scan':err,'sysfs':es,'config':ec,'device_evidence':ek},'exit_status':[rc,rs,rcfg,rk]},ensure_ascii=False,indent=1),encoding='utf8');print(k);print('files',len(mods),'loaded',len(loaded),'errors',err[:1800],es[:200]);
for key,seq in [('vermagic',[str(v['modinfo'].get('vermagic')) for v in mods.values()]),('comment',[str(v['comment']) for v in mods.values()]),('signature marker',[v.get('signature_marker') for v in mods.values()]),('taint',[v['taint'] for v in loaded.values()])]:print(key,collections.Counter(seq).most_common(15))
for f,v in mods.items():
 if any(x in f for x in ('msm_drm.ko','qca_cld3_qca6490.ko','camera.ko','qseecom.ko','sg.ko')):print(f,v['modinfo'].get('vermagic'),v['notes'])
names={pathlib.PurePosixPath(f).stem.replace('-','_') for f in mods}; print('loaded with no matching basename',len(set(loaded)-names), sorted(set(loaded)-names)[:35]);print('config lines',len(config.splitlines()))
red=r'(?:/home/|/mnt/[a-z]/Users/)[A-Za-z0-9_.-]+(?:/[A-Za-z0-9_./+@-]+)?'; paths,ep,rp=read('''for f in /vendor_dlkm/lib/modules/msm_drm.ko /vendor_dlkm/lib/modules/qca_cld3_qca6490.ko; do echo "@@$f"; strings "$f" | grep -Eo '(/home/|/mnt/[a-z]/Users/)[A-Za-z0-9_.-]+(/[A-Za-z0-9_./+@-]+)?' | sort -u | head -4; done'''); print(paths);(D/'path-samples.txt').write_text(paths,encoding='utf8')

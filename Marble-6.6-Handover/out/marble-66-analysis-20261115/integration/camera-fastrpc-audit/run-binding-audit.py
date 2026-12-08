from pathlib import Path
import json,subprocess,shutil,re,atexit
O=Path(__file__).resolve().parent;T=Path('/var/tmp/marble-rpc-loader');F=Path('/var/tmp/marble-rpc-binding/rootfs');F.parent.mkdir(exist_ok=True)
if not F.exists():subprocess.run(['cp','-a',str(T/'rootfs'),str(F)],check=True)
assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0
subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
atexit.register(lambda:subprocess.run(['umount',str(F/'proc')],check=True))
data=json.loads((O/'session-binding-static.json').read_text());V=Path('/mnt/marble-vendor-original/lib64')
template=r'''
extern void *dlopen(const char *,int);extern void *dlsym(void *,const char *);extern char *dlerror(void);
struct info {const char *name;void *base;const char *symbol;void *address;};extern int dladdr(const void *,struct info *);
static long raw(long nr,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=nr;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void pr(const char *s){unsigned long n=0;while(s[n])n++;raw(64,1,(long)s,n);}
struct entry {const char *library,*symbol;unsigned long slot;};
static const struct entry entries[]={ENTRIES};
void _start(void){const char *order[]={ORDER};void *handles[3];
for(unsigned i=0;i<3;i++){handles[i]=dlopen(order[i],FLAGS);if(!handles[i]){pr(dlerror());pr("\n");raw(94,71,0,0);}}
for(unsigned i=0;i<sizeof(entries)/sizeof(entries[0]);i++){const struct entry *e=&entries[i];void *h=0;
 for(unsigned j=0;j<3;j++){const char *a=order[j],*b=e->library;while(*a&&*a==*b){a++;b++;}if(!*a&&!*b)h=handles[j];}
 struct info own={0},target={0};void *entry=dlsym(h,"remote_session_control");if(!dladdr(entry,&own))raw(94,81,0,0);
 void *got=*(void **)((unsigned long)own.base+e->slot);if(!dladdr(got,&target))raw(94,82,0,0);
 pr(e->library);pr(" ");pr(e->symbol);pr(" GOT-owner=");pr(target.name);pr(target.base==own.base?" own=yes\n":" own=no\n");}
raw(94,0,0,0);}
'''
def install(version):
 for name in ['libadsprpc.so','libcdsprpc.so','libsdsprpc.so']:
  p=O/'prepared-rpc'/name if version=='new' else V/name;shutil.copy2(p,F/'vendor/lib64'/name)
 if version=='stock':
  todo=[V/n for n in ['libadsprpc.so','libcdsprpc.so','libsdsprpc.so']];seen=set()
  while todo:
   p=todo.pop()
   if p.name in seen:continue
   seen.add(p.name)
   dynamic=subprocess.check_output(['readelf','-dW',str(p)],text=True)
   for name in re.findall(r'\(NEEDED\).*\[(.*?)\]',dynamic):
    if (V/name).exists() and not (F/'vendor/lib64'/name).exists():shutil.copy2(V/name,F/'vendor/lib64'/name);todo.append(V/name)
out={}
for version in ['stock','new']:
 install(version)
 entries=','.join('{"'+name+'","'+symbol+'",'+str(offset)+'}' for name in ['libadsprpc.so','libcdsprpc.so','libsdsprpc.so'] for symbol,offset in data[version+'/'+name]['jump_slots'].items())
 for first in ['libadsprpc.so','libcdsprpc.so']:
  order=[first]+[n for n in ['libadsprpc.so','libcdsprpc.so','libsdsprpc.so'] if n!=first]
  for flags in [2,258]:
   source=template.replace('ENTRIES',entries).replace('ORDER',','.join('"'+n+'"' for n in order)).replace('FLAGS',str(flags));p=F.parent/'probe.c';p.write_text(source)
   subprocess.run(['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-fPIC','-pie','-O2','-Wall','-Wextra','-Werror','-Wl,-e,_start','-Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64','-Wl,-z,relro,-z,now,-z,noexecstack','-L'+str(T/'namespaces/system'),'-lc','-ldl','-o',str(F/'vendor/bin/rpc_binding_probe'),str(p)],check=True)
   result=subprocess.run(['chroot',str(F),'/qemu','/apex/com.android.runtime/bin/linker64','/vendor/bin/rpc_binding_probe'],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
   key=f'{version}-{first}-flags{flags}';out[key]={'exit_code':result.returncode,'output':result.stdout};print(key,'exit',result.returncode,'own',result.stdout.count('own=yes'),'cross',result.stdout.count('own=no'))
(O/'session-binding-runtime.json').write_text(json.dumps(out,indent=2)+'\n')

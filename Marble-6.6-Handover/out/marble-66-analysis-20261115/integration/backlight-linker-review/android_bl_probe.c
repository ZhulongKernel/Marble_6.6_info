extern void *dlopen(const char *,int);
extern char *dlerror(void);
extern void *dlsym(void *,const char *);
extern int dlclose(void *);
extern int dladdr(const void *,void *);
extern unsigned long getauxval(unsigned long);
extern int *__errno(void);
extern int open(const char *,int,...);
extern int close(int);
extern int unlink(const char *);
extern long read(int,void *,unsigned long);
extern long write(int,const void *,unsigned long);
extern int ftruncate(int,long);
extern long pwrite(int,const void *,unsigned long,long);
typedef int (*open_fn)(const char *,int,...);
static long raw(long n,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=n;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void print(const char*s){unsigned long n=0;while(s[n])++n;raw(64,1,(long)s,n);}
static void fail(int n,const char*s){print(s);print("\n");raw(94,n,0,0);}
static void *load(const char*n,int flags){void*h=dlopen(n,flags);if(!h){print(n);print(": ");fail(71,dlerror());}return h;}
static int equal(const char*a,const char*b){while(*a&&*a==*b){a++;b++;}return *a==*b;}
static int contains(const char*s,const char*t){for(;*s;s++){const char*a=s,*b=t;while(*a&&*a==*b){a++;b++;}if(!*b)return 1;}return 0;}
static void maps_check(void){int fd=open("/proc/self/maps",0);char chunk[1024],line[1024];unsigned at=0;int found=0;long n;
 if(fd<0)fail(97,"maps open failed");
 while((n=read(fd,chunk,sizeof chunk))>0){for(long i=0;i<n;i++){if(chunk[i]=='\n'){line[at]=0;if(contains(line,"libmb_blfix.so")){print(line);print("\n");found=1;}at=0;}else if(at<sizeof(line)-1)line[at++]=chunk[i];}}
 close(fd);if(!found)fail(98,"shim absent from actual process maps after dlclose");
}
static const char *ob="/sys/class/mi_display/disp-DSI-0/brightness_clone";
static const char *om="/sys/class/mi_display/disp-DSI-0/max_brightness_clone";
static const char *sb="/sys/class/backlight/panel0-backlight/brightness";
static const char *sm="/sys/class/backlight/panel0-backlight/max_brightness";
static void fill(const char*p,const char*v){int fd=open(p,0102|01000,0666u);if(fd<0)fail(81,"fixture create failed");unsigned long n=0;while(v[n])n++;if(write(fd,v,n)!=(long)n)fail(82,"fixture write failed");close(fd);}
static void value(open_fn fn,const char*p,const char*expected){int fd=fn(p,0,0u);char b[64]={0};if(fd<0||read(fd,b,63)<0)fail(83,"open/read failed");close(fd);if(!equal(b,expected))fail(84,"wrong opened file/value");}
void _start(void){
 unsigned long secure=getauxval(23);
 if(secure==1)print("AT_SECURE=1\n");else if(secure==0)print("AT_SECURE=0\n");else fail(85,"unexpected AT_SECURE");
#ifdef REQUIRE_SECURE
 if(secure!=1)fail(86,"secure-exec test did not obtain AT_SECURE=1");
#endif
 void*u=load("libsdmutils.so",2);open_fn *slot=dlsym(u,"_ZN3sdm3Sys5open_E");
 if(!slot||!*slot)fail(87,"real Sys::open_ slot missing");open_fn original=*slot;
 unlink(ob);unlink(om);
 if(original(ob,2,0u)!=-1||*__errno()!=2)fail(88,"fixture clone should be absent before adapter");
 void*c=load("libsdmcore.so",2);void*h=load("libmb_blfix.so",2|4);
 open_fn wrapper=dlsym(h,"marble_sdm_open_compat");void(*cfi)(unsigned long,void*,void*)=dlsym(h,"__cfi_check");
 if(!wrapper||!cfi||*slot!=wrapper||wrapper==original)fail(89,"real Sys::open_ not replaced");
 cfi(0x240acecfb1b2bc95UL,(void*)wrapper,0);
 print("actual production core RTLD_NOW, real Sys::open_ constructor and CFI PASS\n");
 value(*slot,om,"4095");value(*slot,ob,"0");
 int fd=(*slot)(ob,2,0u);if(fd<0||ftruncate(fd,0)||pwrite(fd,"307",3,0)!=3)fail(90,"standard brightness write failed");close(fd);
 value(original,sb,"307");print("both exact missing-clone paths use standard fixtures PASS\n");
 fill(ob,"611");fill(om,"1023");value(*slot,ob,"611");value(*slot,om,"1023");value(original,sb,"307");value(original,sm,"4095");
 unlink(ob);unlink(om);print("existing clone paths keep original nodes PASS\n");
 if(dlclose(c)||dlclose(h))fail(91,"dlclose failed");
 void *address_info[4]={0};
 if(!dladdr((void*)wrapper,address_info))fail(96,"FAIL: wrapper unmapped after closing original core local group despite shim DF_1_NODELETE");
 maps_check();
 print("wrapper remains mapped after dlclose\n");
 h=load("libmb_blfix.so",2|4);if(*slot!=wrapper)fail(92,"Sys::open_ changed after dlclose");
 if(dlclose(h))fail(93,"NOLOAD close failed");value(*slot,om,"4095");value(*slot,ob,"307");
 c=load("libsdmcore.so",2);h=load("libmb_blfix.so",2|4);if(*slot!=wrapper||dlsym(h,"marble_sdm_open_compat")!=(void*)wrapper)fail(94,"reopen pointer unstable");
 value(*slot,om,"4095");print("Android NODELETE: dlclose, NOLOAD, post-close calls and reopen PASS\n");
 if((*slot)("/sys/class/mi_display/disp-DSI-1/brightness_clone",0,0u)!=-1||*__errno()!=2)fail(95,"foreign panel unexpectedly redirected");
 print("foreign panel stays ENOENT PASS\n");
 print("BACKLIGHT_ANDROID_PRODUCTION_ARTIFACTS_PASS\n");raw(94,0,0,0);
}

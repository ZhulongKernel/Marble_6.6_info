extern void *dlopen(const char *,int);
extern char *dlerror(void);
static long raw(long n,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=n;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void print(const char *s){unsigned long n=0;while(s&&s[n])++n;if(n)raw(64,1,(long)s,n);}
void _start(void){void *h=dlopen("/vendor/lib64/hw/vendor.xiaomi.sensor.citsensorservice@2.0-impl.so",2);if(!h){print(dlerror());print("\n");raw(94,71,0,0);}print("CITSENSOR_ANDROID_RTLD_NOW_PASS\n");raw(94,0,0,0);}

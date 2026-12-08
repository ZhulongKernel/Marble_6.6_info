extern void *dlopen(const char *,int);extern void *dlsym(void *,const char *);extern char *dlerror(void);
extern int pthread_mutex_trylock(void *);extern int pthread_mutex_unlock(void *);
extern unsigned long getauxval(unsigned long);
static long raw(long n,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=n;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void print(const char *s){unsigned long n=0;while(s&&s[n])++n;if(n)raw(64,1,(long)s,n);}
static unsigned char object[4096] __attribute__((aligned(16)));static unsigned char data[96] __attribute__((aligned(16)));
typedef void (*cb_t)(void *,unsigned char *,int,int,int,int);
void _start(void){
#ifdef REQUIRE_SECURE
 if(getauxval(23)!=1)raw(94,80,0,0);print("AT_SECURE=1\n");
#endif
 void *h=dlopen("/vendor/lib64/hw/vendor.xiaomi.sensor.citsensorservice@2.0-impl.so",2);if(!h){print(dlerror());raw(94,71,0,0);}cb_t fn=(cb_t)dlsym(h,"_ZN4algo19frameBufferCallbackEPhiiii");if(!fn)raw(94,72,0,0);fn(object,0,0,0,0,0);if(pthread_mutex_trylock(object+0x298)!=0)raw(94,73,0,0);pthread_mutex_unlock(object+0x298);*(void **)(object+0xa8)=data;*(void **)(object+0xb0)=data;fn(object,0,0,0,0,0);if(pthread_mutex_trylock(object+0x298)!=0)raw(94,74,0,0);pthread_mutex_unlock(object+0x298);print("ACTUAL_ANDROID_CALLBACK_EMPTY_AND_UNLOCK_PASS\n");raw(94,0,0,0);}

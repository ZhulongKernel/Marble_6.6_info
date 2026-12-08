extern void *dlopen(const char *,int);
extern void *dlsym(void *,const char *);
extern char *dlerror(void);
extern void *android_dlopen_ext(const char *,int,const void *);
extern unsigned long getauxval(unsigned long);
struct extinfo { unsigned long long flags; void *reserved; unsigned long reserved_size; int relro_fd; int library_fd; long library_fd_offset; void *ns; };
static long raw(long nr,long a,long b,long c) {
 register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=nr;
 __asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;
}
static void print(const char *s){unsigned long n=0;while(s[n])++n;raw(64,1,(long)s,n);}
void _start(void) {
#ifdef REQUIRE_SECURE
 if(getauxval(23)!=1)raw(94,80,0,0);
 print("AT_SECURE=1\n");
#endif
 void *api=dlopen("libdl_android.so",2);
 void *(*getns)(const char *)=api?dlsym(api,"android_get_exported_namespace"):0;
 if(!getns){print(dlerror());raw(94,81,0,0);}
 void *ns=getns("sphal");
 if(!ns){print("actual exported sphal namespace unavailable\n");raw(94,82,0,0);}
 struct extinfo e={.flags=0x200,.ns=ns};
 const char *names[]={"libadsprpc.so","libcdsprpc.so","libsdsprpc.so"};
 for(unsigned i=0;i<3;i++){
  void *h=android_dlopen_ext(names[i],2,&e);
  if(!h){print(names[i]);print(": ");print(dlerror());print("\n");raw(94,71,0,0);}
  if(!dlsym(h,"remote_handle_open")){print("remote_handle_open absent\n");raw(94,83,0,0);}
  print(names[i]);print(" actual SPHAL RTLD_NOW export PASS\n");
 }
 print("RPC_ACTUAL_SPHAL_NAMESPACE_PASS\n");raw(94,0,0,0);
}

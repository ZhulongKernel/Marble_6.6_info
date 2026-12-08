/* Exported Object API error-path comparison; all device IO is controlled. */
#include <stdarg.h>
extern void*dlopen(const char*,int);extern void*dlsym(void*,const char*);extern char*dlerror(void);extern int*__errno(void);
struct info{const char*name;void*base;const char*symbol;void*address;};extern int dladdr(const void*,struct info*);
extern unsigned long getauxval(unsigned long);extern void*android_dlopen_ext(const char*,int,const void*);
struct extinfo{unsigned long long flags;void*reserved;unsigned long reserved_size;int relro_fd;int library_fd;long library_offset;void*ns;};
static struct extinfo ext;
static long raw(long nr,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=nr;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void pr(const char*s){unsigned long n=0;while(s[n])n++;raw(64,1,(long)s,n);}
static void ck(int v){if(!v){pr("NATIVE_MINK_PROBE_ASSERT_FAIL\n");raw(94,90,0,0);}}
static void*load(const char*name,int flags){
#ifdef USE_SPHAL
 return android_dlopen_ext(name,flags,&ext);
#else
 return dlopen(name,flags);
#endif
}
struct object{int(*invoke)(void*,unsigned,void*,unsigned);void*context;};
struct req{unsigned op,counts;int result;unsigned argsize;unsigned long args,reserved;};
static int mode,calls,root_invokes,server_created,accepts;
int __open_2(const char*p,int flags){const char*want="/dev/smcinvoke";unsigned i=0;while(p[i]&&want[i]&&p[i]==want[i])i++;if(!p[i]&&!want[i])return 99;long v=raw(56,-100,(long)p,flags);if(v<0&&v>=-4095){*__errno()=-v;return -1;}return v;}
int ioctl(int fd,unsigned long cmd,...){va_list ap;va_start(ap,cmd);void*p=va_arg(ap,void*);va_end(ap);
 if(mode==3&&fd==100){
#ifdef NATIVE
  ck(cmd==0xc0389802UL);
#else
  ck(cmd==0xc0309802UL);
#endif
  __atomic_add_fetch(&accepts,1,__ATOMIC_SEQ_CST);long ts[2]={0,10000000};raw(101,(long)ts,0,0);*__errno()=4;return -1;
 }
 if(fd!=99){long v=raw(29,fd,cmd,(long)p);if(v<0&&v>=-4095){*__errno()=-v;return -1;}return v;}calls++;
#ifdef NATIVE
 if(mode==2){ck(cmd==0xc0109803UL);*__errno()=25;return -1;}
 if(mode==3&&cmd==0xc0109803UL){server_created++;return 100;}
#else
 if(mode==2){ck(cmd==0xc0049803UL);*__errno()=25;return -1;}
 if(mode==3&&cmd==0xc0049803UL){server_created++;return 100;}
#endif
 struct req*r=p;if(mode==3)__atomic_add_fetch(&root_invokes,1,__ATOMIC_SEQ_CST);else ck(r->op==7&&!r->counts);
#ifdef NATIVE
 ck(cmd==0xc0209801UL&&r->argsize==24);
#else
 ck(cmd==0xc0189801UL&&r->argsize==16);
#endif
 if(!mode){*__errno()=25;return -1;}r->result=123;return 0;
}
void _start(void){
#ifdef REQUIRE_SECURE
 ck(getauxval(23)==1);pr("AT_SECURE=1\n");
#endif
#ifdef USE_SPHAL
 void*api=dlopen("libdl_android.so",2);void*(*getns)(const char*)=api?dlsym(api,"android_get_exported_namespace"):0;ck(getns!=0);ext.flags=0x200;ext.ns=getns("sphal");ck(ext.ns!=0);pr("ACTUAL_STOCK_SPHAL_NAMESPACE\n");
#else
 (void)ext;
#endif
#ifdef NATIVE
 const char*name="/vendor/lib64/libminkdescriptor_native_candidate.so";
#else
 const char*name="/vendor/lib64/libminkdescriptor.so";
#endif
 void*h=load(name,2|0x100);if(!h){pr(dlerror());raw(94,71,0,0);}int(*getfd)(int,struct object*)=dlsym(h,"TZCom_getFdObject");ck(getfd!=0);struct object o={0};ck(!getfd(99,&o)&&o.invoke&&o.context);pr("EXPORTED_FD_OBJECT_CONSTRUCTION_PASS\n");
 struct info lib={0};ck(dladdr(dlsym(h,"TZCom_getRootEnvObject"),&lib));
#ifdef USE_SPHAL
 /* Test-only IO hooks across the isolated namespace. The original binary,
  * code pages, CFI checks and namespace policy remain unchanged. */
 unsigned long slots[]={IOCTL_GOT,OPEN_GOT};void*functions[]={(void*)ioctl,(void*)__open_2};for(unsigned i=0;i<2;i++){unsigned long address=(unsigned long)lib.base+slots[i],page=address&~4095UL;ck(!raw(226,page,4096,3));*(void**)address=functions[i];ck(!raw(226,page,4096,1));}pr("CONTROLLED_TEST_IO_GOT_BOUNDARIES_INSTALLED\n");
#endif
#ifdef NATIVE
 unsigned long offset=0x9df4;
#else
 unsigned long offset=0x5d1c;
#endif
 int(*invoke)(void*,unsigned,void*,unsigned)=(int(*)(void*,unsigned,void*,unsigned))((char*)lib.base+offset);unsigned char context[512]={99};
 ck(invoke(context,7,0,0)==-96&&calls==1);mode=1;calls=0;ck(invoke(context,7,0,0)==123&&calls==1);pr("ACTUAL_REMOTE_INVOKE_CORRECT_ABI_ENOTTY_MINUS96_NONZERO123_PROPAGATION_PASS\n");
#ifdef LOAD_MINK_ONLY
 pr("ACTUAL_SECURE_SPHAL_MINK_LOAD_AND_ERROR_PATH_PASS\n");raw(94,0,0,0);
#endif
 void*q=load("/vendor/lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so",2);if(!q){pr(dlerror());raw(94,72,0,0);}pr("ORIGINAL_QTEECONNECTOR_IMPL_RTLD_NOW_WITH_SELECTED_MINK_PASS\n");
 int(*init)(void*)=dlsym(q,"_ZN7TALImpl13SMCInvokeInitEv");ck(init!=0);unsigned char tal[512]={0};mode=2;calls=0;ck(init(tal)==4&&calls==1);pr("ACTUAL_STOCK_TAL_INIT_SELECTED_MINK_SERVER_IOCTL_FAILURE_REMAINS_ERROR4_PASS\n");
 mode=3;calls=0;pr("BEGIN_REAL_BIONIC_CALLBACK_THREADS_AND_ROOT_ERROR123\n");ck(init(tal)==4&&server_created==1&&root_invokes>=1&&accepts>=1);pr("ACTUAL_STOCK_TAL_ROOT_ERROR123_CFI_REAL_THREADS_CLEANUP_REMAINS_ERROR4_PASS\n");raw(94,0,0,0);
}

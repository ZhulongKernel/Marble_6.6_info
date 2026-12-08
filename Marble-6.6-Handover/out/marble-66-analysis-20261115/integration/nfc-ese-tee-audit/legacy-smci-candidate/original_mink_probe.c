/* Executes the original shipped invoke_over_ioctl routine. Only ioctl is fake:
 * it models the actual donor driver's unmatched-command ENOTTY path. */
#include <stdarg.h>
extern void *dlopen(const char *,int);extern void *dlsym(void *,const char *);extern char *dlerror(void);extern int *__errno(void);
struct info{const char*name;void*base;const char*symbol;void*address;};extern int dladdr(const void*,struct info*);
static long raw(long nr,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=nr;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void pr(const char*s){unsigned long n=0;while(s[n])n++;raw(64,1,(long)s,n);}
static void ck(int ok){if(!ok){pr("MINK_PROBE_ASSERT_FAIL\n");raw(94,90,0,0);}}
struct oldreq{unsigned op,counts;int result;unsigned argsize;unsigned long args;};
static int mode,calls;
int ioctl(int fd,unsigned long cmd,...){va_list a;va_start(a,cmd);void *arg=va_arg(a,void*);va_end(a);
 if(fd!=99){long v=raw(29,fd,cmd,(long)arg);if(v<0&&v>=-4095){*__errno()=-v;return -1;}return v;}
 calls++;ck(cmd==0xc0189801UL);struct oldreq*r=arg;ck(r->op==7&&r->counts==0&&r->argsize==16);
 if(mode==0){*__errno()=25;return -1;} /* exact unmatched-ioctl Linux boundary */
 r->result=123;return 0; /* controlled non-success secure result propagation */
}
void _start(void){void*h=dlopen("libminkdescriptor.so",2);if(!h){pr(dlerror());raw(94,71,0,0);}struct info lib={0};ck(dladdr(dlsym(h,"TZCom_getRootEnvObject"),&lib));
 int(*invoke)(void*,unsigned,void*,unsigned)=(int(*)(void*,unsigned,void*,unsigned))((char*)lib.base+0x5d1c);
 unsigned char context[128]={99};
 int r=invoke(context,7,0,0);ck(calls==1&&r==-96);pr("ORIGINAL_MINK_EMITS_C0189801_ARG16_AND_MAPS_ENOTTY_TO_MINUS96_PASS\n");
 mode=1;calls=0;r=invoke(context,7,0,0);ck(calls==1&&r==123);pr("ORIGINAL_MINK_PROPAGATES_NONZERO_BACKEND_RESULT_123_PASS\n");raw(94,0,0,0);
}

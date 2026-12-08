/* Executes the original shipped callback worker under Bionic. Controlled
 * transport/object boundaries provide one OI and an object-method error.
 * This proves post-ACCEPT caller cleanup, not pre-ACCEPT secure ownership. */
#include <stdarg.h>
extern void *dlopen(const char*,int);extern void*dlsym(void*,const char*);extern char*dlerror(void);extern int*__errno(void);
struct info{const char*name;void*base;const char*symbol;void*address;};extern int dladdr(const void*,struct info*);
static long raw(long nr,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=nr;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void pr(const char*s){unsigned long n=0;while(s[n])n++;raw(64,1,(long)s,n);}
static void ck(int v){if(!v){pr("CALLBACK_PROBE_ASSERT_FAIL\n");raw(94,90,0,0);}}
struct object{int(*invoke)(void*,unsigned,void*,unsigned);void*context;};
union arg{struct object o;struct{void*ptr;unsigned long size;}b;};
struct accept{unsigned has_resp,txn_id;int result,cbobj;unsigned op,counts;int reserved;unsigned argsize;unsigned long buflen,bufaddr;};
static unsigned char context[512];static int calls,dispatches,input_releases,target_releases,marshaled,responses,cfi;
static int object_call(void*c,unsigned op,void*a,unsigned count){
 if(op==0xffff){ck(!a&&!count);if(c==(void*)2)input_releases++;else{ck(c==(void*)1);target_releases++;}return 0;}
 ck(c==(void*)1&&op==7&&a&&count==0x100);dispatches++;context[0x101]=1;return 123;
}
int get_local(void*c,int id,struct object*o) __asm__("_ZN13MinkCBContext11getLocalObjEiP6Object");
int get_local(void*c,int id,struct object*o){ck(c==context&&id==-4);*o=(struct object){object_call,(void*)1};return 0;}
int marshal_in(void*c,struct accept*r,union arg*a) __asm__("_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg");
int marshal_in(void*c,struct accept*r,union arg*a){ck(c==context&&r->counts==0x100);marshaled++;a[0].o=(struct object){object_call,(void*)2};return 0;}
int marshal_out(void*c,struct accept*r,union arg*a) __asm__("_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg");
int marshal_out(void*c,struct accept*r,union arg*a){(void)c;(void)r;(void)a;responses++;ck(0);return 1;}
/* Only test-owned object function pointers cross this controlled CFI boundary. */
void __cfi_slowpath(unsigned long id,void*p){ck(id&&p==(void*)object_call);cfi++;}
int ioctl(int fd,unsigned long cmd,...){va_list ap;va_start(ap,cmd);void*p=va_arg(ap,void*);va_end(ap);if(fd!=99){long v=raw(29,fd,cmd,(long)p);if(v<0&&v>=-4095){*__errno()=-v;return -1;}return v;}calls++;ck(calls==1&&cmd==0xc0309802UL);struct accept*r=p;ck(r->argsize==16&&r->buflen==256&&r->bufaddr);r->txn_id=11;r->cbobj=-4;r->op=7;r->counts=0x100;return 0;}
__attribute__((noreturn)) void pthread_exit(void*r){ck(!r&&calls==1&&dispatches==1&&marshaled==1&&input_releases==1&&target_releases==1&&!responses&&cfi==3);pr("ORIGINAL_MINK_CALLBACK_WORKER_RELEASES_ACCEPTED_OI_AND_TARGET_AFTER_METHOD_ERROR_123_PASS\n");raw(94,0,0,0);for(;;){}}
void _start(void){void*h=dlopen("libminkdescriptor.so",2);if(!h){pr(dlerror());raw(94,71,0,0);}struct info lib={0};ck(dladdr(dlsym(h,"TZCom_getRootEnvObject"),&lib));*(int*)(context+0x10)=99;*(unsigned long*)(context+0x18)=256;void*(*worker)(void*,void*)=(void*(*)(void*,void*))((char*)lib.base+0x75ac);worker(context,context);ck(0);raw(94,91,0,0);}

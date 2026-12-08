/* Controlled offline Bionic replay. Only the session table is synthetic.
 * Calls the real exported RPC API; never opens or invokes a DSP session. */
extern void *dlopen(const char *,int);
extern void *dlsym(void *,const char *);
extern char *dlerror(void);
struct info {const char *name;void *base;const char *symbol;void *address;};
extern int dladdr(const void *,struct info *);
extern int printf(const char *,...);
extern int fflush(void *);
extern int memcmp(const void *,const void *,unsigned long);
extern void *memcpy(void *,const void *,unsigned long);
static long raw(long nr,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=nr;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void finish(int code){fflush((void *)0);raw(94,code,0,0);}
typedef int (*control_fn)(unsigned,void *,unsigned);
static int failures;
static void check(int yes){if(!yes)failures++;}
#ifdef HTP_TEST
extern int mprotect(void *,unsigned long,int);
static control_fn real_session;
static int capability=1,cap_calls,session_calls,last_session;
static int cap_query(unsigned req,void *data,unsigned len){
 check(req==2&&data&&len==12);cap_calls++;((int *)data)[2]=capability;return 0;
}
static int session_trace(unsigned req,void *data,unsigned len){
 check(req==2&&data&&len==8);session_calls++;last_session=real_session(req,data,len);return last_session;
}
static void htp_replay(control_fn control,unsigned char *table){
 const char *names[]={"libSnpeHtpV68Stub.so","libSnpeHtpV69Stub.so"};
 real_session=control;
 for(unsigned n=0;n<2;n++){
  void *h=dlopen(names[n],2);if(!h){printf("HTP_LOAD_ERROR %s %s\n",names[n],dlerror());finish(75);}
  struct info lib={0};void *anchor=dlsym(h,"stubLoadMemAllocFuncs");if(!anchor||!dladdr(anchor,&lib))finish(76);
  unsigned char *base=lib.base;
  void **cap_slot=(void **)(base+0x6b970),**session_slot=(void **)(base+0x6bdb8);
  void *old_cap=*cap_slot,*old_session=*session_slot;
  /* Test-process instrumentation only: production ELF/GOT/RELRO stay intact. */
  check(old_session==(void *)control);
  if(mprotect(base+0x6b000,4096,3))finish(77);
  *cap_slot=(void *)cap_query;*session_slot=(void *)session_trace;
  if(mprotect(base+0x6b000,4096,1))finish(78);
  int (*caller)(void *,int)=(int (*)(void *,int))(base+0x15720);
  unsigned char *entry=table+STRIDE*3,before[STRIDE];int *dev=(int *)(entry+DEV_OFFSET),*mode=(int *)(entry+MODE_OFFSET);
  int saved_dev=*dev,saved_mode=*mode;
  for(int current=0;current<2;current++){
   *dev=0x76543210;*mode=current;memcpy(before,entry,STRIDE);capability=1;cap_calls=0;session_calls=0;last_session=-999;
   int got=caller((void *)0,3),expected_rpc=current?0:EXPECTED_CONFLICT;
   int expected_caller=(expected_rpc==0||expected_rpc==14)?0:6;
   check(got==expected_caller&&last_session==expected_rpc&&session_calls==1&&cap_calls==1&&memcmp(before,entry,STRIDE)==0);
   printf("HTP library=%s signed_conflict=%d rpc_result=%d caller_result=%d state_unchanged=%d\n",names[n],!current,last_session,got,memcmp(before,entry,STRIDE)==0);
  }
  capability=0;cap_calls=0;session_calls=0;
  int unsupported=caller((void *)0,3);check(unsupported==3&&cap_calls==1&&session_calls==0);
  printf("HTP library=%s capability_unsupported result=%d session_calls=%d\n",names[n],unsupported,session_calls);
  *dev=saved_dev;*mode=saved_mode;
  if(mprotect(base+0x6b000,4096,3))finish(77);
  *cap_slot=old_cap;*session_slot=old_session;
  if(mprotect(base+0x6b000,4096,1))finish(78);
 }
}
#endif
void _start(void){
 void *h=dlopen("libcdsprpc.so",2);if(!h){printf("LOAD_ERROR %s\n",dlerror());finish(71);}
 control_fn control=(control_fn)dlsym(h,"remote_session_control");struct info lib={0};
 if(!control||!dladdr((void *)control,&lib)){finish(72);}
 struct {int domain,enable;} req={3,0};
 int init=control(2,&req,8);printf("INIT result=%d\n",init);if(init)finish(73);
 unsigned char *table=*(unsigned char **)((unsigned char *)lib.base+TABLE_POINTER);
 if(!table)finish(74);
 unsigned char before[STRIDE];
 for(int domain=0;domain<DOMAIN_COUNT;domain++)for(int opened=0;opened<2;opened++)for(int current=0;current<2;current++)for(int want=0;want<3;want++){
  unsigned char *entry=table+STRIDE*domain;int *dev=(int *)(entry+DEV_OFFSET),*mode=(int *)(entry+MODE_OFFSET);
  int saved_dev=*dev,saved_mode=*mode;*dev=opened?0x76543210:-1;*mode=current;
  memcpy(before,entry,STRIDE);req.domain=domain;req.enable=want;
  int got=control(2,&req,8),conflict=opened&&current!=want;
  int expected=conflict?EXPECTED_CONFLICT:0;
  int expected_mode=opened?current:(want!=0);
  check(got==expected);check(*dev==(opened?0x76543210:-1));check(*mode==expected_mode);
  if(opened)check(memcmp(before,entry,STRIDE)==0);
  printf("CASE domain=%d opened=%d current=%d want=%d result=%d state=%d/%d unchanged=%d\n",domain,opened,current,want,got,*dev,*mode,opened?memcmp(before,entry,STRIDE)==0:1);
  *dev=saved_dev;*mode=saved_mode;
 }
 req.domain=DOMAIN_COUNT;req.enable=1;
 printf("INVALID_DOMAIN result=%d\n",control(2,&req,8));
 req.domain=3;
 printf("SHORT_LENGTH result=%d\n",control(2,&req,4));
 printf("NULL_DATA result=%d\n",control(2,(void *)0,8));
 printf("UNKNOWN_REQUEST result=%d\n",control(99,&req,8));
#ifdef HTP_TEST
 htp_replay(control,table);
#endif
 printf("RESULT failures=%d\n",failures);finish(failures?80:0);
}

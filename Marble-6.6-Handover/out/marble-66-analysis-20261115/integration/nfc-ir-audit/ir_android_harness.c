/* No real hardware I/O: mock only the audited open/ioctl/write/close boundary.
 * The Android linker loads the actual production ELF and dispatches HMI.
 */
#include "ir_hal_abi.h"
#include <stdarg.h>
extern void *dlopen(const char *, int);
extern void *dlsym(void *, const char *);
extern const char *dlerror(void);
extern int *__errno(void);
static long raw(long n,long a,long b,long c) {
    register long x0 __asm__("x0")=a,x1 __asm__("x1")=b;
    register long x2 __asm__("x2")=c,x8 __asm__("x8")=n;
    __asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;
}
static void print(const char*s){ir_size_t n=0;while(s[n])n++;raw(64,1,(long)s,n);}
static void fail(const char*s){print("FAIL: ");print(s);print("\n");raw(94,1,0,0);}
#define CHECK(c,s) do { if(!(c)) fail(s); } while(0)
static int eq(const char*a,const char*b){while(*a && *a==*b){a++;b++;}return *a==*b;}
static int opens, closes, writes, ioctls, sleeps, fail_open, fail_ioctl, fail_write;
static int short_write, sleep_eintr, sleep_other, wrong_path, fail_close;
static ir_u32 last_carrier, sent[1024], features=0x102;
static ir_size_t sent_bytes;
static long slept_us;
int open(const char*p,int flags,...) {
    opens++;
    if(!eq(p,"/dev/lirc0")){wrong_path=1;*__errno()=2;return -1;}
    CHECK(flags==(1|02000000),"O_WRONLY|O_CLOEXEC required");
    if(fail_open){*__errno()=13;return -1;}return 99;
}
int __open_2(const char*p,int f){return open(p,f);}
int close(int fd){CHECK(fd==99,"close only owned LIRC fd");closes++;if(fail_close){*__errno()=9;return -1;}return 0;}
int ioctl(int fd,unsigned long cmd,...) {
    va_list a;va_start(a,cmd);ir_u32 *p=va_arg(a,ir_u32*);va_end(a);
    CHECK(fd==99,"ioctl owned LIRC fd");ioctls++;
    if(fail_ioctl==ioctls){*__errno()=25;return -1;}
    if(cmd==0x80046900UL)*p=features;
    else if(cmd==0x40046911UL)CHECK(*p==2,"pulse mode");
    else if(cmd==0x40046913UL)last_carrier=*p;
    else fail("unknown ioctl (legacy protocol escaped)");
    return 0;
}
long write(int fd,const void*p,ir_size_t n) {
    CHECK(fd==99,"write owned LIRC fd");writes++;
    if(fail_write){*__errno()=5;return -1;}
    CHECK(n<=sizeof sent && n%4==0 && (n/4)%2==1,"LIRC odd pulse buffer");
    sent_bytes=n;for(ir_size_t i=0;i<n/4;i++)sent[i]=((const ir_u32*)p)[i];
    return short_write?(long)n-4:(long)n;
}
int nanosleep(const struct ir_timespec*r,struct ir_timespec*remaining) {
    sleeps++;
    if(sleep_other){*__errno()=5;return -1;}
    if(sleep_eintr){sleep_eintr=0;remaining->tv_sec=r->tv_sec;remaining->tv_nsec=r->tv_nsec/2;*__errno()=4;return -1;}
    slept_us+=r->tv_sec*1000000+r->tv_nsec/1000;return 0;
}
int sched_yield(void){return 0;}
static void reset(void){opens=closes=writes=ioctls=sleeps=0;fail_open=fail_ioctl=fail_write=short_write=sleep_eintr=sleep_other=wrong_path=fail_close=0;features=0x102;sent_bytes=0;slept_us=0;}
static void run(void) {
    void*h=dlopen("consumerir.qcom.so",2);
    if(!h){print(dlerror());fail("module load");}
    struct hw_module*m=dlsym(h,"HMI");
    CHECK(m&&m->tag==0x48574d54&&eq(m->id,"consumerir"),"AOSP module ABI");
    CHECK(m->module_api_version==0x100&&m->hal_api_version==0x100,"module API versions");
    struct hw_device *base=0;
    CHECK(m->methods->open(m,"transmitter",&base)==0&&base,"HAL open");
    struct ir_device*d=(struct ir_device*)base;
    CHECK(base->tag==0x48574454&&base->version==0&&base->module==m,"device common ABI");
    for(unsigned i=0;i<5;i++)CHECK(d->reserved[i]==0,"reserved methods must be null");
    int odd[]={9000,4500,560};reset();
    CHECK(d->transmit(d,38000,odd,3)==0,"valid signal must reach LIRC (stock legacy negative control)");
    struct hw_device *invalid=0;
    CHECK(m->methods->open(m,"wrong-id",&invalid)==-22,"invalid HAL device id");
    CHECK(m->methods->open(m,0,&invalid)==-22,"null HAL device id");
    CHECK(m->methods->open(m,"transmitter",0)==-22,"null HAL output");
    CHECK(!wrong_path&&opens==1&&closes==1&&writes==1&&last_carrier==38000,"LIRC path and carrier");
    CHECK(sent_bytes==12&&sent[0]==9000&&sent[1]==4500&&sent[2]==560,"unmodified microsecond durations");
    int even[]={9000,4500,560,10000};reset();
    CHECK(d->transmit(d,38000,even,4)==0&&sent_bytes==12&&sent[2]==560&&slept_us==10000,"trailing space preserved as delay");
    reset();sleep_eintr=1;
    CHECK(d->transmit(d,38000,even,4)==0&&sleeps==2&&slept_us==5000,"trailing delay resumes EINTR remainder");
    int long_tail[]={560,1500000};reset();sleep_eintr=1;
    CHECK(d->transmit(d,38000,long_tail,2)==0&&sleeps==2&&slept_us==1250000,"EINTR preserves tv_sec as well as tv_nsec");
    print("odd pattern / real HAL ABI / native LIRC sequence PASS\n");
    int bad[]={560,0,560};reset();CHECK(d->transmit(d,38000,bad,3)==-22&&opens==0,"zero rejected before I/O");
    bad[1]=-1;CHECK(d->transmit(d,38000,bad,3)==-22&&opens==0,"negative rejected before I/O");
    CHECK(d->transmit(d,0,odd,3)==-22&&opens==0,"carrier zero rejected");
    CHECK(d->transmit(d,38001,odd,3)==-22&&opens==0,"unadvertised carrier rejected");
    CHECK(d->transmit(d,38000,0,3)==-22&&opens==0,"null rejected");
    CHECK(d->transmit(d,38000,odd,0)==-22&&opens==0,"empty rejected");
    CHECK(d->transmit(d,38000,odd,1026)==-7&&opens==0,"oversized pattern rejected before dereference");
    int quantized_zero[]={1};CHECK(d->transmit(d,38000,quantized_zero,1)==-22&&opens==0,"zero-cycle signal rejected");
    int overflow[]={80000};CHECK(d->transmit(d,56000,overflow,1)==-22&&opens==0,"kernel 32-bit duration multiplication overflow rejected");
    int too_long[]={100000,100000,100000,100000,100001};CHECK(d->transmit(d,30000,too_long,5)==-22&&opens==0,"LIRC 500ms duration bound");
    print("even pattern / tail timing / invalid input / target kernel limits PASS\n");
    reset();fail_open=1;CHECK(d->transmit(d,38000,odd,3)==-13&&closes==0&&writes==0,"EACCES propagated");
    reset();fail_ioctl=1;CHECK(d->transmit(d,38000,odd,3)==-25&&closes==1&&writes==0,"ENOTTY propagated");
    reset();fail_ioctl=2;CHECK(d->transmit(d,38000,odd,3)==-25&&closes==1&&writes==0,"mode ENOTTY propagated");
    reset();fail_ioctl=3;CHECK(d->transmit(d,38000,odd,3)==-25&&closes==1&&writes==0,"carrier ENOTTY propagated");
    reset();features=2;CHECK(d->transmit(d,38000,odd,3)==-95&&closes==1&&writes==0,"missing carrier capability rejected");
    reset();fail_write=1;CHECK(d->transmit(d,38000,odd,3)==-5&&writes==1&&closes==1,"write EIO propagated");
    reset();short_write=1;CHECK(d->transmit(d,38000,odd,3)==-5&&writes==1&&closes==1,"partial transmission not retried");
    reset();fail_close=1;CHECK(d->transmit(d,38000,odd,3)==-9&&closes==1,"close error propagated");
    reset();fail_close=1;fail_ioctl=3;CHECK(d->transmit(d,38000,odd,3)==-25&&closes==1,"primary ioctl errno survives close failure");
    reset();sleep_other=1;CHECK(d->transmit(d,38000,even,4)==-5&&sleeps==1&&closes==1,"non-EINTR delay error propagated");
    print("device errors / missing capabilities / short-write fails closed PASS\n");
    struct ir_range ranges[6];CHECK(d->get_num_carrier_freqs(d)==6&&d->get_carrier_freqs(d,6,ranges)==6,"range count");
    CHECK(ranges[0].min==30000&&ranges[5].max==56000,"stock advertised frequencies");
    const int expected[]={30000,33000,36000,38000,40000,56000};
    for(unsigned i=0;i<6;i++){
        CHECK(ranges[i].min==expected[i]&&ranges[i].max==expected[i],"exact original frequency ranges");
        reset();CHECK(d->transmit(d,expected[i],odd,3)==0&&last_carrier==(ir_u32)expected[i],"all six carriers passed to driver");
    }
    int longest[1024];for(unsigned i=0;i<1024;i++)longest[i]=100;
    reset();CHECK(d->transmit(d,30000,longest,1024)==0&&sent_bytes==1023*4&&slept_us==100,"maximum input count with final off gap");
    CHECK(d->get_carrier_freqs(d,0,0)==0&&d->get_carrier_freqs(d,1,0)==-22,"range argument validation");
    CHECK(base->close(base)==0,"HAL close");print("IR_ANDROID_EXACT_CANDIDATE_BOUNDARY_TESTS_PASS\n");raw(94,0,0,0);
}
void _start(void){run();}

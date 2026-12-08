/* Real Bionic pthreads + real candidate HAL; only device/sleep boundaries mocked. */
#include "../ir_hal_abi.h"
#include <stdarg.h>
extern void *dlopen(const char *,int);extern void *dlsym(void *,const char *);
extern int *__errno(void);extern int pthread_create(unsigned long *,const void *,void *(*)(void *),void *);
extern int pthread_join(unsigned long,void **);
static long raw(long nr,long a,long b,long c){register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=nr;__asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;}
static void print(const char*s){unsigned long n=0;while(s[n])n++;raw(64,1,(long)s,n);}
static void check_at(int yes,int line){if(!yes){char digits[4]={'0'+line/100,'0'+(line/10)%10,'0'+line%10,0};print("CONCURRENCY_ASSERT_FAILED line=");print(digits);print("\n");raw(94,90,0,0);}}
#define check(yes) check_at((yes),__LINE__)
static int opens,closes,writes,active,tail_entered,release_tail,second_started,lock_yields,carrier,first_result,second_result;
static struct ir_device *device;
static int eq(const char*a,const char*b){while(*a&&*a==*b){a++;b++;}return *a==*b;}
static long result(long v){if(v<0&&v>=-4095){*__errno()=-v;return -1;}return v;}
int open(const char*p,int flags,...){if(!eq(p,"/dev/lirc0"))return result(raw(56,-100,(long)p,flags));check(flags==(1|02000000));check(__atomic_exchange_n(&active,1,__ATOMIC_ACQ_REL)==0);__atomic_add_fetch(&opens,1,__ATOMIC_RELEASE);return 99;}
int __open_2(const char*p,int flags){return open(p,flags);}
int close(int fd){if(fd!=99)return result(raw(57,fd,0,0));check(__atomic_load_n(&active,__ATOMIC_ACQUIRE));__atomic_add_fetch(&closes,1,__ATOMIC_RELEASE);__atomic_store_n(&active,0,__ATOMIC_RELEASE);return 0;}
int ioctl(int fd,unsigned long req,...){check(fd==99&&active);va_list a;va_start(a,req);ir_u32 *v=va_arg(a,ir_u32*);va_end(a);if(req==0x80046900UL)*v=0x102;else if(req==0x40046911UL)check(*v==2);else if(req==0x40046913UL)carrier=*v;else check(0);return 0;}
long write(int fd,const void*p,ir_size_t n){check(fd==99&&active&&n==12);const int *v=p;if(carrier==38000)check(v[0]==9000&&v[1]==4500&&v[2]==560);else check(carrier==56000&&v[0]==560&&v[1]==560&&v[2]==560);__atomic_add_fetch(&writes,1,__ATOMIC_RELEASE);return n;}
int nanosleep(const struct ir_timespec*r,struct ir_timespec*remain){(void)remain;check(r->tv_sec==0&&r->tv_nsec==100000000&&carrier==38000&&active);__atomic_store_n(&tail_entered,1,__ATOMIC_RELEASE);while(!__atomic_load_n(&release_tail,__ATOMIC_ACQUIRE))raw(124,0,0,0);return 0;}
int sched_yield(void){__atomic_add_fetch(&lock_yields,1,__ATOMIC_RELEASE);return raw(124,0,0,0);}
static void *first(void *unused){(void)unused;int p[]={9000,4500,560,100000};first_result=device->transmit(device,38000,p,4);return 0;}
static void *second(void *unused){(void)unused;int p[]={560,560,560};__atomic_store_n(&second_started,1,__ATOMIC_RELEASE);second_result=device->transmit(device,56000,p,3);return 0;}
void _start(void){void*h=dlopen("consumerir.qcom.so",2);check(h!=0);struct hw_module*m=dlsym(h,"HMI");check(m&&m->methods);struct hw_device*base=0;check(m->methods->open(m,"transmitter",&base)==0&&base);device=(struct ir_device*)base;
 unsigned long t1,t2;check(pthread_create(&t1,0,first,0)==0);while(!__atomic_load_n(&tail_entered,__ATOMIC_ACQUIRE))raw(124,0,0,0);
 check(pthread_create(&t2,0,second,0)==0);while(!__atomic_load_n(&second_started,__ATOMIC_ACQUIRE)||__atomic_load_n(&lock_yields,__ATOMIC_ACQUIRE)<100)raw(124,0,0,0);
 check(__atomic_load_n(&opens,__ATOMIC_ACQUIRE)==1&&__atomic_load_n(&writes,__ATOMIC_ACQUIRE)==1&&__atomic_load_n(&closes,__ATOMIC_ACQUIRE)==0&&carrier==38000);
 print("FIRST_TAIL_GAP_BLOCKS_SECOND_TRANSACTION_PASS\n");__atomic_store_n(&release_tail,1,__ATOMIC_RELEASE);
 check(pthread_join(t1,0)==0&&pthread_join(t2,0)==0);check(first_result==0&&second_result==0&&opens==2&&writes==2&&closes==2&&active==0&&carrier==56000);
 check(base->close(base)==0);print("REAL_BIONIC_PTHREAD_TWO_CARRIERS_NO_INTERLEAVING_PASS\n");raw(94,0,0,0);
}

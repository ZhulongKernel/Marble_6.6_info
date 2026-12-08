/* SPDX-License-Identifier: Apache-2.0
 * Offline candidate for the audited Marble 6.6 ir-spi/rc-core driver.
 * Uses native LIRC pulse durations, never the incompatible legacy raw SPI ABI.
 */
#include "ir_hal_abi.h"
extern int open(const char *, int, ...);
extern int ioctl(int, unsigned long, ...);
extern long write(int, const void *, ir_size_t);
extern int close(int);
extern int *__errno(void);
extern void *calloc(ir_size_t, ir_size_t);
extern void free(void *);
extern int nanosleep(const struct ir_timespec *, struct ir_timespec *);
extern int sched_yield(void);

static const int carriers[]={30000,33000,36000,38000,40000,56000};
static int tx_busy;
static int eq(const char*a,const char*b) {
    if(!a||!b)return 0;
    while(*a&&*a==*b){a++;b++;}return *a==*b;
}
static int range_count(struct ir_device*d){return d?6:-22;}
static int ranges(struct ir_device*d,ir_size_t n,struct ir_range*r) {
    if(!d||(!r&&n))return -22;
    if(n>6)n=6;
    for(ir_size_t i=0;i<n;i++)r[i]=(struct ir_range){carriers[i],carriers[i]};
    return (int)n;
}
static int transmit(struct ir_device*d,int carrier,const int*p,int n) {
    if(!d||!p||n<=0)return -22;
    if(n>1024)return -7;
    int supported=0;
    for(unsigned i=0;i<6;i++)if(carrier==carriers[i])supported=1;
    if(!supported)return -22;
    int count=(n&1)?n:n-1;
    unsigned long total=0,periods_total=0;
    for(int i=0;i<n;i++) {
        if(p[i]<=0)return -22;
        total+=(unsigned)p[i];
        if(total>2000000)return -22;
        if(i<count) {
            unsigned long product=(unsigned long)p[i]*(unsigned)carrier;
            /* Audited kernel uses u32 multiply and DIV_ROUND_CLOSEST. */
            if(product>0xffffffffUL-500000UL)return -22;
            unsigned long periods=(product+500000)/1000000;
            if(!periods)return -22;
            periods_total+=periods;
        }
    }
    unsigned long trailing=(n&1)?0:(unsigned)p[n-1];
    if(total-trailing>500000||periods_total>=32768)return -22;
    /* One carrier+write transaction within the HAL's process. */
    while(__atomic_exchange_n(&tx_busy,1,__ATOMIC_ACQUIRE))sched_yield();
    int fd=open("/dev/lirc0",1|02000000);
    int result=0;
    if(fd<0){result=-*__errno();goto unlock;}
    ir_u32 features=0,mode=2,freq=(unsigned)carrier;
    if(ioctl(fd,0x80046900UL,&features)<0){result=-*__errno();goto out;}
    if((features&0x102)!=0x102){result=-95;goto out;}
    if(ioctl(fd,0x40046911UL,&mode)<0||ioctl(fd,0x40046913UL,&freq)<0) {
        result=-*__errno();goto out;
    }
    ir_size_t bytes=(ir_size_t)count*sizeof(*p);
    long sent=write(fd,p,bytes);
    /* Never retry a partial/error write: that can duplicate an emitted prefix. */
    if(sent<0)result=-*__errno();
    else if((ir_size_t)sent!=bytes)result=-5;
    if(!result&&trailing) {
        struct ir_timespec delay={(long)(trailing/1000000),(long)(trailing%1000000)*1000},remaining;
        while(nanosleep(&delay,&remaining)<0) {
            if(*__errno()!=4){result=-*__errno();break;}
            delay=remaining;
        }
    }
out:
    if(close(fd)<0&&!result)result=-*__errno();
unlock:
    __atomic_store_n(&tx_busy,0,__ATOMIC_RELEASE);
    return result;
}
static int finish(struct hw_device*d){if(!d)return -22;free(d);return 0;}
static int create(const struct hw_module*m,const char*id,struct hw_device**out) {
    if(!m||!out||!eq(id,"transmitter"))return -22;
    *out=0;
    struct ir_device*d=calloc(1,sizeof(*d));
    if(!d)return -12;
    d->common.tag=0x48574454;
    d->common.module=(struct hw_module*)m;
    d->common.close=finish;
    d->transmit=transmit;
    d->get_num_carrier_freqs=range_count;
    d->get_carrier_freqs=ranges;
    *out=&d->common;
    return 0;
}
static struct hw_methods methods={create};
__attribute__((visibility("default"))) struct hw_module HMI={
    .tag=0x48574d54,.module_api_version=0x100,.hal_api_version=0x100,
    .id="consumerir",.name="Marble native LIRC consumer IR (offline candidate)",
    .author="Marble compatibility work",.methods=&methods,
};

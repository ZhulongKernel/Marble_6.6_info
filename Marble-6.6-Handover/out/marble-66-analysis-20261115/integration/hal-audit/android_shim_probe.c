/* Freestanding Android linker smoke test: mocks syscalls, never touches hardware. */
static int error_value, seen;
int *__errno(void) { return &error_value; }
long readlink(const char *path, char *out, unsigned long size) {
    const char *s="/dev/xiaomi-touch"; unsigned long i=0;
    (void)path;
    while(s[i] && i<size) { out[i]=s[i]; i++; }
    return (long)i;
}
long syscall(long number, ...) {
    __builtin_va_list ap; int fd; unsigned int cmd; int *arg;
    __builtin_va_start(ap,number);
    fd=__builtin_va_arg(ap,int); cmd=__builtin_va_arg(ap,unsigned int);
    arg=__builtin_va_arg(ap,int *); __builtin_va_end(ap);
    if(number==29 && fd==42 && cmd==0x40085400U && arg[0]==1 && arg[1]==1) seen=1;
    return 0;
}
extern int ioctl(int,unsigned int,void *);
#ifdef VERIFY_RELRO
extern const unsigned char __ehdr_start[];
static long raw(long nr, long a, long b, long c, long d) {
    register long x0 __asm__("x0")=a, x1 __asm__("x1")=b;
    register long x2 __asm__("x2")=c, x3 __asm__("x3")=d;
    register long x8 __asm__("x8")=nr;
    __asm__ volatile("svc 0" : "+r"(x0) : "r"(x1),"r"(x2),"r"(x3),"r"(x8) : "memory");
    return x0;
}
static unsigned long hex(const char **s) {
    unsigned long v=0; char c;
    while((c=**s)) {
        unsigned int n=(c>='0'&&c<='9')?c-'0':(c>='a'&&c<='f')?c-'a'+10:99;
        if(n==99) break; v=v*16+n; (*s)++;
    }
    return v;
}
static int check_relro(void) {
    const unsigned char *base=__ehdr_start;
    unsigned long phoff=*(const unsigned long *)(base+32), address=0;
    unsigned short count=*(const unsigned short *)(base+56);
    static char maps[65536]; long fd, n; const char *p,*line;
    for(unsigned int i=0;i<count;i++) {
        const unsigned char *ph=base+phoff+i*56;
        if(*(const unsigned int *)ph==2) address=(unsigned long)base+*(const unsigned long *)(ph+16);
    }
    fd=raw(56,-100,(long)"/proc/self/maps",0,0);
    if(fd<0) return 80;
    n=raw(63,fd,(long)maps,sizeof(maps)-1,0); raw(57,fd,0,0,0);
    if(n<=0) return 81; maps[n]=0; p=maps;
    while(*p) {
        line=p; unsigned long lo=hex(&p); if(*p++!='-') return 82;
        unsigned long hi=hex(&p); if(*p++!=' ') return 83;
        if(lo<=address && address<hi) {
            int writable=p[1]=='w'; const char *end=p;
            while(*end&&*end!='\n')end++;
            raw(64,1,(long)line,end-line+1,0);
            return writable?72:0;
        }
        while(*p&&*p!='\n')p++; if(*p)p++;
    }
    return 84;
}
#endif
void _start(void) {
    int arg[3]={0,14,1}; int r=ioctl(42,0x5400,arg);
    long result=(r==0 && seen)?0:71;
#ifdef VERIFY_RELRO
    if(!result) result=check_relro();
#endif
    register long status __asm__("x0")=result;
    register long nr __asm__("x8")=94;
    __asm__ volatile("svc 0" : : "r"(status), "r"(nr) : "memory");
    __builtin_unreachable();
}

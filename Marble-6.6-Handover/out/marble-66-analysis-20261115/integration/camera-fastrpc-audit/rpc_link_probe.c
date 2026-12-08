extern void *dlopen(const char *,int);
extern char *dlerror(void);
extern void *dlsym(void *,const char *);
extern int *__errno(void);
extern int ioctl(int,unsigned long,...);
extern int pipe(int *);
extern long read(int,void *,unsigned long);
extern long write(int,const void *,unsigned long);
struct handle {void *fd_begin,*fd_end,*fd_cap,*int_begin,*int_end,*int_cap;};
static long raw(long nr,long a,long b,long c) {
 register long x0 __asm__("x0")=a,x1 __asm__("x1")=b,x2 __asm__("x2")=c,x8 __asm__("x8")=nr;
 __asm__ volatile("svc 0":"+r"(x0):"r"(x1),"r"(x2),"r"(x8):"memory");return x0;
}
static void print(const char *s){unsigned long n=0;while(s[n])++n;raw(64,1,(long)s,n);}
void _start(void) {
#ifdef RPC_TEST_NAME
 const char *names[]={RPC_TEST_NAME};
#else
 const char *names[]={"libadsprpc.so","libcdsprpc.so","libsdsprpc.so"};
#endif
 for(unsigned int i=0;i<sizeof(names)/sizeof(names[0]);i++) {
  if(!dlopen(names[i],2)) {print(names[i]);print(": ");print(dlerror());print("\n");raw(94,71,0,0);}
  print(names[i]);print(" RTLD_NOW PASS\n");
 }
 void *heap=dlopen("libmrpc_heap.so",2);
 int (*DmabufSetName)(void *,unsigned int,const char *)=heap?dlsym(heap,"DmabufSetName"):0;
 if(!DmabufSetName)raw(94,81,0,0);
 int direct=ioctl(-1,0x40086201UL,"rpc-negative");int direct_errno=*__errno();
 int bridge=DmabufSetName((void *)1,(unsigned int)-1,"rpc-negative");int bridge_errno=*__errno();
 if(direct!=-1 || bridge!=direct || bridge_errno!=direct_errno)raw(94,72,0,0);
 print("private bridge preserves actual Android ioctl failure/errno under QEMU PASS\n");
 void *common=dlopen("android.hardware.common-V2-ndk.so",2);
 if(!common)raw(94,73,0,0);
 typedef int (*wr)(const struct handle *,void *);
 typedef int (*rd)(struct handle *,const void *);
 wr write_handle=(wr)dlsym(common,"_ZNK4aidl7android8hardware6common12NativeHandle13writeToParcelEP7AParcel");
 rd read_handle=(rd)dlsym(common,"_ZN4aidl7android8hardware6common12NativeHandle14readFromParcelEPK7AParcel");
 if(!write_handle || !read_handle)raw(94,74,0,0);
 void *binderlib=dlopen("libbinder_ndk.so",2);
 void *(*AParcel_create)(void)=binderlib?dlsym(binderlib,"AParcel_create"):0;
 int (*AParcel_getDataPosition)(const void *)=binderlib?dlsym(binderlib,"AParcel_getDataPosition"):0;
 int (*AParcel_setDataPosition)(void *,int)=binderlib?dlsym(binderlib,"AParcel_setDataPosition"):0;
 if(!AParcel_create || !AParcel_getDataPosition || !AParcel_setDataPosition)raw(94,82,0,0);
 print("creating local Parcel\n");void *parcel=AParcel_create();
 if(!parcel)raw(94,75,0,0);
 print("created local Parcel\n");
 int ints[3]={-7,0,12345};
 struct handle in={0,0,0,ints,ints+3,ints+3},out={0};
 int position=AParcel_getDataPosition(parcel);
 print("writing local NativeHandle\n");
 if(write_handle(&in,parcel) || AParcel_setDataPosition(parcel,position))raw(94,77,0,0);
 print("reading local NativeHandle\n");if(read_handle(&out,parcel))raw(94,77,0,0);
 if(out.fd_begin || out.fd_end || (int *)out.int_end-(int *)out.int_begin!=3)raw(94,78,0,0);
 int *values=out.int_begin;
 if(values[0]!=-7 || values[1]!=0 || values[2]!=12345)raw(94,79,0,0);
 print("stock CommonV2 NativeHandle Parcel empty-fds+3-ints roundtrip PASS (nonempty fd needs Binder driver)\n");raw(94,0,0,0);
}

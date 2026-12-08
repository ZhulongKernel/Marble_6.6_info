#define _GNU_SOURCE
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <stdarg.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>
#include <dlfcn.h>
#include <sys/wait.h>
#include <signal.h>
#include <link.h>
typedef int (*open_fn)(const char*,int,...);
static int backend(const char*,int,...);
open_fn sdm_open __asm__("_ZN3sdm3Sys5open_E")=backend;
int *__errno(void){return &errno;}
static void (*cfi)(uint64_t,void*,void*);
void __cfi_slowpath(uint64_t id,void*p){assert(id==UINT64_C(0x240acecfb1b2bc95));if(p==(void*)backend)return;assert(cfi);cfi(id,p,0);}
static const char*orig_b="/sys/class/mi_display/disp-DSI-0/brightness_clone";
static const char*orig_m="/sys/class/mi_display/disp-DSI-0/max_brightness_clone";
static const char*std_b="/sys/class/backlight/panel0-backlight/brightness";
static const char*std_m="/sys/class/backlight/panel0-backlight/max_brightness";
static char dir[256];static int orig_exists=0,orig_error=0,fallback_error=0,calls=0;static const char*last_path;static int last_flags;static unsigned last_mode;
static int backend(const char*p,int flags,...){
 va_list ap;va_start(ap,flags);unsigned mode=va_arg(ap,unsigned);va_end(ap);
 ++calls;last_path=p;last_flags=flags;last_mode=mode;
 int is_orig=!strcmp(p,orig_b)||!strcmp(p,orig_m),is_std=!strcmp(p,std_b)||!strcmp(p,std_m);char real[320];
 if(is_orig && orig_error){errno=orig_error;return -1;}
 if(is_orig && !orig_exists){errno=ENOENT;return -1;}
 if(is_std && fallback_error){errno=fallback_error;return -1;}
 const char*base=!strcmp(p,orig_b)?"clone":!strcmp(p,orig_m)?"clone_max":!strcmp(p,std_b)?"standard":!strcmp(p,std_m)?"standard_max":"other";
 snprintf(real,sizeof real,"%s/%s",dir,base);return open(real,flags,mode);
}
static void fill(const char*n,const char*v){char p[320];snprintf(p,sizeof p,"%s/%s",dir,n);int fd=open(p,O_CREAT|O_TRUNC|O_WRONLY,0600);assert(fd>=0);assert(write(fd,v,strlen(v))==(ssize_t)strlen(v));close(fd);}
static int value(const char*n){char p[320],s[64]={0};snprintf(p,sizeof p,"%s/%s",dir,n);int fd=open(p,O_RDONLY);assert(fd>=0);assert(read(fd,s,sizeof(s)-1)>0);close(fd);return atoi(s);}
/* This model preserves the original branches at b8f5c/b8f60/b91c0,
 * cached clone level at object+858, and DisplayBuiltIn rounding at70dbc..dd8.
 * ftruncate models sysfs numeric writes using regular-file fixtures.
 * ftruncate models sysfs numeric writes using regular-file fixtures.
 * It is not a claim of executing the original proprietary HAL function. */
static int cached=-1;
static int set_level(int level){
 char s[32];int fd,n;
 if(level==0){fd=sdm_open(std_b,O_RDWR,0u);if(fd<0)return 8;n=snprintf(s,sizeof s,"%d",0);if(ftruncate(fd,0)<0 || pwrite(fd,s,n,0)<=0){close(fd);return 11;}close(fd);}
 fd=sdm_open(orig_b,O_RDWR,0u);if(fd<0)return 8;
 if(cached!=level){n=snprintf(s,sizeof s,"%d",level);if(ftruncate(fd,0)<0 || pwrite(fd,s,n,0)<=0){close(fd);return 11;}cached=level;}close(fd);return 0;
}
static int max_level(void){char b[64]={0};int fd=sdm_open(orig_m,O_RDONLY,0u);if(fd<0)return 255;assert(pread(fd,b,sizeof(b)-1,0)>0);close(fd);return atoi(b);}
static int from_normalized(float f,int max){if(f==-1.f)return 0;if(f<0.f||f>1.f)return -7;float x=1.f+(max-1.f)*f;return (int)((double)x+0.5);}
int main(int argc,char**argv){
 assert(argc==2);strcpy(dir,"/tmp/marble-bl-model-XXXXXX");assert(mkdtemp(dir));fill("standard","0000");fill("standard_max","4095");fill("clone","0000");fill("clone_max","1023");fill("other","17");
 void*h=dlopen(argv[1],RTLD_NOW|RTLD_LOCAL);if(!h){puts(dlerror());return 2;}cfi=dlsym(h,"__cfi_check");assert(cfi);void*wrapper=dlsym(h,"marble_sdm_open_compat");assert(wrapper && (void*)sdm_open==wrapper);
 cfi(UINT64_C(0x240acecfb1b2bc95),wrapper,0);
 int child=fork();assert(child>=0);if(!child){cfi(UINT64_C(0x240acecfb1b2bc94),wrapper,0);_exit(90);}int status;waitpid(child,&status,0);assert(WIFSIGNALED(status)&&(WTERMSIG(status)==SIGTRAP||WTERMSIG(status)==SIGILL));
 // Exercise the actual init_array twice; installation must remain idempotent.
 struct link_map*lm=0;assert(dlinfo(h,RTLD_DI_LINKMAP,&lm)==0);uintptr_t init=0;size_t initbytes=0;
 for(ElfW(Dyn)*d=lm->l_ld;d->d_tag!=DT_NULL;d++){if(d->d_tag==DT_INIT_ARRAY)init=lm->l_addr+d->d_un.d_ptr;if(d->d_tag==DT_INIT_ARRAYSZ)initbytes=d->d_un.d_val;}
 assert(init&&initbytes==sizeof(void*));void(**ctors)(void)=(void*)init;ctors[0]();ctors[0]();assert((void*)sdm_open==wrapper);
 assert(dlclose(h)==0);void*still=dlopen(argv[1],RTLD_NOW|RTLD_NOLOAD);assert(still);assert(dlclose(still)==0);
 int probe=sdm_open(orig_m,O_RDONLY,0u);assert(probe>=0);close(probe);
 h=dlopen(argv[1],RTLD_NOW|RTLD_LOCAL);assert(h&&dlsym(h,"marble_sdm_open_compat")==wrapper);assert((void*)sdm_open==wrapper);
 // Missing OEM pair: read real max, retain normalization and repeated changes.
 assert(max_level()==4095);assert(from_normalized(0,4095)==1);assert(from_normalized(1,4095)==4095);assert(from_normalized(.25f,4095)==1025);assert(from_normalized(-1,4095)==0);assert(from_normalized(1.1f,4095)==-7);
 int seq[]={307,1024,25,4095,1,0,307,307,2000};for(unsigned i=0;i<sizeof(seq)/sizeof(*seq);i++){assert(set_level(seq[i])==0);assert(value("standard")==seq[i]);}assert(value("clone")==0);
 // Original pair exists: retain exact original max/path; no unconditional alias.
 orig_exists=1;cached=-1;fill("standard","0777");assert(max_level()==1023);assert(set_level(600)==0);assert(value("clone")==600);assert(value("standard")==777);assert(set_level(0)==0);assert(value("clone")==0&&value("standard")==0);
 // Permission/I/O errors on OEM node must not trigger fallback.
 int errors[]={EACCES,EIO};for(unsigned ei=0;ei<2;ei++){int e=errors[ei];orig_error=e;int before=calls;assert(sdm_open(orig_b,O_RDWR,0u)==-1&&errno==e);assert(calls==before+1);before=calls;assert(max_level()==255);assert(calls==before+1);}orig_error=0;
 orig_exists=0;fallback_error=EIO;int before=calls;assert(sdm_open(orig_b,O_RDWR,0u)==-1&&errno==EIO);assert(calls==before+2);fallback_error=0;
 // Foreign panels and unrelated paths are never redirected; flags/mode survive.
 before=calls;int fd=sdm_open("/sys/class/mi_display/disp-DSI-1/brightness_clone",O_RDONLY,0u);assert(fd>=0&&calls==before+1);close(fd);
 before=calls;fd=sdm_open("/unrelated/file",O_CREAT|O_RDWR,0640u);assert(fd>=0&&calls==before+1&&last_flags==(O_CREAT|O_RDWR)&&last_mode==0640);close(fd);
 // A failed max read retains original default255; standard node missing fails.
 orig_error=ENOENT;fallback_error=ENOENT;assert(max_level()==255);assert(set_level(90)==8);orig_error=fallback_error=0;
 printf("{\"status\":\"PASS\",\"architecture\":\"aarch64\",\"production_code_and_cfi_executed\":true,\"original_HAL_model_not_original_binary_execution\":true,\"paired_fallback\":true,\"original_node_preserved\":true,\"errno_only_ENOENT\":true,\"repeat_and_zero_resume\":true,\"cfi_wrong_type_rejected\":true,\"nodelete_unload_reload\":true,\"repeated_constructor_idempotent\":true,\"backend_calls\":%d}\n",calls);
 return 0;
}

/* Streaming ZIP32 writer for local Recovery backup. No network or device writes. */
#define _FILE_OFFSET_BITS 64
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/stat.h>
typedef struct { char *name; uint32_t crc,size,offset; } entry;
static uint32_t table[256];
static void crc_init(void){for(unsigned i=0;i<256;i++){uint32_t c=i;for(int j=0;j<8;j++)c=(c>>1)^((c&1)?0xedb88320U:0);table[i]=c;}}
static void w16(FILE*f,uint16_t x){if(fputc(x&255,f)==EOF||fputc(x>>8,f)==EOF){perror("write");exit(1);}}
static void w32(FILE*f,uint32_t x){w16(f,x&65535);w16(f,x>>16);}
static uint32_t pos(FILE*f){off_t n=ftello(f);if(n<0||(uint64_t)n>0xffffffffU){fprintf(stderr,"ZIP32 limit\n");exit(1);}return (uint32_t)n;}
static void copybytes(FILE*out,FILE*in,entry*e){unsigned char b[131072];uint64_t size=0;uint32_t crc=0xffffffffU;for(;;){size_t n=fread(b,1,sizeof(b),in);if(n){size+=n;if(size>0xffffffffU){fprintf(stderr,"entry too large\n");exit(1);}for(size_t j=0;j<n;j++)crc=table[(crc^b[j])&255]^(crc>>8);if(fwrite(b,1,n,out)!=n){perror("write");exit(1);}}if(n<sizeof(b)){if(ferror(in)){perror("read");exit(1);}break;}}e->size=(uint32_t)size;e->crc=crc^0xffffffffU;}
int main(int argc,char**argv){
 if(argc<4||((argc-2)%2)){fprintf(stderr,"usage: zipstore output source archive-name [source archive-name]...\n");return 2;}
 int count=(argc-2)/2;if(count>64)return 2;entry *es=calloc(count,sizeof(*es));if(!es)return 1;
 int fd=open(argv[1],O_WRONLY|O_CREAT|O_EXCL|O_CLOEXEC,0600);if(fd<0){perror("create");return 1;}FILE*out=fdopen(fd,"wb");if(!out){perror("fdopen");return 1;}crc_init();
 for(int i=0;i<count;i++){
  const char*src=argv[2+i*2];char*n=argv[3+i*2];size_t len=strlen(n);
  if(!len||len>255||*n=='/'||strstr(n,"..")||strchr(n,'\\')){fprintf(stderr,"invalid entry name\n");return 1;}
  for(int j=0;j<i;j++)if(!strcmp(es[j].name,n)){fprintf(stderr,"duplicate entry\n");return 1;}
  FILE*in=fopen(src,"rb");if(!in){perror("open input");return 1;}es[i].name=n;es[i].offset=pos(out);
  w32(out,0x04034b50);w16(out,20);w16(out,8);w16(out,0);w16(out,0);w16(out,0);w32(out,0);w32(out,0);w32(out,0);w16(out,(uint16_t)len);w16(out,0);if(fwrite(n,1,len,out)!=len)return 1;
  copybytes(out,in,&es[i]);fclose(in);w32(out,0x08074b50);w32(out,es[i].crc);w32(out,es[i].size);w32(out,es[i].size);
 }
 uint32_t central=pos(out);
 for(int i=0;i<count;i++){entry*e=&es[i];size_t len=strlen(e->name);w32(out,0x02014b50);w16(out,0x0314);w16(out,20);w16(out,8);w16(out,0);w16(out,0);w16(out,0);w32(out,e->crc);w32(out,e->size);w32(out,e->size);w16(out,(uint16_t)len);w16(out,0);w16(out,0);w16(out,0);w16(out,0);w32(out,((!strcmp(e->name,"META-INF/com/google/android/update-binary") || !strcmp(e->name,"anykernel.sh") || !strncmp(e->name,"tools/",6)) ? 0100755U : 0100644U)<<16);w32(out,e->offset);if(fwrite(e->name,1,len,out)!=len)return 1;}
 uint32_t end=pos(out);w32(out,0x06054b50);w16(out,0);w16(out,0);w16(out,count);w16(out,count);w32(out,end-central);w32(out,central);w16(out,0);
 if(fflush(out)||fsync(fd)||fclose(out)){perror("finish");return 1;}free(es);return 0;
}

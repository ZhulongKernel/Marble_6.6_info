#include <assert.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
static int last_errno, calls, result, interrupts, seen_fd;
static unsigned long seen_request;
static char seen_name[32];
int *__errno(void) { return &last_errno; }
int ioctl(int fd, unsigned long request, ...) {
    va_list ap;
    va_start(ap, request);
    const char *name = va_arg(ap, const char *);
    va_end(ap);
    seen_fd = fd; seen_request = request;
    strcpy(seen_name, name); ++calls;
    if (interrupts) { --interrupts; last_errno=4; return -1; }
    last_errno = result == -1 ? 9 : 0;
    return result;
}
extern int DmabufSetName(void *, unsigned int, const char *);
int main(void) {
    last_errno=123;
    assert(DmabufSetName(0,5,"test")==-22 && calls==0 && last_errno==123);
    assert(DmabufSetName((void *)1,5,"")==0 && calls==1 && seen_name[0]==0);
    assert(DmabufSetName((void *)1,42,"rpc-buffer")==0);
    assert(seen_fd==42 && seen_request==0x40086201UL && !strcmp(seen_name,"rpc-buffer"));
    const char *long_name="abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    assert(DmabufSetName((void *)1,9,long_name)==0);
    assert(strlen(seen_name)==31 && !strncmp(seen_name,long_name,31));
    int before=calls; interrupts=2;
    assert(DmabufSetName((void *)1,9,"retry")==0 && calls==before+3);
    result=-1;before=calls;
    assert(DmabufSetName((void *)1,(unsigned int)-1,"badfd")==-1 && last_errno==9 && calls==before+1 && seen_fd==-1);
    result=17;
    assert(DmabufSetName((void *)1,9,"rawret")==17);
    puts("PASS null allocator, empty/name/truncation, exact ioctl/fd, EINTR retry, real errno/failure, raw return");
    return 0;
}

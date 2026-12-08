#include <assert.h>
#include <string.h>
#include <stdio.h>
#define SHIM_TEST
#include "touch_ioctl_shim.c"
int test_errno, last_mode, last_value, calls, result_code, path_failure;
unsigned int last_cmd;
const char *fd_path = "/dev/xiaomi-touch";
long readlink(const char *path, char *out, usize size) {
    assert(strcmp(path, "/proc/self/fd/42") == 0);
    if (path_failure) { test_errno = 13; return -1; }
    assert(size > strlen(fd_path)); memcpy(out, fd_path, strlen(fd_path));
    return (long)strlen(fd_path);
}
int test_forward(int fd, unsigned int cmd, void *arg) {
    int *v = arg; assert(fd == 42); calls++; last_cmd = cmd;
    if (cmd == 0x40085400U) { last_mode = v[0]; last_value = v[1]; }
    if (cmd == 0x80085401U && !result_code) v[1] = 1;
    if (result_code) test_errno = 5;
    return result_code;
}
int main(void) {
    int a[3] = {0,14,1};
    /* Original driver interprets this buffer as mode0,value14; never mode1,value1. */
    assert(!(a[0] == 1 && a[1] == 1));
    assert(ioctl(42,0x5400,a)==0 && last_mode==1 && last_value==1);
    a[1]=21; assert(ioctl(42,0x5400,a)==0 && last_mode==0);
    a[1]=14; assert(ioctl(42,0x5401,a)==0 && a[0]==1);
    a[0]=0; a[1]=9; calls=0;
    assert(ioctl(42,0x5400,a)==-1 && test_errno==95 && calls==0);
    assert(ioctl(42,0x5406,a)==-1 && test_errno==95 && calls==0);
    a[1]=14; a[0]=1; assert(ioctl(42,0x5400,a)==-1 && test_errno==22);
    a[0]=0; a[2]=2; assert(ioctl(42,0x5400,a)==-1 && test_errno==22);
    assert(ioctl(42,0x5400,0)==-1 && test_errno==14);
    a[2]=1; result_code=-1;
    assert(ioctl(42,0x5401,a)==-1 && test_errno==5 && a[0]==0);
    result_code=0; fd_path="/dev/other";
    assert(ioctl(42,0x5400,a)==0 && last_cmd==0x5400);
    path_failure=1; calls=0;
    assert(ioctl(42,0x5400,a)==-1 && test_errno==13 && calls==0);
    assert(ioctl(42,0x40085400,a)==0 && last_cmd==0x40085400);
    assert(ioctl(42,0x6702,0)==0 && last_cmd==0x6702);
    puts("PASS: translation, GET return, unsupported modes, fd scoping, fail-closed, native forwarding, errno");
}

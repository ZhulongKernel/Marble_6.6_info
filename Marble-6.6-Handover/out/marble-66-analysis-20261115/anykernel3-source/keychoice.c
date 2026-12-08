/* Recovery confirmation: volume up=yes, down=no; no event means abort. */
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/input.h>
#include <poll.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
int main(void){
 struct pollfd fds[128];int n=0;DIR*d=opendir("/dev/input");if(!d){perror("/dev/input");return 2;}struct dirent*e;
 while((e=readdir(d))!=NULL&&n<128){if(strncmp(e->d_name,"event",5))continue;char p[512];if(snprintf(p,sizeof(p),"/dev/input/%s",e->d_name)>=(int)sizeof(p))continue;int fd=open(p,O_RDONLY|O_NONBLOCK|O_CLOEXEC);if(fd>=0){fds[n].fd=fd;fds[n].events=POLLIN;fds[n].revents=0;n++;}}
 closedir(d);if(!n){fprintf(stderr,"No input event devices\n");return 2;}
 struct timespec end,now;clock_gettime(CLOCK_MONOTONIC,&end);end.tv_sec+=90;
 for(;;){clock_gettime(CLOCK_MONOTONIC,&now);long ms=(end.tv_sec-now.tv_sec)*1000+(end.tv_nsec-now.tv_nsec)/1000000;if(ms<=0){fprintf(stderr,"Choice timed out\n");return 2;}int ready=poll(fds,n,ms>90000?90000:(int)ms);if(ready<0){if(errno==EINTR)continue;perror("poll");return 2;}if(!ready)continue;
  for(int i=0;i<n;i++)if(fds[i].revents&POLLIN){struct input_event v;while(read(fds[i].fd,&v,sizeof(v))==(ssize_t)sizeof(v)){if(v.type!=EV_KEY||v.value!=1)continue;if(v.code==KEY_VOLUMEUP){puts("yes");return 0;}if(v.code==KEY_VOLUMEDOWN){puts("no");return 0;}}}
 }
}

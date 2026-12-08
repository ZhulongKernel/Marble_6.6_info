#define TOUCH_MODE_SET 0
#define TOUCH_MODE_GET 1
#include <assert.h>
#include <errno.h>
#include <string.h>
#include <sys/ioctl.h>
#define __user
struct file { int ignored; };
enum touch_mode {TOUCH_MODE_SINGLETAP_GESTURE,TOUCH_MODE_DOUBLETAP_GESTURE,TOUCH_MODE_FOD_PRESS_GESTURE,TOUCH_MODE_FOD_FINGER_STATE,TOUCH_MODE_NONUI_MODE,TOUCH_MODE_REPORT_RATE,TOUCH_MODE_FOLD_STATUS,TOUCH_MODE_NUM};
struct touch_mode_request { enum touch_mode mode; int value; };
#define TOUCH_IOC_SET_CUR_VALUE _IOW('T',0,struct touch_mode_request)
#define TOUCH_IOC_GET_CUR_VALUE _IOR('T',1,struct touch_mode_request)
#define TOUCH_ID_PRIMARY 0
static int active_touch_id, seen_mode=-1, seen_value=-1, copy_fail;
static int copy_from_user(void*d,const void*s,unsigned long n){if(copy_fail)return 1; memcpy(d,s,n);return 0;}
static int copy_to_user(void*d,const void*s,unsigned long n){if(copy_fail)return 1; memcpy(d,s,n);return 0;}
static int touch_mode_set(int m,int v){seen_mode=m;seen_value=v;return 0;}
static int touch_mode_get(int m){seen_mode=m;return 1;}

#define pr_debug(...) ((void)0)
static long xiaomi_touch_dev_ioctl(struct file *file, unsigned int cmd,
				   unsigned long arg)
{
	struct touch_mode_request request;
	int retval = 0;

	if (copy_from_user(&request, (int __user *)arg, sizeof(request)))
		return -EFAULT;

	pr_debug("cmd: %d, mode: %d, value: %d\n", _IOC_NR(cmd), request.mode,
		 request.value);

	switch (_IOC_NR(cmd)) {
	case TOUCH_MODE_SET:
		retval = touch_mode_set(request.mode, request.value);
		break;
	case TOUCH_MODE_GET:
		request.value = touch_mode_get(request.mode);
		if (request.value < 0)
			retval = -EINVAL;
		else
			retval = copy_to_user((int __user *)arg, &request,
					      sizeof(request));
		break;
	default:
		retval = -EINVAL;
	}

	return retval;
}

int main(void){
 int a[3]={0,14,1};struct touch_mode_request n={TOUCH_MODE_REPORT_RATE,7};
 assert(xiaomi_touch_dev_ioctl(0,0x5400,(unsigned long)a)==0);assert(seen_mode==TOUCH_MODE_DOUBLETAP_GESTURE&&seen_value==1);
 a[1]=21;a[2]=0;assert(xiaomi_touch_dev_ioctl(0,0x5400,(unsigned long)a)==0);assert(seen_mode==0&&seen_value==0);
 a[1]=14;assert(xiaomi_touch_dev_ioctl(0,0x5401,(unsigned long)a)==0);assert(a[0]==1&&a[1]==14);
 a[0]=0;a[1]=9;assert(xiaomi_touch_dev_ioctl(0,0x5400,(unsigned long)a)==-EOPNOTSUPP);
 a[1]=14;a[0]=1;assert(xiaomi_touch_dev_ioctl(0,0x5400,(unsigned long)a)==-EINVAL);
 a[0]=0;a[2]=2;assert(xiaomi_touch_dev_ioctl(0,0x5400,(unsigned long)a)==-EINVAL);
 assert(xiaomi_touch_dev_ioctl(0,0x5406,(unsigned long)a)==-EOPNOTSUPP);
 assert(xiaomi_touch_dev_ioctl(0,0x5500,(unsigned long)a)==-ENOTTY);
 assert(xiaomi_touch_dev_ioctl(0,TOUCH_IOC_SET_CUR_VALUE,(unsigned long)&n)==0);assert(seen_mode==5&&seen_value==7);
 assert(xiaomi_touch_dev_ioctl(0,TOUCH_IOC_GET_CUR_VALUE,(unsigned long)&n)==0);assert(n.value==1);
 n.mode=TOUCH_MODE_NUM;assert(xiaomi_touch_dev_ioctl(0,TOUCH_IOC_SET_CUR_VALUE,(unsigned long)&n)==-EINVAL);
 copy_fail=1;assert(xiaomi_touch_dev_ioctl(0,0x5400,(unsigned long)a)==-EFAULT);
 return 0;
}

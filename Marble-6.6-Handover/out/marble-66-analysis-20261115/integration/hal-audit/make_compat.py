from pathlib import Path
import difflib
p=Path(__file__).parent
src=(p/'xiaomi_touch.original.c').read_text(encoding='utf-8-sig')
start=src.index('static long xiaomi_touch_dev_ioctl(');end=src.index('\nstatic const struct file_operations',start)
fn=r'''/* Official HyperOS uses un-sized 0x54xx commands and an id/mode/value buffer.
 * Keep this ABI separate from the sized upstream two-word request. Only the
 * two identically named boolean gesture modes are translated for Marble.
 * Other modes need individual semantic validation; never acknowledge a no-op.
 */
static int xiaomi_touch_legacy_mode(int mode)
{
	switch (mode) {
	case 14: /* Touch_Doubletap_Mode in the Marble legacy header */
		return TOUCH_MODE_DOUBLETAP_GESTURE;
	case 21: /* Touch_Singletap_Gesture in the Marble legacy header */
		return TOUCH_MODE_SINGLETAP_GESTURE;
	default:
		return -EOPNOTSUPP;
	}
}

static long xiaomi_touch_dev_ioctl(struct file *file, unsigned int cmd,
				   unsigned long arg)
{
	struct touch_mode_request request;
	int legacy[3];
	int mode, value, ret;

	if (_IOC_TYPE(cmd) != 'T')
		return -ENOTTY;
	if (_IOC_SIZE(cmd) == 0 && _IOC_DIR(cmd) == _IOC_NONE) {
		if (cmd != 0x5400 && cmd != 0x5401)
			return -EOPNOTSUPP;
		/* GET only promises two initialized input words. */
		if (copy_from_user(legacy, (void __user *)arg,
				   cmd == 0x5400 ? sizeof(legacy) : 2 * sizeof(int)))
			return -EFAULT;
		/* Marble has one primary touch surface; do not redirect other IDs. */
		if (legacy[0] != 0 || active_touch_id != TOUCH_ID_PRIMARY)
			return -EINVAL;
		mode = xiaomi_touch_legacy_mode(legacy[1]);
		if (mode < 0)
			return mode;
		if (cmd == 0x5400) {
			if (legacy[2] != 0 && legacy[2] != 1)
				return -EINVAL;
			return touch_mode_set(mode, legacy[2]);
		}
		value = touch_mode_get(mode);
		if (value < 0)
			return value;
		/* Official GET reads the first output word, not request.value. */
		return copy_to_user((void __user *)arg, &value, sizeof(value)) ?
			-EFAULT : 0;
	}
	if (cmd != TOUCH_IOC_SET_CUR_VALUE && cmd != TOUCH_IOC_GET_CUR_VALUE)
		return -ENOTTY;
	if (copy_from_user(&request, (void __user *)arg, sizeof(request)))
		return -EFAULT;
	if ((unsigned int)request.mode >= TOUCH_MODE_NUM)
		return -EINVAL;
	if (cmd == TOUCH_IOC_SET_CUR_VALUE)
		return touch_mode_set(request.mode, request.value);
	ret = touch_mode_get(request.mode);
	if (ret < 0)
		return ret;
	request.value = ret;
	return copy_to_user((void __user *)arg, &request, sizeof(request)) ?
		-EFAULT : 0;
}
'''
out=src[:start]+fn+src[end:]
(p/'xiaomi_touch.compat.c').write_text(out,encoding='utf8',newline='\n')
(p/'touch-legacy-compat.patch').write_text(''.join(difflib.unified_diff(src.splitlines(True),out.splitlines(True),fromfile='a/drivers/input/touchscreen/xiaomi/xiaomi_touch.c',tofile='b/drivers/input/touchscreen/xiaomi/xiaomi_touch.c')),encoding='utf8',newline='\n')
pre=r'''#include <assert.h>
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
'''
main=r'''int main(void){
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
'''
(p/'test-touch-compat.c').write_text(pre+fn+main,encoding='utf8',newline='\n')

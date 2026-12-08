"""Use the original mi_display uevent subsystem for the tested ALS event device."""
from pathlib import Path
import sys

original, dest = map(Path, sys.argv[1:])
src = original.read_text()
src = src.replace("#include <linux/compat.h>", "#include <linux/cdev.h>\n#include <linux/compat.h>")
src = src.replace("#include <linux/miscdevice.h>\n", "")
begin = src.index("static struct miscdevice als_misc =")
end = src.index("void dsi_legacy_als_init", begin)
src = src[:begin] + """/*
 * Android's stock ueventd selects /dev/mi_display by SUBSYSTEM, not by
 * the misc device's DEVNAME. Match the stock class and name.
 */
static struct class *als_class;
static struct cdev als_cdev;
static dev_t als_devt;

static int als_create_device(void)
{
	struct device *device;
	int rc;

	rc = alloc_chrdev_region(&als_devt, 0, 1, "disp_feature");
	if (rc)
		return rc;
	als_class = class_create("mi_display");
	if (IS_ERR(als_class)) {
		rc = PTR_ERR(als_class);
		goto release_number;
	}
	cdev_init(&als_cdev, &als_fops);
	als_cdev.owner = THIS_MODULE;
	rc = cdev_add(&als_cdev, als_devt, 1);
	if (rc)
		goto release_class;
	device = device_create(als_class, NULL, als_devt, NULL, "disp_feature");
	if (!IS_ERR(device))
		return 0;

	rc = PTR_ERR(device);
	cdev_del(&als_cdev);
release_class:
	class_destroy(als_class);
release_number:
	unregister_chrdev_region(als_devt, 1);
	return rc;
}

static void als_remove_device(void)
{
	device_destroy(als_class, als_devt);
	cdev_del(&als_cdev);
	class_destroy(als_class);
	unregister_chrdev_region(als_devt, 1);
}

""" + src[end:]
assert src.count("misc_register(&als_misc)") == src.count("misc_deregister(&als_misc)") == 1
src = src.replace("misc_register(&als_misc)", "als_create_device()").replace("misc_deregister(&als_misc)", "als_remove_device()")
dest.write_text(src)


#include <linux/module.h>
#define INCLUDE_VERMAGIC
#include <linux/build-salt.h>
#include <linux/elfnote-lto.h>
#include <linux/export-internal.h>
#include <linux/vermagic.h>
#include <linux/compiler.h>

#ifdef CONFIG_UNWINDER_ORC
#include <asm/orc_header.h>
ORC_HEADER;
#endif

BUILD_SALT;
BUILD_LTO_INFO;

MODULE_INFO(vermagic, VERMAGIC_STRING);
MODULE_INFO(name, KBUILD_MODNAME);

__visible struct module __this_module
__section(".gnu.linkonce.this_module") = {
	.name = KBUILD_MODNAME,
	.arch = MODULE_ARCH_INIT,
};

#ifdef CONFIG_RETPOLINE
MODULE_INFO(retpoline, "Y");
#endif

KSYMTAB_FUNC(qts_client_register, "", "");
KSYMTAB_FUNC(qts_client_unregister, "_gpl", "");

SYMBOL_CRC(qts_client_register, 0x87b2dfeb, "");
SYMBOL_CRC(qts_client_unregister, 0xa97b9ba5, "_gpl");

static const struct modversion_info ____versions[]
__used __section("__versions") = {
	{ 0x74661383, "kmalloc_caches" },
	{ 0xa8541c9b, "kmalloc_trace" },
	{ 0xa571f6b0, "__mutex_init" },
	{ 0x47f1766b, "kernel_kobj" },
	{ 0x2fcbb221, "kset_create_and_add" },
	{ 0xd5977bfb, "mutex_lock" },
	{ 0xf2a91066, "of_count_phandle_with_args" },
	{ 0x86450697, "__of_parse_phandle_with_args" },
	{ 0xee6b2a74, "of_drm_find_panel" },
	{ 0x2cf56265, "__dynamic_pr_debug" },
	{ 0xd2555b9d, "of_property_read_string" },
	{ 0xe2d5255a, "strcmp" },
	{ 0x608741b5, "__init_swait_queue_head" },
	{ 0x454d3026, "devm_clk_get" },
	{ 0x9360f980, "devm_kmalloc" },
	{ 0x94c5c4a4, "of_property_read_variable_u32_array" },
	{ 0x66a1550, "of_property_count_elems_of_size" },
	{ 0xd17aa0c2, "of_get_named_gpio" },
	{ 0x435a71a8, "msm_gpio_get_pin_address" },
	{ 0x92997ed8, "_printk" },
	{ 0xd01fc313, "gh_mem_notifier_register" },
	{ 0x2d06579b, "gh_mem_notifier_unregister" },
	{ 0x37a0cba, "kfree" },
	{ 0x270c763e, "kobject_create_and_add" },
	{ 0x31b8c566, "sysfs_create_group" },
	{ 0x28e54bf, "panel_event_notifier_register" },
	{ 0x5b060982, "regulator_get" },
	{ 0x49cd25ed, "alloc_workqueue" },
	{ 0xed55cabd, "mutex_unlock" },
	{ 0x3ff466d3, "sysfs_remove_group" },
	{ 0xf0fdf6cb, "__stack_chk_fail" },
	{ 0xd4381f23, "kset_unregister" },
	{ 0xa138dda0, "panel_event_notifier_unregister" },
	{ 0x605f3a9, "kobject_get_path" },
	{ 0x1e6d26a8, "strstr" },
	{ 0x96848186, "scnprintf" },
	{ 0x5c3c7387, "kstrtoull" },
	{ 0xbd3025c, "gh_irq_reclaim" },
	{ 0xb80a653, "ghd_rm_mem_reclaim" },
	{ 0xd969d6f4, "cancel_work_sync" },
	{ 0x37ae43ba, "sysfs_notify" },
	{ 0x4d64bd53, "__pm_runtime_resume" },
	{ 0xc425a31f, "ghd_rm_get_vmid" },
	{ 0xeb233a45, "__kmalloc" },
	{ 0x23d3f5db, "ghd_rm_mem_lend" },
	{ 0x7c9a7371, "clk_prepare" },
	{ 0x815588a6, "clk_enable" },
	{ 0xb077e70a, "clk_unprepare" },
	{ 0xb6e6d99d, "clk_disable" },
	{ 0xb5006d01, "gh_rm_mem_notify" },
	{ 0x84be82a2, "gh_irq_lend_v2" },
	{ 0xe28b8903, "gh_irq_lend_notify" },
	{ 0xf8c17694, "__pm_runtime_idle" },
	{ 0xa6257a2f, "complete" },
	{ 0xc552b701, "regulator_enable" },
	{ 0x46c24e40, "regulator_disable" },
	{ 0x732ac580, "queue_work_on" },
	{ 0x2e3bcce2, "wait_for_completion_interruptible" },
	{ 0x4e276f37, "module_layout" },
};

MODULE_INFO(depends, "pinctrl-msm,gh_mem_notifier,panel_event_notifier,gh_irq_lend,gh_rm_drv");


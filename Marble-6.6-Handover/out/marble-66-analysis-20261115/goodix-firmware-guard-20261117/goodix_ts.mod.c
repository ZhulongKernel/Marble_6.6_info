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
	.init = init_module,
#ifdef CONFIG_MODULE_UNLOAD
	.exit = cleanup_module,
#endif
	.arch = MODULE_ARCH_INIT,
};

#ifdef CONFIG_RETPOLINE
MODULE_INFO(retpoline, "Y");
#endif



static const struct modversion_info ____versions[]
__used __section("__versions") = {
	{ 0x92997ed8, "_printk" },
	{ 0xa571f6b0, "__mutex_init" },
	{ 0x2d3385d3, "system_wq" },
	{ 0x732ac580, "queue_work_on" },
	{ 0xd5977bfb, "mutex_lock" },
	{ 0xed55cabd, "mutex_unlock" },
	{ 0x7e19152a, "__list_add_valid_or_report" },
	{ 0x9a835040, "__list_del_entry_valid_or_report" },
	{ 0xd9051672, "blocking_notifier_chain_register" },
	{ 0x3e54ac69, "blocking_notifier_chain_unregister" },
	{ 0x482d47c8, "blocking_notifier_call_chain" },
	{ 0xab8c1491, "of_property_read_variable_u8_array" },
	{ 0xd17aa0c2, "of_get_named_gpio" },
	{ 0xa576d2c9, "devm_gpio_request_one" },
	{ 0xe463d5a2, "gpio_to_desc" },
	{ 0xbe3c27c4, "gpiod_get_raw_value" },
	{ 0xf0fdf6cb, "__stack_chk_fail" },
	{ 0x918cd65f, "input_unregister_device" },
	{ 0xbe4c4cd3, "input_free_device" },
	{ 0x253af43d, "delayed_work_timer_fn" },
	{ 0x79cf5987, "init_timer_key" },
	{ 0xbf57e89e, "queue_delayed_work_on" },
	{ 0xc3055d20, "usleep_range_state" },
	{ 0xf8beca97, "cancel_delayed_work_sync" },
	{ 0x92978681, "input_allocate_device" },
	{ 0xa65c6def, "alt_cb_patch_nops" },
	{ 0x48ed3934, "input_set_abs_params" },
	{ 0x4dd4bb3d, "input_mt_init_slots" },
	{ 0x11cb8a31, "input_set_capability" },
	{ 0xff82e142, "input_register_device" },
	{ 0x2546e6c9, "gpiod_to_irq" },
	{ 0xe3625e2, "devm_request_threaded_irq" },
	{ 0x49cd25ed, "alloc_workqueue" },
	{ 0x28e54bf, "panel_event_notifier_register" },
	{ 0x31b8c566, "sysfs_create_group" },
	{ 0x8b0dcbe9, "proc_mkdir" },
	{ 0xfb9270b9, "proc_create_data" },
	{ 0x87b74ec1, "pm_stay_awake" },
	{ 0xce2840e7, "irq_set_irq_wake" },
	{ 0x274b61ab, "pm_relax" },
	{ 0x279498f1, "__platform_driver_register" },
	{ 0xf5ab7c57, "platform_driver_unregister" },
	{ 0x203392c6, "mutex_trylock" },
	{ 0xb1b7d5c2, "input_event" },
	{ 0xef47c7bb, "input_mt_report_slot_state" },
	{ 0xb090fb22, "input_mt_sync_frame" },
	{ 0x9166fc03, "__flush_workqueue" },
	{ 0x656e4a6e, "snprintf" },
	{ 0xdcb764ad, "memset" },
	{ 0xc22ee1, "request_firmware" },
	{ 0x74661383, "kmalloc_caches" },
	{ 0xa8541c9b, "kmalloc_trace" },
	{ 0x37a0cba, "kfree" },
	{ 0xc6d09aa9, "release_firmware" },
	{ 0x85df9b6c, "strsep" },
	{ 0x3854774b, "kstrtoll" },
	{ 0x8c42aed2, "irq_to_desc" },
	{ 0xea19cf45, "single_open_size" },
	{ 0x9ed12e20, "kmalloc_large" },
	{ 0x52f30ff5, "seq_printf" },
	{ 0x5389b175, "seq_puts" },
	{ 0xf2a91066, "of_count_phandle_with_args" },
	{ 0x86450697, "__of_parse_phandle_with_args" },
	{ 0xee6b2a74, "of_drm_find_panel" },
	{ 0xeb381163, "of_property_read_string_helper" },
	{ 0x9360f980, "devm_kmalloc" },
	{ 0xeb233a45, "__kmalloc" },
	{ 0x80bc7084, "of_device_is_compatible" },
	{ 0xd2555b9d, "of_property_read_string" },
	{ 0x8a964733, "of_find_property" },
	{ 0x87b2dfeb, "qts_client_register" },
	{ 0xd6dbfc82, "register_xiaomi_touch_client" },
	{ 0xadd4c239, "devm_kfree" },
	{ 0x835c640b, "unregister_xiaomi_touch_client" },
	{ 0xa138dda0, "panel_event_notifier_unregister" },
	{ 0x3ff466d3, "sysfs_remove_group" },
	{ 0x2e5eeef4, "remove_proc_entry" },
	{ 0x94c5c4a4, "of_property_read_variable_u32_array" },
	{ 0x98cf60b3, "strlen" },
	{ 0xa916b694, "strnlen" },
	{ 0xdd64e639, "strscpy" },
	{ 0xcbd4898c, "fortify_panic" },
	{ 0x27936302, "devm_regulator_get" },
	{ 0xe2d5255a, "strcmp" },
	{ 0x8b146f69, "kthread_create_on_node" },
	{ 0xa9b03a93, "wake_up_process" },
	{ 0xace43a6c, "seq_read" },
	{ 0x200073c, "seq_lseek" },
	{ 0x3d1d73f3, "single_release" },
	{ 0x14913b18, "gpiod_direction_output_raw" },
	{ 0x4033198a, "regulator_count_voltages" },
	{ 0x4c34a68b, "regulator_set_load" },
	{ 0xc552b701, "regulator_enable" },
	{ 0x6854bf5a, "regulator_set_voltage" },
	{ 0xf9a482f9, "msleep" },
	{ 0x46c24e40, "regulator_disable" },
	{ 0xfcec0987, "enable_irq" },
	{ 0x27bbf221, "disable_irq_nosync" },
	{ 0x263c3152, "bcmp" },
	{ 0x4829a47e, "memcpy" },
	{ 0xf130037b, "of_match_node" },
	{ 0x1e6d26a8, "strstr" },
	{ 0xb43f9365, "ktime_get" },
	{ 0x999e8297, "vfree" },
	{ 0x270c763e, "kobject_create_and_add" },
	{ 0x1a5651b3, "sysfs_create_file_ns" },
	{ 0x1dfc8799, "sysfs_create_bin_file" },
	{ 0x3075f92c, "sysfs_remove_file_ns" },
	{ 0xe5ae00d, "kobject_put" },
	{ 0x5310f88e, "sysfs_remove_bin_file" },
	{ 0xd6ee688f, "vmalloc" },
	{ 0x96848186, "scnprintf" },
	{ 0xd9a5ea54, "__init_waitqueue_head" },
	{ 0xcec599bf, "misc_register" },
	{ 0x1a37bf21, "misc_deregister" },
	{ 0x88db9f48, "__check_object_size" },
	{ 0x2be0c009, "__arch_copy_from_user" },
	{ 0x2939a88e, "system_cpucaps" },
	{ 0x9a85eebb, "__arch_copy_to_user" },
	{ 0x15fd77ac, "kobject_init_and_add" },
	{ 0x7e047286, "notify_oneshot_sensor" },
	{ 0xf9c0b663, "strlcat" },
	{ 0x56470118, "__warn_printk" },
	{ 0xd4afda11, "__spi_register_driver" },
	{ 0xc9475c33, "driver_unregister" },
	{ 0x1acd36b9, "spi_setup" },
	{ 0x27b7b56, "platform_device_register" },
	{ 0xda7f5a52, "platform_device_unregister" },
	{ 0xd637ba6d, "spi_sync" },
	{ 0xa488459, "i2c_register_driver" },
	{ 0x2efefc69, "i2c_del_driver" },
	{ 0x870e91c2, "i2c_transfer" },
	{ 0x4e276f37, "module_layout" },
};

MODULE_INFO(depends, "panel_event_notifier,qts,xiaomi_touch");

MODULE_ALIAS("platform:goodix_ts");
MODULE_ALIAS("platform:goodix_ts2");
MODULE_ALIAS("of:N*T*Cgoodix,gt9897");
MODULE_ALIAS("of:N*T*Cgoodix,gt9897C*");
MODULE_ALIAS("of:N*T*Cgoodix,gt9966");
MODULE_ALIAS("of:N*T*Cgoodix,gt9966C*");
MODULE_ALIAS("of:N*T*Cgoodix,gt9916");
MODULE_ALIAS("of:N*T*Cgoodix,gt9916C*");
MODULE_ALIAS("i2c:gtx8_i2c");

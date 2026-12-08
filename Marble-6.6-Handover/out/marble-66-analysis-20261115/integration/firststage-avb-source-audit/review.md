# first-stage AVB Recovery 节点依赖修正审核

最小修正有源码、实际 init 二进制及已知正常 DT 三组证据支持：四个 vendor DTB 只增加 `/firmware/android/vbmeta/parts = "recovery"`（带结尾 NUL），保留 fstab、AVB 验证、Recovery 原字节和加密策略。

固定 Android 15 r1 的构造函数直接读 `vbmeta/parts`、逗号拆分，然后合并 fstab `vbmeta_partition`；设备集合阶段补当前槽位后缀，因此属性应写 recovery，不能写 recovery_a。fstab 的 avb 参数是单值，不是逗号依赖列表。bootconfig 的 android_dt_dir 可选目录，不能替代 parts 依赖声明。[first_stage_mount.cpp](https://android.googlesource.com/platform/system/core/+/refs/tags/android-15.0.0_r1/init/first_stage_mount.cpp)

`read_android_dt_file` 直接读取目录下文件、去结尾 NUL，没有 compatible 门槛；无需增加 android,firmware 或 android,vbmeta compatible，也无需启用 DT fstab。[util.cpp](https://android.googlesource.com/platform/system/core/+/refs/tags/android-15.0.0_r1/init/util.cpp)

实际原版静态 init SHA256 a4400f3de64c620d542425c57767a679d73f12b7b6b6111529fe5926fe6d7120：vbmeta/parts 字符串 VA0x2095ba，唯一 ADRP/ADD 引用0x2e0338/0x2e033c，0x2e0358调用0x2e83fc读取函数，随后分割字符串。读取函数完整分支没有 compatible 比较；相邻0x2e8550才是独立 expected-value wrapper。符号已剥离，函数名归属按字符串引用、指令行为与源码匹配推断，反汇编片段存于本目录。实际测试日志4618行也确认目录为 `/proc/device-tree/firmware/android/`。

正常系统真实 current-fdt.dts 468–473行已有 Android/vbmeta，parts 为 `vbmeta,boot,system,vendor,dtbo,recovery`。Donor DT 缺该子树，保留 fstab 只提供 vbmeta/vbmeta_system，因而遗漏 Recovery。保留原版文件并补依赖即可针对该差异，不搬入整套正常 DT fstab。

BlockDevInitializer 会忽略设备集合以外的 uevent，因此物理分区存在不保证 first-stage 已有对应 /dev 节点。libfs_avb 等待该路径1秒后报错，与本次逻辑分区建立约1.02秒后失败吻合；result2为 AVB ERROR_IO，而非密钥拒绝。[节点初始化](https://android.googlesource.com/platform/system/core/+/refs/tags/android-15.0.0_r1/init/block_dev_initializer.cpp)、[AVB路径](https://android.googlesource.com/platform/system/core/+/refs/tags/android-15.0.0_r1/fs_mgr/libfs_avb/avb_ops.cpp)

实际根链只有 recovery、vbmeta_system；两者没有下级 chain。fs_mgr 未请求 HASH payload，libavb跳过未请求HASH的payload读取，但仍读取CHAIN元数据。因此无需为了根的boot/dtbo/vendor_boot HASH描述符再声明这些节点。[HASH/CHAIN处理](https://android.googlesource.com/platform/external/avb/+/refs/tags/android-15.0.0_r1/libavb/avb_slot_verify.c)

独立最终镜像复核见 `../candidate-v6-dt-dependency-independent-review.json`：四DTB只增该属性和必要空祖先节点，既有属性与reservation map不变；vendor ramdisk/table/bootconfig不变；根AVB签名独立校验通过，key/flags/rollback/chains不变，仅更新vendor_boot hash；其余12个镜像与v5共享同一不可变文件。Overlay全组合另由integration审计。

结论为离线修正和结构复核通过。后续AVB策略、文件系统、硬件、Android启动和Data解密仍需实际结果，不能预报成功。本代理未访问手机或修改候选。源码固定tag、逐文件hash及二进制地址见 review.json。

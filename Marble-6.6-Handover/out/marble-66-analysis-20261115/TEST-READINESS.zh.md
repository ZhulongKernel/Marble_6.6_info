# 原系统启动与保留数据：测试准备

当前验收目标：Marble 使用 6.6 内核正常进入现有 OS3.0.5.0，原用户数据能够解锁和使用。
离线验证不能替代这个实际验收。到本记录生成时，没有向手机写入任何分区、重启或格式化。

## 候选与备份

- 当前设备专用候选：`candidate-v4-device/`；须以其最终 manifest 和 AVB 校验报告为准。
- 采用 PixelOS 的完整 37,263,872 字节 6.6 内核，不使用错误拆分后的 `pixel/kernel`。
- 加入启动日志参数；保留原通用 ramdisk、加密参数和密钥服务。
- 保留当前 TWRP recovery 原始内容；根验证链绑定其实际公钥。
- 当前槽位备份：`device-readonly/boot-backups/20261115T114714Z/`。
  包含 boot_a、vendor_boot_a、dtbo_a、vbmeta_a、vbmeta_system_a、recovery_a、vendor_dlkm_a，均记录完整大小与 SHA-256。
- 当前 vendor 与官方 `stock/vendor.img` 的完整分区哈希一致，可作为该分区回退源。
  当前 vendor_dlkm 与官方包不同，因此回退必须用实际手机备份，不能用官方模块代替。

## 将来上机所涉及的最小范围

需要协调处理 boot_a、vendor_boot_a、dtbo_a、vendor_a、vendor_dlkm_a、vbmeta_a、vbmeta_system_a。
vendor_dlkm 的逻辑容量需从 29,564,928 增至 33,054,720 字节；现有分区组空间足够。
当前 vbmeta_system 的 flags 被改为 3，原签名不再有效；候选恢复有效官方 flags=0 内容，系统分区本身不变。
这份记录不包含执行刷写的指令，也不代表已经获得解除此前“不刷手机”限制的确认。

不需要写入 Recovery、system、system_ext、product、odm、mi_ext 或整个 super。
`super.img` 是离线布局与完整性验证产物，不是最小测试必须刷写的镜像。
不改 ABL/XBL、GPT；不刷写或擦除 userdata、metadata，不主动改动或删除加密密钥，不确认恢复出厂设置。
正常启动 Android 本身会写入运行状态和日志，因此不能承诺上机启动过程对 Data 完全只读。
不能依赖空的 B 槽位回退；回退依据是当前 A 槽位的匹配备份。
保留 Recovery 字节不等于已验证它能与新的 vendor_boot 组合启动；Fastboot 回退仍需保留完整原启动组合。

## 实际验收与日志

离线检查已覆盖原 fstab、存储/加密配置与模块依赖、匹配设备树、镜像元数据及 AVB 链。
上机后仍需确认内核版本、正常进入桌面、由用户自行输入原锁屏凭据、CE 数据解锁与正常使用。
不索取锁屏密码，不读取用户文件来代替用户验收。
若不能解密，不使用格式化作为解决办法，保留失败日志并回退原组合。
只读日志工具：`tools/collect_boot_readonly.py`；当前正常系统基线已在 `device-readonly/boot-baseline/`。

SukiSU Ultra、SuSFS、KPM 的固定源码、实际 KPM 工具和主内核构建流程已另行准备，
但完整内核与匹配 Clang 仍未下载完成，新主内核尚未编译。上述基础候选不包含这些新增支持。

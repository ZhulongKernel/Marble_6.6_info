# Marble 5.10 → 6.6 内核移植、Skyward Recovery 与动态卡刷包交接

更新于 2026-11-20。最后一次有回读记录的设备状态是 A 槽、HyperOS OS3.0.5.0.VMRCNXM、Nova 内核，Android 已进入桌面，用户确认原资料可用。本次整理只读取电脑文件，未查询或操作正在备份的手机。根目录原有的 [TASK_HANDOFF.md](TASK_HANDOFF.md) 和 [CODEX_QUICKSTART.md](CODEX_QUICKSTART.md) 记录的是 11 月 18 日的 DIAG 阶段；其中的“当前状态”和刷写示例已有后续进展。

## 1. 现在哪一份能用

| 项目 | 已核对结果 |
| --- | --- |
| 实测安装包 | [Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip](out/marble-66-analysis-20261115/marble-dynamic-cardzip/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip) |
| 大小 | 423,594,031 字节 |
| SHA-256 | `c99c5afd7eb7c445db132e85fe6a11eba2c11ef064d0fc743a857217208a9eb1` |
| MD5 | `15e7fd134192f5a2327b640de867d950` |
| 实机范围 | Redmi Note 12 Turbo（marble，23049RAD8C），已解锁，国行 OS3.0.5.0、Android 15。YARP 选择 Nova 和备份，安装到 A 槽成功 |
| 裸 GKI | 同一 ZIP 中的裸 GKI 和配套分区已按官方底包全量离线重建、核对 AVB。本轮最终 ZIP 的整套实机安装验收仅覆盖 Nova |
| 可发布性 | 以上是功能实测包。隐私扫描仍会拦下它；截至本文没有新的已脱敏成品 |

项目从拆解 PixelOS 6.6 移植包与小米官方 5.10 底包开始。当前实现包含内核、启动所需模块、设备树、原厂 HAL 兼容改动、Recovery 和 AVB。其他官方版本、其他地区以及基于官方底包的移植 ROM 仍需分别验证。操作和限制见[安装包使用说明](out/marble-66-analysis-20261115/marble-dynamic-cardzip/使用说明.md)。

## 2. 内核、驱动与 Android 功能

两版发布内核的 release 均为 `6.6.144-4k-marble-r1`。内核源码提交为 `225ffe72c6f3d2a285bb682b33157d9b85daf52b`，Nova 源码提交为 `1439545f12bffe0263690ba862139b70ee5f20cf`。裸版关闭 KSU；Nova 版启用 KSU。这一发布配置没有启用内核内建 SuSFS 或 KPM。早期实验里出现过的功能、手机另装的管理器模块，不能作为当前 ZIP 的功能声明。[内核配置、补丁、编译日志与验证记录](out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/marble-release-r1/)

| 项目 | 已查明或实测 | 尚有边界 |
| --- | --- | --- |
| 启动与数据 | 早期出现 init 退出、首屏停滞和重启回 Recovery。一次回 Recovery 已定位到残留的启动指令。最终 Nova 安装后已解锁原数据 | 不同阶段的首屏故障有不同原因。没有理由因相似现象直接改 misc 或重刷验证信息 |
| 声音 | 原驱动走占位 Codec，拒绝原厂 HAL 请求的 96 kHz、S32_LE。改用 Marble 双 AW882xx 接线后，用户确认扬声器恢复 | 最终 ZIP 安装后没有新的全音频通路验收 |
| 相机 | 针对未注册的相机同步对象修正 camera.ko 与 synx 的对接。用户确认过系统相机恢复。后来的通用 Camera2“零帧”定位到测试探针缺少 Binder 工作线程；已撤回针对该现象试验的 HAL 缓冲配置 | 最终 Nova 上 640×480 的后／前摄 PRIVATE 为 354／353 帧，YUV 均为 354 帧，四组无丢缓冲或断连。未覆盖所有镜头、录像、夜景和长时间录制 |
| 背光与自动亮度 | 曾有息屏后画面正常但背光不亮。早期亮度事件改法引入持续细闪，回滚后消失。改为独立亮度接口、配套调整光线 HAL 后，用户实测亮度跟随、不闪、资料正常 | 最终 Nova 安装后的长时间自动亮度、深睡唤醒回归尚未完成 |
| NFC 与系统卡包 | 普通标签已实测可读可写。卡包曾报 NFC 服务异常，GPQeSE-HAL 出现 0xFFFF0000。候选给 qteeconnector 配套私有 Mink 兼容库，同卡识别成功，日志有 7 次开关安全元件会话 | 基线也能识别同卡。旧 ioctl 的不兼容可在离线复现相应错误链，但尚无同一次故障的完整实机调用记录。识别成功不能证明卡片复制全流程通过 |
| seccomp | 临时启动候选后做过同一管理器触发场景的对照并核对回滚 | 单项修复的对照与应用完整性检测是两件事 |
| zram | 较早的 6.6 实机记录显示 zsmalloc、zram 模块已加载，16 GiB zram0 已作为 swap 启用 | 这份采样属于旧 6.6 基线；其他移植 ROM 的用户态服务兼容性未验证 |
| USB、深睡、红外和传感器 | 开发中遇到过 Windows USB 枚举失败、ADB 掉线和睡眠后需长按电源恢复。光线传感器已有专项验证 | 深睡故障的唯一根因、红外发射、指南针及全传感器矩阵仍缺最终版本的实测结论 |

原始记录：[音频与相机驱动](out/marble-66-analysis-20261115/android-audio-camera-20261119/验证与回滚.md) · [最终 Nova 四组相机日志](out/marble-66-analysis-20261115/nova-regression-r20-20261120-133236/camera-matrix.log) · [探针与 seccomp 对照](out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup/相机与seccomp实测记录.md) · [自动亮度回归](out/marble-66-analysis-20261115/als-wallet-verified-20261119/自动亮度回归与回滚.md) · [卡包同卡对照](out/marble-66-analysis-20261115/als-wallet-verified-20261119/系统卡包实机对照与回滚.md)。

## 3. Recovery 为什么从早期 TWRP 转到 Skyward r20

| 阶段 | 解决的问题和验收范围 |
| --- | --- |
| 早期 Recovery / DIAG | 原 Recovery 组合出现首屏、SIGSEGV、USB 不枚举等故障。转向 Skyward 后，分阶段处理 USB 控制器及 PHY 依赖、加载时序、linker／服务管理器、APEX 和 KeyMint。早期 SIGSEGV 的完整栈不能从后来的启动成功倒推出 |
| r14、r16 | r14 实机注册 KeyMint，用户输入原密码后能看到内部存储。r16 继续处理 Fastbootd、驱动分区及 APEX 挂载；用户再次确认内部存储可解密 |
| r17、r18 | 补按键依赖并处理从已安装系统切换到 OTA 所需的挂载。用户实测音量键和电源键可用；最终 ZIP 菜单另有自己的按键约定 |
| r19 | 日志先留在内存，OTA 前释放 /metadata 句柄，重新挂载后持久化。实机表明 OTA 写入和分区哈希校验已完成；最后激活目标 B 槽时因缺少 SCSI Generic 接口返回代码 5。屏幕显示 100% 不代表 OTA 成功 |
| r20 | 普通 Recovery 和 Fastbootd 加载清单补入 sg，进度改读 update_engine 的整体进度。在 WSL ext4 构建，**881 项通过，0 项失败**，高于原定 878 项基线。sg 的 96 个导入符号 CRC 已逐一核对。最终安装回读确认 Recovery 为 r20；仍缺 r20 下同一官方 OTA 最终激活目标槽的完整实机记录 |

安装动态内核 ZIP 成功与 Skyward 自己执行整包官方 OTA 是两条独立路径。YARP 5.10 的 fstab.postinstall 换行问题也应与 Skyward r19 的代码 5 分开追踪。[r20 离线验证及 r19 的失败点](out/marble-66-analysis-20261115/skyward-marble-20261117/build/marble-ota-r20/离线验证.md)

## 4. 动态安装器与回滚

安装器使用中英双语菜单。第一问音量上选裸 GKI、音量下选 Nova；第二问上键备份、下键跳过；最后上键写入、下键取消。每次短按松开即可。现场根据当前槽重建 vendor、vendor_boot、vendor_dlkm。包内带两版内核、修补载荷、DTBO 数据和配套 Skyward 组件。安装器在写入前检查底包哈希、动态分区空间及 AVB，再逐分区写入和回读。

YARP 的两次关键兼容修正分别涉及 loop 设备节点位置，以及读取六个新增 vendor 库的 SELinux 标签时多出的单个末尾 NUL。最终校验只容许该末尾字节差别，仍核对标签内容、文件哈希及其他元数据。[打包与菜单源码](out/marble-66-analysis-20261115/marble-dynamic-cardzip/) · [分区修补与校验](out/marble-66-analysis-20261115/marble-510-to-66-cardzip-r17/partition-recipes.py)

- 本次实际覆盖 A 槽的 `boot`、`vendor_boot`、`dtbo`、`vendor`、`vendor_dlkm`、`recovery`、`vbmeta`。顶层 AVB 使用安装时生成的测试密钥，实机回读 flags 为 0，Recovery 和 vbmeta_system 子链已核对。此组合依赖已解锁的 Bootloader。[完整 AVB 回读](out/marble-66-analysis-20261115/yarp-meta-nova-20261120-131119/a-slot-full-avb.json)
- 本机对应的恢复 ZIP 记录为 `/sdcard/MarbleKernelBackups/Marble-restore-20261119-231032-marble-install.qve2Sa.zip`，大小 2,114,511,158 字节，SHA-256 为 `13d3bb0fb75bf0c6fdc3ffd7596549d42667fd9f2f7ace1ff0e98951f5872945`。生成时已核对七份备份及入口。它恢复的是安装前的 A 槽组合，包括当时的 YARP。本文未重新确认手机上的文件是否仍在，亦无这份 ZIP 整体回刷后的实机验收记录。[恢复包核验](out/marble-66-analysis-20261115/yarp-meta-nova-20261120-131119/restore-zip-verification.json)
- 后续若涉及设备操作，应从现场设备、槽位、快照状态和相应恢复包重新核对。本项目保留 Fastboot 恢复能力，保护 ABL、XBL、GPT 和用户数据，不以 EDL 为恢复路径。备份期间保持当前系统和 USB 会话。

## 5. 春秋告警与发布隐私

春秋 4.6.3 截图显示六项：USB 调试、Tampered kernel、风险应用、ROOT／异常模块、SELinux Policy、挂载间隙。此前只读实测确认 ADB 开启、列出的部分应用已安装、Nova 能提供 root、SELinux 处于 Enforcing。init 的挂载视图存在 overlay，但没有检测进程自己的视图和逐项判定日志，无法据此锁定某个模块。内核 release 在 uname 与 /proc/version 中一致。Tampered kernel 的确切触发条件仍未知。[先前构建来源核对](out/marble-66-analysis-20261115/als-wallet-verified-20261119/repair-20261119/buffer-seccomp-followup/春秋检测与构建来源核对.md)

发布隐私有独立、可重现的结论。对上述 SHA-256 的 ZIP 做递归扫描后，两版内核主体未命中已检查的个人标识。显示驱动 `msm_drm.ko`、Wi-Fi 驱动 `qca_cld3_qca6490.ko`、Recovery 主程序 `system/bin/recovery` 和 `skyward/system-init` 命中了本机 WSL 用户路径。脚本已增加编译路径映射和最终 ZIP 拦截检查。r20 仍复用 r14 的 system-init，因此要从该组件的源码构建入口处理。旧包已被新检查正确拦下。脚本修改后尚未产出、签名并验收新的脱敏 ZIP。[发布隐私检查](out/marble-66-analysis-20261115/marble-dynamic-cardzip/audit_build_privacy.py) · [最终打包入口](out/marble-66-analysis-20261115/marble-dynamic-cardzip/build.py)

## 6. 接手后的验收顺序

1. 保留上表实测 ZIP、对应恢复 ZIP、官方底包、源码和原始日志。为新候选另取文件名，分别记录源码版本、模块签名和哈希。
2. 在 WSL ext4 重建两份命中路径的驱动、Skyward 主程序及配套 system-init；先检查各自二进制，再递归扫描最终 ZIP 和解压后的 Recovery。
3. 用官方 OS3.0.5.0 对裸 GKI 和 Nova 分别重建全部待写分区，核对模块 ABI、启动镜像、Recovery 签名及整条 AVB；复跑恢复包、菜单、取消和失败路径。[两版离线验收目录](out/marble-66-analysis-20261115/marble-dynamic-cardzip/verify-os3050-gki-nova/)
4. 后续有单独上机安排时，优先补长时间休眠唤醒、自动亮度和 USB 连续传输。Skyward 的官方 OTA 验收单独记录 update_engine 的安装结果、目标槽激活和后续启动。每轮确认恢复依据后清理临时文件。

本文仅总结 Marble Android 6.6 移植、Recovery 和卡刷包开发；同一工作目录中的其他设备、Ubuntu 和 UniXNU 实验各自保留独立记录。

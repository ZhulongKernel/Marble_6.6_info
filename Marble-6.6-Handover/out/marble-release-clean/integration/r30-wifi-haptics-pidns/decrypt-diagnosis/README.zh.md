# r30 解密故障现场

2026-11-21 通过 ADB 只读采集。A 槽 Recovery 的 SHA-256 为 `68171fa11cdee172bc5f2d8edccb7c655eaab9a6e649eda7995887f9cafc861c`，与 r30 ZIP 中的 Recovery 完全相同。系统分区是 Android 17（SDK 37），vendor 来自 OS3.0.5.0，声明的 vendor SDK 是 32。

1. KeyMint 进程加载系统的 `libbinder_ndk.so` 时，缺少其依赖的 `BBinder::setTransactionCodeMap@LIBBINDER`，反复以状态 1 退出。Skyward 等了 20 秒，仍未得到 KeyMint 注册，随后保持 Data 关闭。[现场日志](device.txt)
2. 系统 `libbinder.so` 导出了所需的版本化符号。VNDK v32 的同名库缺少它。实际链接配置给 vendor 服务的默认命名空间从 system 取 `libbinder_ndk.so`，从 VNDK 取 `libbinder.so`。新版与旧版 Binder 库混配，导致 KeyMint 在开始处理密钥之前就退出。[动态符号核对](binder-elf.txt) · [现场链接配置](linkerconfig.txt)
3. r27 Binder 验证版、r29 和 r30 的 `ld.config.txt`、`system-init` 和平台 Binder 标记逐项哈希相同。继续核对源码发现，r30 移除的 `/skyward-data-readonly` 还被用来启用 Marble 的平台加载器。移除标记后，KeyMint 使用旧加载器及优先搜索 VNDK 的通用库路径。此次失败时 `/data` 尚未挂载。[Recovery 对比](recovery-comparison.txt)

修复让 Marble 原有的 KeyMint、Gatekeeper、`ssgtzd` 启动分支读取现有平台 Binder 标记，Data 保持可写。断网 ARM64 离线测试用实机库复现旧启动方式的缺符号错误，并确认修复路径在该 Android 17 库组合及官方 OS3 Android 15 库组合上完成三项服务的动态链接。真机上仍需验证 KeyMint 注册、Data 挂载和内部存储可见性。[源码补丁](keymint-loader.patch) · [原启动日志](linker-r30-before.txt) · [修复路径日志](linker-r30-platform.txt) · [官方 OS3 链接日志](linker-os3-platform.txt)

# Marble r30 UFS、Sixzone 和 CWB 合并测试包

- **UFS**：安装时读取原 vendor 配置，将系统挂起默认档和省电档设为 2，保留运行时电源管理设置。
- **Sixzone**：Android 显示驱动在 1.7 硬件上兼容 3104 字节旧布局，同时保留完整布局校验。
- **游戏小窗**：CWB 附挂显示时允许空写回通过，停用无目标缓冲的写回路径并继续处理完成通知。普通独立写回仍要求有效 framebuffer，有缓冲的写回保持格式和几何校验。

保留原 r30 裸 GKI、Nova 和 Skyward 解密修正版。安装器现场重建 vendor、vendor_dlkm、vendor_boot，包内没有相应的整分区镜像。已有正确 UFS 两档配置时，覆盖安装跳过 vendor 重建。验证过的输入以官方 OS2、OS3 与 HyperT 兼容底包为准，安装器对未匹配的硬件树、HAL 与分区结构会在写入前拒绝。

ZIP 的 SHA-256 为 `851bf774ac276e0b8c537c214ea114a89fc44661d6a092adcf2806350c30d287`。

官方 OS2、OS3 和 HyperT 混合底包均完成两种内核的分区重建和读回，每套 38 项安装器检查通过。HyperT 的四条覆盖切换也通过，保持分区大小和原 `vbmeta`。CWB 通过源码分支回归和模块签名、KCFI、导入符号检查，闪屏和完整挂起恢复仍需实机验证。

[OS2 离线结果](os2/verified.json) · [OS3 离线结果](os3/verified.json) · [HyperT 离线结果](hypert/verified.json)

[重编模块和 CWB 回归验证](verified.json) · [睡死日志分析](SLEEP-LOGS.zh.md) · [游戏闪屏原始证据](../r30-standby-sixzone/cardzip/game-flicker/README.zh.md)

# Marble HyperOS r30 UFS 和 Sixzone 维护包

包内保留原 r30 的裸 GKI、Nova 和 Skyward 解密修正版。两版内核和 Skyward 载荷的 SHA-256 与原 r30 一致。

- 安装时读取当前槽的 vendor、vendor_dlkm 和 vendor_boot，按文件和模块重建。ZIP 不含这些分区的整镜像。
- 待机配置按实际 XML 识别，将 Marble UFS 系统挂起的默认档和省电档均设为 2。已设置的配置在后续内核切换时会跳过 vendor 重建。
- Android 的 `msm_drm.ko` 支持 Sixzone 1.7 的 3104 字节布局。Recovery 的显示模块随现有 Skyward 保留。
- 5.10 槽位按 DTBO 表项实际内容与 vendor_boot DTB 识别，允许同样的设备树用不同偏移重新打包。移植系统的部分文本规则按内容追加，原有无冲突规则保留。仍要求兼容的设备树、HAL、AVB 和分区结构。
- 安装器会按当前 vendor 分区大小估算暂存空间。备份选项生成完整的同槽恢复 ZIP。安装结束校验写入，不自动重启或切槽。

离线验收包括官方 OS2.0.215.0、OS3.0.5.0、HyperT 混合底包和从旧 r30 覆盖切换。具体记录见各测试目录。候选仍需实机确认挂起、唤醒、UFS/ICE 和 EIO。

[兼容性测试](compat-tests.log) · [安装器模拟](installer-tests.log) · [OS2 回读](os2/verified.json) · [OS3 回读](os3/verified.json) · [闪屏诊断](game-flicker/README.zh.md)

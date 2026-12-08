# Marble r27 独立 boot 切换镜像

这两份镜像用当前测试机的 HyperT `OS4.0.6.0.XPCCNXM` 底包生成，保留了与实机一致的 boot ramdisk。它们用于已经安装 r27 对应 6.6 驱动、设备树和原有 AVB-OFF 配置的同一组合。匹配依据见 `verified.json` 中的现有分区哈希，不应把单独的 boot 当作原厂 5.10 的转换包。

- `Marble-r27-HyperT-Bare-GKI-boot.img` 内嵌裸 GKI。已离线验证，尚未作为独立镜像上机测试。
- `Marble-r27-HyperT-Nova-boot.img` 内嵌 Nova。与测试机当前 `boot_a` 字节一致，也是这台手机的回滚镜像。

两份镜像各 201,326,592 字节。AVB boot footer 和内容哈希已通过校验，且输出与 r27 完整离线重建的相应 boot 哈希一致。当前测试机的 `vendor_boot_a`、`dtbo_a` 与 `vbmeta_a` 也已只读核对。本次未刷入手机。两份镜像均保留现有 UFS 实现，尚未修复睡死。

# Skyward r30 解密修复

版本仍为 r30。修复版使用单独的文件名，原版 r30 用于对照和回滚。

Skyward 原来用 Data 只读标记启用 Marble 的平台加载器。r30 移除该标记后，KeyMint 回退到通用启动路径，并从 VNDK 加载了缺少必需符号的 `libbinder.so`。本次改用已有的平台 Binder 标记选择加载器，并在识别已运行的进程时使用同一个判定。Data 仍默认可写。

实机采集的 Android 17 库在离线环境复现了原 r30 缺符号错误。修复后的启动路径在这组库和官方 OS3 Android 15 镜像上都通过了 KeyMint、Gatekeeper 和 `ssgtzd` 的动态链接验证。Skyward 的 892 项源码测试和单独运行的加载器选择测试均通过。

Recovery 内只改动 `system/bin/recovery`。签名、回滚索引和分区容量已回读核对。ZIP 只改动 Recovery 载荷与对应哈希，仍可选择裸 GKI 或 Nova。

官方 OS3.0.5.0 和混合 HyperT 各以两版内核通过七分区离线重建与回读，并各通过 36 项安装器模拟。混合 HyperT 上复核了旧 r30 到修复版的两种内核切换及修复版内部切换，覆盖时原 `vbmeta` 逐字节一致。[官方 OS3 验收](os3/verified.json) · [混合 HyperT 验收](hypert-mixed/verified.json)

实机 KeyMint 注册、PIN 解密和内部存储访问待验证。本轮未刷写或重启手机。

[故障证据及源码补丁](../r30-wifi-haptics-pidns/decrypt-diagnosis/README.zh.md)

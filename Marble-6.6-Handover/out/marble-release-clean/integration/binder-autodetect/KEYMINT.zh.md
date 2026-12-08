# Marble Skyward r26 的 KeyMint 查询超时

## 2026-11-20 实机日志

Recovery 位于 A 槽。回读的 `recovery_a` SHA-256 为 `69684056472eb7f2fd7532a638ede57961c046f2ec086f5e6566676eeb088dcd`，与 r26 APEX 修正版一致。

- `13.183544` 挂载 `com.android.runtime` APEX。挂载表显示运行时 APEX 使用 EROFS 只读挂载，VNDK APEX 使用 ext4 只读挂载。
- `13.402290` 的日志记录两个服务管理器都在运行。QSEECOM 已打开 `/dev/qseecom` 并启动监听器。
- `14:55:58.624` KeyMint HAL 记录了添加 `android.hardware.security.keymint.IKeyMintDevice/default` 的尝试。该条日志没有记录调用的返回状态。
- `33.592410` Skyward 等待该实例 20 秒后超时。Data 页面再次尝试时报告密钥服务不可用。流程停在密码校验之前。

## 源码核对

r26 ramdisk 的 `ro.build.version.sdk` 为 `32`，同时带有 `/skyward-platform-binder` 标记，会使用已安装系统的服务管理器。r26 用 ramdisk SDK 选择 AIDL 事务编号，因而可能把新版事务 2 的 `Service` 联合体当成旧版 Binder 对象。等待 KeyMint 的代码会把查询异常归为未找到服务。需要实机复测确认修复后的注册、查询与解锁结果。

即使 Android SDK 相同，服务管理器也可能使用不同的事务表。Android 15 的某些发布版带 `getService2` 与包装后的 `checkService`，AOSP main 则另外定义了 `checkService2`。

- [Android 15 r17 的 IServiceManager AIDL](https://android.googlesource.com/platform/frameworks/native/+/refs/tags/android-15.0.0_r17/libs/binder/aidl/android/os/IServiceManager.aidl)
- [AOSP main 的 IServiceManager AIDL](https://android.googlesource.com/platform/frameworks/native/+/refs/heads/main/libs/binder/aidl/android/os/IServiceManager.aidl)

## 修复范围

发起服务查询或管理操作前按实际应答探测协议。事务 2 返回原生 Binder 对象时使用旧协议。收到 `Service` 联合体后，再用事务 3 区分另外两种协议。每种协议分别使用对应的查找、注册、枚举和声明检查编号。格式异常时报出对应事务或解码错误，不继续猜测编号。

该选择不读取 Android SDK 或 Linux 内核版本。设备的驱动 ABI、APEX 和 KeyMint 实现仍需各自匹配。这轮仅离线修改和验证 Skyward 源码，暂停 Recovery 镜像和 r27 ZIP 的组装。

## 离线验证

在 WSL ext4 上从 r26 源码重放补丁。全量测试 889 通过、0 失败，其中 Binder 新增用例覆盖三种事务表、空句柄、RPC accessor 和畸形应答。Android ARM64 主程序交叉编译成功，SHA-256 为 `c56d0615de7c1b25a2e783f2d46a9573b3542ccdbe7d84d02cc78cc0b1d93c50`。尚待实机验证 KeyMint 查询、Data 解锁和内部存储访问。

## 独立 Recovery 实机测试

Fastboot 确认 Marble 已解锁、A 槽活动且可启动。普通 Fastboot 不支持 `fetch`，回滚使用上轮实机回读一致的 r26 镜像。候选 `recovery-skyward-marble-6.6-BINDER-AUTODETECT-TEST.img` 的 SHA-256 为 `ea2d78842310c0beb7ff8ad1479d92832be60e1876294d59c679882a103431fe`。新旧 Recovery 同用 AOSP 测试签名和回滚参数。此前回读的 HyperT `vbmeta_a` 标志为 `0x3`，本次未写入 `vbmeta_a`。

Fastboot 确认写入 `recovery_a` 并成功启动 Skyward。ADB 首次连接成功，回读两个服务管理器均在运行，运行时 APEX 为 EROFS 只读挂载，`/data` 为 F2FS 只读挂载。用户已在 Skyward 确认 Data 解密成功、内部存储可见。启动后出现一次 USB 掉线，发生在首次成功读取日志和准备最终分区回读之间。

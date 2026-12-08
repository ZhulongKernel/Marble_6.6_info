# Marble 5.10 → 6.6 项目历史

整理于 2026-11-27。项目面向 Redmi Note 12 Turbo／POCO F5（代号 Marble），从小米 HyperOS 原厂 5.10 迁移到 Android 6.6。硬件实测主要来自国行 Redmi Note 12 Turbo。历史 r31 包与后来公开的源码仓库各有独立的版本和验收记录。

## 1. 移植启动与硬件适配

项目从对照 PixelOS 6.6 移植与小米原厂包开始。早期候选在 init、首屏及 Recovery 启动阶段出现过不同故障。逐步配齐 boot、vendor_boot、DTB/DTBO、动态分区映射及早期模块加载后，Nova 组合能够启动并解锁原 Data。裸 GKI 和启用 KSU 的 Nova 都重建过，两版驱动做过签名、KCFI 和导入符号 CRC 核对。

扬声器恢复依靠 Marble 双 AW882xx 配置。相机适配包括 Camera/Synx 和 FastRPC；另一次 Camera2 零帧由测试探针未启动 Binder 工作线程造成，修正后前后摄 PRIVATE/YUV 四组均有出帧记录。背光早期修复曾引入细闪，回滚后改用独立的光线事件和配套 HAL。普通 NFC 标签已实测读写，系统卡包的安全元件会话另行验证。 [早期项目总结](Marble_6.6_内核与Skyward项目总结_2026-11-20.md)

## 2. Skyward 与动态卡刷

早期 Recovery 遇到首屏、SIGSEGV 和 USB 枚举问题。改用 Skyward 后，逐步补齐 USB PHY 依赖、加载时序、linker、APEX 和 KeyMint。r14、r16 有原密码解密并读取内部存储的实测。r19 的一次 OTA 已完成写入和校验，最后激活目标槽时因缺少 SCSI Generic 接口失败；r20 普通 Recovery 与 Fastbootd 加载清单补入 `sg`。r30 阶段 Wi‑Fi、震动做过实测，WebView 属于独立探索。

r20 到 r28 的动态安装器先后处理 YARP 的 loop 节点差异、新增 vendor 文件的 SELinux 标签末尾 NUL、备份权限和覆盖安装暂存压力。双语音量键菜单支持选内核、备份与确认。安装器按现场槽位重建 vendor、vendor_boot 和 vendor_dlkm，并生成恢复 ZIP。r31 自动补依赖候选完成离线验收；3FB35 移植包仍受 DTB/DTBO、AVB 描述符和动态分区组空间限制。 [卡刷与 Recovery 修复链](Marble_6.6_修复链与建仓建议_2026-11-22.md) · [3FB35 对照](out/marble-release-clean/integration/r31-port-3fb35-audit/REPORT.zh.md)

## 3. r29–r31 的内核修复与实机验证

r29、r30 排查了两类休眠现象，包括挂起被唤醒源中止，以及唤醒后多个分区出现 EIO。修复涉及 UFS/ICE 恢复和挂起策略，长时间待机仍缺完整实测闭环。游戏开小窗时的闪屏经对照出现 DRM `EINVAL` 和写回缓冲缺失，随后合入 Sixzone 布局兼容与 CWB 空写回修复。 [r30 合并记录](out/marble-release-clean/integration/r30-cwb-combined/README.zh.md)

Widevine 的 A–E 对照固定原厂用户态并逐步隔离 ioctl 和 ACK。C 组仍出现 Listener 10／会话 129 卡住；D 组的开机诊断显示，收到安全侧状态 1 后，请求先进入返回 `-EOPNOTSUPP` 的占位路径。E 组补齐四项旧 ioctl 的 ABI 转换，将监听器交由原生 QSEECom 分发，并保证先加载 `qseecom_dlkm`。冷启动解锁、Widevine L1、加密帧显示和 211 秒授权样片播放均有实机记录。r31 将 Group E 合入裸 GKI 和 Nova 的安装路径，并移除过渡用 bootconfig 诊断项。 [Group E 实机记录](out/marble-release-clean/integration/r30-widevine/listener10-ab/SUMMARY.md) · [r31 离线验收](out/marble-release-clean/integration/r31-group-e/README.zh.md)

历史 r31 ZIP 的 SHA‑256 为 `bdcb97137b3219c680f2d369d9193c6ae0c9fb3e07f13ff7005652d73887985d`。官方 OS2、OS3 和存档 HyperT 有两版离线记录，Nova 有 A 槽覆盖安装及恢复 ZIP 的回读记录。另有独立的 `flags=0` 离线候选，验收范围以它自己的报告为准。 [历史安装包](out/marble-release-clean/integration/r31-group-e/Marble-HyperOS-r31-Group-E.zip) · [A 槽回读](out/marble-release-clean/integration/r31-group-e/device-install/verified.json)

## 4. 源码公开与复现范围

`Marble-6.6-Porting` 独立公开于 GitHub。`abc2c1e` 发布了 r31‑E 的补丁、修复历史、上游锁定清单与验证摘要；`dc6f56c` 增加了触控、背光和 FastRPC 的自有 C 兼容层与构建脚本，采用 MIT。原创文档和整理的验证资料采用 CC BY 4.0，上游补丁保留各自软件许可与署名。三份用户态库用 Clang 21 及本地 ROM 依赖重编后，SHA‑256 均与历史 r31 产物一致，触控和 FastRPC 的主机行为测试通过。 [公开仓库](https://github.com/CZ-F114514/Marble-6.6-Porting) · [用户态源码提交](https://github.com/CZ-F114514/Marble-6.6-Porting/commit/dc6f56c2d063672a7c9a08af40b4942ac8e94d8c)

公开仓库提供可复现的源码及改动说明。历史卡刷包仍依赖特定厂商库、签名输入及安装环境。`libsdmcore.so` 只公开需要满足的加载、生命周期和背光回退行为。早期 NFC 卡包使用配套的改版 QTEE connector 与 `libmink_marble_66.so`，与 Group E 采用原厂 DRM 用户态的 Widevine 修复是两条链。Group E 配原厂 QTEE connector、移除 NFC 私有 Mink 后的同卡测试仍无专门实机记录。 [厂商输入清单](Marble-r31-E-Audit/docs/VENDOR-INPUTS.zh.md) · [复现指南](Marble-r31-E-Audit/docs/REPRODUCE.zh.md)

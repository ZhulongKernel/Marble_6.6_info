# Marble 6.6 修复链、验证记录与建仓建议

整理于 2026-11-22。范围为 Redmi Note 12 Turbo／POCO F5（Marble）的 Android 5.10 → 6.6 移植、Skyward Recovery 和动态卡刷安装器。11 月 20 日的记录保留了 r20 前后的详细实测，本篇补齐 r21 至 r31，以及模块依赖自动补全和 3FB35 的分析。[早期项目总结](Marble_6.6_内核与Skyward项目总结_2026-11-20.md)

## 修复链和验证过程

| 阶段 | 故障、修复和证据 |
| --- | --- |
| 5.10 → 6.6 首次启动 | 比对原厂和 PixelOS 的 boot、vendor_boot、DTBO、模块及验证链。早期候选在 init 和首屏失败，经串联检查启动 ramdisk、分区映射和模块加载，建立能够启动并保留原 Data 的组合。随后在 WSL ext4 重建裸 GKI 与 Nova，两版共用的重建驱动按签名、KCFI 和导入符号 CRC 校验。 |
| Android 硬件回归 | 扬声器恢复依靠 Marble 双 AW882xx 接线，相机恢复依靠 Camera/Synx 接口匹配。Camera2 的另一轮零帧由探针的 Binder 工作线程问题引起，修正探针后，前后摄 PRIVATE/YUV 四组实际出帧。背光从会引入细闪的方案回滚，使用独立光线事件与配套 HAL。NFC 普通标签实测可读写，系统卡包验证到同卡识别。 |
| Skyward r14 → r22 | 先修 USB PHY 依赖和加载时序、linker、APEX 与 KeyMint，实机验证 Data 解密。之后依次补 Fastbootd、物理按键、OTA 前挂载清理以及 Bash。r19 的 100% 卡点涉及 OTA 最后激活目标槽，r20 给普通 Recovery 和 Fastbootd 增加了 `sg`。官方 OTA 和第三方内核 ZIP 走不同安装路径。 |
| 动态卡刷 r20 → r28 | YARP 实测暴露 loop 设备节点差异和新增 vendor 文件的 SELinux 标签末尾 NUL，修正后继续分别核对内容、权限、时间戳和标签。安装器以双语音量键菜单选择内核、备份和确认。按当前槽现读现场分区，按组件修补 vendor、vendor_boot 和 vendor_dlkm，并生成带回读校验的恢复 ZIP。后续补齐 OS2/OS3 配置、备份访问权限，并减少覆盖安装暂存内存。 |
| r29 → r30 的休眠和游戏闪屏 | 睡死材料中记录到 /data 与只读 /product 的 EIO，另有挂起被唤醒源中止的样本。这两类记录各有采样窗口。修复合入 UFS/ICE 恢复错误处理及挂起档位策略。同款游戏开关 B 站小窗的对照出现 DRM `EINVAL` 和写回缓冲缺失，据此合入 Sixzone 旧布局兼容和 CWB 空写回修复。长时间真正挂起、首次 EIO 及待机耗电仍需要连续实测闭环。 |
| r30 Recovery 回归 | Wi‑Fi 和震动已实测。Data 可写改动曾连带改变 KeyMint 加载器选路，导致 Android 17 上命中错误 Binder 库，随后改为依据平台 Binder 标记选择加载器。旧 vold 密钥兼容按密钥格式处理。独立的 WebView 探索未作为 r31 已验收功能。 |
| Group A–E / r31 | 先还原 5.10 原厂 QTEE 用户态，隔离旧 ioctl 与 ACK 方案。A 能解锁，C/D 冷启动揭示收到安全侧状态 1 后，Listener 10 先进入返回 `-EOPNOTSUPP` 的占位路径，后续才出现状态 2 循环。E 保留 4 项旧 ioctl 结构转换，由原生 QSEECom 路径分发，确保 `qseecom_dlkm` 先于 `smcinvoke_dlkm`。冷启动用户可解锁，L1 硬件会话实际渲染 13 帧加密画面，后续 211 秒 SDR 播放、三次跳转及两次前后台切换未报播放器错误。r31 将两模块合入两版安装路径并移除 vendor_boot 的开机诊断参数。 |
| r31 自动补依赖 | 从签名目标模块的 ELF 元数据求硬依赖闭包，重建 `modules.dep`，对启动阶段从同一驱动集补缺失提供方。删除已知驱动和依赖表的镜像副本测试通过。官方 OS3 首装、存档 Group E 覆盖两版均离线通过。模块外的设备树、HAL、AVB 和分区容量仍分别验证。 |

[源码重建与 ABI](out/marble-release-clean/kernel/audit_kernel.md) · [UFS／Sixzone／CWB 合并](out/marble-release-clean/integration/r30-cwb-combined/README.zh.md) · [Skyward r30 解密](out/marble-release-clean/integration/r30-keymint-fix/README.zh.md) · [Group E 补丁及实机证据](out/marble-release-clean/integration/r30-widevine/listener10-ab/SUMMARY.md)

## 当前可引用的验收

- 发布版 r31 的 SHA-256 为 `bdcb97137b3219c680f2d369d9193c6ae0c9fb3e07f13ff7005652d73887985d`。OS2、OS3 与存档 HyperT 两种内核离线通过。已有 A 槽 Nova 覆盖的实机回读记录，验证报告显示更新了 vendor_dlkm 和 vendor_boot，七分区恢复 ZIP 校验通过。冷启动、解锁及 L1 播放记录对应此前 Group E 实机组合。 [r31 验收](out/marble-release-clean/integration/r31-group-e/README.zh.md) · [A 槽实机回读](out/marble-release-clean/integration/r31-group-e/device-install/verified.json)
- 自动补依赖 ZIP 的 SHA-256 为 `2589ec5052df21d681da96ef9ea1c4071b9fbc7b6534b057a1604f9be438bbc0`，当前验收到离线阶段。3FB35 的设备树组合未匹配，AVB 描述符与分区不符，A 槽分区组还缺约 250.51 MiB。它需要独立的底包适配。 [自动补依赖验收](out/marble-release-clean/integration/adaptive-module-deps/README.zh.md) · [3FB35 对照](out/marble-release-clean/integration/r31-port-3fb35-audit/REPORT.zh.md)

## 清理记录

删除 404 个文件，共 2,379,119,659 字节（2.22 GiB）。包括已经被 Group E 取代的四个 Widevine 实验 ZIP、B/D 整分区测试镜像、两份中断下载和可再生的 Gradle/Python 缓存。三组镜像分别留档：A 用于回退，C 仍是 E 组重建脚本的输入，E 用于重现已验收结果。删除的历史镜像和试验包仍可从各阶段日志及清单查到 SHA-256。清理前后复核了 r31、自动补依赖包和 A/C/E 镜像；Git HEAD 及原有已跟踪文件的工作树状态一致。 [清理清单](out/marble-release-clean/integration/CLEANUP-2026-11-22.json)

## 建仓建议

**把发布入口做成独立的 Marble 集成仓库，内核和驱动按各自的上游维护 Fork。** 集成仓库放安装器、分区布局规则、依赖解析、构建脚本、兼容矩阵、源码锁定清单、测试及修复文档。可先用补丁队列配合精确的 Git 提交号，等需要跟踪上游、开发分支或提交 PR 时，再为涉及的源码建 Fork。若近期只能建一个，先建集成仓库。

| 源码 | 本地核对的基线及建议 |
| --- | --- |
| `android_kernel_xiaomi_sm8450-6.6` | 本地浅克隆的 `seventeen` 指向 `225ffe72c6f3d2a285bb682b33157d9b85daf52b`。建立保留历史的 Fork，放 GKI 配置、独立内核修复和通用可上游化变更。 |
| `android_kernel_xiaomi_sm8450-modules-6.6` | `65014260f19ab34922f2a3a2069a90fc0191bf95`。Group E 的 ABI 与 Listener 改动在这一套驱动源内，连同音频、相机、显示模块的适配单独维护。 |
| `android_kernel_xiaomi_sm8450-devicetrees-6.6` | `5d1f51925eacddb7425daa2b87f2724ae6abb473`。先当作锁定依赖，新增实质 DTS 修复时再决定独立 Fork。 |
| `kirklin/skyward` | r14/r20 的归档来源为 `c5e09f6eb644e75e051b309f98d6745ccbc97d81`。最终发布清单另记实际 Recovery 版本与补丁。按其原有许可、版权和署名维护，记录适配贡献者 ZeroArch。 |

[上游内核地址](https://github.com/tgiraud2007/android_kernel_xiaomi_sm8450-6.6) · [Skyward 上游](https://github.com/kirklin/skyward) · [GitHub Fork 说明](https://docs.github.com/en/pull-requests/reference/forks)

现有 `For_Marble` 主 Git 包含 Ubuntu、UniXNU 和设备恢复资料，且已有其他工作留下的工作树变化。适合从审过的源码、补丁与文档建立干净的发布历史。签名私钥、原厂或第三方 ROM、完整分区回读、恢复包、带设备标识的日志及临时构建目录保留在本地。对具备分发权的交付 ZIP，使用 Release 附件配 SHA-256、对应源码版本和验收说明。小米内核的远端分支可见性和可 Fork 状态在实际建仓时核对，本报告的基线来自本地 Git 与构建记录。 [GitHub 大文件说明](https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github)

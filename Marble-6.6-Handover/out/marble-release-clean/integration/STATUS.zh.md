# Marble r20 源码重建状态（2026-11-20）

## r27 Recovery 与备份权限

- Skyward 改为根据 Binder 应答识别服务管理器协议。独立 Recovery 已在 Marble A 槽启动，两个服务管理器上线，APEX 与 Data 只读挂载。用户确认解密成功且内部存储可见。包内 Recovery 可逐字节还原成同一签名镜像。 [故障与实机记录](binder-autodetect/KEYMINT.zh.md) · [与 r26 的 ZIP 内容比对](r27-zip-diff.json)
- 选择备份时，`MarbleKernelBackups` 目录设置为 `0755`，恢复 ZIP 的内容校验通过后以 `0644` 发布。跳过备份可继续进入最后的刷入确认，适用于新关闭 AVB 和已关闭 AVB 的两条路径。29 项安装器模拟回归通过。 [安装器模拟回归](binder-autodetect/r27-installer-source.log)
- [r27 卡刷包](Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r27.zip)长 429,614,193 字节，SHA-256 为 `0e5eac748de39105af0c7e0f84ba60d4435089b718fda4a2d95a39dac6ad81a8`。裸 GKI 和 Nova 均通过 [OS2](r27-os2/verified.json)、[OS3](r27-os3/verified.json)、[纯净 HyperT](r27-hypert-clean/verified.json)、[混合 HyperT](r27-hypert-mixed/verified.json)的完整离线重建、AVB 和安装器模拟验证。三种扩容布局均通过[回滚验证](r27-resize.log)。实机通过的是包内 Recovery，r27 整包为离线验证。

## r26 启动与安装排障

- 实机恢复 ZIP 原权限为 `0600`，从 Android 共享存储读取报 `EACCES`。已仅将该 ZIP 调整为 `0644`，普通 ADB 可通过 `/storage/emulated/0` 完整读取，SHA-256 与刷入后首次校验一致。安装器源码已改为校验完成后再发布可读 ZIP，并设置新备份目录的媒体组权限。 [权限与安装回归测试](r26-device-test-nova/backup-permission-fixture.log)

- ADB 已通过恢复界面「重试」启动回滚后的 A 槽。 `5.10.271-Melt-Guxin12` 报告启动完成，`/data` 已经挂载为 F2FS，用户仍在锁屏。上一轮失败的时间在 pstore 和厂商故障日志索引中均没有可用记录。 [回滚后的 Android 参考](r25-device-test-nova/retry/restored-android-crypto-reference.txt)
- 混合 HyperT、纯净 HyperT 和 OS3 的 boot ramdisk 文件、vendor ramdisk 非模块文件及加密选项一致。r20 与 r25 的七个存储、加密及安全服务模块有不同的整文件哈希，但比较的代码段和只读数据段一致。r25 同时更换了其他启动输入，现有证据不足以归因到 Android 的具体失败调用。 [镜像配置对照](r25-device-test-nova/retry/boot-config-comparison.json)
- HyperT 实机的 `com.android.runtime.apex` 使用 EROFS。由同一份实机文件离线复现旧版的 ext4 挂载报错后，按 EROFS 只读挂载成功，确认 linker 和三个 Bionic 运行库均在。Skyward r26 按超级块识别 EROFS 或 ext4，ext4 继续禁止日志回放。884 项测试通过，只有 Recovery 主程序替换，已检查 Bash、system-init 和其余 970 个条目、签名公钥及回滚索引。 [APEX 挂载复现](r25-device-test-nova/retry/hypert-runtime-apex-test.json) · [Recovery 签名校验](r26-recovery/verified.json)
- r26 对已经关闭 AVB 的底包保留整份原 `vbmeta`。本次生成的分区仍用独立签名根验收，安装前复核原 `vbmeta` 哈希，匹配后跳过写入，恢复 ZIP 仍覆盖七个分区。模拟验证包括原镜像保留、预检后发生变化而拒绝写入、及恢复 ZIP 还原。 [r25 与 r26 ZIP 逐项差异](r26-zip-diff.json)
- [r26 卡刷候选](Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r26-OFFLINE.zip)的文件长度为 429,610,606 字节，SHA-256 为 `79cc94abfc4aee4b5dd589f57c491329aba653b9b648ac0165ba224909a5df8c`。官方 [OS2](r26-os2/verified.json)、官方 [OS3](r26-os3/verified.json)、[纯净 HyperT](r26-hypert-clean/verified.json)及 [混合 HyperT](r26-hypert-mixed/verified.json)各通过双内核离线重建和 27 项安装器用例。三个需要扩容的布局通过[扩容及回滚](r26-resize.log)。
- 原 5.10 TWRP 已在混合 HyperT A 槽安装 r26 Nova。Android 实测为 `6.6.144-4k-marble-r1`，`sys.boot_completed=1`，`/data` 为 F2FS，用户状态为 `RUNNING_UNLOCKED`。USB 在安装阶段掉线，连接恢复后的独立回读覆盖七分区和 465 个厂商路径，原 `vbmeta_a` 哈希一致，手机里的恢复 ZIP 七份原分区全部验过 SHA-256。Skyward r26 镜像已回读核对，Recovery 里完整的解密路径待独立上机验证。 [实机回读及恢复包](r26-device-test-nova/installed-r26.json) · [厂商文件校验](r26-device-test-nova/installed-vendor-files.log)

## r25 兼容策略

- [r25 卡刷包](Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r25.zip)已发布到工作区。SHA-256 为 `9a568c05318974fb50cb15b4fdb7c18ae3d81017949d350c370ee586e4a242b8`。官方 [OS3](r25-flex-os3/verified.json)、官方 [OS2](r25-flex-os2/verified.json)、[纯净 HyperT](r25-flex-hypert-clean/verified.json)和 [A 槽混合样本](r25-flex-hypert/verified.json)均通过裸版、Nova 和 24 个安装器用例。OS2 和两套 HyperT 的实际目标容量均通过[扩容与还原测试](r25-resize.log)。本轮未刷机。
- r25 根据当前设备树、DTBO 和分区结构选择 OS3 或 OS2 配方，也兼容这次采集的 HyperT 混合设备树。源 boot 的内核版本和源模块的字节指纹不参与匹配。vendor_boot 和 vendor_dlkm 的旧驱动与加载清单按文件类型整体替换，待装 6.6 载荷仍按包内哈希和镜像签名核验。保留原启动 ramdisk、bootconfig 和无关 vendor 文件，针对性 vendor 文件补丁仍按输入校验，最终确认前需生成还原 ZIP。
- OS2 配方按此次核对过的 Marble SoC／板型 ID 限定范围。保留 HyperOS OS2 原始系统子链并在电脑验证，安装产物的顶层 AVB flags 为 3。其他设备树格式、板型和未经验证的 HAL 组合仍可能被预检拒绝。
- 原 ZIP 与当前 A 槽的差异及归因见 [HyperT OS3 来源核对](hypert-readonly/OS3来源核对.md)。原 ZIP 中三份启动镜像与 OS3 原厂一致，实机 A 槽保存了混合 Melt／Glow 组合。纯净 vendor_dlkm 和原厂文件等价，纯净 vendor 包含移植本身的改动。

## 官方 OS2.0.215.0 底包核对

- 用户提供的 OTA 为全量包。已分段提取 boot、DTBO、vendor_boot、vendor、vendor_dlkm、vbmeta 和 vbmeta_system，七个镜像均与 [OTA payload 清单](os2-ota-manifest.json)的大小及 SHA-256 一致。
- 源内核为 `5.10.226-android12-9-00064-gea4a6f067d3f-ab12969919`，boot header v4，根和系统 vbmeta 签名均通过，flags 为 0。现有 ZIP [预检](os2-preflight.txt)停在 DTBO 配置匹配。OS2 的 44 项 DTBO 表和 vendor_boot DTB 都不同于 OS3。
- [逐文件比对](os2-compatibility.json)显示 vendor 的 18 项改动基线全部匹配。vendor_dlkm 有 313／543 项、vendor_boot 有 357／369 项不匹配。vendor_boot 的非驱动文件、ramdisk 分段元数据和 bootconfig 与 OS3 一致。后续可复用 vendor 补丁和安装框架，OS2 仍需独立的设备树与驱动配方及两版全量验收。
- [设备树选择条件比对](os2-tree-mapping.json)发现，按从 0 开始的索引，OS2 的 Marble DTB 7 唯一匹配 6.6 的 DTB 1。OS2 的 DTBO 17 和 26 都匹配 6.6 的 DTBO 2 的板型和 SoC 条件，但两个原厂条目的内容不同，且均与 HyperT 单项 DTBO 不同。另有 3 个 OS2 Marble DTBO 条目没有完全相同的选择条件。适配时还需判断各实际板型的选中项。

## HyperOS 多底包候选

- [多底包 ZIP](Marble-5.10-to-6.6-Skyward-r22-HyperOS-Profiles-AVB-OFF-OFFLINE.zip)的 SHA-256 为 `00c4684374c7aa4c1a708d4e72e0de338ec8c8a359f919ce7f31355efc3e90d1`。同一包识别官方 OS3.0.5.0 配方和 [HyperT OS4.0.6.0 专用配置](hypert-profile/profile.json)。HyperT 配置按七个输入镜像的大小与 SHA-256 匹配，调用模块配方和匹配实际 SM7475 板型的 DTB／DTBO。
- [官方底包验收](hyperos-profiles-final-stock/verified.json)和 [HyperT 实机采样副本验收](hyperos-profiles-final-hypert/verified.json)均通过裸版和 Nova 的七分区离线重建、回读以及 24 项安装器测试。HyperT 保留原 boot ramdisk。其 vendor 使用整镜像哈希校验以保留原容量。[布局副本测试](hyperos-profiles-final-hypert/resize.log)验证了 vendor_dlkm 从 28,925,952 字节扩至 310,378,496 字节并恢复原大小。
- 真机刷入与启动仍待验证。适用范围按硬件层指纹决定。其他只修改系统层且仍符合现有配方的移植包可使用对应配置；更换启动镜像、设备树或驱动基线的变体需要单独验收。

## AVB-OFF 移植兼容候选

- [AVB-OFF 独立 ZIP](Marble-5.10-to-6.6-Skyward-r22-AVB-OFF-OFFLINE.zip)已完成[官方底包两版全量验收](avb-off-stock-verification/verified.json)、[已关闭 AVB 的模拟移植底包验收](avb-off-repack-verification/verified.json)和 24 项安装器测试。SHA-256 为 `36b96fbe58b1acd2d7079b1e9d8b0a68071d66953abd75fa7fbdbb398124ed85`。手机尚未安装本包。
- 独立 ZIP 仅面向已解锁的 Marble，最终确认前需生成恢复 ZIP。写入计划中的顶层 `vbmeta` 使用 `flags=0x3`，安装阶段仍使用 `avbtool` 校验本次重建的映像、签名和 Recovery 子链。底包若原先启用了 AVB，暂存阶段同时完整验证原有系统子链。底包若原先已关闭 AVB，原系统分区不进入写入计划，暂存验证只覆盖本次重建的分区和 Recovery。两条路径都继续校验原启动分区、DTBO 和驱动配方。
- HyperT 实机只读比对结果见[驱动兼容性报告](hypert-readonly/driver-compatibility.json)。`vendor` 的 18 个修补项匹配。 `vendor_dlkm` 有 317 个配方项不匹配，另有 6 个配方外驱动或模块配置文件。 `vendor_boot` 有 360 个配方项不匹配，且其唯一 DTB 与官方底包的 14 个 DTB 均不相同。现场使用索引 0 启动，这是 HyperT 的唯一 DTBO 条目，6.6 配套 DTBO 中相同板型和 SoC 选择条件的条目位于索引 2。需要按 HyperT 的实际启动配置和驱动布局另做验证。

## r22 接续构建（2026-11-20）

- [r22 签名与装配报告](../recovery-r22/candidate.json)记录了从实际 r21 源码构建的 Recovery 主程序和从对应 r14 源码构建的 system-init。回归测试 881 通过、0 失败。相对已实机启动的原 r22，替换这两个 ELF 和 71 个已通过签名、KCFI 和导入符号 CRC 校验的模块，其余 898 个 ramdisk 条目一致。静态 Bash 5.3.9 与原 r22 字节一致，完成 `#!/sbin/bash` 加 `ui_print` 的离线测试。Recovery 叶使用公开 AOSP 测试夹具，公钥与原子链一致。
- [最终 ZIP 审计](r22-final-audit.json)覆盖两版内核、598 个 6.6 模块位置、嵌套 ZIP 和 Recovery ramdisk。实际解压并扫描了 5364 个压缩 ELF 调试区，检测到的本机路径为 0。原归档中的六个原厂 5.10 模块与 copylib 清单按基准哈希校验。模板对照只接受预检代码指定范围和重建载荷的差异。
- 最终 r22 ZIP 已用官方 OS3.0.5.0 底包分别重建裸版和 Nova。两版各七个目标镜像回读一致，完整 AVB 通过。22 个安装器用例通过，包含 TWRP 两项锁属性为空、内核 bootconfig 报 orange 的现场组合。见 [验收报告](r22-final-verification/verified.json)和[安装器测试](r22-final-verification/installer-fixture.log)。
- [发布候选](Marble-5.10-to-6.6-Dynamic-Skyward-r22-SOURCE-REBUILT-OFFLINE.zip)已复制并核对为 429,306,174 字节，SHA-256 `90d1e38827ebb156cfe27e1fb9ef41279a8c66f2f921b2df5827fa86fede407c`。实机启动及第三方底包的预检后兼容性待验。

## r20 历史记录

这不是刷入成品。只在电脑端构建和验证，不连接手机。用户要求保留 Codex 既有功能修复，不允许修改原二进制或用厂商密钥，不覆盖原包。

## 已验证

- 参考包 `Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip` SHA-256 `c99c5afd7eb7c445db132e85fe6a11eba2c11ef064d0fc743a857217208a9eb1`，ZIP CRC 通过。当前源 `install.sh`、`stage.py`、`partition-recipes.py`、`image_layout.py`、`avbtool.py` 与参考包内对应入口均字节一致（只归一化工作站 CRLF）。原包模拟安装 11 项通过。
- [`r20-audit-final.json`](r20-audit-final.json)：441 个 vendor_dlkm、86 个 vendor_boot、71 个 Recovery 中的自编译模块位置带旧 `-dirty` 版本。4 个本机路径命中：显示、Wi‑Fi、Recovery 主程序、system-init。Recovery boot header v4 不带 kernel，6 个 5.10 模块和 copylib.txt 与原厂字节一致，应原样保留。
- [Recovery 重建](../recovery/README.md)：两个 ELF 真实源码重建，路径审计与 ABI 元数据比对通过，881 测试通过。需要两套内核兼容的新模块方能签名装配。不要单刷两份 ELF。
- [内核/驱动预检](../kernel/audit_kernel.md)：预检覆盖原包所有 604 个模块位置（598 个 6.6 + 6 个原厂 5.10）。与 11/16 冻结来源的实际变化六项：`camera.ko`、`ipam.ko`、`machine_dlkm.ko`、`msm_drm.ko`、`msm_video.ko`、`pinctrl-waipio.ko`。Recovery 用较早独立显示驱动，不用 vendor ALS 变体。保留 seccomp、设备音频/相机/独立背光协议；非模块载荷（含厂商 HAL 及 NFC/卡包配套库、DTB 和安装安全检查）必须逐字节保持。

## 继续条件

1. 裸版第一次因宿主 C 盘触及 31 GiB 保护线停机；之后确认可用空间自然恢复到约 45 GiB，未删文件，以同源 checkpoint 核对后续编成功。`rootless-cold01-Image` SHA-256 `ca37f24309c9ed1e33c124f33c4ce68e33ba6e0f1bfc461e32400b1b48ac9bf1`，ARM64，release `6.6.144-4k-marble-r1`，未发现本机路径；这不是刷入成品。Nova job `bash-71156aedf1ab4954`，外驱 job `bash-f84f8a1acf78419a`。正式核验前必须收据，不降低 31 GiB guard。WSL ext4 自报空间不代表宿主可用量。
2. 继续 [`build_drivers.py`](../kernel/build_drivers.py) `cold01`、[`verify_drivers.py`](../kernel/verify_drivers.py) `cold01 cold01`。两内核必须共用 ABI/签名通过的新模块，遵循现有编译计划。`outputs/android` 441 个、`outputs/recovery` 71 个及 `verified.json` 是打包前置项，不从旧组件补位。
3. [`rebuild_components.py`](rebuild_components.py) 用原版 ZIP 和完整新 Android 模块目录生成新 components ZIP；71 个模块加已建成的两份 ELF 按 [Recovering 打包说明](../recovery/PACKING.md) 组装独立 Recovery。只能用经过实际 AVB 公钥核对的同一 AOSP 公开测试夹具，不用 OEM 密钥，不改父链及 rollback indices。
4. WSL ext4 新目标目录用原 [build.py](../../marble-66-analysis-20261115/marble-dynamic-cardzip/build.py) 的 `--components --kernels --recovery --release-audit --release` 模式在临时路径构建。`--kernels` 含 `Image-{rootless,nova}-OFFLINE`、`{rootless,nova}-release-build.json`（同实际构建报告 SHA）。`--release` 是 `6.6.144-4k-marble-r1`；`--release-audit` 指向 [`audit_release.py`](audit_release.py)。Recovery 镜像目录需为这份新产物生成 SHA256SUMS。成功生成的临时 ZIP 不是验收；不要直接给用户刷入。
5. [`compare_template.py`](compare_template.py) 和 [`verify_candidate.py`](verify_candidate.py) 检查完全保留非目标载荷、官方底包两版分区重建及全 AVB；原包不受影响。只有全项通过才发布独立候选及 SHA-256。真实设备启动、功能和官方 OTA 目标槽激活未实测。

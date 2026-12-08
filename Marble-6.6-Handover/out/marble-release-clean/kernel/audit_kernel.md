# r20 内核与驱动：离线来源核对（候选，不是刷写说明）

**来源预检已通过；这不等于新候选已通过。** [逐项预检](preflight-01.json) 对照实测 r20 ZIP（SHA-256 `c99c5afd7eb7c445db132e85fe6a11eba2c11ef064d0fc743a857217208a9eb1`）。共 604 个模块放置位置，598 个源于本项目 6.6，6 个是需原样审计保留的原厂 5.10 音频模块。Recovery 不携带独立 kernel Image。未接手机、未修改启动分区、不制作卡刷包。

| 区域 | 数量 | 来源与例外 |
|---|---:|---|
| Android `vendor_dlkm` | 441 | 435 与 11/16 已签名源构建冻结 SHA 相同；只有 6 个后续差异，见下。|
| Android `vendor_boot` | 86 | 同名项与 `vendor_dlkm` 同 SHA；85 个冻结原版、1 个 pinctrl 的 softdep 修正。|
| Recovery 自编模块 | 71 | 71 个全部来自 11/16 原冻结 SHA，其中显示**必须是旧版功能的独立源码重编结果**，不是 Android 的 ALS 变体。|
| Recovery 原厂模块 | 6 | `adsp_loader_dlkm`、`gpr_dlkm`、`q6_notifier_dlkm`、`q6_pdr_dlkm`、`snd_event_dlkm`、`spf_core_dlkm`，旧 5.10 原厂内容按 SHA 定位。不是 6.6 自编项，不改 release、不摘签名、不清洗原厂字符串。|

## 2026-11-20 首次冷构建结果

`rootless-cold01` 在全新 WSL ext4 目录开始真实 `Image modules` 构建，`olddefconfig` 和逐字节生效配置检查已过。[实际 Clang 命令记录](<WSL_HOME>/marble-release-clean/kernel/rootless-cold01/out/init/.main.o.cmd) 显示 Android Clang 18、KCFI、源码/输出映射和 debug compdir 已生效。构建守护在本任务 WSL 目录使用 2,519,089,152 B（2.35 GiB）、宿主可用 32,362,799,104 B（30.14 GiB）时停止，低于运行门槛 31 GiB；不是编译器报错。**未得到新 Image，也未进入模块签名或新双内核 ABI 放行。** 保留原目录，不需要重拷源码；`--resume` 仅在空间满足且源/签名/配置/编译映射核对通过时继续。不要在空间不足时反复运行。

## 版本与源码

- 主内核 `225ffe72c6f3d2a285bb682b33157d9b85daf52b`，公开源 [tgiraud2007/android_kernel_xiaomi_sm8450-6.6](https://github.com/tgiraud2007/android_kernel_xiaomi_sm8450-6.6)。预检逐一核验纯基线的 78,455 个 Git blob 路径，对两份 r20 源树逐一记录 tracked 差分。外部模块基线 `65014260f19ab34922f2a3a2069a90fc0191bf95`：9,168 项与实际旧编译树对比，除已记录 9 个补丁差异外无漂移。设备树 `5d1f51925eacddb7425daa2b87f2724ae6abb473` 为历史锁定输入，本任务未重编设备树。
- 编译环境为 [Android LLVM](https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86) 工具子集 `921f6da692b1ffc96a0daa7e741373f0089d40b0`，r510928/Clang 18，非 Linux 系统自带 Clang；不声称完整工具链仓库已下载。
- 两内核真实 release 均为 `6.6.144-4k-marble-r1`；旧 GKI SHA-256 `86dc7c6b2c5e73431e864566a38db39c0055e7da83a223fe57f0dba8d374f761`，Nova `11300c3cdaa144bd75c41a17aa7cefe32a066c72c020dfbdc29162e33b294afb`。对应的源树、配置、旧 Image、证书与 r20 一致。两份生效配置按原样编译，均保留 detached seccomp 修复；rootless 的 `CONFIG_KSU` 关，Nova 开。Nova 源 `1439545f12bffe0263690ba862139b70ee5f20cf` + 维护补丁，没有为隐藏能力或绕过检测加入功能。已有用户态 NFC/卡包私有 Mink 配对、HAL 和分区修复不属于内核源码变更，不用假想的 NFC 内核补丁替换它们。

## 六个功能差异如何保留

- `camera.ko`：在原 pinned 相机代码启用 `CONFIG_MSM_GLOBAL_SYNX` 及对应 synx v1 头，必须保留 `synx_register_ops`、`synx_deregister_ops` 与提供者 CRC。不得复活已撤回的 HAL 缓冲配置。具体见 [相机编译记录](../../marble-66-analysis-20261115/camera-synx-20261116/build.py)。
- `machine_dlkm.ko`：独立按 `TARGET_PRODUCT=marble` 编译并验证 `CONFIG_TARGET_PRODUCT_MARBLE`，保留双 AW882xx 驱动接线；同一音频组其余模块不偷换成该变体。见 [历史构建](../../marble-66-analysis-20261115/audio-marble-machine-20261116/build.py)。
- `msm_drm.ko`：Recovery 编译原始冻结版；Android 使用相同显示基础源、原 hooks 和经验证的 `light_events` C 实现，不复用会导致闪烁的 `disp_feature` 实验版。参见 [独立显示源](../../marble-66-analysis-20261115/als-wallet-verified-20261119/als-isolated-component/dsi_display_legacy_als.c)。
- `ipam.ko`、`msm_video.ko`、`pinctrl-waipio.ko`：应用已冻结的三个源差分，保留 MDT/SCM、ARM SMMU、MMRM 与虚拟 TLMM 的正确配置和依赖。不从旧 `.ko` 二进制补字符串。详见 [softdep 来源](../../marble-66-analysis-20261115/source-build/softdep-source-revision.json)。

## 运行与放行

[预检](audit_kernel.py)、[冷构建入口](build_kernel.py)、[模块构建入口](build_drivers.py)及[双内核签名和 ABI 放行](verify_drivers.py) 均定位全新隔离目录。禁止复用旧 `.o/.ko` 当编译结果；归档的独立 Image/配置/证书及各模块 SHA 仅作输入对照。签名私钥仅在本机 WSL 的私有构建环境，不进入交付目录。所有完整性断言应正常生效（Python 不用 `-O`）。

硬门槛：生效配置、真实 release、CFI/SCS/MODVERSIONS/SIG_PROTECT、双方编进 Image 的同一证书；每个模块的来源、导入 CRC/强符号提供者闭包、功能变体、ELF/KCFI、签名可验证、路径扫描；Recovery 6 个原厂例外按原字节保留。没有完成新验收前不能声称新产物可发布或已实机通过。

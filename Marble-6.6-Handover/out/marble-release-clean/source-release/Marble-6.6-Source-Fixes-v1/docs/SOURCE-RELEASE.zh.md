# Marble 6.6 独立源码修复发行

发行候选 **Source Fixes v1**。适用于在公开源码基线上集成单项修复。不能作为 r31 卡刷包使用，也不能替代 Redmi Note 12 Turbo／POCO F5 的完整系统构建。

## 发哪些修复

| 补丁 | 用途和上游基线 |
| --- | --- |
| [UFS/ICE 恢复](../patches/kernel/ufs-resume.patch) | 内核侧传播供电、时钟与 ICE 恢复错误。源码适用于锁定的内核 225ffe72。设备待机策略的诊断宏默认留空。 |
| [CWB 空闲写回](../patches/drivers/cwb-idle.patch) | 公开显示驱动侧处理没有输出缓冲的空闲 CWB 提交。在驱动树 65014260 下的 qcom/opensource/display-drivers 应用。 |
| [seccomp 公共内核改动](../patches/kernel/seccomp-detached-filter.patch)与 [Nova 维护补丁](../patches/nova/nova-maintenance-source.patch) | Nova 组合在内核 225ffe72 中释放已分离的过滤器，对应 Nova 1439545 的调用和构建调整。按下节命令只将 seccomp 补丁中的公共内核改动应用到内核树，再应用单独的 Nova 补丁。 |
| [CPU 亲和性诊断](../patches/kernel/affinity-einval-diagnostics.patch) | 可选诊断。在亲和性恢复失败时记录掩码，不改变调度结果。适用于锁定的 225ffe72。 |

[来源锁定](../config/upstream-lock.json) · [Linux COPYING](../LICENSES/Linux-COPYING.txt) · [GPL v2 原文](../LICENSES/GPL-2.0.txt) · [Linux 系统调用例外](../LICENSES/Linux-syscall-note.txt)

## 在干净的公开源码树上使用

从来源锁定清单取得准确提交。以下命令只做应用预检。KERNEL、MODULES 和 NOVA 分别指向上游内核、驱动和 Nova 源码树，PATCHES 指向本包的 patches 目录。

~~~sh
git -C "$KERNEL" apply --check "$PATCHES/kernel/ufs-resume.patch"
git -C "$KERNEL" apply --check "$PATCHES/kernel/affinity-einval-diagnostics.patch"
git -C "$MODULES" apply --check --directory=qcom/opensource/display-drivers "$PATCHES/drivers/cwb-idle.patch"

# 仅在构建 Nova 版时执行
git -C "$KERNEL" apply --check --exclude='KernelSU/*' "$PATCHES/kernel/seccomp-detached-filter.patch"
git -C "$NOVA" apply --check "$PATCHES/nova/nova-maintenance-source.patch"
~~~

选定需要的补丁后去掉各自的 --check，再按对应上游的构建方式编译。Nova 版需要将使用补丁的 Nova 源码作为内建内核组件参与同一次构建。两个树的修改要一起使用。

这批补丁能够在相应公开源码树上进行应用检查。手机仍需要匹配的设备树、驱动配置、现有 ROM 及其底层支持。待机、显示和相机等功能需回到实际目标环境验证。

厂商依赖功能的支持范围、获取合法本地输入的步骤见 [厂商依赖适配说明](VENDOR-DEPENDENT-FIXES.zh.md)。历史 r31 ZIP 只作独立归档。来源、版权和鸣谢见 [鸣谢](../ACKNOWLEDGEMENTS.md)。

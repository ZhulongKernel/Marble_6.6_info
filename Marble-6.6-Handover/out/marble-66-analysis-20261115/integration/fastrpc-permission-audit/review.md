# FastRPC 节点权限与原版 SELinux 最小映射审查

本报告仅读取保存的运行节点清单和本地候选原版策略，不访问手机、不修改镜像/策略。原vendor只读挂载中的 ueventd.rc、file_contexts、vendor_sepolicy.cil 均已逐字节hash核对与本报告使用的stock副本一致。

## 可证明事实

当前四个新节点 `/dev/fastrpc-adsp-secure`、`/dev/fastrpc-cdsp`、`/dev/fastrpc-cdsp-secure`、`/dev/fastrpc-sdsp-secure` 均为 **0600 root:root / u:object_r:device:s0**。live保存的uevent配置与原vendor文件字节完全相同，只对旧名配置：

| 原节点 | DAC | SELinux类型 |
|---|---|---|
| /dev/adsprpc-smd | 0664 system:system | vendor_qdsp_device |
| /dev/adsprpc-smd-secure | 0644 system:system | vendor_xdsp_device |

候选配置对 `/dev/fastrpc-*` 没有显式uevent或file_contexts规则。正常HAL/daemon并非root，因此即使先解决旧节点名ENOENT和RPC ABI，新的0600权限仍是一道独立阻挡；默认device标签也未复用原DSP授权。不能通过给予全部device访问来替代精确规则。

原版策略已存在这些直接授权：

| 域/属性 | vendor_qdsp_device | vendor_xdsp_device |
|---|---|---|
| vendor_sensors（sscrpcd） | 无所列直接规则 | ioctl/read/open/map等，6274行 |
| hal_sensors_default | 无所列直接规则 | ioctl/read/open/map等，4982行 |
| hal_camera→hal_camera_default | ioctl/read/open/map等，4579行 | 直接hal_camera_default规则，4603行 |
| vendor_adsprpcd | 4136行 | 4137行 |
| vendor_audioadsprpcd | 4186行 | 4187行 |
| vendor_cdsprpcd | 4227行 | 4228行 |
| vendor_lowirpcd_service | 无所列直接规则 | 6785行 |

这里列的是原vendor CIL直接规则及明确camera属性成员，未声称穷尽平台合并后的有效策略。现有root模块也可能修改运行策略，当前未读取livepolicy。

sscrpcd以system用户、system/wakelock组运行；sensorsHAL以system用户运行；camera provider以cameraserver用户、含system组运行。原权限体系已为这些主体设置相应标签规则。一般现有HAL规则没有chr_file write，不能无证据额外加write。

## 与实际驱动对应

Pixel内核config2027行 `CONFIG_QCOM_FASTRPC` 未启用，不能把上游in-tree驱动当实际活动实现。运行清单加载外部 `frpc_adsprpc`。固定模块源码 `integration/camera-fastrpc-audit/module-fastrpc.c` 6072–6100行按domain注册miscdevice，6087–6088行生成 `fastrpc-%s%s`，通过 `-secure` 区分；该函数不设mode，实际节点即上面的默认0600状态。RPC ioctl/库ABI另由image agent独立核对，本报告不重复该结论。

## 条件式最小权限映射（未实施）

只有在**准确库ABI、DSP domain/session及secure语义都通过验证后**，才可考虑给确切的新secure节点复用 `vendor_xdsp_device`、原0644 system:system；给确切nonsecure节点复用 `vendor_qdsp_device`、原0664 system:system。这可以复用原allow规则，而无需新加HAL→generic device授权。

这只是静态可行性：旧节点可能复用多个DSP域，不能把旧adsprpc-smd-secure盲目软链到某一个newendpoint。对新节点复用原类型也会继承该类型全部原授权；若需比原体系更细的逐DSP限制，应另设专用类型并做完整策略设计，不能把本表称为绝对最小权限。权限映射更不能修复不同的ioctl、remoteprocess、DMA/cache或安全语义。

结论：**原版具备可复用的DSP授权类型；当前新节点缺少名称对应的精确DAC/label配置。但仅改权限/节点名不足以证明兼容，当前不应实施策略补丁。** 不使用0666、permissive、通配device授权或未审ABI的假节点/软链。具体行号、全量直接DSP规则、四节点记录与输入SHA见 `review.json`。

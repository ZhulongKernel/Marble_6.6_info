# 江南烟雨断桥殇 N12Turbo 4.0.6.0 移植包与 r31 离线对照

样本为 `N12Turbo_移植17 4.0.6.0[3FB35].zip`，SHA-256 为 `38a07632141df67d6edc2269ef61682c09e2e7106ba711927e11d5a8acbd65c5`。以发布版 r31 的 stage 代码和组件为对照。只读取归档及普通镜像，未运行移植包附带的刷写程序。

## 包内结构

ZIP 有 48 个条目（含目录）。`META-INF/com/google/android/update-binary` 供 Recovery 安装，`Windows-Flash.bat` 供 Fastboot 线刷，`bin/` 和 Windows 驱动目录供这两个入口使用。`images/` 有 28 份文件，包含 boot、vendor_boot、dtbo、recovery、两级 vbmeta、固件镜像，以及包含逻辑分区的 `super.img.zst`。Windows 脚本标注作者为江南烟雨断桥殇。这份 ROM 自身的 Recovery 脚本还包含写入两槽启动固件、整段 super 和清除 FRP 的操作。r31 的现场修补流程独立于该脚本。

| 镜像 | 文件或属性中的实测值 |
|---|---|
| boot | Android v4，`5.10.237-Fuutao-Qn_miao-source-gc28e50058` |
| system | `missi`，Android 17 / SDK 37 |
| product | `pudding/miproduct`，`OS4.0.6.0.XPCCNXM` |
| vendor | `marble`，属性写为 `OS3.0.1.0.VMRCNXM`、Android 12 / SDK 32。属性本身不足以确定整套文件的来源 |
| super | 解压后 9,126,805,504 字节，LP 元数据中的设备容量同值。当前表中八个 A 槽分区有数据，八个 B 槽条目均无 extent。额外的 `mi_product_a` 为 4096 字节 |

## 安装阻塞

1. **裸 GKI 与 Nova 首个可离线复现的镜像错误相同。** r31 的 `--inspect` 均选择 `full` 迁移。随后两版都在 `select_rom_profile()` 拒绝该 DTBO / vendor_boot DTB 组合，尚未进入 vendor 或驱动重建。与官方 OS3 样本相比，同索引比较 44 个 overlay 有 5 个节点或属性不同，14 个基础树均有属性值差异；差异包含 phandle 和相机相关引用。此比较没有做 phandle 重编号和 overlay 应用后的硬件语义等价证明，不能据此断言相机损坏。
2. **AVB 还会独立失败。** 单独调用原版 `check_installed_rom()`，根和子 vbmeta 的 flags 均为 `0x2`，r31 在这一路径拒绝该值。另有 mi_ext、odm、product 的旧哈希树描述范围分别大于包内对应逻辑分区。即使解决设备树识别，也不能假定这些描述符能验证现有分区。
3. **可用组额度确实不够。** A 组上限 7,021,498,368 字节，已分配同样大小。用该 ROM 自己的 `vendor_dlkm` 单独执行 r31 的 EROFS 重建，回读核对 457 个条目。原分区 34,070,528 字节，重建 EROFS 为 293,310,464 字节，按 r31 AVB 算法所需目标为 296,747,008 字节，需新增 262,676,480 字节（250.51 MiB）。这一差额属于 LP 分组，清理手机文件无助于增加组额度。
4. **Recovery 外壳另有真机条件。** r31 的 `install.sh` 检查的是物理 super 块设备容量，要求 9,663,676,416 字节。ROM 的 LP 设备容量和文件长度是 9,126,805,504 字节。把较短的文件写到更大的物理分区不会自动改变物理容量，因此不能仅凭 ZIP 判定用户现场首先遇到 `Unexpected Marble super layout`。缺少现场安装日志时，只能确定以上离线分支。
5. r31 涉及的 18 项 vendor 文件路径逐项检查后均符合原有值或目标值，含允许新建的缺失文件。原 ROM 的 5.10 模块名称与 6.6 的不同，旧加载清单中有其他 SoC 和不同设备的驱动。同名比对不足以判定每一项都是 Marble 的运行时必需驱动。

## 适配判断

模块的硬依赖可以从目标 6.6 ELF 的 `.modinfo` 计算。开机早期必须能从 vendor_boot 找到依赖，晚期从 vendor_dlkm 装载。对这套内核，现场补齐模块与重建设备树、处理 ROM 现有 AVB 描述符、分配足够 LP 额度是不同的工作。要支持此包，仍需核对有效板型与 6.6 目标树的绑定、制定可验证的 AVB 处理和含 LP 分组元数据的可恢复扩容方案。此次分析未执行真机安装。

[包清单与逻辑分区](findings.json) · [两版回放与 AVB 错误](replay.json) · [实际重建尺寸](dlkm-sizing.json) · [树属性比较器](compare-trees.py)


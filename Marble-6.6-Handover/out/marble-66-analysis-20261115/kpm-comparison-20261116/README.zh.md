# Marble 6.6 KPM 对照候选（仅离线）

两组只提供不同的 `boot.img` 和相应的 `vbmeta.img`。其他镜像均指向相同的 `../candidate-new-kernel-final/`；该目录中有共同的 vendor_boot、vendor、vendor_dlkm、dtbo、vbmeta_system 及其他只读基线。两组依赖同一份 441 个已签名模块、86 个 early 副本、同一 DTBO、Data fstab 和 AVB 链。不要把 `super.img` 作为此次对照的刷写对象。

| 组 | 文件 | 差异 |
|---|---|---|
| 未打 KPM | `control-no-kpm-v2/boot.img`、`vbmeta.img` | 同一新编 Image；KPM 配置仍开启，但没有附加 KPM 载荷。SukiSU/SuSFS 保留同一编译配置。 |
| 修正 KPM PE | `kpm-pe-corrected-v2/boot.img`、`vbmeta.img` | 保留同一个 KPM 载荷和内核配置，扩大 PE 数据节及映像大小并赋予数据节执行权限。 |

`offline-verification.json` 记录两组签名、boot 描述符、共用镜像哈希、字节差异及简化 PE 复制/填零模拟。模拟中原 KPM 入口为零，修正后与文件字节一致；模拟没有执行指令、EFI stub 或手机固件，也没有验证原始 ARM64 装载路径。因此既不能确定这项修改解决启动，也不能把 KPM 判定为此前失败的唯一原因。

修正组的 PE 数据节同时可写、可执行；这是明确的安全和兼容性代价，且追加载荷落在原内核虚拟 BSS 范围内，依赖 KPM 早期代码在原内核清零前正确搬移。不可将此实验性镜像作为经过安全验收的日用内核。

## 日志准备

两组保留共同的既有启动命令行与 bootconfig；既有候选带 `initcall_debug`、`printk.time`、`printk.devkmsg=on` 等调试参数，但也有重复 loglevel/log_buf_len，实际生效值需要在设备验证。现有 DTBO 的 ramoops 不提供独立 panic record；仅运行时内存或 USB 主机流不能保证跨硬复位保留。`../candidate-v7-combined-dt-diagnostic/` 是单独的实验性 DTBO，未上机验证，改变它会引入另一个实验变量，本对照默认不使用。

若将来明确进入上机测试，应提前在电脑启动：

```powershell
python '<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\kpm-comparison-20261116\monitor_boot_readonly.py' --output '<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\kpm-comparison-20261116\capture-NEW' --seconds 300
```

该脚本仅监测连接、保存可访问的 pstore 列表、dmesg 和受过滤的 Android 启动日志。ADB 未出现之前或 USB 中断之后无法实时记录；仅 pstore 列表不是全部持久记录。测试失败时优先保持现场、保存现有输出，再根据可用连接只读提取已验证的 `../tools/collect_minidump_kmsg_readonly.py` 槽位和内核段，不能把其他时间或 Recovery 日志当作本次失败。

## 恢复准备

`../stable-20261116-brightness-camera/` 的 15 份独立镜像哈希已重新通过；其中 `original/` 是原厂回滚组合，`stable/` 是上一份曾成功进入系统的 6.6 组合。原厂回滚工具 `restore.py --target original` 默认只验证并显示计划；带 `--execute` 才在普通 Fastboot 写入，先恢复原厂启动链，再进入原 Recovery fastbootd，恢复原厂 vendor_dlkm/vendor，完成后停在 fastbootd。该路线此前实机执行成功，但下次仍须核对设备、A 槽、连接、快照状态与日志。

手机目前是原厂组合；如未来测试从当前状态开始，两个实验组除各自的 boot/vbmeta 外，还需要配套的共同 vendor_boot、vendor、vendor_dlkm、dtbo、vbmeta_system；不能把只有 boot/vbmeta 的两文件当成可直接在原厂系统启动的完整集合。测试前须重新确认实际设备状态和备份，先确定测试顺序，失败后优先保全日志和回滚；不要连续重启或盲刷。全过程不写 userdata、metadata、Recovery、底层启动固件或 GPT，不切换槽位。用户数据不包含在镜像备份里。

当前状态：**仅离线候选，尚未做设备启动、数据解密、模块加载、日志持久性或 KPM 运行时验收。**

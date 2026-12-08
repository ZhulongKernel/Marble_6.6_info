# Marble r31 模块依赖自动补全（离线候选）

`Marble-r31-Group-E-AutoDeps-offline.zip` 的 SHA-256 为 `2589ec5052df21d681da96ef9ea1c4071b9fbc7b6534b057a1604f9be438bbc0`。候选与发布版 r31 分开保存。

安装器根据目标 6.6 模块 ELF 内的 `depends=` 计算加载顺序与传递依赖，分别为 vendor_boot 和 vendor_dlkm 生成 `modules.dep`。已有索引的依赖集合与顺序正确时可原样保留。若早期启动缺少依赖且同一构建的驱动集中有对应模块，则加入启动 ramdisk，并补充对应别名及可用的软依赖。覆盖安装时可恢复这两个分区里缺失的已知模块。遇到缺少提供方、循环依赖或内容未知的同名二进制，安装器在暂存阶段报错。

目标内核与可用驱动集仍需配套。ELF 硬依赖仅描述一个模块加载前必须提供哪些其他模块；具体硬件要启动哪些顶层驱动，以及 HAL 或固件会按需请求哪些功能，仍取决于板型、设备树和加载入口。此版保留 r31 的挂载、设备树、AVB 和 LP 分组处理。两种内核、驱动组件和 Skyward 载荷均与发布版逐项比对。

## 验证记录

| 场景 | 证据 |
|---|---|
| 使用打包后的解析器处理 86 个早期模块、441 个后期模块，删除两张依赖表重建、检查缺失与循环依赖 | [resolver-tests.json](resolver-tests.json) |
| 从真实 Group E ramdisk 副本移除 qcom-scm.ko 与依赖表，修补后比较 98 个 CPIO 条目 | [ramdisk-repair.json](ramdisk-repair.json) |
| 从真实 Group E 驱动分区副本移除 qseecom_dlkm.ko 与依赖表，修补后比较全部 458 个文件系统条目 | [dlkm-repair.json](dlkm-repair.json) |
| 官方 OS3.0.5.0 两种内核从 5.10 迁移及逐分区 AVB 检查 | [裸 GKI](os3-first/rootless-avb.log) · [Nova](os3-first/nova-avb.log) |
| 原安装器 38 项离线场景通过，包括备份、恢复、取消、空间不足及中途写入失败 | [安装器回放日志](os3-first/installer-fixture.log) |
| 在归档的 Group E 分区副本上分别覆盖安装裸 GKI 和 Nova，校对分区长度、内容哈希、内核和 Skyward；两次均保留原 vbmeta | [覆盖安装结果](installed-e/verified.json) |

本候选为离线验证产物。江南烟雨断桥殇的 3FB35 移植包还涉及独立的设备树、AVB 与动态分区容量适配，详见[移植包实测报告](../r31-port-3fb35-audit/REPORT.zh.md)。

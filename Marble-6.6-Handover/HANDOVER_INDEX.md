# Marble 5.10 → 6.6 内核移植项目移交说明

本目录为 **Redmi Note 12 Turbo / POCO F5（代号 Marble）** Android 5.10 → 6.6 内核移植、Skyward Recovery 移植及动态卡刷安装器项目的纯净移交归档。为便于向其他开发者移交并降低体积，本归档已移除可分发构建产物、ROM 镜像及个人/单机特异性信息。

## 1. 推荐阅读顺序

1. [Marble_6.6_项目历史交接.md](Marble_6.6_项目历史交接.md) — 项目整体历史脉络（移植启动、Skyward、动态卡刷、r29–r31 修复与源码公开范围）
2. [Marble_6.6_内核与Skyward项目总结_2026-11-20.md](Marble_6.6_内核与Skyward项目总结_2026-11-20.md) — r20 前后内核、驱动、Recovery、动态安装器、AVB 与发布隐私排查细节
3. [Marble_6.6_修复链与建仓建议_2026-11-22.md](Marble_6.6_修复链与建仓建议_2026-11-22.md) — r21–r31 修复链（含 UFS/ICE、Sixzone、CWB、Group A–E、自动补依赖、3FB35 对照）及建仓建议
4. [Marble-r31-E-Audit/README.md](Marble-r31-E-Audit/README.md) — 已整理的 r31 Group E 开源审计仓（上游锁定清单、内核/驱动补丁、用户态兼容层 C 源码、复现步骤与厂商输入清单）
5. [AGENTS.md](AGENTS.md) — 底层固件安全约束（保护 ABL/XBL/GPT、保留 Fastboot 恢复能力、不以 EDL 作为恢复路径）

## 2. 目录结构总览

| 路径 | 内容说明 |
| --- | --- |
| `Marble_6.6_*.md`、`TASK_HANDOFF.md`、`CODEX_QUICKSTART.md` | 项目历史总结、阶段交接与快速指引文档 |
| `Marble-r31-E-Audit/` | 公开可复现审计仓（内核/驱动补丁、配置、MIT 用户态兼容层、许可与验收记录） |
| `out/marble-release-clean/` | r20–r31 集成脚本、构建/校验脚本、源码补丁提取（含解压后的 `source-release/Marble-6.6-Source-Fixes-v1/`）、Recovery 打包配置与完整验收报告/日志 |
| `out/marble-66-analysis-20261115/` | 移植早期分析脚本、Skyward 源码树（`skyward-sparse-20261117/`，不含 `.git`/编译产物）、AnyKernel3 脚本、动态卡刷安装器源码（`marble-dynamic-cardzip/`）及各阶段测试日志 |
| `out/r31-avb-live-audit-20261122/` | r31 调度亲和性诊断补丁、脚本与审计报告 |
| `skyward-system-webview/` | Skyward Recovery WebView 验证模块源码与脚本 |
| `marble-sleep-logger/` | 休眠日志采集 Android 工具源码与构建脚本 |
| `marble-readonly-20261120-1641/` | 设备内核配置、模块清单与只读核对脚本 |

## 3. 已剔除内容（不在本移交包内）

- **可分发构建与编译产物**：所有卡刷 ZIP（`Marble-*.zip`）、内核/Recovery/分区镜像（`*.img`、`Image*`、`System.map`、`*.ko`、`*.so`、`*.o`、`*.a`、`*.rlib`、`*.rmeta`、`*.apk`、`*.dtb`、`*.dtbo`）、Rust `target/` 与 `cargo/` 缓存、工具链目录（`skyward-toolchain`、`clang-metadata.git`、`sdk/`、`kpm-*-artifacts`）。
- **ROM 原始包与无关项目**：`stock/`、`pixel/`、`hypert-clean/`、`hypert-readonly/` 等完整 ROM 解包目录；以及同工作区早期的 Ubuntu 26.04、U-Boot、UniXNU、校园网认证与 5.10 热点模块目录。
- **单机固件与隐私凭据**：`device-unique-backup/`、`repair-backup-20261108/`、`modem_fw/`、`gpt/` 等含 IMEI/EFS/persist/基带备份的固件目录，以及签名私钥（`*.pk8`、`*.key`、含 `PRIVATE KEY` 的 PEM、`marble-sleep-logger-signing/`）。

## 4. 文本脱敏占位符说明

所有保留的文档、脚本、JSON 与原始测试日志均已做自动化脱敏处理：

- `<WORKSPACE_ROOT>` / `<WIN_HOME>` / `<WSL_HOME>` / `<HOST>`：原开发机本地路径与主机名
- `<DEVICE_SERIAL_1>` / `<DEVICE_SERIAL_2>` / `<REDACTED_SERIAL>` / `<ADB_WIFI_GUID>`：实测设备 ADB 序列号与无线调试标识
- `<REDACTED_IMEI*>` / `<REDACTED_MEID>` / `<REDACTED_MAC>` / `<REDACTED_BSSID>` / `<REDACTED_SSID>`：日志中记录的 IMEI、MEID、硬件 MAC/BSSID 与 Wi-Fi SSID
- `<REDACTED>`：日志属性（如 `fuseID`、`fmd_config_info`、`device_name` 等）中的设备特异性字段

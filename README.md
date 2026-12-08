# Marble 6.6 内核移植 · 移交资料仓库

本仓库是 **Marble 5.10 → 6.6 内核移植项目** 的独立移交资料包，用于归档历史梳理、源码与补丁、构建脚本、测试日志与审计记录。

原 `For_Marble` 工作区保持完整未做修改，本仓库内容为**从其独立抽取、整理并脱敏后的可分发副本**。

- 上游公开仓库：[ZhulongKernel/Marble-6.6-Porting](https://github.com/ZhulongKernel/Marble-6.6-Porting)
- 移交目录：`Marble-6.6-Handover/`
- 移交阅读索引：[`HANDOVER_INDEX.md`](./Marble-6.6-Handover/HANDOVER_INDEX.md)

---

## 一、移交包概览

| 项目 | 数值 |
| --- | --- |
| 移交文件数 | **26,042** 个 |
| 未压缩体积 | **522.05 MB** |

---

## 二、保留与整理范围

依据以下三份历史文档完成整理与取舍：

- `Marble_6.6_项目历史交接.md`
- `Marble_6.6_内核与Skyward项目总结_2026-11-20.md`
- `Marble_6.6_修复链与建仓建议_2026-11-22.md`

纳入移交包的内容包括：

### 1. 交接与约束文档
- 项目历史交接、内核与 Skyward 项目总结、修复链与建仓建议
- 构建安全约束：`AGENTS.md`、`TASK_HANDOFF.md`、`CODEX_QUICKSTART.md` 等

### 2. 公开审计仓
- `Marble-r31-E-Audit/`（去除 `.git`）
  - 源码补丁
  - 内核配置
  - MIT 用户态兼容层
  - 许可与验收记录

### 3. 源码与构建产物（纯文本）
- `out/marble-release-clean/`
- `out/marble-66-analysis-20261115/`
  - 全部纯文本源码、补丁
  - 构建 / 打包 / 校验脚本
  - Skyward 源码树 `skyward-sparse-20261117/`（不含 `.git` 与编译缓存）
  - 解压后的 `Marble-6.6-Source-Fixes-v1/`
  - 历史各阶段纯文本测试日志与审计 JSON（含解压的 `*.log.gz`）

### 4. 其他子项目
- `out/r31-avb-live-audit-20261122/`
- `skyward-system-webview/`
- `marble-sleep-logger/`
- `marble-readonly-20261120-1641/`

---

## 三、已移除内容

为降低体积并消除高风险数据，以下内容**未纳入**本移交包：

### 1. 可分发构建与二进制产物
- 全部卡刷包 `Marble-*.zip`
- 内核 / Recovery / 分区镜像：`.img`、`Image`、`System.map`
- 二进制模块：`.ko`、`.so`、`.o`、`.a`、`.rlib`、`.rmeta`、`.apk`、`.dtb`、`.dtbo`
- Rust / SDK / 工具链缓存：`skyward-toolchain`、`skyward-build-target`、`clang-metadata.git`、`sdk/`、`target/`、`cargo/`、`kpm-*-artifacts`

### 2. ROM 原包与手机特异性固件 / 备份
- `stock/`、`pixel/`、`hypert-clean/`、`hypert-readonly/`
- `device-readonly/`、`device-test/`
- `rollback-a/`、`boot-backups/`、`boot-baseline/`
- 根目录 `device-unique-backup/`、`repair-backup-20261108/`
- `modem_fw/`、`gpt/`、`marble-sleep-logger-signing/`

### 3. 无关分支项目
- 早期 Ubuntu 26.04、U-Boot、UniXNU
- 校园网认证：`_auth_tmp`、`campus-auth.sh`
- 5.10 热点模块：`marble-hotspot-ksu`

---

## 四、文本脱敏与二次复核

公开仓库链接（[ZhulongKernel/Marble-6.6-Porting](https://github.com/ZhulongKernel/Marble-6.6-Porting)），对全部文本执行**两轮脱敏**：

- **首轮**：处理 **785** 个文件，共 **18,767** 处
- **次轮**：补充清理多重转义路径、真实 MAC / BSSID 与 Wi-Fi SSID，共 **10** 个非测试文件；并恢复 `supplicant.rs` 单元测试中的全零模拟 BSSID

### 脱敏规则对照

| 类别 | 原内容 | 替换为 |
| --- | --- | --- |
| 本机路径 | `C:\`（含正反斜杠及 JSON 多重转义） | `<WIN_HOME>` |
| 工作区路径 | 工作区根路径 | `<WORKSPACE_ROOT>` |
| WSL 路径 | `/home/` 等 | `<WSL_HOME>` |
| 主机名 | 真实主机名 | `<HOST>` |
| ADB 序列号 | 实测机 / 测试机序列号 | `<DEVICE_SERIAL_1>`、`<DEVICE_SERIAL_2>`、`<REDACTED_SERIAL>` |
| 无线调试 | 无线调试 GUID | `<ADB_WIFI_GUID>` |
| IMEI / MEID | `getprop` 日志中的真实值 | `<REDACTED_IMEI*>`、`<REDACTED_MEID>` |
| 相机 | 传感器 fuseID、`fmd_config_info`、`device_name` | 已脱敏 |
| 网络 | 真实硬件 MAC / BSSID | `<REDACTED_MAC>`、`<REDACTED_BSSID>` |
| Wi-Fi | 校园网 SSID | `<REDACTED_SSID>` |

> 测试代码中的全零模拟 BSSID（`00:00:00:00:00:00`）属于占位值，已按原样恢复。

---

## 五、目录结构（精简示意）

```
Marble_6.6_info/
├── README.md
├── .gitattributes                 # LFS 追踪规则
└── Marble-6.6-Handover/
    ├── Marble-r31-E-Audit/        # 公开审计仓（去 .git）
    ├── out/
    │   ├── marble-release-clean/
    │   ├── marble-66-analysis-20261115/
    │   │   ├── android-audio-camera-20261119/
    │   │   │   └── live-hal.log   # 大文件，已由 Git LFS 追踪
    │   │   └── ...
    │   └── r31-avb-live-audit-20261122/
    ├── skyward-system-webview/
    ├── marble-sleep-logger/
    └── marble-readonly-20261120-1641/
```

---

## 六、使用方式

### 克隆仓库

```bash
# 需要安装 git-lfs 才能拉取完整大文件
git clone https://github.com/ZhulongKernel/Marble_6.6_info.git
cd Marble_6.6_info
git lfs install
git lfs pull
```

### 从零开始构建

请先阅读 `HANDOVER_INDEX.md` 与构建约束文档（`AGENTS.md`、`TASK_HANDOFF.md`、`CODEX_QUICKSTART.md`），再进入 `Marble-r31-E-Audit/` 查看内核配置与补丁结构。

> 本仓库**不包含**卡刷包、内核镜像与任何可刷写二进制，如需构建产物请基于源码自行编译。

---

## 七、说明与边界

- 本仓库仅作**归档与研究用途**，不含任何可直接刷入设备的固件或镜像。
- 原始 `For_Marble` 工作区未被修改；本仓库为独立副本。
- 所有设备特异性信息（序列号、IMEI/MEID、MAC、SSID、路径、主机名等）均已在文本层脱敏。
- 若发现遗漏的敏感信息，欢迎提 Issue 指出。

---

## 致谢

- [ZhulongKernel/Marble-6.6-Porting](https://github.com/ZhulongKernel/Marble-6.6-Porting)
- 所有参与 Marble 5.10 → 6.6 移植与审计的贡献者
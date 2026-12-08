# Skyward Recovery 开发交接文档

> 交接时间：2026-11-18 15:12 (Asia/Shanghai)
> 交接人：DeepSeek Harness (lead)
> 接手方：Codex

---

## 1. 项目目标

给 **Redmi Note 12 Turbo (marble, 23049RAD8C)** 移植 Skyward Recovery（Rust 编写的第三方 recovery），并修复新内核（6.6）和 Skyward recovery 引入的系统功能障碍。

**核心原则**：
- **绝不修改 ABL/XBL/GPT/userdata/metadata/misc** 等底层分区
- **绝不使用 EDL 作为恢复路径**
- 每次固件修改后必须保证手机能正常进 Fastboot
- 回滚 = 刷回 stock recovery + `fastboot reboot` 进系统（不是测试步骤）

---

## 2. 设备信息

| 项目 | 值 |
|------|-----|
| 代号 | marble |
| 型号 | Redmi 23049RAD8C |
| 系统版本 | OS3.0.5.0.VMRCNXM |
| 当前 slot | `a` |
| Bootloader | 已解锁 |
| anti-rollback | `anti:1` |
| 内核版本 | `6.6.144-4k-g225ffe72c6f3-dirty` |
| recovery_a 分区大小 | `0x6400000` = 104,857,600 bytes |
| SoC | Qualcomm SM7475 (Lantern) |
| 触摸 IC | Goodix (SPI) |
| 显示 | DSI (DRM, /dev/dri/card0) |
| USB 控制器 | dwc3-msm (`a600000.dwc3`) |
| root 方案 | 有 `su` (production build, `su -c`) |

---

## 3. 工作目录结构

```
<WORKSPACE_ROOT>\
├── out\marble-66-analysis-20261115\        # 主工作区
│   ├── stock\recovery.img                   # Stock recovery (SHA: 707cc936...)
│   └── skyward-marble-20261117\build\       # 构建产物目录
│       └── recovery-skyward-marble-6.6-DIAG.img  # 当前最新构建
├── skyward-sparse-20261117\                 # Skyward 源码（sparse checkout）
│   ├── crates\skyward\src\main.rs           # 主要修改文件
│   ├── crates\skyward\src\secure.rs         # VINTF manifest 相关
│   ├── crates\skyward\src\ui.rs             # UI 相关（usb_link 修复）
│   ├── crates\skyward-binder\src\driver.rs  # Binder 驱动
│   ├── crates\skyward-config\tests\marble.rs# 设备配置测试
│   ├── devices\marble.toml                  # 设备配置（61 个内核模块 + 服务）
│   └── resources\fonts\                     # 字体资源
├── build_skyward_diag.sh                    # WSL 构建脚本
└── TASK_HANDOFF.md                          # 本文件
```

**WSL 内部路径**：
- NDK：`<WSL_HOME>/ndk-r29/android-ndk-r29`
- Cargo home：`<WSL_HOME>/skyward-cargo`
- Target dir：`<WSL_HOME>/skyward-target`
- 源码镜像：`<WSL_HOME>/skyward-src`

---

## 4. 构建方法

**必须在 WSL ext4 上构建**（不能用 /mnt/c）：

```bash
wsl.exe -d Ubuntu-26.04 -- bash build_skyward_diag.sh
```

构建脚本使用 `skyward-pack recovery` 子命令：
```bash
skyward-pack recovery \
  --stock <stock_recovery.img> \
  --binary <skyward_binary> \
  --system-init \
  --config <marble.toml> \
  --font <font> \
  --mono <mono_font> \
  --mono-license <license> \
  --diag \
  --out <output.img>
```

**测试基线**：878 passed / 0 failed — 必须保持。

**Rust 工具链**：Rust 1.100.0, target `aarch64-linux-android`, NDK r29 (`29.0.14206865`), cargo-ndk 4.1.2

---

## 5. 刷机与测试流程

1. **刷入 recovery**：
   ```
   fastboot flash recovery_a <recovery_img>
   ```
   注意：设备不支持 `fastboot fetch`，无法回读验证。

2. **进入 recovery 测试**：开机即进 recovery（boot 到 recovery_a）

3. **测试完成后**：按 Power+Vol- 进 Fastboot

4. **回系统**（不回滚）：
   ```
   fastboot reboot
   ```
   Recovery 日志持久化在 `/metadata/ota/skyward/run/recovery.log`

5. **拉取日志**：
   ```bash
   adb shell su -c 'cat /metadata/ota/skyward/run/recovery.log'
   adb shell su -c 'cat /metadata/skyward-kernel.log'    # 内核日志
   ```

6. **回滚**（仅在需要恢复 stock 时）：
   ```
   fastboot flash recovery_a stock\recovery.img
   fastboot reboot
   ```

---

## 6. 已修复的问题（按时间顺序）

| # | 问题 | 根因 | 修复方案 | 状态 |
|---|------|------|----------|------|
| 1 | 卡首屏/黑屏 | DRM/显示初始化 | 在 `bring_up()` 中加载 DRM 模块 | ✅ |
| 2 | 触摸不工作 | `msm_gpi`(GPI DMA) 未在 `spi-msm-geni` 之前加载 | 在 `marble.toml` 模块加载列表中 `msm_gpi` 排在 `spi-msm-geni` 前 | ✅ |
| 3 | `/dev/binder` 缺失 | binderfs 未挂载 | `setup_binderfs()` 挂载 binderfs + 创建 BINDER_CTL_ADD + 符号链接 `/dev/binder` → `/dev/binderfs/binder` | ✅ |
| 4 | VINTF manifest 写入失败 | `/system/etc/vintf/` 目录不存在 | `prepare_hardware_directory()` 中 `create_dir_all` | ✅ |
| 5 | servicemanager 找不到 | ELF interpreter `/system/bin/bootstrap/linker64` 缺失 | 创建符号链接指向真实 linker 位置 | ✅（待验证） |
| 6 | `usb_link()` 崩溃 | UDC state 文件不存在导致 fatal | `unwrap_or_default()` 改为非致命 | ✅ |
| 7 | USB gadget 未配置 | UDC 尚未就绪时就设置了 `sys.usb.config` | 在 `bring_up()` 加载模块后重新触发 `sys.usb.config=adb` | ✅（待验证） |

---

## 7. 当前待验证/待修复的问题

### 高优先级（阻塞 Data 解密）
| # | 问题 | 当前状态 | 分析 |
|---|------|----------|------|
| 1 | **servicemanager 启动** | 刚刷入 `a4f51cea...` 待测试 | linker 符号链接已修正指向 `/system/bin/linker64`（ramdisk）或 `/mnt/system/system/bin/bootstrap/linker64`（system 分区）。servicemanager 通过 `linker64 /system/bin/servicemanager` 直接运行，`LD_LIBRARY_PATH` 包含 `/system/lib64:/system/lib:/apex/com.android.runtime/lib64/bionic:/apex/com.android.runtime/lib64:/vendor/lib64` |
| 2 | **APEX 挂载** | 未解决 | Recovery ramdisk 不挂载 runtime APEX。`/apex` 下只有 `com.android.vndk.v32`。Android 12+ 的 linker/bionic 库都在 APEX 里。可能需要手动挂载 APEX 镜像或从 system 分区提取 |
| 3 | **Data 解密** | 阻塞中 | 依赖 KeyMint + Gatekeeper 服务正常启动 |
| 4 | **KeyMint 服务** | 配置了但未验证 | `/vendor/bin/hw/android.hardware.security.keymint-service-qti` (AIDL)，`ready_service = "android.hardware.security.keymint.IKeyMintDevice/default"` |
| 5 | **Gatekeeper 服务** | 配置了但未验证 | `/vendor/bin/hw/android.hardware.gatekeeper@1.0-service-qti` (HIDL)，`ready_hardware_service = "android.hardware.gatekeeper@1.0::IGatekeeper/default"` |

### 中优先级
| # | 问题 | 分析 |
|---|------|------|
| 6 | **USB/ADB in recovery** | configfs gadget 配置了但 UDC 状态文件 (`/sys/class/udc/a600000.dwc3/state`) 在 recovery 中可能不存在。dwc3-msm probe 报 "unable to get hsphy device"（PHY 未初始化） |
| 7 | **WiFi (wlan0 不出现)** | 需要调查 WiFi 固件加载和模块加载顺序 |
| 8 | **亮度控制** | DT 属性名不匹配：`mi,max-brightness-*` vs `qcom,mdss-dsi-bl-max-level` |

### 低优先级
| # | 问题 | 分析 |
|---|------|------|
| 9 | **振动/触觉反馈** | 无 force-feedback 设备 |
| 10 | **SoC 名称识别** | SELinux 拒绝 `vendor_soc_id_prop` |
| 11 | **启动槽位读取** | "启动槽位也无法读取" |

---

## 8. 关键代码修改位置

### main.rs (`crates/skyward/src/main.rs`)
- **`bring_up()` 函数**：所有初始化逻辑在这里
  - Linker 符号链接设置（在函数最顶部）
  - `setup_binderfs()`：挂载 binderfs + 创建 binder 设备
  - 模块加载
  - servicemanager 启动（通过 linker 直接运行）
  - APEX 诊断
  - USB configfs gadget 配置
  - 内核日志捕获
  - SPI/input 诊断

### secure.rs (`crates/skyward/src/secure.rs`)
- **`prepare_hardware_directory()`**：创建 `/system/etc/vintf/` 并写入 manifest

### ui.rs (`crates/skyward/src/ui.rs`)
- **`usb_link()`**：非致命化处理 UDC state 读取

### driver.rs (`crates/skyward-binder/src/driver.rs`)
- `DEVICE = "/dev/binder"`
- `HARDWARE = ["/dev/hwbinder", "/dev/binderfs/hwbinder"]`

### marble.toml (`devices/marble.toml`)
- 61 个内核模块加载列表（`msm_gpi` 在 `spi-msm-geni` 之前）
- `[[services]]`：KeyMint 和 Gatekeeper 服务配置
- `[wlan]`、`[firmware]`、`[partitions]`、`[stock]` 配置

---

## 9. SELinux 限制

Recovery 域的 SELinux 策略限制：
- `recovery` 域对 rootfs 无 `create/add_name` 权限
- `/metadata` 根目录无写权限
- **`/metadata/ota` 是唯一可写的目录**

---

## 10. 最新构建产物

- **文件**：`out/marble-66-analysis-20261115/skyward-marble-20261117/build/recovery-skyward-marble-6.6-DIAG.img`
- **SHA-256**：`a4f51cea59303bc2c1c813612cc6cf66e5e0ec397019521a622ce64aaee827c1`
- **类型**：DIAG 版本（含详细诊断日志）
- **改动**：linker 路径修正版（servicemanager 使用正确 linker）

---

## 11. 下一步建议

1. **立即**：设备当前刷入了 `a4f51cea...`，等待用户测试 Data 解密。如果 servicemanager 启动成功，继续 KeyMint/Gatekeeper。

2. **如果 servicemanager 仍然失败**：拉取 `/metadata/ota/skyward/run/recovery.log` 查看详细错误。

3. **APEX 挂载方案**（如果 servicemanager 依赖 APEX 库）：
   - 从 system 分区提取 APEX 镜像并 loop 挂载
   - 或从 `/mnt/system/system/apex/` 挂载
   - 需要确认 recovery 中 loop 设备是否可用

4. **USB 修复方向**：
   - 调查 `dwc3-msm` PHY 初始化问题
   - 检查 recovery 中 `/sys/class/udc/` 目录内容
   - 考虑在 recovery ramdisk 中包含 PHY 固件

5. **每次修改后重新构建 + 更新文档中的 SHA-256**

---

## 12. 架构知识

- **Android 12+ APEX**：linker64、bionic libc 等运行时库打包在 APEX 模块中（`/apex/com.android.runtime/`）。Recovery ramdisk 通常不包含完整 APEX 挂载。
- **Binder**：Android IPC 机制。`/dev/binder` 是主 binder 设备，`/dev/hwbinder` 用于 HAL，`/dev/vndbinder` 用于 vendor。
- **servicemanager**：Binder 服务注册表。所有 HAL 服务（KeyMint、Gatekeeper 等）都需要先注册到 servicemanager。
- **KeyMint**：Android 密钥管理 HAL（AIDL 接口）。Data 解密依赖它。
- **Gatekeeper**：密码验证 HAL（HIDL 接口）。也用于 Data 解密。
- **USB gadget configfs**：通过 `/config/` 目录配置 USB gadget。UDC (USB Device Controller) 在 `/sys/class/udc/`。
- **SELinux**：recovery 域的策略比 Android 系统更严格，限制文件系统写入。

---

## 13. 注意事项

1. **PowerShell `$VAR` 在 WSL 双引号命令中会被吃掉**——始终使用 `.sh` 脚本文件（LF 行尾）
2. **不要在 /mnt/c 上构建**——DrvFs 会破坏 NDK 符号链接
3. **不要使用 `sandbox_permissions`**——审批提示已禁用
4. **fastboot 不支持 `fetch`**——无法回读验证
5. **测试基线必须保持 878 passed / 0 failed**
6. **recovery 分区大小限制 104,857,600 bytes**

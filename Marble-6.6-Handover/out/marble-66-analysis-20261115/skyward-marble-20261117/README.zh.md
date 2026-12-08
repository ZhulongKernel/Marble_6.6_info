# Marble（Redmi 23049RAD8C）Skyward Recovery 移植 —— 离线候选

> 状态：**离线构建完成，未上机、未刷入。禁止直接刷入本目录的镜像。**
> 生成时间：2026-11-17

---

## 1. 本次做成了什么

从 `kirklin/skyward`（commit `c5e09f6`）移植出 Marble 的 Skyward Recovery，
用**官方 OS3.0.5.0.VMRCNXM 的 stock recovery** 作基底，产出完整分区镜像：

| 产物 | 大小 | SHA-256 |
|---|---|---|
| `build/recovery-skyward-marble-6.6.img` | 104,857,600 | `08786976947d425a644198ed530c364ec3d90e37ae9d7f01901c5eb511dc76cb` |
| `build/avb-chain-verification.json` | — | 见下 |

三个 ELF 二进制：

| 二进制 | 大小 | SHA-256 | 形态 |
|---|---|---|---|
| `skyward`（Recovery 主服务） | 8,807,096 | `300fdb3343723fbc8a47181e8eef15252b174672a4133fd98e11f70f37e465fa` | PIE，动态链接，NDK r29，Android 30 |
| `system-init`（并列系统首程序） | 1,040,920 | `4e572c06036e677091367faf196845f374c37994b3ceab757361719e856464e5` | **静态链接** |
| `skyward-pack`（宿主打包器） | 4,468,496 | `d1a62adcc60f9e08aac100eb17a7000bb3be35a2e9c5c9e8e65979f9d4385426` | x86_64 Linux |

**构建可复现**：连续两次跑 `build_skyward_marble.sh`，三个二进制与镜像的 SHA-256
完全一致。

## 2. 工具链（全部离线就绪）

- Rust `1.100.0`（仓库 `rust-toolchain.toml` 要求），target `aarch64-linux-android`
- Android NDK **r29**（`29.0.14206865`），从 `dl.google.com` 完整下载 783,549,481 字节，SHA-256 `4ABBBCDC842F3D4879206E9695D52709603E52DD68D3C1FFF04B3B5E7A308ECF`
- `cargo-ndk 4.1.2`

**踩过的坑（已解决，记录下来避免重犯）**：

1. **NDK 不能解压到 `/mnt/c`**。DrvFs 不支持符号链接，7-Zip 在 Windows 侧解压时
   把 37 个符号链接写成了 0 字节占位文件，`clang` 直接是空文件；在 WSL 侧用
   `os.symlink` 重建也会被 DrvFs 吞掉。最终解压到 WSL 原生 ext4
   （`<WSL_HOME>/ndk-r29/`）才正常。
2. **cargo 的 `CARGO_HOME`/`CARGO_TARGET_DIR` 也不能放 `/mnt/c`**。构建时报
   `failed to write ... full.rmeta: Input/output error (os error 5)`，解包 crate
   时同样失败。改用 `<WSL_HOME>/skyward-cargo` 与 `<WSL_HOME>/skyward-target` 后一次通过。
3. **PowerShell 会吞掉 WSL 命令里的 `$VAR`**。双引号包裹时 `$NDK`、`$T` 在
   PowerShell 侧就被展开成空串。所有含 shell 变量的命令一律写成 `.sh` 文件再执行，
   并且用 LF 换行（`-replace "`r`n","`n"`），否则 heredoc 终止符会被 CRLF 破坏。

## 3. 构建命令（可复现）

```bash
# 环境
export RUSTUP_HOME=<WSL_HOME>/.rustup
export CARGO_HOME=<WSL_HOME>/skyward-cargo
export PATH=$CARGO_HOME/bin:<WSL_HOME>/.cargo/bin:$PATH
export CARGO_TARGET_DIR=<WSL_HOME>/skyward-target
export NDK_HOME=<WSL_HOME>/ndk-r29/android-ndk-r29
cd <WSL_HOME>/skyward-src

# 测试
cargo test --release -p skyward-config     # 25 + 4 = 29 passed
cargo test --release -p skyward-pack       # 6 passed
cargo test --workspace --release           # 873 passed, 0 failed

# 宿主打包器
cargo build --release -p skyward-pack

# Android 二进制
cargo ndk -t arm64-v8a --platform 30 build --release -p skyward
RUSTFLAGS="-C target-feature=+crt-static" \
  cargo ndk -t arm64-v8a --platform 30 build --release -p skyward-system-init

# 打包 Recovery
$CARGO_TARGET_DIR/release/skyward-pack recovery \
  --stock  <workspace>/stock/recovery.img \
  --binary $CARGO_TARGET_DIR/aarch64-linux-android/release/skyward \
  --system-init $CARGO_TARGET_DIR/aarch64-linux-android/release/system-init \
  --config devices/marble.toml \
  --font resources/fonts/MiSansVF.ttf \
  --mono resources/fonts/KirkMono-Regular.ttf \
  --mono-license resources/fonts/KirkMono-OFL.txt \
  --out    build/recovery-skyward-marble-6.6.img
```

## 4. `devices/marble.toml` —— 每一段的事实来源

配置不是猜的，全部来自本工作区的既有采集记录：

| 段落 | 值 | 证据来源 |
|---|---|---|
| `device` | marble / Redmi / 23049RAD8C / ab=true | 设备记录 |
| `display` | 1080×2400 / 440dpi / 6.67" | 设备记录 |
| `modules.kernel_release` | `6.6.144-4k-g225ffe72c6f3-dirty` | 当前内核 |
| `modules.sources` | vendor_dlkm, vendor, system_dlkm | 6.6 模块实际所在分区 |
| `modules.load` | 59 个模块，顺序受控 | 6.6 `modules.dep` + `modules.softdep` |
| `touch.writes` | `/sys/class/touch/touch_dev/enable_touch_raw = 0` | `xiaomi_touch.ko` 里的 `class_create("touch")` + `touch_dev` |
| `firmware.partition` | `modem` | 6.6 dmesg：`modem_a → /vendor/firmware_mnt` |
| `partitions.mounted` | `persist` | 6.6 dmesg：`persist → /mnt/vendor/persist` |
| `wlan` | QCA6490 / cnss2 / wlan0 | 6.6 dmesg：`qca_cld3_qca6490.ko` |
| `haptics.resonance` | `/sys/class/haptics/lra_frequency_hz` | `qcom-hv-haptics.ko` 的 `class_attr_lra_frequency_hz` |
| `stock.version` | `OS3.0.5.0.VMRCNXM` | 当前系统 |
| `stock.package` | **留空** | 推断的 URL 实测 404，见 4.3 |
| `stock.recovery` | `707cc936…0303` | `stock/recovery.img` 实测 SHA-256 |

### 4.1 这次修掉的三个真实错误

1. **`goodix_ts` vs `goodix_core`**：工作区里的 `device-readonly/modules.txt`
   是 **stock 5.10** 的采集（含 `goodix_core` / `goodix_3626`），不是 6.6 的。
   核对 6.6 dmesg（`fsck.f2fs` 自报 `6.6.144-android15-8-g225ffe72c6f3-4k`）后确认
   6.6 实际加载的是 **`goodix_ts.ko`**。配置里的 `goodix_ts` 是对的，
   测试里新增断言明确排除 `goodix_core` / `goodix_3626`。
2. **触觉驱动**：`aw8697-haptic.ko` 在 6.6 上**只 load 不 bind**（dmesg 无 probe 成功），
   真正注册 input 设备的是 **`qcom_hv_haptics`**。所以 `haptics.resonance` 必须指向
   `/sys/class/haptics/`，而不是 `leds/vibrator`。
3. **模块源分区**：原配置只有 `["vendor_dlkm"]`，但 6.6 的 `rfkill`、`cnss*`
   等在 `system_dlkm`/`vendor`，补齐为三个源。

### 4.2 模块顺序验证结果

对 6.6 的 `pixel/vendor_dlkm/lib/modules/modules.dep`（441 项）与 `modules.softdep`（16 项）逐条核对：

```
modules.dep entries: 441
config load count:   59
MISSING from 6.6 vendor_dlkm: []          ← 全部存在
hard-dep order violations:  [] count: 0   ← 硬依赖零违规
softdep order violations:   [] count: 0   ← 软依赖零违规
```

关键的软依赖顺序（Skyward 的 `load()` 只处理 `modules.dep` 里的硬依赖，必须显式给）：
`repeater-i2c-eusb2` → `phy-msm-snps-eusb2` → `dwc3-msm`，以及
`panel_event_notifier` → `xiaomi_touch` → `goodix_ts`。

### 4.3 `stock.package` 为什么留空（一处自我纠错）

最初按小米下载服务器的命名规则，推了一个 OTA 完整包地址写进配置。实测：

```
curl -I https://bkt-sgp-miui-ota-update-alisgp.oss-ap-southeast-1.aliyuncs.com/OS3.0.5.0.VMRCNXM/marble-ota_full-OS3.0.5.0.VMRCNXM-user-15.0.zip
HTTP/1.1 404 Not Found
<Code>NoSuchKey</Code><Message>The specified key does not exist.</Message>
```

**该地址不存在。** 与其在配置里留一条假的下载地址，不如留空并让它显式报错。

为此把 `skyward-config` 的 `Stock.package` 改成 `Option<String>`（`#[serde(default)]`），
只有真正需要下载的两个子命令（`stock --out`、`described`）会读取它，
缺省时报明确错误而不是去 fetch 一个死链：

```
the configuration names no package for its stock build, so its recovery partition cannot be taken out of it
```

本次构建走的是本地已备份的 `stock/recovery.img`，完全不经过这条下载路径，
所以留空不影响产物。

## 5. 镜像完整性核对

| 检查项 | 结果 |
|---|---|
| stock ramdisk 条目保留 | **877 / 877 全部保留，零丢失** |
| Skyward 新增条目 | 12（`skyward/*` 6 项、`system/bin/recovery`、5 个命令软链、`skyward-mtp.rc`） |
| 内核 | 0 字节（stock recovery 本来就是 0 字节，内核在 boot 分区） |
| ramdisk 大小 | 23,582,672 → 44,438,894 字节 |
| AVB footer | 解析通过，`algorithm=NONE`，认证块 0 字节，`release_string='skyward-pack'` |
| 分区填充 | 104,857,600 字节，与 recovery 分区等长 |

## 6. AVB / vbmeta 结论（重点）

**结论：当前配置下不需要重新生成 vbmeta。**

依据：

- 本机 `vbmeta_a` 的 `Flags: 3`，即 **AVB 校验与 dm-verity 均已关闭**。
- `recovery` 在 `vbmeta_a` 里是**链式分区（chain partition）**，
  链公钥 `b2a02f1e56e366d727a1a8e089762fe0b91bbc84` 与顶层公钥相同。
- Skyward 写入的是 `algorithm=NONE` 的自签 footer。只要 `vbmeta_a` 保持 `flags=3`，
  链式描述符就不会被强制校验，未签名 footer 可以启动。
- 只有把 AVB 重新启用（`flags=0`）时才需要重新生成 vbmeta。

> ⚠️ 这是**纯离线静态推断**。真机上 bootloader 的实际行为没有验证过。

## 7. 已知未验证项（上机前必须知道）

以下全部**未经验证**，不能当作已工作：

1. **能否启动** —— 镜像从未在手机上运行。
2. **显示** —— `msm_drm` 加载后能否点亮、能否出 UI，未验证。
3. **触摸** —— `enable_touch_raw=0` 这条写入是否让 goodix 直接上报坐标，未验证。
4. **USB** —— eUSB2 软依赖顺序修好后 dwc3 能否枚举、ADB/MTP 是否可用，未验证。
5. **解密** —— `/data` 的 FBE/ICE 解密、metadata 分区读取，未验证。
6. **震动** —— `qcom-hv-haptics` 在 recovery 里能否出波形，未验证。
7. **WLAN** —— cnss2 起卡、固件加载、wpa_supplicant 服务注册，未验证。
8. **`stock.package` 未确定** —— 见 4.3。推断地址 404，已留空。上机前若要用
   `skyward-pack stock --out` 自取 stock 镜像，需先找到真实可用的 OTA 地址；
   本次构建用本地备份绕过了这条路径，不影响产物本身。

## 8. 如果将来要上机（现在不要）

**前置条件（缺一不可）**：

1. 重新执行 `verify_skyward_avb.py`，确认镜像 SHA-256 与本文档一致
   （`08786976947d425a644198ed530c364ec3d90e37ae9d7f01901c5eb511dc76cb`）。
2. 完整备份当前 `recovery_a`、`vbmeta_a`、`boot_a`、`vendor_boot_a`。
3. 确认 Fastboot 可用（`fastboot devices` 有响应）。

**最小写入集**：只写 `recovery_a` 一个分区。

**明确不写**：`boot_a`、`vbmeta_a`、`vendor_boot_a`、`system`、`userdata`、
`metadata`、`ABL`、`XBL`、GPT。

**恢复路径**：`fastboot flash recovery_a <原始备份>`，或
`fastboot boot` 一个临时镜像验证而不落盘。

**绝不以 EDL 作为兜底方案**（见 `AGENTS.md`）。

**失败时的采集**：若启动后崩溃，用
`tools/collect_recovery_crash_readonly.py --serial <serial> --output <新目录>`
采集 `/tmp/tombstones`、`/tmp/recovery66-crash-logcat.txt`、kernel log。
**不要覆盖 `misc` 分区**。

## 9. 与既有失败候选的关系

`recovery-dual-kernel-20261116/` 里的 `recovery-6.6-touch-usb-v2-NOT-TESTED.img`
在真机上出现过**两次 SIGSEGV + USB 不稳**，已标记 `DEVICE-FAILURE-DO-NOT-FLASH.md`。

**本候选与它的根本区别**：那条路线是改 TWRP 派生镜像；本候选是
**完全重新移植 Skyward**，ramdisk 基底是官方 stock recovery，
不是任何 TWRP 产物（`skyward-pack` 有硬性检查：发现 `FFiles`/`twres` 直接拒绝打包）。

但要注意：**"换了基底"不等于"问题已解决"**。SIGSEGV 的根因当时没有定位，
本候选是否绕开了那个根因，未知。

## 10. 未改动的安全资产

本次全程只读 + 离线构建，**没有对手机做任何写入**。以下均保持原样：

- `stable-20261116-brightness-camera/`（稳定恢复点）
- `device-readonly/boot-backups/20261115T114714Z/`（原始分区备份）
- 所有 `candidate-*` 历史候选
- `stock/`（官方 OTA 解包内容）

## 11. 文件清单

```
skyward-marble-20261117/
├── README.zh.md                       ← 本文档
├── build/
│   ├── recovery-skyward-marble-6.6.img
│   └── avb-chain-verification.json
├── make_marble_config.py              ← 旧的草稿生成器（已被正式配置取代）
├── marble-6.6-DRAFT.toml              ← 旧草稿，保留供对照
└── module-plan.json                   ← 旧的模块计划

skyward-sparse-20261117/
├── devices/marble.toml                ← 正式配置（本次重写）
└── crates/skyward-config/tests/marble.rs  ← 4 项 Marble 断言（本次重写）
```

> `marble-6.6-DRAFT.toml` 与 `module-plan.json` 是早期草稿，其中的模块源分区、
> 触觉路径、`stock` 段都**不正确**，仅作历史对照，不要使用。

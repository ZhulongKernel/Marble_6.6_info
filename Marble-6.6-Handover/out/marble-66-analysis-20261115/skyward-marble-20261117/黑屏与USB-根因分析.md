# 黑屏 + 无 USB 的完整根因分析（离线）

日期 2026-11-17。基于源码静态分析 + 本机既有采集记录 + SELinux policy 实际查询。
**未上机验证过本次分析的结论。**

---

## 现象回顾

| 版本 | 改动 | 现象 |
|---|---|---|
| v1 | 初始版 | 卡在第一屏（内核已启动，有开机 logo） |
| v2 | 修复模块参数 | 第一屏后**直接黑屏**，仍无 ADB/Fastboot |

v1→v2 行为变化说明**参数修复确实生效了**：`msm_drm` 现在真的拿到面板参数，
开始驱动面板了。黑屏是"驱动接管了，但没人往上面画东西"。

---

## 根因一：ueventd 在模块加载之前跑，且读错路径

### 代码事实

`crates/skyward/src/main.rs` 的 `bring_up()` 顺序：

```rust
fn bring_up(cfg, slot, found) -> Result<()> {
    let nodes = skyward_sys::ueventd::apply()?;      // ① 先跑 ueventd
    ...
    for path in load_modules(cfg, &cfg.modules.load)? {   // ② 后加载模块
        skyward_sys::kmsg(&format!("loaded {}", path.display()))?;
    }
    ...
}
```

`crates/skyward-sys/src/ueventd.rs`：

```rust
pub const RULE_FILES: [&str; 2] = ["/vendor/etc/ueventd.rc", "/odm/etc/ueventd.rc"];
```

```rust
pub fn apply() -> anyhow::Result<usize> {
    ...
    for file in RULE_FILES {                          // 只读这两个路径
        if let Ok(text) = std::fs::read_to_string(file) { ... }
    }
    for node in nodes(Path::new("/dev"))? {           // 只给"已存在"的节点设权限
        if let Some(rule) = rules.iter().rev().find(|r| r.matches(&node)) {
            set(&node, rule)?;
```

### 本机事实

stock recovery ramdisk 里**只有** `system/etc/ueventd.rc`，
**没有** `/vendor/etc/ueventd.rc`，也没有 `/odm/etc/ueventd.rc`：

```
120755     0:0              4  system/bin/ueventd
100644     0:0           3483  system/etc/ueventd.rc
```

### 后果

1. `ueventd::apply()` 读不到任何规则文件 → 规则集为空 → 一个节点都没设
2. 它跑的时候 `/dev/dri/card0` 还不存在（`msm_drm` 尚未加载）
3. `msm_drm` 加载后，内核创建 `/dev/dri/card0`，但 **recovery 的 ueventd 是
   stock init 启的那个**，它只认 `system/etc/ueventd.rc`，
   而 Skyward 期望的 `0666 root:graphics` 来自 `ueventd.rc` 里的
   `/dev/dri/*  0666 root graphics` 这一条

即使 stock ueventd 按 `system/etc/ueventd.rc` 给了 0666/root:graphics，
**顺序问题依然存在**：`ueventd::apply()` 在模块加载前调用，永不回头。

---

## 根因二：USB 走的是 configfs 分支，缺两个前提

### stock recovery 的 USB 模式

`init.recovery.qcom.rc`：

```
on init
    setprop sys.usb.configfs 1
```

所以 init.rc 里所有 `property:sys.usb.configfs=0` 的分支**全部不匹配**，
只有 configfs=1 的四个分支有效：

```
on property:sys.usb.config=none     && property:sys.usb.configfs=1  → 拆掉 gadget
on property:sys.usb.config=sideload && ffs.ready=1 && configfs=1
on property:sys.usb.config=adb      && ffs.ready=1 && configfs=1  → 配 ffs.adb + 写 UDC
on property:sys.usb.config=fastboot && ffs.ready=1 && configfs=1
```

### Skyward 走的路径

`crates/skyward-sys/src/usb.rs`：

```rust
pub fn set(config: &str, timeout: Duration) -> Result<()> {
    set_prop("sys.usb.config", config)?;
    wait_prop("sys.usb.state", config, timeout)?;   // 等 sys.usb.state 变成 config
    ...
}
```

`recovery()` 里：

```rust
if skyward_sys::prop("sys.usb.state").is_some_and(|s| s != "adb") {
    skyward_sys::usb::set("none", Duration::from_secs(5))?;
}
skyward_sys::set_prop("sys.usb.config", "adb")?;
```

### 冲突点

1. **`sys.usb.ffs.ready` 没人设**。全 ramdisk 里只有 `setprop sys.usb.ffs.ready 0`
   （在 `none && configfs=1` 分支里），**没有任何地方设成 1**。
   该属性由 adbd 自己在 functionfs 就绪后设置（`skyward-install/src/ffs.rs:451`
   也印证了这个约定）。但 adbd 要等 `sys.usb.config=adb && config_disable=0`
   才 `start adbd` — 而 configfs=1 时 `config_disable` 属性根本没人设
   （那条 `setprop sys.usb.config_disable 0` 在 `on fs` 里，会执行，
   所以这一条其实满足）。

2. **顺序死锁**：
   - configfs 分支要求 `ffs.ready=1` 才配 gadget
   - `ffs.ready=1` 要 adbd 起来才有
   - adbd 起来要 `sys.usb.config=adb`
   - Skyward 设了 `adb`，但设完就 `wait_prop("sys.usb.state","adb")` 等 5 秒
   - 若 `ffs.ready` 一直是 0，`sys.usb.state` 永远不会变成 `adb`
   - → `usb::set()` 超时报错 → `bring_up` 里 `?` 直接失败

3. **`sys.usb.controller`**：`init.recovery.qcom.rc` 有
   `on property:ro.boot.usbcontroller=*` → `setprop sys.usb.controller`。
   这个通常正常，但 `ui.rs:307` 有
   `.context("init names no USB controller")` —— 若无该属性也会失败。

---

## 根因三：UI 打开 DRM 失败即致命

`crates/skyward/src/ui.rs`：

```rust
fn open(cfg, programs, font, mono, request, start, dump) -> Result<Pages<'a>> {
    ...
    let mut surface = KmsSurface::open("/dev/dri/card0")?;   // 失败即返回 Err
```

`Pages::open()` 里每一步都是 `?`。任何一步失败，`ui::run()` 返回 Err，
`recovery()` 结束，init 重启 recovery service，**再走一遍同样的路**。

所以只要 `/dev/dri/card0` 权限不对、或 gadget 没配好，
表现就是：**黑屏 + 无 USB + 无限重启**，与实测完全一致。

---

## 排除了的假设（避免重复走弯路）

### ❌ SELinux 拒绝 `recovery` 访问 `/dev/dri`

我先怀疑这条，**被证据推翻**：

- `vendor_file_contexts` 明确有
  `/dev/dri/card[0-9]  u:object_r:graphics_device:s0`
- `sesearch -A -s recovery -t graphics_device` 显示
  `allow recovery graphics_device:chr_file { append getattr ioctl lock map open read watch watch_reads write };`

权限齐全，SELinux 不是原因。

### ❌ `dsi_display0` 参数丢失

这是 v1 的根因，**v2 已修复**（`load()` 现在读 cmdline + modules.options）。
v2 的黑屏是修好参数**之后**的新状态。

---

## 修复方案（已实施，离线验证通过）

### ✅ 修 A：模块加载后重新应用 ueventd 规则

`ueventd.rs` —— 规则文件加回 ramdisk 自己的路径：

```rust
pub const RULE_FILES: [&str; 3] = [
    "/system/etc/ueventd.rc",   // recovery ramdisk 自带 ← 新增，必须排第一
    "/vendor/etc/ueventd.rc",
    "/odm/etc/ueventd.rc",
];
```

`main.rs` `bring_up()` —— 模块加载后再跑一次，并记录 DRM 节点状态：

```rust
for path in load_modules(cfg, &cfg.modules.load)? { ... }
// 模块刚创建的节点，前一遍看不到
match skyward_sys::ueventd::apply() {
    Ok(nodes) => kmsg(&format!("{nodes} device nodes given their owner once the modules loaded"))?,
    Err(e) => kmsg(&format!("device nodes not given their owner: {e:#}"))?,
}
for node in ["/dev/dri/card0", "/dev/graphics/fb0"] {
    match std::fs::metadata(node) { ... }   // 存在性 + mode 全部进 kmsg
}
```

### ✅ 修 B：USB 失败不再致命

`main.rs` `recovery()`：

```rust
match skyward_sys::usb::set("none", Duration::from_secs(5)) {
    Ok(()) => {}
    Err(e) => kmsg(&format!("the USB port was not taken to none: {e:#}"))?,
}
match skyward_sys::set_prop("sys.usb.config", "adb") {
    Ok(()) => {}
    Err(e) => kmsg(&format!("the USB port was not asked for adb: {e:#}"))?,
}
```

原来这两处都是 `?`，gadget 起不来就直接中止整个 recovery。
现在即使 USB 不通，UI 仍会继续，至少能看到 Skyward 界面。

### ✅ 修 C：DRM 失败前先记录状态

`ui.rs` `Pages::open()`：

```rust
for node in ["/dev/dri/card0", "/dev/dri"] {
    match std::fs::metadata(node) {
        Ok(m) => kmsg(&format!("{node}: mode {:o}, uid {}, gid {}", m.mode(), m.uid(), m.gid()))?,
        Err(e) => kmsg(&format!("{node} cannot be read: {e}"))?,
    }
}
let mut surface = KmsSurface::open("/dev/dri/card0").inspect_err(|e| {
    let _ = skyward_sys::kmsg(&format!("the panel did not open: {e:#}"));
})?;
```

现在面板打不开时，kmsg 里一定有一行说明是"节点不存在"、"权限不对"还是"DRM ioctl 失败"。

### 测试

新增 `the_ramdisks_own_rules_are_read_before_the_partitions`，
验证 ramdisk 规则被读取、`/dev/dri/card0` 匹配到 `0666 root:graphics`、
且后读的规则优先生效。

**途中踩坑**：第一版测试用了 `/dev/dri/card[0-9]` 这种字符类，
但 `Rule::matches` 只支持**结尾 `*`** 通配（`strip_suffix('*')` → `starts_with`），
字符类不是其语法。已改为真实 `*` 形式。

全工作区：**877 passed / 0 failed**。

---

## 产物

| 文件 | SHA-256 | 用途 |
|---|---|---|
| `recovery-skyward-marble-6.6.img` | `08786976947d425a644198ed530c364ec3d90e37ae9d7f01901c5eb511dc76cb` | 常规版 |
| `recovery-skyward-marble-6.6-DIAG.img` | `edb4c47fea6291e25a208499fda440a2940811e768a09452a11db6bced5724af` | 诊断版，日志额外落 `/metadata/skyward-diag.log` |

两个都已过 AVB 校验（`algorithm=NONE`，footer 解析正常）。

---

## 上一版产物（已被取代）

| 版本 | SHA-256 | 结果 |
|---|---|---|
| v1 初始 | `0bf9c2be…` | 卡第一屏 |
| v2 修参数 | `b2dbc943…` | 黑屏、无 USB |

---

## 仍未验证

**本次三处修复全部是离线静态分析 + 编译 + 单测，没有上机。**

即使三处都修对，仍不保证能启动：`msm_drm` 拿到参数后，
panel 的 DSI 时序、regulator、backlight 在 recovery 环境下是否就绪仍未知。
但至少现在的失败会**留下日志**，不再是纯黑屏无从下手。

---

## 证据清单

| 结论 | 证据 |
|---|---|
| ueventd 在模块前跑 | `main.rs` `bring_up()` 顺序 |
| RULE_FILES 不含 system | `ueventd.rs:5` |
| ramdisk 只有 system/etc/ueventd.rc | `skyward-pack list` |
| configfs=1 | `init.recovery.qcom.rc` `on init` |
| ffs.ready 从没被设为 1 | 全 ramdisk grep |
| configfs adb 分支要求 ffs.ready=1 | `init.rc:181` |
| DRM 失败即 `?` 返回 | `ui.rs:1241` |
| SELinux 允许 graphics_device | `sesearch` 实测 |

---

## 下一步建议

三处修复已完成并编译通过。上机时建议**直接刷诊断版**（`-DIAG.img`），
因为：

1. 日志会额外落到 `/metadata/skyward-diag.log`
2. 即使仍然黑屏，重启进系统后可以这样取日志：

```
adb shell su -c 'cat /metadata/skyward-diag.log'
```

关键要看的几行：

| kmsg 内容 | 含义 |
|---|---|
| `N device nodes given their owner once the modules loaded` | 修 A 是否生效 |
| `/dev/dri/card0 is there, ... mode 100666` | DRM 节点是否创建、权限是否正确 |
| `/dev/dri/card0: mode ..., uid 0, gid 1003` | gid 1003 = graphics，正确 |
| `the panel did not open: ...` | 修 C 记录的具体失败原因 |
| `the USB port was not asked for adb: ...` | 修 B 记录的 USB 失败原因 |

如果 `the panel did not open` 出现，后面的错误文本会直接指出是
ENOENT / EACCES / 还是 DRM ioctl 层面的失败——这三种对应完全不同的修法。

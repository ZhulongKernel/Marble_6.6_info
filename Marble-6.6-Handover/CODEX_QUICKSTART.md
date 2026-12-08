# Codex 接手指引

请先完整阅读 `TASK_HANDOFF.md`，然后按以下顺序工作：

## 你接手时的状态

1. **设备已刷入** `recovery-skyward-marble-6.6-DIAG.img`（SHA: `a4f51cea...`），正在 recovery 中等测试
2. **这个版本刚修复了 linker 路径**——servicemanager 应该能启动了
3. 用户会测试 **Data 解密**，结果决定下一步

## 第一步：等用户反馈

用户测试 Data 解密后：
- **成功** → 继续修复 WiFi/亮度/振动等次级问题
- **失败** → 按 `TASK_HANDOFF.md` 第 7 节的高优先级问题排查

## 核心约束（不可违反）

- **绝不修改** ABL/XBL/GPT/userdata/metadata/misc
- **绝不使用 EDL**
- 每次改动后必须保证手机能进 Fastboot
- 构建必须在 WSL ext4 上运行
- 测试基线 878 passed / 0 failed 不可破坏

## 常用命令

```bash
# 构建
wsl.exe -d Ubuntu-26.04 -- bash build_skyward_diag.sh

# 刷入 recovery
fastboot flash recovery_a <img>

# 测试完进 Fastboot（Power+Vol-），然后回系统
fastboot reboot

# 拉日志
adb shell su -c 'cat /metadata/ota/skyward/run/recovery.log'
adb shell su -c 'cat /metadata/skyward-kernel.log'
```

## 源码位置

- Skyward 源码：`skyward-sparse-20261117/`
- 主要修改：`crates/skyward/src/main.rs`（`bring_up()` 函数）
- 设备配置：`devices/marble.toml`
- 构建脚本：`build_skyward_diag.sh`

## 当前核心待解问题

**APEX 挂载** 是 Data 解密的关键阻塞点。Recovery ramdisk 不挂载 runtime APEX（`/apex/com.android.runtime/`），但 Android 12+ 的 linker64 和 bionic 库都在 APEX 里。需要找到方案让 servicemanager 能访问这些库。

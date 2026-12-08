# Marble r30 QSEECom 会话 128 诊断候选

## 目前能定位到哪里

上次两次连续内核采集都在 `gfmar` 的会话 128 开始时中断，内核时间分别为 14.846086 秒和 14.167987 秒。旧日志在进入等待前打印会话号，所以上一轮证据无法区分是等待未返回、SCM 传输未返回、Linux 处理返回值时停止，还是看门狗复位。会话号来自固件，重试序号由 Linux 独立计数，本候选分别记录这两个字段。[上次内核日志](../device-test/boot-live-kernel.txt)

另一份时间轴用最后一次读取的 uptime 和主机时间估算，两轮 USB 消失时内核已启动约 20.2 至 20.3 秒。构建配置的喂狗间隔为 9.36 秒，bark 为距最后一次喂狗 11 秒。这个时间关系使「第二次喂狗前，CPU 响应或虚拟看门狗调用卡住」值得核对。USB 枚举消失是主机观测点，能否坐实仍取决于 `WDT128` 实机记录。[上次 USB 时间轴](../device-test/retry-boot-timeline.txt)

这版以复现故障的 128 次上限和 20 毫秒等待为基线，继续走原有的 SCM 调用、传统 fallback 和清理流程。日志集中在首次、最后四次重试，以及超时或重启的出口。只记录命令号、返回码、会话号、进程号和计数等控制信息。[QSEECom 补丁](qseecom-diagnostics.patch) · [看门狗补丁](watchdog-diagnostics.patch)

## 如何看下一轮日志

| 日志顺序 | 可以定位的边界 |
| --- | --- |
| `wait-enter`、`wait-condition`、`wait-cleanup` | 进入等待阶段、延时后即将检查等待条件、重新持锁并清理阻塞引用 |
| `scm-enter`、`raw-enter`、`raw-exit` 或 `raw-error` | 进入续跑、进入 Linux SCM 传输、拿到传输结果。成功时另记安全世界返回状态和下一次会话号 |
| `timeout`、`helper-exit`、`send-exit`、`ioctl-unlock-enter`、`ioctl-unlock-exit`、`ioctl-cleanup-exit` | 重试耗尽、返回调用者、归还 ioctl 引用、唤醒等待者、解锁和 SG 表清理 |
| `WDT128 armed`、`ipi-enter/exit`、`pet-enter/exit`、`bark`、`bite-enter`、`panic`、`restart` | 匹配 QCOM 看门狗初始化参数、CPU 响应、喂狗返回、告警中断、复位请求和内核重启 |

看门狗的普通心跳记录限于启动前 60 秒。若复位发生在访客内核停止运行之后，内核可能没有机会记录 bark 或重启出口。上次返回 Skyward 后 pstore 为空，下一轮可在启动前用配套脚本挂好电脑端采集器。脚本只读 ADB，保存内核、Android 日志、boot ID 和 USB 时间轴。仍可从 Skyward 复查 pstore，前提是保留内存跨重启可读。[采集脚本](capture-next-boot.py) · [Linux ramoops 文档](https://docs.kernel.org/admin-guide/ramoops.html)

```powershell
$serial = '填写手机的 ADB 序列号'
python .\capture-next-boot.py --adb C:/adb/platform-tools/adb.exe --serial $serial --out .\session128-logs --seconds 180
```

## 构建与核对

- `vendor_dlkm` 携带诊断版 `qseecom_dlkm.ko` 和 `qcom_wdt_core.ko`，第一阶段的 `vendor_boot` 也携带同一份看门狗模块。卡刷包沿用现场重建流程。[模块签名和 CRC](module-verification.txt) · [已捕获的 A 槽来源核对](captured-slot-verification.txt)
- 已用旧候选作负对照。模拟 SCM 覆盖正常继续、连续 128 次阻塞、传输报错、传统调用 fallback 和锁、引用状态。模拟 ADB 验证两条日志流和启动身份记录。[旧候选负对照](before-test.log) · [构建与回归](build.log) · [采集器测试](capture-test.log)
- HyperT Nova 完整重建通过。前一候选 Nova 覆盖到本候选裸 GKI，以及本候选 Nova 再切换到裸 GKI，两条路径都核对了实际回读、分区大小、验证链和原有 `vbmeta`。安装器 38 项用例通过。[离线验收](hypert/verified.json) · [安装器测试](hypert/installer-fixture.log)
- 实机测试属于下一轮。本轮手机保持在 Skyward，所有构建和检查使用电脑上已有的文件。

[诊断候选 ZIP](Marble-HyperOS-r30-Widevine-QSEECom-Session128-DIAG.zip) · [SHA-256](package.sha256)

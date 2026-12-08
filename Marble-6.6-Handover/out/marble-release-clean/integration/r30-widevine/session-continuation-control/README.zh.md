# Marble QSEECom 续跑对照

基线是当前 A 槽的漏唤醒诊断版。第 128 次返回 `BLOCKED_ON_LISTENER` 时，按原厂 5.10 的停止条件继续使用固件返回的会话 ID，直到收到其他状态或发生真实的传输错误。保留 6.6 候选的 20 毫秒退让、SCM 错误和传统回退、漏唤醒修复。第 128 和 129 次保留完整跟踪，之后周期采样 SCM。若固件一直返回状态 2，这条路径可以持续等待，因此此镜像面向诊断。 [续跑补丁](continuation-control.patch) · [原厂续跑反汇编](../ssgtzd-server-req/stock-5.10-continuation.asm) · [原版模拟回归](before-test.log) · [候选回归](build.log)

看门狗在前 60 秒标记每个阶段，保留原有 Gunyah 喂狗周期、IPI 顺序、告警和复位策略。沿用之前的电脑端采集器即可抓取这些标记。 [看门狗补丁](watchdog-timer-trace.patch) · [启动采集器](../tee-listener-fix/session128-diag/capture-next-boot.py) · [QCOM 看门狗公开参考实现](https://android.googlesource.com/kernel/msm/+/refs/heads/android-msm-p11-5.15-tm-wear-kr3-dr-p11-qpr3-release/drivers/soc/qcom/qcom_wdt_core.c)

| 同一轮喂狗最后记录 | 可定位的阶段 |
| --- | --- |
| `timer-rearm armed=0` | 当轮没有重设下一次定时器 |
| `timer-rearm armed=1` 后没有 `timer-fired` | 到采集结束未看到定时器回调 |
| `timer-fired` 后没有 `worker-start` | 定时器已触发，喂狗线程尚未进入下一轮 |
| 某个 CPU 的 `ipi-enter` 后没有对应 `ipi-exit` | 同步 IPI 尚未返回，可定位目标 CPU |
| `user-wait` 后没有 `user-ready` | 喂狗线程仍停在用户态喂狗条件检查 |
| `pet-enter` 后没有 `pet-exit` | Gunyah 喂狗调用未见返回 |
| `pet-exit ret!=0` | Gunyah 喂狗调用返回错误 |
| `irq-count-enter` 后没有 `irq-count-exit` | 定时器已处理，上一轮线程仍停在 IRQ 统计路径 |

表中的“未见”只覆盖日志采集期间。设备可能在 USB 掉线后继续执行。上一次只有 PMIC 暖复位记录，缺少最后一轮看门狗细节。[上次实机时间轴](../listener-waiter-fix/device-test/闪屏重启复核.md)

`vendor_dlkm_a` 只替换 QSEECom 和看门狗模块。`vendor_boot_a` 只替换首阶段加载的同一看门狗模块，确保看门狗日志从第一轮开始。原 vendor_boot 的 DTB、bootconfig、其余条目和模块元数据保留，镜像沿用现有 A 槽验证配置。Nova、现有 Skyward、`ssgtzd` 与用户数据分区均在范围外。备份哈希记录在验收文件内。本轮使用备份离线构建，手机未刷写或重启。[镜像验收](verification.json)

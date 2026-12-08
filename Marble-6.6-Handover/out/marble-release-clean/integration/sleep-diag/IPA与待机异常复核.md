# Marble 待机异常复核

实机为 HyperT `OS4.0.6.0.XPCCNXM`、A 槽、内核 `6.6.144-4k-marble-r1`。新回读与 Agent 的记录有同一个 boot ID，所以下述数据是故障后这一次启动的累积统计。首次进入故障的启动周期仍缺少内核日志。`ramoops` 平台设备已绑定，`/sys/fs/pstore` 已挂载但为空，Android DropBox 没有 `SYSTEM_LAST_KMSG`。本轮对手机仅进行只读操作。

## 休眠失败分布

`dumpsys suspend_control_internal` 在该 HyperT 上可用。系统记录 559 次 suspend 尝试、559 次失败、0 次成功和 0 ms 系统挂起时间。`last_failed_step=freeze` 只描述末次失败。阶段计数为 `failed_freeze=134` 和 `failed_suspend=305`，不能把 559 次都归成 freeze。 [现场统计](ipa-followup-20261121-114332/ipa-extra.txt) · [Linux suspend_stats 说明](https://docs.kernel.org/power/basic-pm-debugging.html)

| 日志归类 | 次数 |
| --- | ---: |
| `Abort: Pending Wakeup Sources: NETLINK` | 400 |
| `eventpoll` 为最后活跃唤醒源 | 66 |
| 原因含 IPA 或 RMNET | 90 |
| 其余 `qrtr_ws` 或 `userspace-abort` | 3 |

末次失败确实指向 `IPA_CLIENT_APPS_LAN_CONS`。仍连接 USB、系统为 Dozing 时，两次读数相隔约 34 秒，IPA LAN 的 `event_count` 增 83、`IPA_WS` 增 133、`rmnet_ctl` 增 47，三者的 `wakeup_count` 及总 suspend 成败均未增。这段只证明联网状态下管线仍有活动，也说明不能拿 IPA 日志总数当作休眠中止次数。样本采集时移动数据已关闭，Wi-Fi 开启，飞行模式关闭。 [失败原因分布](ipa-followup-20261121-114332/suspend-blockers.txt) · [增量前](ipa-followup-20261121-114332/wake-delta-1.txt) · [增量后](ipa-followup-20261121-114332/wake-delta-2.txt)

## 版本与源码

- r22 源码重建版、r25、r26 和 r27 的 `components.zip`、两版内核、`ipam.ko`、`rmnet_core.ko`、`rmnet_ctl.ko` 哈希一致。比这更早的 r20 已含 `rmnet_ctl.ko`，r20 与 r27 的三个模块导入符号集合相同，完整二进制有变。`/proc/modules` 报的是运行时分配大小，模块文件大小和函数行为需要分别核对。 [模块哈希与符号](ipa-package-symbols.json)
- datarmnet 的 waipio Kbuild 分支确实存在。`rmnet_ctl_ipa.c` 注册的是 `ipa_register_rmnet_ctl_cb`。`IPA_CLIENT_APPS_LAN_CONS` 由 IPA 自己的 `ipa.c` 设置为默认 LAN 接收管道。`ipa_pm_handle_suspend()` 在验证 `clients_by_pipe` 与回调是否存在之前打印客户端名，而且会通过静态硬件映射把 pipe 转成类型。因此日志里出现 `TEST_CONS` 不能直接证明有测试客户端在实际接管流量。
- `NETLINK` 是内核唤醒源名。发布源码 `fs/eventpoll.c` 会用 `EPOLLWAKEUP` 监控对象的 dentry 名注册唤醒源，`net/socket.c` 会采用网络协议名，`net/netlink/af_netlink.c` 中该名正是 `NETLINK`。这为把唤醒源追到具体套接字提供了直接路径。
- 将实机 `/proc/*/fdinfo` 中开启 `EPOLLWAKEUP` 的 inode 与 `/proc/net/netlink` 对齐，22 条候选记录中唯一匹配的是 `/vendor/bin/hw/android.hardware.health@2.1-service` 的 fd 8，协议 15（`NETLINK_KOBJECT_UEVENT`），组掩码 `ffffffff`。这次快照定位的是电池 Health HAL 的设备 uevent 监听者。USB 连接下旁听 35 秒，`uevent_seqnum` 保持 `14131`，未捕获新事件。尚需在休眠失败发生时确认真正的发送设备及现有过滤器是否生效。 [实机 inode 关联](ipa-followup-20261121-114332/epoll-netlink-match.json) · [进程与 socket 回读](ipa-followup-20261121-114332/health-socket.txt) · [短时旁听](ipa-followup-20261121-114332/uevent-window.txt)

## 修复和验证路径

1. 优先在拔线息屏复现时，把短时旁听的 `ACTION`、`SUBSYSTEM`、`DEVPATH` 和 `SEQNUM` 与 `suspend_resume`、`wakeup_source_activate` 及 `--wakeups` 分类增量对齐。注意避免把 USB 插拔事件算作息屏故障。掉电测量另做一轮同条件的无录制基线。需要比较 IPA 残余失败时，再安排平时联网和飞行模式且 Wi-Fi 关闭的对照。
2. 如果失败主要由非 `power_supply` uevent 触发，优先按 AOSP 已有修复将筛选移到 Health HAL 的 socket 上，让其他 uevent 在唤起 epoll 前被丢弃，并保留电池和 USB 充电变化。若捕获的重复事件来自 `power_supply`，应定位对应设备的 `DEVPATH`，修复该驱动重复 `power_supply_changed()` 或状态抖动。 [AOSP HealthLoop 修复](https://android.googlesource.com/platform/hardware/interfaces/+/5c604b9a737453a93572a8f459b56bf62122f9cd%5E%21/)
3. 如需版本对照，r22/r25 与 r27 的上述模块完全一致。能作有效对照的是已确认真实可休眠的 r20 原载荷或原厂 5.10 整套。若制作单点内核试验，应先验证目标模块和依赖的 vermagic、符号 CRC、KCFI 与签名，再单独替换一组网络载荷。比较相同 ROM 下待机，之后复测呼叫、移动数据和 Wi-Fi 唤醒。
4. 目前已定位待机失败频发及其唤醒分类，硬卡死的直接原因仍需下一轮跨重启证据。发布 r27 修正版前需分别通过完整休眠和唤醒，以及复现者的长待机对照。

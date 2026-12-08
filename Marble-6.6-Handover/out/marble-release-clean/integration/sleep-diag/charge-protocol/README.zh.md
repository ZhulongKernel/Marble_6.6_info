# Marble r27 充电、USB 与休眠复核

## 充电和反充

官方 OS2 和 OS3 的 `qti_battery_charger_main.ko` 保留 `typec_mode` 和 `vbus_disable`，均无 `reverse_chg_mode` 或 `reverse_chg_state`。r27 的 Waipio 共享配置开启 `CONFIG_MI_WIRELESS`。实机存在这两个反充入口，收到 Xiaomi 充电事件时模块还会向 ADSP 查询多个无线属性。Marble 的 HyperT 机型 XML 无匹配的无线充电项，系统是否另外用移植配置控制入口需要在候选实测时核对。

独立候选只关闭充电模块里的 `CONFIG_MI_WIRELESS` 路径。反充入口和无线私有通知字段均从编译结果去除。有线输入电流、Type-C 状态、快充类型、连接器温度等入口保留。3 个导出及其 CRC 与当前模块一致，95 个导入均与裸版和 Nova 的 CRC 匹配，KCFI 与原签名证书验证通过。该模块是离线验证产物，尚未集成到分区镜像或安装包。

MiCode 公开旧分支和 r27 的 Xiaomi 私有属性表存在大量编号区别。官方 OS2/OS3 二进制抽查的 `typec_mode=87`、`vbus_disable=6`、热更新轮询属性 `89` 与 r27 一致。完整属性映射需要继续从同 ROM 的官方模块与实际 ADSP 请求核对，不能用公开旧分支的枚举直接替换当前表。

## 实机时间轴

取证设备是本机 HyperT OS4.0.6，实机未观察到无电源时弹出充电动画。反馈者的设备尚无对应日志。

| 内核时间（s） | 事件 |
| --- | --- |
| 1220.107955 → 1220.504524 | USB gadget 断开，随后 ADSP 报 `charger_process / pmic_glink` fatal。 |
| 2138.679663 → 2139.091578 | 第二次 USB gadget 断开，约 0.412 s 后 ADSP watchdog 报同一 `charger_process / pmic_glink`。 |
| 2140.094607 → 2140.326244 | 充电请求超时；内存采集随后读到 USB 电源状态为离线。 |
| 2152.449 / 2186.658 / 2262.882 | 拔线后的三个采样。显示阻塞已释放，但 PowerManager 仍持有部分唤醒锁。早期为 Play 商店的任务，后期也观察到 Play 服务的 `InitConfigOperation`。这三次采样时挂起尝试仍为零。 |
| 2320.293107 起 | 首次 s2idle 尝试出现。在这次启动最终的 27 次尝试中，27 次都被 IPA/RMNET 唤醒源中止，0 次成功。 |

两次 ADSP 恢复后还出现相同的 WCD/MBHC 回调重复注册警告。这是已经识别到的恢复路径缺陷，时间点晚于各次 ADSP 崩溃。过去另一次累计 559 次失败的样本以 Health HAL 的 NETLINK 唤醒为主，不能把这两轮失败归给同一个锁。

本轮 trace 中记录 896 次 Hibern8 退出成功，没有 UFS 系统挂起后的恢复回调、ICE 恢复事件或块层 EIO。既往睡死伴随的跨分区 EIO 仍需独立定位。

## 验证与后续

1. 有线专用候选先验证反充入口、普通 USB、快速充电、OTG 和拔线以后 ADSP 是否继续重启。若系统菜单依然可见，再按实际 Settings/电池组件的功能判定改 HyperT 机型配置。
2. 若拔线仍引发 ADSP 重启，按同一次事件捕获 USB 角色、VBUS、GLINK 请求/状态及 uevent 来源，并和同底包的官方 5.10 对照。保留原有线保护与出错恢复，避免把所有在线读值硬改为 0。
3. 对本机待机做保持网络与飞行模式的单变量对照，让系统确实挂起并唤醒，再比 UFS/ICE 返回值和首次块层异常。原 559 次样本若再次以 NETLINK 为主，用新增的 uevent 路径确认是充电事件还是其他设备事件。

联合采集脚本改为定时取样。即使 `USB_ONLINE` 保持为 1，三次取样也会执行。该逻辑已用模拟 sysfs 验证。GLINK 状态、Xiaomi 通知和 uevent 路径的探针在本机通过启用、读回及清理验证。

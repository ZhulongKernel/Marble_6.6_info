# 终末地和 B 站小窗闪屏实测

设备运行 HyperT OS4.0.6.0，当前显示模块哈希为 `eb194a23816fe08ed74a62b9763260aac6085889d07b15daabe6b605bdccbf40`，对应原 r30。屏幕亮度瞬间下降，刷新率设置保持默认。

| 场景 | 用户观察 | DRM 原子提交返回 EINVAL | 写回缺少输出缓冲 | Sixzone 长度错误 |
| --- | --- | ---: | ---: | ---: |
| 终末地和 B 站小窗，约 00:19:27–00:20:32 | 闪 | 5 | 5 | 859 |
| 同一游戏，关闭小窗，约 00:21:26–00:22:32 | 停止闪 | 0 | 0 | 811 |

两轮跟踪均未记录面板调光命令、面板模式切换、编码器欠载或 GPU 重置。另一段约 75 秒的亮度采样中，系统请求的亮度保持 124。设备的 `actual_brightness` 在亮屏时返回 0，不能把该值作为实际光强测量。

开小窗时，SDM 的上层日志显示失败码 11。同一时间的原始 `drmModeAtomicCommit` 日志给出 `EINVAL`。内核另有 Writeback 的 `no out fb`，该分支会拒绝缺少输出缓冲的提交。两种错误均随关闭小窗消失。

重新打开同一小窗后，SDM 记录了 Concurrent Writeback 缓冲配置和拆除。在 ftrace 的启动时钟第 5990.032317 秒和 5992.511007 秒，显示合成服务的同一个线程两次从 `sde_encoder_phys_wb_atomic_check` 得到 `-22`。各自相隔 16 微秒、20 微秒后，`drm_mode_atomic_ioctl` 返回 `-22`。完整内核日志里的同两笔失败 `no out fb` 出现在第 5975.026863 秒和 5977.505551 秒。两组时钟的固定偏移约 15.00545 秒，校正后两条缓冲错误均与 trace 误差在 6 微秒内。上表也用同一偏移重新计数。

Sixzone 长度错误在关闭小窗后仍持续。新模块已离线修复这一 ABI 问题，是否同时消除小窗闪屏需要实机对照。

[完整 Android 日志](full-logs-20261122/android-logcat-all.txt) · [完整内核日志](full-logs-20261122/kernel-dmesg.txt) · [开小窗的显示日志](panel-matching-logcat.txt) · [关小窗的显示日志](panel-compare-logcat.txt) · [复现内核返回跟踪](atomic-repro-trace.txt) · [复现显示服务日志](atomic-repro-logcat.txt)

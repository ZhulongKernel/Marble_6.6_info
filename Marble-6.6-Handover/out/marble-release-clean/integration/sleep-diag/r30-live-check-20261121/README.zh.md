# Marble r30 待机和充电唤醒复核

附件两轮采集均由报告与反馈标为 r20。原始内核日志第一轮有两次 s2idle 进入和退出，涉及 NETLINK、timerfd。第二轮没有记录到内核挂起。两轮分别有 900、1039 条相同的 DRM 色彩属性长度错误。两份 dmesg 均未记录块层 I/O error、DME_LINKSTARTUP 或 `charger_process` 异常。统计窗口较短，关机历史不足以确定每次关机的触发源。

## 当前实机

当前 A 槽从 boot v4 镜像只读计算主内核哈希，和两份 r30 ZIP 中的 Nova 内核一致。UFS 和 ICE 两个文件的哈希与 r29 的 PM2 修复一致，vendor_boot、vendor_dlkm 配方也都引用这两份文件。r30 两份 ZIP 对充电、显示和 RMNET 模块的配方与 r29 一致。

启动内核日志在 0.777059 秒记录将 UFS 系统休眠等级设为 2，正常 Android 中读到等级 3。实际 Android 的 `StandbyFeature.xml` 指向同一个 UFS 节点，默认值 3，省电值 5。拔线息屏和重新接线的跟踪中，`pmCoreThread` 分别在内核时间 824.652516 和 869.320750 秒请求写入 5 和 3。读取 `/proc/1456/status` 得到线程组 1437，与 `poweropt-service` PID 一致。厂商服务因而能覆盖驱动初始化时选定的系统 PM 等级。

重新接线后同一次启动的 ADB 可用。内核挂起成功、失败计数均仍为 0，SystemSuspend 记录的挂起尝试和时长也均为 0。没有测到一次完整的 UFS 系统挂起与恢复，当前不能判定深睡后能否可靠恢复，或隔夜耗电是否改善。没有收到这次实测的画面确认。此轮 `dmesg` 未出现 EIO、DME_LINKSTARTUP 超时或 `charger_process` 异常，但仍有 69 条与附件同样的 DRM blob 长度错误。

## 对照配置

已在电脑上从实机只读取得的 XML 生成对照文件，两种待机档位均设为 2。字节比较确认只改动原 3、5 两个值，重复运行产生相同文件。对照文件需要在能实际挂起的实机轮次验证，同时记录休眠功耗。未将对照配置应用到手机，测试结束后已移除本轮临时跟踪。

[实机跟踪](trace.txt) · [手机启动后内核日志](kernel-after.txt) · [当前 Nova 镜像读回](live-boot-kernel.txt) · [写入线程与跟踪清理](writer-and-cleanup.txt) · [对照配置](StandbyFeature-pm2-test.xml)

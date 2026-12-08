# Camera2 缓冲与 seccomp 对照记录

2026-11-19，Marble A 槽，HyperOS OS3.0.5.0.VMRCNXM。未刷写分区。

## 相机

实机同时记录了 NDK 会话状态、快门、部分及完整元数据、丢缓冲、ImageReader 通知和实际取帧。前后摄 PRIVATE 640×480 都提交请求并进入 active。12 秒内上述各类回调和取帧均为 0，两个探针都在收尾阶段超时。日志定位到 Qualcomm CHI 输出缓冲交接。前摄 `GetStreamBuffer()` 的队列显示可用 0、待处理 6、使用中 0，随后 IPE 输出端拿到空 Gralloc 句柄并报 fence 错误。后摄也记录到相同的 IPE 输出缓冲错误。当前证据还没有区分框架未返回缓冲和 HAL 未正确接收缓冲。

- [前后摄探针结果](./camera-baseline-private.log)
- [缓冲交接日志](./camera-first-handoff.log)
- [探针源码](./camera-boundaries.cpp)

## seccomp

原内核用同一个已安装管理器冷启动三次，3 次均记录到管理器孵化和 `seccomp_filter_release` 告警。候选通过 Fastboot 临时启动并核对了内核 Build ID。候选的应用对照等待解锁，未取得可比较的管理器启动记录。普通重启后已核对原内核，以及 `boot_a`、`vbmeta_a` 两个基线哈希。重启后的数据解锁尚未复核。

- [原内核复现](./seccomp-baseline-runtime.txt)
- [候选临时启动和原内核恢复](./seccomp-temporary-boot-and-restore.log)


## 同场景 seccomp 对照复测

在原内核及通过 Build ID 核对的临时候选上，分别解锁 Android，再正常冷启动同一个 SukiSU 管理器三次。两个系统都在日志中确认了 3 次管理器进程取得文件描述符。原内核产生 3 条 `seccomp_filter_release` 告警，候选产生 0 条。这个验收覆盖本次已知的管理器启动路径。

- [原内核 3 次复现](./seccomp-baseline-runtime.txt)
- [候选 3 次触发记录](./seccomp-candidate-runtime.txt)
- [临时启动与回原内核日志](./seccomp-temporary-boot-and-restore.log)


## 相机复测与探针修正

进一步用 atrace 确认 HIDL `requestStreamBuffers` 到达 CameraService。挂起时的原生栈显示 CameraService 位于 `requestStreamBuffers → Camera3OutputStream::getBufferLockedCommon → Surface::dequeueBuffer → BpGraphicBufferProducer::dequeueBuffer → IPCThreadState::waitForResponse`。旧命令行探针创建了跨进程的 ImageReader BufferQueue，但没有启动 Binder 工作线程处理其中的远端请求。撤回旧探针对通用 Camera2 实机故障的归因。

修正探针的 Binder 分发后，保持原内核和原 vendor 配置，实测 640×480 四组预览全部通过。每组采样 12 秒，无采集失败、丢缓冲、连接中断或服务重启。

| 镜头 | PRIVATE | YUV |
| --- | ---: | ---: |
| 前摄 ID 1 | 353 帧 | 353 帧 |
| 后摄 ID 0 | 353 帧 | 354 帧 |

因此撤销 `halBufferMgrMode=0` 的相机补丁方案，保留其历史试验记录。此次相机复验在原内核进行。临时 seccomp 内核通过了同场景告警对照与数据解锁；卡刷包所用内核和相机组合尚待复验。

- [请求追踪](./camera-yuv-trace-boundaries.txt)
- [原生线程栈](./camera-yuv-root-stack-results.txt)
- [探针修正源码](./camera-boundaries-with-binder.cpp)
- [PRIVATE 帧统计](./camera-fixed-private.txt)
- [YUV 帧统计](./camera-fixed-yuv.txt)
- [春秋检测与构建来源](./春秋检测与构建来源核对.md)


# Marble r30 会话 128 等待队列修复

实机两轮都在第 128 次续跑收到 `BLOCKED_ON_LISTENER`，返回下一会话 129。随后驱动以 `-ETIMEDOUT` 返回，本地阻塞标志和引用计数归零。[实机日志](../tee-listener-fix/session128-diag/device-test/实机验证.md)

6.6 驱动里有在 `app_block_wq` 上等待的请求。安全侧 OS 请求等待阻塞引用归零，部分应用请求在计数降到 1 时已满足条件。正常的 `INCOMPLETE` 处理结束后会通知这条等待队列。失败或超时从 continuation 提前返回，跳过了这一通知。即使条件已满足，已睡在队列上的线程也可能一直等到其他路径唤醒。用实际 continuation 函数和模拟 SCM 跑出了这个差异。[修复前回归](before-test.log)

补丁在错误退出且确实清过本地阻塞状态时通知等待者，等待线程继续使用原有条件。通知放在最终退出，避免每轮重试都唤醒。保留原来的 SCM 调用、128 次上限、传统 fallback、返回码及看门狗。新增 `phase=app-waiters-woken`，原电脑端启动采集器会收录该标记。[源代码补丁](wake-app-waiters.patch) · [编译与回归结果](build.log)

候选以之前核验的 A 槽 Session128 `vendor_dlkm` 镜像为输入。只替换其中的 `qseecom_dlkm.ko`。候选自身的 AVB 哈希树和文件回读见验收记录，当前 `vbmeta` 验证模式作为镜像输入保留。原 Session128 分区镜像可用于恢复该对照的基线。旧 `ssgtzd` SERVER_REQ 兼容仍有独立的对照包，可单独验证。[镜像验收](verification.json) · [Session128 回读基线](../tee-listener-fix/session128-diag/device-test/targets.txt) · [ssgtzd 对照](../ssgtzd-server-req/README.zh.md)

这是对 Linux 等待者漏唤醒的修复。会话 129 此后的安全侧寿命、手机是否能正常完成启动，以及真实 Widevine L1 会话仍需实机证据。手机保持在 Skyward，本轮全程离线。

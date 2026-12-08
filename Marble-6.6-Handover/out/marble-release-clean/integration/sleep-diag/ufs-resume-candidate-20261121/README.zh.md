# Marble 6.6 UFS 休眠恢复，2026-11-21

## 两份回传日志

| 内核时间 | 日志证据 |
| --- | --- |
| 157.684695 | 发生 UFS 故障的这一轮 s2idle 开始。用户进程和可冻结内核任务均已冻结。 |
| 157.871589 | 出现 timerfd 唤醒挂起提示。 |
| 157.889298 | UFS 事件历史记录设备复位。 |
| 158.492435 | 首次 UIC 0x16（DME_LINKSTARTUP）等待完成超时。随后发生多轮恢复重试。 |
| 170.028369 | UFS WLUN 的恢复回调以 -110 结束。 |
| 170.094913 | 首次块层 EIO，设备 sda，操作 DISCARD。 |
| 170.106369 | 该轮退出 s2idle。后续还有读请求和文件系统错误。 |

时序来自 [完整 dmesg](../reports-20261121/full/raw/dmesg_full.txt) 和 [首条 EIO](../reports-20261121/full/raw/dmesg_ioerr_first.txt)。157.684695 至 170.106369 包含挂起准备、退出与错误重试，不能从这段时长计算实际低功耗驻留。第一个超时比首条 EIO 早 11.602478 秒。寄存器转储显示控制器未检测到设备或链路可用，报告中的 Clk gate=1 与 Device power mode=1 在本版源码分别对应 CLKS_ON 与 ACTIVE。它们是采样时的软件状态。中断日志里的 0x400 是 UIC 命令完成位，出现在等待超时后的中断，不能据此下结论称没有完成中断，也不能确定硬件根因。

[短日志](../reports-20261121/short/dmesg_full.txt)有两次 s2idle 进出、NETLINK/timerfd 中止和稍后的 IPA 发包。没有同样的 UIC 超时、WLUN 恢复失败或块层 EIO。DRM 色彩 blob 的 900 条报错是另一项兼容缺陷，当前时间轴没有把它与 UFS 掉链直接相连。第一份报告中关于 panic、F2FS 挂载选项的文字是分析建议。候选保留既有文件系统策略。

## 已构建候选

- **pm-stock** 保留现有休眠策略。UFS 参考时钟开启失败立即返回，避免后续 UniPro 时钟调用覆盖错误。恢复按电源、lane clocks、ICE 的顺序检查结果。ICE 恢复失败保留内联加密能力，并在 BIST 失败时退还本次取得的 ICE 时钟引用。若 lane clocks 由本次恢复开启，ICE 出错时关闭它们。现有 UFS host reset 和链路恢复路径保留。
- **pm-level2** 使用完全相同的 ICE 二进制。在匹配运行中设备树的 qcom,ukee 与 Marble 型号时，将系统休眠策略从实测等级 3 改为等级 2。UFS 器件仍可进入 Sleep，系统挂起请求保持 UniPro 链路 Active，运行时 PM 不变。策略可能提高待机功耗，供单变量对照。

已生成 [补丁](ufs-resume.patch)、[构建脚本](build.sh)、[模块哈希](SHA256SUMS)、[模块验证](verified.json)和[故障注入结果](regression.log)。两个候选均通过签名、导出和导入符号 CRC、KCFI 验证，校验覆盖 r28 的裸 GKI 与 Nova。当前设备只读核对得到 rpm_lvl=3、spm_lvl=3 以及实际生效的设备树型号。[实机基线](live-device-tree.log)

UFS 与 ICE 两个模块在 r28 同时位于 vendor_boot 与 vendor_dlkm，且启动日志显示它们从第一阶段加载。后续做镜像时应按候选成对同步到两个位置，核对配套分区完整性。当前文件是离线模块候选。实机验收以完成挂起和唤醒、两个 PM 等级正确、持续 I/O 无 EIO，以及隔夜待机耗电对比为准。


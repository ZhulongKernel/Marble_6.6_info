# 不要刷入本目录的实验包

本目录两个 EXPERIMENTAL ZIP 都包含 `recovery-6.6-touch-usb-v2`。该 Recovery 在实机测试中未进入界面，Recovery 进程两次收到 SIGSEGV 并重启，USB 也未建立可靠连接。崩溃根因尚未确定。此前的静态校验和模拟测试不能证明实机可用。

不要刷入本目录的实验包，也不要单独刷入上述 Recovery 或其配套 vbmeta。原 Recovery 和 vbmeta 已从测试前备份恢复，正常启动和数据解锁由用户确认。后续修复需重新构建并验证，不能沿用这些包。

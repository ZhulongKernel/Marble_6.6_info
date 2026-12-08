# TEE 旧 ABI 独立审查

本审查绑定 source SHA256 `e1e8d0d94a1cb48d165e4f83f483f9a52e393dc66e452558abfe771d02890fd3`，没有修改作者源码、整合模块或操作手机。

**当前不得整合。** 活跃阻断是 secure invoke 成功后、remote OO 尚未转换为 file 的所有权缺口：BO复制失败可能发生在任何OO接管之前；第一项或中途fd/内存分配失败也会留下当前/后续OO。pending回滚只覆盖已经创建的file/CB记录，`release_tzhandles` 又只处理local CB/MEM，不能证明未接管remote secure refs得到释放。作者已独立确认此源路径，并在研究完整接管/释放失败保留机制。

原先“最终callback头可见、responses_table尚未注册”的并发窗口已在当前版本用同一global mutex的注册→copy头→fd commit顺序处理；失败在锁外执行fput/CB回滚。独立快照复跑ABI、真实pthread发布正负控及实际marshaller函数fixture均通过ASan/UBSan，详见 `helper-replay.json`。这些测试没有执行secure world，也没有覆盖未接管remote ref的ledger，不能用现有FD计数守恒宣告资源闭合。

ABI大小、16/24 stride区分、表/地址边界、借用fd不关闭、fd延后发布及context/op/credential保护的审阅结果与精确源行见 `review.json`。native ACK既有size不匹配、真实TEE释放失败/OOM/EBUSY与完整设备验收仍未闭合。新修订源码需要另行绑定哈希复审，不自动继承本结论。

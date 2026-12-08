# Legacy SMCInvoke V3：仅供离线审查，禁止整合

此候选保留原生 ioctl，增加原厂 64 位 libminkdescriptor 使用的旧 INVOKE/ACCEPT/SERVER/ACK 精确命令和布局。只做用户 ABI 翻译，不修改 secure-world 操作、根对象限制、凭据检查、设备权限或 SELinux。未伪造 OpenSession、卡片服务或 unsigned 会话成功。

当前身份：

| 项目 | SHA256 |
|---|---|
| baseline smcinvoke.c | 50e015ca4b632a3bafb49f73a78b435223f106cc0d64429c610347acfc814661 |
| patched smcinvoke.c | db09177a221e3ec5210500b9033d9da4519b5808d41f34d2a41d0ceb2caa81ca |
| owner helper | a1bb081540f3e2c53f83060df84462f5975be0313edcc941d9436cfb4e0c72b1 |
| 完整 patch | 9d69525ebee6c6baf7eb084ac486629297279136ff697b1baccc851d528e8dda |
| 独立构建 unsigned .ko | aae6bc81888950939004fdd97ebbb071066660103abdb54cb5f192e70df48452 |

单独 smcinvoke.c 的哈希不能标识整个候选，四个 helper 也必须匹配 manifest。旧 V1 和中间 .ko 均不得替代本组身份。

## 引用与发布设计

旧/新请求解码到原生内部结构；旧对象 server_fd 有符号扩展；反向窄化溢出返回 EOVERFLOW。回调在分配 FD 前核验全表大小、buf_addr+buf_len 的绝对地址溢出以及源数据范围；16/24 字节 stride 逐项转换，保留内核 user-copy 权限检查。

legacy INVOKE 在进入 TEE 前按 OO 数预分配所有权节点；legacy ACCEPT 在 g_smcinvoke_lock 下查看下一条 queued 请求的实际 OI 数，预留该数的节点成功后才取出请求；最多 15，零 OI 不分配。锁覆盖 peek/reserve/claim，避免另一 ACCEPT 线程换入更大的请求。分配在该 mutex 内可能睡眠，需运行审查其延迟和重入边界。有效返回表中每个 remote 引用先按 slot 登记，然后才复制 BO、构造 FD。重复相同 handle 的两个 slot 仍是两份引用；NULL、借用的 memory-region fd 和本地 CB 引用不作为 remote 记录。file 构造成功才接管对应节点，构造失败的节点仍在 pending 中。未发布 FD 用 put_unused_fd+fput 释放，绝不按可能已复用的描述符编号 close。

legacy 回调最终发布在同一 g_smcinvoke_lock 下依次完成：注册 responses_table、复制最终头、安装 FD、释放事务引用、解锁。响应线程也经同一锁查找，因此即使看到了共享头，也无法在注册或 FD 安装前消费。复制失败先撤销注册并标记失败，解锁后再回滚 file 和 CB 引用，避免 fput 导致 secure release 重入该锁。native 分支保持原发布模式。

file 关闭及未接管 remote 节点进入独立回收队列，不再为记录分配内存。每个记录持有模块引用；延迟 fput 尚未执行时，file 继续持有记录。只有 **尚未进入 prepare 的 SHM 分配失败** 自动重试。进入 prepare 后，只有 ret=0、acked=true、secure result=0 同时成立才记为完成。任何其他结果（包括 EBUSY 且 acked=false）都隔离并保留节点和模块引用，绝不盲目重发。实际 prepare 多阶段测试已证明 acked=false 也可能发生在初次 RELEASE 已接受并进入 callback 之后。

全局最多 4096 个节点，包含预留、file、队列及隔离持有，防止隔离内存无限增长。满额返回 ENOMEM；**真正携带 OI 的清理 ACCEPT 回调仍会受到背压，零 OI 回调已不再固定占用 15 个节点**。因此有界保留不等于回收已完成，也不证明满额下仍有清理活性。隔离记录不会自动释放或强制丢弃，模块可能因此无法卸载；这是明确的保守失败状态，需要独立审查和运行策略验证。

## 已实际执行的验证

| 证据文件 | 结果与范围 |
|---|---|
| v1-secure-ref-negative.json | 实际 V1 转换函数的 BO/copy 和第二 file 分配失败，OO/OI 未接管引用负控均复现 |
| host-tests.json | 实际布局 helper：10000 round trips、canary、EFAULT/EOVERFLOW、整表/绝对地址边界；生产发布 helper：旧顺序确定性竞态负控、200 次真实 pthread 重入及复制故障回滚 |
| marshal-tests.json | 直接抽取 6 个生产函数并包含实际 owner/worker 头；ASan+UBSan；15 个预留失败点、BO/copy/FD 部分失败、重复 remote refs、借用 fd、本地 CB refs、两次 SHM 失败、各种不明确返回隔离、deferred fput、4096 上限、200 轮真实 pthread 入队；native NULL-pending 成功路径 |
| capacity-recovery-test.json | 实际 reserve helper 与 owner worker：4082/OI0、4082/OI14、4096/OI0 清理及重新准入通过；4082/OI15、4096/OI1 隔离无恢复边界复现；这是控制 callback/SCM 的模型 |
| original-callback-probe.json | 实际 stock Bionic/QEMU 执行原厂 callback worker，方法返回 123 后仍各 release 已接收的 OI 和 target；不证明 ACCEPT 前引用归属 |
| prepare-phase-test.json | 实际 prepare 函数证明初次未接收 EBUSY 和 RELEASE→callback→CB_RSP EBUSY 可同为 acked=false |
| patch-verification.json | 对记录 baseline 以 fuzz=0 实际应用 patch 后逐文件哈希相同；输入转换/权限、SCM 分派、本地 release、ACK 处理函数文本及根对象限制保持 |
| isolated-build.json/log | Android Clang r510928/18，实际 CC/LD/MODPOST/BTF exit0；O/M 位于自有 /var/tmp 隔离树；共享关键构建输入前后哈希相同 |
| compiled-elf-verification.json | 保留的 ARM64 ELF，实际分派可见旧/新全部 9 个 ioctl；110 个导入 CRC 均匹配复制的 kernel Module.symvers；未签名 |

这些是实际 helper/函数和编译产物测试；内核分配、file/user-copy、SHM/SCM 和 secure ref 的边界由测试模型控制。它们不是正在运行的完整内核，也不是实际 secure-world 引用计数证明。隔离测试中的外部清理只用于测试内存回收，生产代码没有该“清除隔离”捷径。

复现脚本均在本目录：先运行 build_patch.py，再运行 verify_patch.py、run_host_tests.py、run_v1_negative.py、run_marshal_tests.py、run_prepare_phase_test.py、run_capacity_recovery.py；另 run_original_callback.py 需要只读输入和已有 Bionic/QEMU rootfs，控制 transport/CFI 测试边界且不改生产库；真实模块使用 compile_isolated.py，随后 inspect_candidate_elf.py。Python/Clang、WSL/Android 工具链与原构建输入需已存在。该编译脚本复用自有隔离树；不要并发使用同一隔离 O/M，也不要把其路径改为共享构建目录。

## 尚未关闭的门禁

1. 独立作者以外的完整生命周期审查，尤其 worker、延迟 fput、模块退出、callback shutdown、事务引用以及原生/旧路径并存。
2. 用固定 Object/transport 源码或真实受控运行确认 OO/OI 跨世界引用转移契约，尤其 process_tzcb_req 的 kmemdup/txn 分配失败、无效/defunct server、等待超时均在 ACCEPT adopt 之前。本地 Object 头只定义 retain/release，并未明确这些失败的回滚归属；原厂 worker 执行只证明 ACCEPT 后的方法错误清理。不能据此认定 secure caller 已回收，也不能未经归属证明盲发 host RELEASE。
3. 实际运行内核下的 KASAN/KCSAN/故障注入与满额背压、回收 callback、进程退出/挂起；隔离增长、模块引用和超时应可观察。当前没有这些运行证据。
4. 原生 ACK 的头文件命令大小为 8，而原处理函数检查 4，是独立的既有问题；本候选仅让旧 4 字节命令进入原验证处理器，未捆绑修正 native ACK。
5. 最终构建输入和 provider、110 个 CRC、签名密钥信任、加载策略及镜像来源必须在正式组装阶段重新闭合；当前 unsigned .ko 不可直接纳入镜像。
6. 手机现场 origin/具体失败调用未抓到；普通 NFC 标签读写、实际 eSE 会话及系统钱包恢复需要后续授权的运行验收。当前不能宣称系统卡复制已修复。

未修改手机或冻结镜像，未更改隐藏环境、TA、guard 或 SELinux。

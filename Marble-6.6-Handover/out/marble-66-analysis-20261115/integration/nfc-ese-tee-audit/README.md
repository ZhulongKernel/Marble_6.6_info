# NFC/eSE → GPQTEEC → SMCInvoke 离线核查

截至 2026-11-16，本目录发现并在原厂二进制上验证了 SMCInvoke 用户 ABI 与当前 6.6 模块的明确不匹配。它是系统钱包/eSE 路径的可复现失败机制；现有手机证据尚不能证明它是系统卡复制异常的唯一原因。候选补丁没有合入、签名或上机。

## 实际观察与推断边界

用户已实测普通 NFC 标签由第三方软件读写成功；系统卡复制仍提示 NFC 服务异常。不能把它归类为基础 NFC 标签读写损坏，也不能据此认定任意卡可复制。

`device-test/nfc-sanitized-retry-20261116/` 保留三次 `TEEC_OpenSession() = 0xffff0000`、NxpTml I2C Read Error 的安全提取上下文。两类错误并发不构成因果证明。日志中 cardapp 反复 loaded/unloaded，不能解释为 TA 文件从未加载。eSE HIDL 已注册；qteeconnector 实际持有 smcinvoke 和 qseecom 描述符。相关节点为 system:drmrpc 0660、tee_device；采集的过滤日志未见 AVC，但这不能证明所有时刻均无拒绝。

实际进程映射与原厂库哈希支持以下路径：eSE HAL → libGPTEE_vendor 动态分派 → libGPQTEEC_vendor → libQTEEConnector_vendor/HIDL → qteeconnector impl/GPApp → libminkdescriptor → `/dev/smcinvoke`。cardapp 的加载另经 QSEECom。这条 GP 路径不是通用 Linux `/dev/tee0` libteec 路径，也不能仅凭头文件存在 QSEECOM ioctl 30 就认定实际使用它。

## ABI 的直接证据

| 操作 | 原厂 libminkdescriptor 实际命令 | 当前模块命令 | 原/新数据大小 |
|---|---|---|---|
| INVOKE | c0189801 | c0209801 | 请求 24/32，参数 16/24 |
| ACCEPT | c0309802 | c0389802 | 48/56 |
| SERVER | c0049803 | c0109803 | 4/16 |
| ACK | c0049804 | c0089804 | 4/8 |
| LOG | c06498ff | c06498ff | 100/100 |

原厂 `libminkdescriptor.so` SHA256 为 `b4202c8ceb649a829f00d8d5bfd548de7bfbb42d9370056be77791e88b234c63`。实际 `invoke_over_ioctl` 在库 VA 0x5d1c、ioctl 调用点 0x601c 构造 c0189801，参数 stride 为 16。Bionic/QEMU 执行该原厂机器函数，控制 ioctl 边界返回 ENOTTY，真实函数返回 Object -96；控制非零后端结果 123 时仍原样返回 123。测试没有创建 TEE 会话，也没有假装成功。见 `legacy-smci-candidate/original-mink-probe.json`。

手机已安装的模块文件 SHA256 为 `6174a4528540fd57567627a56ae989933e18d1c8caa6671dcdadce7279b1c976`，与本地 donor 文件相同；当前模块列表显示 Live。路径、文件哈希和列表建立了关联，尚无已加载代码段哈希证明。该 ELF 的 `smcinvoke_ioctl` 默认返回 -515，旧四个命令没有匹配分支，经 VFS 转为 ENOTTY；新构建未补丁模块的分派也只接受新命令。见 `smci-module-dispatch.json`。

qteeconnector 的 `gp_open_session_internal` 将一般 Object 错误（包括 -96）映射为 `0xffff0000, origin=2(COMMS)`；只用这个 generic status 不能确定具体哪一层失败。GPQTEEC 的 OpenSession 在 client 调用返回零时也会读取返回缓冲区中的 status/origin；本地错误路径同样可生成 generic。原厂 HAL 全局 status/origin 的两次固定四字节只读采集返回长度不符，已拒收，未绕过。故 **ABI 不匹配机制已证实，现场失败的 origin/调用实例尚未闭合**。

旧 ABI 布局也与 [Android msm 历史提交 a14b31bcb4b26e8f232ff0c85b07872d1c9f6632](https://android.googlesource.com/kernel/msm/+/a14b31bcb4b26e8f232ff0c85b07872d1c9f6632%5E1..a14b31bcb4b26e8f232ff0c85b07872d1c9f6632/) 一致。修复依据以本机原厂库的布局及命令构造为主。

## 候选状态

`legacy-smci-candidate` 是已拒绝整合的 V1：虽然布局、边界、FD 延迟发布和并发发布测试通过，但未转换的 remote OO/OI 在复制或中途分配失败时没有回收载体。`legacy-smci-v2-candidate/v1-secure-ref-negative.json` 用实际 V1 函数复现：复制先失败留下两份 remote 引用；第二个 file 分配失败留下其中一份。先前 FD 守恒测试不能证明这些引用被接管。

V2 位于 `legacy-smci-v2-candidate/`，加入预分配的逐 slot 引用所有权记录和保守回收/隔离队列，但独立容量回放已证明固定预留 15 个 OI 节点会阻止零 OI 清理回调；它不得整合。当前可审查的 V3 位于 `legacy-smci-v3-candidate/`，改为锁下按下一 queued 请求的实际 OI 计数预留后再出队，已验证零 OI 回调在 4096 节点满额时仍可清理和重新准入。真实需要新 OI 的资源不足仍隔离、没有自动恢复路径。

V3 的 README、manifest、patch-verification、测试与实际独立编译证据标识同一组输入。它仍是 **未接受、不得整合** 的安全敏感候选；实际运行内核的生命周期、ACCEPT 前错误路径的跨世界引用归属、非零 OI 容量/挂起等待和隔离恢复仍未关闭。原厂 Bionic/QEMU callback worker 的新增实际执行只证明 ACCEPT 后的方法错误会 release 已接收 OI 和 target，不能推断 ACCEPT 前 secure caller 的回滚契约。

没有修改手机、隐藏设置、TA、原厂库、冻结镜像或共享 kernel_build 构建树；没有采集 UID、APDU 或密钥，也没有建议写用户卡。

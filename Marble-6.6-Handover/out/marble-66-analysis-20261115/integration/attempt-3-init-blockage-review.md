# 测试 3：第二阶段 init 阻塞诊断

**最有证据支持的阻塞点是 `wait_for_prop vendor.all.modules.ready 1`。新增 generic 全量预加载把既有 blocklist 项当作失败，使 vendor.modprobe 提前 exit 1，未进入原 vendor 加载及 ready 设置阶段；后续 init 队列等待该属性。**

本轮已修复上一轮 Recovery 节点问题：recovery_a 进入等待集合（4706行），根 AVB handle 成功（4926），system EROFS 挂载/切根成功（4937–4938），vendor_dlkm EROFS 挂载成功（4966），SELinux policy 加载后进入第二阶段 init（5026，1.613073 s）。没有 init127 panic；内核记录持续到97.831930 s。

原始 `attempt-3/minidump-capture/20261115T135245Z/md_kmsg.bin`：555,212 bytes，SHA256 `a20d362fcc242b359b4903ea92a62c5dd2a7b68273a97a907bff043569527997`。派生 kernel-log.txt：561,690 bytes，SHA256 `e3bc424053e87da3c97456902cc12d3b37bbb9b8f949e846a391a7b7af30b07a`。以下使用派生文本行号。

## 具体阻塞链

1. vendor.modprobe PID284 于1.965903 s启动。新增 wrapper 先执行 `modprobe -b -s ... --all=modules.load.gki`；非零则 exit1，原 vendor 加载流程及 ready setter 都在这段之后。
2. 日志仅有6个 generic load Failed，均已在合并 blacklist 中：kheaders（5727）、ptp_kvm（5929）、vmw_vsock_virtio_transport（5980）、can_raw（5989）、can_bcm（5992）、can_gw（5995）。错误前都有 blocklisted 说明；不能把后面的 File exists 当作另一个根因。
3. 其余73项有本轮加载成功证据：71项有 modprobe Loaded；rfkill、libarc4 先由第一阶段加载（3243、3515）。zram在5761行明确 Loaded。未找到额外 Unknown symbol、invalid module 或其他 generic 加载 Failed。
4. 6106行：2.084758 s，vendor.modprobe exit1。没有继续到原 vendor 模块加载/ready setter 的证据。
5. 6172行最后执行的 action 是 `/vendor/etc/init/hw/init.qti.kernel.rc:49` 的 on init。该 action 第一条命令在文件50行为 `wait_for_prop vendor.all.modules.ready 1`。之后没有下一 action；PID1仍处理控制消息及68秒的子进程退出，符合动作队列暂停等待属性，而非内核整体死锁。

失败时没有直接属性内存快照；上述等待判断来自精确 rc、wrapper 控制流、服务退出状态和动作顺序，证据强，但不冒充直接读取了候选运行时属性值。原 property_contexts 将该属性标为 vendor_modprobe_prop，原 policy允许 vendor_modprobe 设置它，未见此属性本身被 SELinux 拒绝。

## 排除容易混淆的现象

- UFS debug exec PID306 exit127（6164）仅等待5ms，之后 target/qti.kernel action继续；它不是挂住的同步 exec，更不是旧的 PID1 exit127 panic。
- hwinfo 是后台 oneshot，68秒退出0，不是全局等待点。
- coldboot wait已在6109–6110行完成。
- system standalone AVB unknown-key/OK_NOT_SIGNED 警告后仍构建 verity、挂载 EROFS并切根；ext4 Invalid argument 后 EROFS成功是类型回退，均不是当前停止点。
- 97.8秒 UFS BER disabled消息不证明UFS I/O致命故障。

## SELinux 和兼容性边界

保留 Enforcing。新记录中识别到27条 AVC、6种规范化模式，正常完成启动的5.10基线有15条/9种，其中3种模式共享（default_prop/build_prop/audio_prop 的 vendor_init set拒绝）。缺 linkerconfig 的早期 secilc警告与 schedtune controller缺失告警也出现在正常基线，不能单独认作根因。

新出现的 lmkd perf-service find/camera-property read、vendor_init cgroup getattr拒绝及多项 cgroup写失败仍应保留为后续兼容性问题，不把它们统称为无害；当前没有证据表明它们导致 generic preload exit1。禁止用关闭 SELinux 来绕过。

## 最小修正与依赖验证

建议只从 `vendor_dlkm/lib/modules/modules.load.gki` 保序过滤上述6个已声明 blocklist 项（名字 `-` / `_` 规范化），79→73；保留全部441个ko、blacklist、严格 preload错误处理、vendor脚本/名单/依赖、AVB、fstab、加密与安全配置。不能 `|| true`、强置 ready 或放开 blacklist。

实际只读模块镜像与v6同inode。全部441个 ELF `.modinfo depends` 与合并 modules.dep 无遗漏；过滤后73项的硬依赖闭包73个，缺失0、黑名单依赖0。vendor244入口有llcc_perfmon被原脚本过滤，余243入口硬闭包287个完整；首项adsp_loader_dlkm存在且21项硬闭包完整。两个历史软依赖名subsys_pil_tz、qcom_arm_smmu_mod无实体/alias，记录为既有后续风险，不声称全部软依赖或硬件均已验证。详见 module-loader-v7-audit/review.json。

本轮没有证明 post-fs、Data/CE 解密或Android完整启动。主代理已确认回滚原系统正常且7分区hash匹配，这属于恢复结果。本代理仅离线审查，未访问手机或改镜像。

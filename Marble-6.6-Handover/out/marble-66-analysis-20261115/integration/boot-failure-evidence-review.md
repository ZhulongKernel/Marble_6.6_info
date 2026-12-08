# 6.6 启动失败证据复核

结论：失败链已定位到 **PID 1 init 退出（状态 127）→ 内核 panic → gh-watchdog bite**。触发 init 退出的具体用户态错误仍未记录，不能仅凭 127 认定缺文件或动态链接器故障。此次为离线只读审查，没有访问手机、写镜像或刷机。

## 已证明的阶段

真实失败记录为 `device-readonly/crash-record-inventory-20261115T125611Z/last_kmsg.txt`，389,188 bytes，SHA256 `43dfeb8249a1c0a0bd040dd91cc367131004f09690636e1048c2d126e308601c`。文件含两个 NUL，应按文本强制读取。以下行号按原文件换行计数。

| 时间 / 行号 | 可证明事实 |
|---|---|
| 0 s，3 | Linux 6.6.144-android15-8-g225ffe72c6f3-4k 已执行，匹配候选完整内核。 |
| 0.060774 s，631–634 | ramoops console 注册成功，使用 0xa7000000 的 4 MiB。 |
| 0.170974 s，2928、2934 | `/init` 已执行，first-stage init 已开始。 |
| 2935–2951 | 四个 gh 模块加载成功；第十条 init 消息为 loading qcom-scm。后续内核 qcom_scm 初始化返回 0，不能据此把日志中断当作该模块加载失败。 |
| 约 0.77 s，4674–4677 | UFS 已枚举，sda17 完成 EXT4 recovery、挂载、卸载和再次挂载；这些行不证明 `/data` 解密。 |
| 1.801841 s，4678–4690 | PID 1、comm init，经 EL0 `exit_group` 路径退出，panic 为 `Attempted to kill init! exitcode=0x00007f00`，状态为 127。 |
| 1.804063 s，4907 | gh-watchdog 引发 bite，发生在 panic 后，是后续动作，未证明为原始诱因。 |

`md_history.txt` 的最新匹配记录也保存该 panic；其更早的其他历史失败不能归到本候选。墙钟 20:35:38 是导出记录中的时间，失败阶段应按内核相对时间判断。`last_tzlog` 为未解码二进制，本报告不推断 TrustZone 故障。

最初 `attempt-1-result.json` 的 UNKNOWN / live log 未捕获描述的是当时的采集结果。主代理已保留原始评估并加入后来恢复的 crash evidence；不再以“内核是否进入未知”作为当前结论。

## 原版 init 完整性

直接读取实际 `candidate-v4-device/boot.img` 的 ramdisk（offset 37,269,504，size 1,380,093），与 stock 对应压缩字节的 SHA256 均为 `9cce5e72d95d18a7947697b41b34cee1bde57dd93a22152e70146126f2053ac6`。在内存中解压并解析 CPIO 后，`/init` 为 2,523,864 bytes，SHA256 `a4400f3de64c620d542425c57767a679d73f12b7b6b6111529fe5926fe6d7120`，与 stock 提取文件逐字节相同。

ELF 为 AArch64 静态 ET_EXEC；10 个 program headers 中没有 PT_INTERP、PT_DYNAMIC。故 initial `/init` 本身缺动态解释器的解释可排除。其后执行其他程序、进入下一阶段或某个 fatal 路径仍未证明；不要用退出码替代缺失的报错。

## 留日志候选需要处理的缺口

失败日志恰好只有 **10 条 init 消息**，都出现在 0.17–0.19 s；之后内核驱动日志继续到 panic。实际命令行没有 Pixel 原 vendor 参数中的 `printk.devkmsg=on`。Linux v6.6 的 `/dev/kmsg` 默认每个打开实例限流为 5 秒 10 条，显式 `on` 才跳过限流。这与当前缺口高度吻合，但没有捕获到 suppressed 数量，尚不能证明丢了哪些消息。[printk 实现](https://github.com/torvalds/linux/blob/v6.6/kernel/printk/printk.c#L678-L698)、[打开时初始化限流](https://github.com/torvalds/linux/blob/v6.6/kernel/printk/printk.c#L849-L869)、[默认值](https://github.com/torvalds/linux/blob/v6.6/include/linux/ratelimit_types.h#L7-L8) 是上游参考，未冒充已完成整个精确 donor 源码审核。

下一诊断候选加入 `printk.devkmsg=on`，目的是捕获 init fatal，不是已修复启动。现有 `ignore_loglevel`、时间与 initcall 日志可以保留。记录 151–154 行表明实际命令行尾部又出现（具体注入来源尚未确认） `log_buf_len=2M loglevel=6`；154 行直接确认实际 data buffer 为 2,097,152 bytes，不能声称头部要求的 4 MiB 已生效。`ignore_loglevel` 的生效消息在第 9 行；console 为 ttynull，未建立物理 UART 采集能力。

匹配 DT 的 ramoops 保留区为 0xa7000000–0xa73fffff，2 MiB console + 2 MiB pmsg，没有独立 panic record（无 record-size）。实际注册成功，且本次 Xiaomi 导出确实保存了 last_kmsg，但这不保证每次都留下 `/sys/fs/pstore/dmesg-ramoops`。回滚后 pstore 为空也没有排除厂商已搬走的 crash record。保留 stock reader 对应的 console/pmsg 地址布局，不随意新增保留地址或重排。拟加 `panic=0` 不保证阻止已观察到的 gh-watchdog bite；持久化与停留行为仍待实测。

## AVB、刷写与回滚边界

- 暂存输入 `device-test/flash/vbmeta.img`、`vbmeta_system.img` 的 flags 均为 0；已知正常备份为 3。现有实验密钥签名离线校验成功不等于 ABL 信任已验证。但此 crash 已证明 Linux 和 first-stage init 运行，故“ABL 完全拒绝内核、没有进入 Linux”不是这份记录的失败终点。缺失 fatal 前，first-stage AVB / dm-verity / 挂载策略问题仍未排除，也未被证明。
- 七项刷写与回滚命令均为 OKAY，无 FAILED。vendor_boot 候选回读 SHA256 为 `812c2acafebfda278dfc71c6d2c2eaf8dd150ce9df6b199786cdd282a10fe3e2`；其他六项未获回读能力，命令成功不等于逐字节回读。flags 指暂存输入，不冒充运行时 vbmeta 回读结论。
- `Invalid sparse file format at header magic` 后继续成功转换/传输，在正常回滚也出现，不能据此断言刷写失败。USB 监控没有出现 ADB；多次 Fastboot 状态变化无法单独区分自动复位与物理按键操作。
- 回滚 5.10 后 boot_completed=1、CE available=true，用户确认原系统与数据正常。这证明回退结果，不证明 6.6 的 Data 解密。

## 回滚后正常日志不能当失败根因

`log-access-20261115T125034Z` 与 `quoted-root-validation/20261115T125131Z` 的 dmesg 是正常回滚后的 **5.10**；banner 为 5.10.271-Melt-Guxin12，uname 为另一个 5.10 字串，均不是 6.6 成功启动证据。`ramoops_region` 缺 DT resource / probe -22 后仍由另一个节点注册 ramoops，以及 `Failed to get pstore mem`、SELinux AVC 等，出现在已完成启动的正常系统，不能移作本次 6.6 根因。

尚未证明：SELinux setup、second-stage init、system/vendor 全部挂载、Android 完整启动、6.6 下 Data / CE 解密。屏幕闪烁也不能单独证明是显示驱动导致故障。下一步交付独立且未上机验证的留日志候选，保留原版 init、fstab、加密输入、安全设置和 ramoops 布局，先取得真正 init fatal。此审查不启动新一轮刷机。

完整证据文件摘要、参数与不确定性见同目录 `boot-failure-evidence-review.json`；未读取任何密钥文件。

# Marble r31 AVB 与运行态实机核查

## 实机预检

| 项目 | 本次观测 |
| --- | --- |
| 当前启动 | A 槽，`6.6.144-4k-marble-r1`，`sys.boot_completed=1`，SELinux Enforcing |
| 真实引导状态 | Bootconfig 与 `ro.boot.verifiedbootstate` 均为 `orange`，`ro.boot.flash.locked=0`。`ro.boot.vbmeta.device_state` 和 `ro.boot.veritymode` 未返回值 |
| A、B 槽根 vbmeta | 标志均为 `0x3`，两处分区的整分区 SHA-256 均为 `15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6` |
| B 槽完整性 | bootctl 报告可启动，但无成功启动标记。LP 元数据中 `product_b`、`system_b`、`vendor_b`、`vendor_dlkm_b` 均无 extent，不能当作完整的 OS3.0.5.0 回滚槽 |
| r31 候选 | `Marble-r31-Verified-Chain-OFFLINE.zip`，离线验收记录中的 SHA-256 为 `b3f9a611496fd5f732fcdf23c72eac4dc7762db1521bb676bafe492a9e611485` |

候选安装器拒绝现有的 `flags=0x3` 输入。两槽均未满足预检。当前 A 槽 Group E 环境继续运行，本轮没有写入分区、重启或切槽。候选签名链能否被设备接受、Android 启动与解锁、用户资料读取和 Widevine L1 均需实机验收。后续测试需要一套通过候选输入预检、且可核对匹配回滚镜像的完整底包。仅替换现有根 vbmeta 的标志值无法证明分区内容与签名描述符吻合。

## CPU 亲和性

运行态 `tainted=4612`。在线 CPU 为 0–7，`aarch32_el0` 为 4–6。沿 `arch_setup_new_exec → relax_compatible_cpus_allowed_ptr → __sched_setaffinity → __set_cpus_allowed_ptr` 跟踪，常态样本 24 次均返回 0。

隔离对照使用单独的测试进程 PID 27730。先把用户亲和性设为 CPU0，再把该进程移至只允许 CPU4 的临时 cpuset，由它执行 `getprop` 进入亲和性恢复路径。实测如下。

| 目标任务 | 用户请求掩码 | cpuset | 交集后目标掩码 | active | online | 返回 |
| --- | --- | --- | --- | --- | --- | --- |
| `getprop` 27730 | `0x01`（CPU0） | CPU4 | `0x00` | `0xff` | `0xff` | `-22`（`EINVAL`） |

对照证明了保存的用户掩码与当前 cpuset 无交集时可以触发该警告。历史开机告警发生时的实际掩码未保留，不能从这次对照推定。两次跟踪的临时探针、实例和对照 cpuset 已清理。

诊断补丁保留原有调度行为和告警，仅在兼容路径恢复返回 `-EINVAL` 时限频打印任务名、PID、失败阶段、请求、cpuset、提交目标、active 和 online 掩码。裸 GKI 与 Nova 均在 WSL ext4 使用 Clang r510928 编译通过 `kernel/sched/core.o`，并从对象中核对日志格式。本次未安装该补丁。

## 挂载来源

- Shell 与 PID 1 的挂载视图均有 188 条 overlay 记录，包含 22 个根挂载和 166 条子路径视图。全部只读，均无 `upperdir` 或 `workdir`。底层路径来自 `/mnt/vendor/mi_ext`、`/product/pangu` 及 `/product`、`/system`、`/system_ext` 下的 ROM 内容。已采集条目的底层路径未出现 scratch 或 `/data/adb/modules`。
- `vendor_dlkm` 仍由单一块设备以只读 EROFS 挂载。
- 实机唯一 debugfs 为 `/dev/ynuqjbrg/ahdqdgii`，读写挂载，Shell 与 PID 1 看到相同路径。原厂 `init.qcom.rc:1012` 在 `sys.boot_completed=1`、`ro.build.type=user`、`ro.debuggable=1` 的规则中指定 `/sys/kernel/debug`。当前挂载表无法确定实际创建者。`/sys/kernel/tracing` 使用 tracefs。

## 证据

- [启动属性、两槽 vbmeta、完整挂载表和 lowerdir 列表](marble-preflight.json)
- [B 槽 LP 元数据与 debugfs 路径](marble-provenance.txt)
- [常态亲和性跟踪](affinity-ftrace.txt) · [隔离对照跟踪](affinity-cpuset-control.txt)
- [亲和性诊断补丁](affinity-einval-diagnostics.patch) · [裸 GKI 编译](rootless-affinity-compile.log) · [Nova 编译](nova-affinity-compile.log)

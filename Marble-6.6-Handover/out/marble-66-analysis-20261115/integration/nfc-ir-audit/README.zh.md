# 红外、NFC、传感器：2026-11-16 离线兼容审查

本目录本次工作未连接、修改手机，未修改现有 boot/vendor/super 镜像，也未修改已冻结的可用版本。结论与输入 SHA256 见 `hardware-evidence-summary.json`。

## 红外：已实现、仅离线通过的候选

保存的 attempt-4 原始 logcat 三次 `ConsumerIrService: Error transmitting: -1`。原厂 `consumerir.qcom.so` 固定打开 `/dev/ir_spi`，使用旧 raw SPI 位流协议；6.6 `ir-spi.c` 是 RC/LIRC 发送驱动，注册 `/dev/lirc0`，要求微秒 pulse/space 数组及 LIRC carrier ioctl。节点改名或软链接不能转换这个协议。

`consumerir_lirc.c` 是替换旧 consumerir 模块的最小候选，输出 `consumerir.qcom.lirc-candidate.so`；它仍导出标准 HMI，保持原厂公布的六个离散频率 30000/33000/36000/38000/40000/56000 Hz。HAL 接口布局核对了已保存的原厂 ARM64 模块与 AOSP [consumerir.h](https://android.googlesource.com/platform/hardware/libhardware/+/android-13.0.0_r1/include/hardware/consumerir.h)、[hardware.h](https://android.googlesource.com/platform/hardware/libhardware/+/android-13.0.0_r1/include/hardware/hardware.h)，原始头文件保存在 `aosp-*.h`。

候选先验证输入和目标内核实际限制，再打开 `/dev/lirc0`，检查 pulse + carrier 能力，设置 pulse mode/carrier，原样提交微秒数组。LIRC 要求奇数长度，Android 允许偶数长度，因此末尾的 off gap 在成功 write 后独立等待；中断等待按剩余时间继续。失败不伪报成功，短写也不会重试整个红外命令，防止重复发射。候选限定至本次审查的 ir-spi 驱动：最多 1024 个原始元素、发射部分不超过 500 ms，并拒绝会在驱动 u32 乘法/取整中溢出或量化为零的段。超限信号会返回错误，尚未实现长信号分段发送。

复现命令（WSL root；仅隔离临时目录和本地边界模拟）：

```sh
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ir-audit
bash "$O/run-ir-negative.sh"
bash "$O/build-ir-offline.sh"
```

第一步以**未改动的原厂模块**运行同一 Android harness，因缺少旧节点而在首条有效发送断言失败，脚本确认此负对照。第二步通过实际 Android linker64/QEMU 加载候选 ELF，使用真实 HMI 方法调用，模拟的仅是设备 open/ioctl/write/close/等待边界。已通过奇数/偶数波形、原样时长、全部六载波、1024 元素边界、末尾 gap、超过一秒的中断等待恢复、HMI 参数及 reserved/version、能力缺失、GET/MODE/CARRIER 三阶段 ENOTTY、EACCES/EIO/close/等待错误传播和短写不重试。日志分别为 `ir-stock-negative.log`、`ir-candidate-positive.log`；ELF 安全属性、导入/导出与哈希为 `ir-candidate-elf.txt`、`ir-candidate-sha256.txt`。

`test_saved_ir_driver.py` 原样提取保存的 `ir_spi_tx` 函数，编译成主机测试，仅模拟稳压器/SPI 边界，核对 38 kHz 的 pulse/space 位形、608 kHz SPI 设置、使能失败和 SPI 失败清理，结果 `ir-saved-driver-test.json` 为 PASS。它是保存源码的执行验证，不能当作现用驱动二进制/硬件行为验收。没有项目级统一测试套件；以上是本候选独立的构建和边界验证。

交付元数据为 `ir-candidate-metadata.json`，记录原/候选模块、源码、harness、Android runtime 和日志哈希。实际 owning service 的 ELF64/AArch64 证据为 `ir-owning-service-elf.txt`，主任务保存的当前 `/proc` 映射也明确实际加载 `/vendor/lib64/hw/consumerir.qcom.so`。本次仅适配这个 64 位 owner，32 位旧模块保留，不宣称覆盖其他调用者。

### 必须配套但尚未整合的访问控制

attempt-4 的 `/dev/lirc0` 是 root:root 0600、`device:s0`；仅更换 HAL 仍将失败。`candidate-ueventd.fragment.rc` 和 `candidate-file_contexts.fragment` 提供精确单节点规则：system:system 0660、既有 `ir_spi_device` 标签。现有 vendor CIL 在 12435/12491/12492 行已经允许 hal_ir_default/system_server 访问该 IR 类型；这里没有添加宽泛 allow 或改为 permissive。集成时应在**新候选**中合并两条规则并保留原厂回退文件；当前未执行合并。

候选的事务锁只在同一进程内生效。LIRC carrier 是内核 rc_dev 的共享状态，不能允许另一个进程同时直接设置载波/发射；须保持当前独立 IR HAL 服务为唯一 owner，不能把 root 直接测试与服务发送并行运行。本次没有额外添加跨进程锁或相应 SELinux 权限。

仍未验证：替换后实际服务的模块选择、完整加载路径/CFI、目标手机 enforcing 策略下 ioctl、真实 SPI/稳压器以及载波/占空比/接收机响应。离线模拟通过不等于红外已在手机修好，不适宜直接标记为可刷入版本。原厂驱动与 6.6 驱动的 waveform 生成不同，必须测量或用实际遥控接收机验收。

## NFC：未找到可诚实实施的离线修复

保存的 snoop 共 833 帧，有 10 次 RF_INTF_ACTIVATED 通知（protocol 4；interface 2 八次、interface 1 两次），并有 22 个 TX 数据帧头及 20 个 RX 数据帧头。因此不能描述为 NFC 芯片/射频完全未工作。**该 snoop summary 对数据帧只保存三个头字节，不保存数据负载**，无法判断 APDU 内容、状态字、卡识别或系统复制业务是否成功；也不能从两字节 RX 长度推断具体错误码。

对实际原厂 `NfccI2cTransport::NfccReset` 和 `EseReset` 的反汇编补足了原先错误符号生成的空输出，见 `stock-nfc-real-reset.asm`：它们分别使用 `0x4004e901`、`0x4004e902`，与新驱动 UAPI 中 NFC_SET_PWR/ESE_SET_PWR 命令编号一致。此一致性不证明所有参数语义、eSE 路由、读写时序或省电行为兼容。新驱动 `i2c_write` 已存在 standby/IRQ 等待及重试，保存的 -107 日志不能单独证明重试最终失败或复制失败根因。

这里没有改 NFC 驱动、NCI 配置或钱包逻辑。实际阻塞是缺少**同一张卡、同一业务步骤**在 5.10 成功和 6.6 失败时的应用错误与 NCI 元数据对照。无需把卡号、UID、密钥、完整 APDU 或个人卡数据加入新的报告；`hardware-evidence-summary.json` 只汇总协议类型、长度和计数，不再复制卡标识。

## 传感器：已有实值链路，部分输出仍待验证

attempt-6 `sensors-after-rpc.txt` 除 51 项枚举外，还有 12 组 Recent Sensor events。加速度有 50 条时戳递增且数值变化的三轴样本；原始 ALS 有变化事件。因此已有比“只枚举成功”更强的递送证据。

同一份快照中，标准 light 13 条全 0，gyro 10 条全 (0,0,0)，近距 wake/nonwake 各 11 条全 5；这些只能证明事件递送，不能证明对光线、运动、遮挡有正确响应。设备当时可能静止/低光，现有记录无法区分环境与兼容缺陷。未做任何伪造传感器或忽略错误的补丁。

原始 citsensor 空 displayInfo 历史崩溃及其保护补丁由主任务独立审查，本目录不重复修改它。即便加上空向量保护，也不能将缺失的 OEM disp_feature 接口或睡眠唤醒问题标记为已修复。

结构化统计可复跑 `python summarize_hardware_evidence.py`；输入哈希、每组样本数/时戳范围/变化情况保存在 JSON。还缺可控的加速度/陀螺仪运动、light 亮暗、近距 near/far、批处理及熄屏/唤醒验收，不能把全部 51 项称为正常。

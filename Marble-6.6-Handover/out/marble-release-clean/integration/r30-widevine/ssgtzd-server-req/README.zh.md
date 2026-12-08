# Marble 会话 129 审查与 ssgtzd 独立对照

## 会话 129

两次实机的第 128 次续跑都以 Linux 传输返回 `0` 结束，安全响应仍为 `BLOCKED_ON_LISTENER (2)`、监听器 10、下一会话 129。此后两次都记录到 `-ETIMEDOUT`、Linux 阻塞引用与活动 ioctl 计数归零，以及本地 SG 表清理。清理路径清空本地跟踪；没有观察到针对会话 129 的继续、取消、回收回执，也没有安全侧会话清单。能确认会话 129 在最后一次安全回复时尚待处理，无法确认它在随后自主回收、应用关闭或复位后是否仍存活。[首轮实机](../tee-listener-fix/session128-diag/device-test/boot-capture/01-kernel.log) · [次轮实机](../tee-listener-fix/session128-diag/device-test/boot-capture/02-kernel.log)

原厂对照来自本地 OS3.0.5.0 所附 `qseecom-mod.ko`，vermagic 为 `5.10.160-gki-gd28eeb36ae86`，SHA-256 为 `1e863dee51fb69fcea86f62119cec0089ef7922b1ccd5c69da1a0f041f621acc`。厂商公开代码索引列出了 Marble 的 `marble-s-oss` 分支，本次分支行为以实际出厂二进制为准。[MiCode 公开索引](https://github.com/MiCode/Xiaomi_Kernel_OpenSource/tree/marble-s-oss)

- 原厂 listener handler 在收到状态 2 时跳回续跑，在 SCM 调用失败的特定分支上用旧式应用 ID 重试。所核对的循环没有 r30 诊断版的 128 次终止点，也没有在这个位置发送单会话取消请求。它会继续处理返回状态，状态推进或出错后再返回调用者。[原厂续跑分支](stock-5.10-continuation.asm)
- 原厂释放 fd 和应用卸载是另一条路径，使用应用引用、延后卸载工作线程以及应用级 SCM shutdown。这个操作的标识是应用 ID，不能从它推出任意 listener 会话都已取消。另有 SMCInvoke 对象回收错误，但当前日志没有把其对象编号对应到 QSEECom 会话 129。[fd 释放与 worker](stock-5.10-release-worker.asm) · [应用卸载](stock-5.10-app-unload.asm)

这使安全侧事务在 Linux 超时以后是否仍被持有成为明确的待验证项。拿到后续同会话状态或安全侧释放应答前，不能把 Linux 的本地计数为零当成安全侧状态已清空。

## ssgtzd 对照

当前启动日志中同 PID 的 `ssgtzd` 反复收到旧版 `SERVER_REQ` 的 `ENOTTY (25)`，并报告拿不到环境对象。对照以手机当前的 Session128-DIAG 为基线，只把 `/vendor/bin/ssgtzd` 的一个 `DT_NEEDED` 从 `libminkdescriptor.so` 指向已在诊断包中使用的 `libmink_marble_66.so`。这让该进程通过 6.6 的原生 transport 请求，仍由驱动和固件处理授权及返回值。对照保留会话 128 的 QSEECom、看门狗日志和 Nova 载荷，可用于观察只改变 ssgtzd 客户端后症状是否变化。[启动用户态日志](../tee-listener-fix/session128-diag/device-test/boot-capture/01-android.log)

从本地 OS3 与 HyperT 的 vendor 取出的守护进程、旧 Mink 和 socket helper 哈希一致。两个 Mink 导入 `TZCom_getClientEnvObject` 与 `TZCom_getRootEnvObject` 在目标库都有对应符号，socket helper 没有旧 Mink 依赖。Bionic 对原始和候选的精确执行文件做了 `--list` 验证，并在 `AT_SECURE=1` 条件下核对两个符号的实际提供者。该测试只作加载和符号解析，安全侧会话结果仍需实机验证。[ELF 差异](elf-verification.json) · [Bionic 验证](linker-test.log)

从两份实际 ELF 的 ioctl 调用点复核，原版发出 4 字节 `0xc0049803`，目标库发出 16 字节 `0xc0109803`。替换范围在这个服务的加载依赖，内核驱动的 ioctl 分派、SELinux 策略及固件处理仍走现有路径。预检覆盖未知二进制、缺失依赖、符号链接和重复安装。[实际 ioctl 指令](ioctl-verification.txt) · [预检用例](preflight-test.log)

HyperT Nova 完整重建、来自 Session128 基线的覆盖和对照包重复安装均通过 AVB 检查和回读。38 项安装器测试通过。对照包含原基线的所有模块载荷，Nova 的 `boot`、`vendor_boot`、`recovery`、`vbmeta` 和 `dtbo` 镜像哈希与对照基线相同。现有卡刷流程仍会重建 `vendor_dlkm`，其文件系统镜像哈希在两次独立重建中有差异。单独实验复现了相同文件内容因 EROFS 默认生成新 UUID 而得到不同镜像哈希，驱动比较则以包内载荷及重建回读结果为准。[覆盖与回读](hypert/verified.json) · [最终验收](final-verification.json) · [EROFS UUID 测试](erofs-uuid-test.log)

手机保持在 Skyward。本轮的所有检查使用电脑上保存的文件。

[ssgtzd 对照 ZIP](Marble-HyperOS-r30-Session128-ssgtzd-SERVER_REQ-AB.zip) · [SHA-256](package.sha256)

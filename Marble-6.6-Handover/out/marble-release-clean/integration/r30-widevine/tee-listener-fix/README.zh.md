# Widevine 实机复测与 QSEECom 修正

## 实机结果

第一版 Widevine 候选已通过 Skyward 装到 A 槽的 Nova 组合。`vendor`、`vendor_dlkm`、新 OEMCrypto 依赖和 SMCInvoke 模块的实机回读均与预期一致。启动完成后，Widevine HAL 的新版 `SERVER_REQ` 成功返回文件描述符 7。MediaDrm 探针在 20 秒内未完成，实机没有取得 L1 会话。[分区回读](../device-test/readback-android.txt) · [MediaDrm 初测](../device-test/widevine-post-boot.txt)

同一候选重新启动后，尚未手动触发 MediaDrm 探针，KeyMint 已进入 `qseecom_ioctl → __qseecom_send_cmd → qseecom_scm_call`。固件反复返回 `BLOCKED_ON_LISTENER`，日志中监听器 10 始终显示可用，续跑后仍返回状态 2。同期 SMCInvoke 对对象 `0x3` 的释放持续返回 `EBUSY`，实际跟踪捕获了对象回收线程反复收到同一个错误。可确认问题已经进入 QSEECom 监听器和安全侧通信路径，固件为什么反复返回阻塞还没有定论。此次按要求保留了第一版候选，Recovery 中未执行恢复 ZIP。[启动基线](../device-test/boot-before-probe.txt) · [线程与内核跟踪](../device-test/keymint-passive-trace.txt)

另一段内核跟踪在 `mfp-daemon` 上捕获到 1,308 次配对的 `0x32000207` 调用和返回。源码将该编号定义为 `TZ_OS_CONTINUE_BLOCKED_REQUEST_SMCINVOKE_ID`。传输层返回 `0`，而启动日志记录的安全侧回复为状态 `2`（仍受监听器阻塞）。[SCM 调用跟踪](../device-test/qsee-scm-call-trace.txt)

## 本次修正

在 `qseecom_dlkm.ko` 中给重复的监听器 continuation 加上限。首次请求沿用现有路径，后续每轮在释放原有两把锁时让出 20 毫秒，最多 128 次；仍受阻时返回 `ETIMEDOUT`。SCM 传输失败时直接保留原错误，只有传输成功才读取回复。原有会话标识、监听器权限、传统 fallback 和认证步骤均沿用当前驱动。[源码补丁](qsee-listener.patch)

离线回归复现了原驱动会超过设定上限。补丁后的同一函数通过首次成功、持续阻塞、SCM 错误传播、传统 fallback 四条检查。模块在 WSL ext4 编译，109 个导入 CRC、模块依赖和 vermagic 与手机上的原模块一致，使用已有内核证书通过 PKCS#7 内容验证。[原驱动负控](before-test.log) · [构建记录](build.log) · [模块验证](module-verification.txt)

此修正用于控制 QSEECom 的异常重试并让失败可观测。安全侧对象回收的 `EBUSY` 与真实 L1 会话仍需后续实机验证。

## 离线验收

以实机捕获的 HyperT OS4.0.6.0 为底包，Nova 完整重建通过，回读确认 QSEECom 模块及 Widevine 依赖哈希。第一版 Widevine Nova 覆盖到本候选的裸 GKI，以及本候选 Nova 重刷切换到裸 GKI，两条路径均通过分区大小、AVB 与文件回读检查。两条覆盖路径保留已安装的 `vendor` 和 `vbmeta`。38 项安装器用例通过。手机仍运行第一版 Widevine 候选。

[QSEECom 候选 ZIP](Marble-HyperOS-r30-Widevine-QSEECom-OFFLINE-TEST.zip) · [SHA-256](package.sha256) · [离线验收结果](hypert/verified.json) · [安装器测试](hypert/installer-fixture.log)

# Marble 6.6 Widevine L3 排查

## 1. 诊断结论

当前 r30 Nova 上，**原厂 Widevine 用户态和 6.6 的 SMCInvoke 驱动存在 ioctl ABI 不匹配**。OEMCrypto 在获取 TEE 根环境对象时被 Linux 驱动拒绝，随后回退 L3。已确认直接故障点。修复该接口后，设备的 Provisioning、硬件信任状态以及受保护播放还需各自验证。

## 2. 实机证据

- 当前为 Marble（SM7475，平台 `taro`）、Android 17、HyperOS `OS4.0.6.0.XPCCNXM`、A 槽、`6.6.144-4k-marble-r1`。SELinux 为 Enforcing，Verified Boot 为 `orange`，Bootloader 已解锁。厂商 HAL 正常注册 `android.hardware.drm@1.4::IDrmFactory/widevine`。该系统没有名为 `media.drm` 的 dumpsys 服务。[基线](baseline.txt)
- 在锁屏且没有活跃 DRM 播放时重启一次 Widevine HAL，以 NDK 探针触发初始化。HAL 发出六次 `cmd=0xc0049803` 并收到内核返回 `-515`（`ENOIOCTLCMD`）。同一 HAL 同一轮在用户态报告 `SERVER_REQ … errno = 25`（`ENOTTY`），接着 `TZCom_getRootEnvObject ret=1`、`Could not initialize L1. Falling back to L3`。探针直接读到 `property.securityLevel=L3`，会话返回 `-20001`（`AMEDIA_DRM_NOT_PROVISIONED`）。设备当时尚未解锁用户存储，这项会话结果需要在用户解锁后复核。[同步实机日志](probe-native-hal-restart.txt)
- 当前部署的 `libminkdescriptor.so` 哈希与之前核对的原厂库相同。手机与 WSL 产物的 `smcinvoke_dlkm.ko` 均为 SHA-256 `b496332bf909b72fb8c9fd96c90fdb775fd51a630272806d6f7b1dd2460477ac`。WSL 源码和 ELF 均只接受 16 字节 `SERVER_REQ`（`0xc0109803`），旧版请求为 4 字节（`0xc0049803`）。`INVOKE`、`ACCEPT`、`ACK` 也各有新旧布局差异。[当前模块分派](smcinvoke-abi.txt) · [原厂库 ABI 对照](../../../marble-66-analysis-20261115/integration/nfc-ese-tee-audit/README.md)
- `/dev/smcinvoke` 和 `/dev/qseecom` 均存在，属主为 `system:drmrpc`、权限为 `0660`。`qcom,secure-pixel`、`qcom,secure-non-pixel`、`qcom,qseecom` 和 `qcom,qseecom-ta` 也已创建。日志里出现的是框架查找 AIDL 工厂时的拒绝。同轮 HIDL 工厂成功创建插件并进入驱动分派。原厂 DTB 0 与原厂 Marble DTBO 17 合并后，所比对的 11 个保留内存节点属性和当前 6.6 一致，包括 QSEECom 池、QTEE、`tz_stat` 和安全堆。当前失败发生在这些资源被用于 Widevine TA 之前。[设备树对照](reserved-memory.txt)
- `License: Widevine: NO CPZ: NO` 紧随访问根环境对象失败。该轮证据无法判断出厂凭据是否存在，也无法判定修复 ABI 后 OEM 策略是否允许当前启动状态启用 L1。同机、同一解锁状态下的官方 5.10 实机 L1 数据在现有记录中缺失。[Android 启动验证与证明](https://source.android.com/docs/security/features/keystore/attestation)

## 3. 修复方案

优先采用与本机 OEM 当前 TEE 和 OEMCrypto 匹配的受支持厂商组件。如需保留 5.10 的 vendor 用户态，修复点位于 `qcom/opensource/securemsm-kernel/smcinvoke/compat/smcinvoke.c` 和对应的 UAPI。完整适配旧版 `SERVER`、`INVOKE`、`ACCEPT`、`ACK` 的命令和布局后，再构建 `smcinvoke_dlkm.ko` 并通过卡刷的现场修补流程更新 `vendor_dlkm`。沿用 OEM 的 TEE 授权与凭据检查、现有设备权限和 SELinux 策略。

项目已有旧 ABI V3 离线候选。它覆盖了四个请求，但 TEE 跨世界引用在回调接管前的归属、容量耗尽和实际内核的并发回收仍有未通过的验收。现有补丁未达到签名或上机条件。本轮完成定位，未生成或刷写修复镜像。[既有候选和已知缺口](../../../marble-66-analysis-20261115/integration/nfc-ese-tee-audit/legacy-smci-v3-candidate/README.md)

## 4. 验证

先离线验收新旧 ABI 分派、长度校验、出错时引用和 FD 回收、KMI/符号 CRC 和模块签名。实机使用同一版本的 OEMCrypto，保持 Bootloader 状态一致。参考以下命令复跑无内容、无网络请求的 NDK 探针，复测时先在手机上解锁用户存储。

```powershell
$adb = 'C:/adb/platform-tools/adb.exe'
$probe = '<WORKSPACE_ROOT>/out/marble-release-clean/integration/widevine-diagnostics/widevine-probe'
$remote = (& $adb shell 'mktemp /data/local/tmp/marble-wv.XXXXXX').Trim()
if ($LASTEXITCODE -or $remote -notmatch '^/data/local/tmp/marble-wv\.[a-zA-Z0-9]+$') {
    throw 'Unable to create a temporary probe path'
}
try {
    & $adb push $probe $remote
    if ($LASTEXITCODE) { throw 'Unable to copy the probe' }
    & $adb shell "chmod 0555 '$remote' && timeout 20 '$remote'"
} finally {
    & $adb shell "rm -- '$remote'"
}
```

依次确认旧请求进入正确处理函数、OEMCrypto 加载受信任应用（TA）、属性报告 L1 并能打开会话。最终用 `MediaDrm.openSession(SECURITY_LEVEL_HW_SECURE_ALL)` 和 `getSecurityLevel(sessionId)` 核实会话实际安全等级，并用有权播放的 Widevine 内容验证安全解码。单独查询 `securityLevel` 只覆盖 CDM 属性。[探针源码](widevine-probe.c) · [Android MediaDrm 文档](https://developer.android.com/reference/android/media/MediaDrm)

本轮只重启过 Widevine HAL。设备仍正常运行，HAL 已回到 running，临时探针和跟踪实例已从手机清理。未重启手机、未修改分区、SELinux 或 Verified Boot。

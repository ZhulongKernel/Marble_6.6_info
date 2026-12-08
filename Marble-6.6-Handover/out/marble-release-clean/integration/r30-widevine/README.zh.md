# Marble r30 Widevine 离线测试候选

## 变更

实机捕获到厂商 Widevine HAL 的旧版 `SERVER_REQ` 返回 `ENOTTY`，随后 OEMCrypto 回退 L3。已归档同步用户态日志、内核 ioctl 跟踪、官方设备树对照和复测探针源码。[原始证据归档](../widevine-diagnostics/Marble-Widevine-L3-evidence-20261122.zip)

安装时保留原 `libminkdescriptor.so`、`libtrustedapploader.so`。OEMCrypto 的 ELF 依赖指向 r30 已有的 `libmink_marble_66.so` 和新增的私有 TA 加载库。仅调整相关 ELF 动态依赖名称，沿用设备原厂代码中的授权和许可证处理。Bionic 离线对照实际验证了新旧二进制中目标符号的提供者。

新 `smcinvoke_dlkm.ko` 读取原生 ACK 声明的 8 字节值，在进入原有回调对象校验和锁保护前检查可表示范围。复用原 r30 模块签名证书，104 个导入 CRC、6 个导出符号、模块依赖和 vermagic 与原模块一致。实际内容签名通过 PKCS#7 验证。[链接器验证](linker-verification.txt) · [模块验证](module-verification.txt) · [原生 ACK 补丁](native-ack.patch)

继续对设备现有 `vendor`、`vendor_dlkm` 和 `vendor_boot` 现场修补。保留原包的裸 GKI、Nova、Skyward、UFS 待机、Sixzone 与 CWB 组件和备份流程。对 OEMCrypto、Mink 或 TA 加载库不符合已验证 ABI 的底包，安装器会在写入前报错。[包内改动核对](package-delta.txt)

## 实机验收

此版本已刷入 A 槽的 Nova 组合。新版 `SERVER_REQ` 在实机成功分派，后续安全通信出现持续 `EBUSY`，MediaDrm 未建立 L1 会话。设备保留本版候选，后续 QSEECom 修正单独构建。[实机记录与后续修正](tee-listener-fix/README.zh.md)

[候选 ZIP](Marble-HyperOS-r30-Widevine-OFFLINE-TEST.zip) · [SHA-256](package.sha256)

## 离线验收

官方 OS2.0.215.0 和 OS3.0.5.0 各完成裸 GKI 与 Nova 两套镜像重建、AVB 校验和分区回读。两套底包各通过 38 项安装器测试，覆盖备份、恢复及验证配置检查。[OS2](os2/verified.json) · [OS3](os3/verified.json)

HyperT OS4.0.6.0 捕获底包完成 Nova 的完整重建。原 r30 Nova 覆盖到本候选裸 GKI 时，`vendor` 中的 Widevine 文件及 `vendor_dlkm` 模块通过回读。已安装本候选的 Nova 再切裸 GKI 时跳过 `vendor` 重建。两条覆盖路径均通过分区大小检查并保留原 `vbmeta`，38 项安装器测试通过。[HyperT 离线结果](hypert-nova/verified.json) · [安装前拒绝及幂等性测试](vendor-preflight-tests.txt)

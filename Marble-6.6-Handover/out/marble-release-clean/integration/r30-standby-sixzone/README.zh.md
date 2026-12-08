# Marble r30 待机与显示修复候选

## UFS 待机等级

r30 内核初始化时已将 UFS 的系统挂起等级设为 2。实机跟踪抓到厂商 `poweropt-service` 在拔线和接线时向同一 `spm_lvl` 节点写入 5、3。当前修复将 `vendor/etc/pwr/StandbyFeature.xml` 的默认值与省电值都设为 2，变更只涉及两个字节。转换脚本会核对原有档位、服务库和节点路径，重复转换得到相同文件。

等级 2 允许设备进入 UFS sleep，同时维持 UniPro 链路为 active。该调整作用于系统挂起，未涉及 `rpm_lvl`。仍需实机确认完整挂起、唤醒和待机功耗，并将 UFS、ICE 日志与首次 EIO 对齐。现有 r30 采样没有捕获一次完整挂起。

[原 r30 实机证据](../sleep-diag/r30-live-check-20261121/README.zh.md) · [修复配置](StandbyFeature.xml) · [原配置](StandbyFeature.original.xml)

## DRM Sixzone

这台 Marble 的实机设备树报告 Sixzone 1.7。原厂用户态发送 3104 字节数据，原 r30 DRM 模块要求 4648 字节。修复后，Sixzone 1.7 的属性缓存、寄存器直写和 DMA 路径均接受旧布局。两种硬件版本保留 4648 字节支持，Sixzone 2.0 仍要求完整布局。显示模块在原 Android 源码上重建，保留独立光线接口的编译选项。

已验证 24 种长度与硬件版本组合，以及新模块的 723 个导入 CRC、导出 ABI、KCFI 和签名。原 r30 ZIP 内的裸 GKI、Nova 镜像均包含该签名证书。

[显示模块](msm_drm.ko) · [源码补丁](sixzone-v17.patch) · [验证记录](verified.json)

## 分区回读

使用 HyperT 备份验证 `vendor`，并用同一备份与原 r30 模块配方重建 `vendor_dlkm` 基线。逐条回读了 5140 个 vendor 条目和 458 个 vendor_dlkm 条目。每个分区仅有一个文件内容变化，文件权限、属主、时间戳和扩展属性均符合预期。回读用的临时镜像已清理。

[分区验证记录](partitions-verified.json) · [组件校验和](SHA256SUMS)

本目录提供离线候选组件。尚未重新组装卡刷 ZIP，也没有将候选应用到手机。

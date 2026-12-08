# RPC节点、文件标签与DSP边界

四个现有新节点可精确沿旧类型映射：三个 secure 节点保持旧secure节点的 system:system0644、vendor_xdsp_device；只有非secure cdsp 沿旧非secure的 system:system0664、vendor_qdsp_device。新库实际open为O_RDONLY|O_NONBLOCK，现有camera/sensors/RPCdaemon的read/open/ioctl即可覆盖，不增加chr_file write，不泛化device类型，不改enforcing。完整原CIL审查没有发现限制该tuple的ioctl xperm；这不替代新ioctl ABI验证。

三个原RPC库本来均有same_process_hal_file精确规则。新增heap桥、DSP AIDL、CommonV2三个库也只增加各自64位精确same_process_hal_file路径，新增文件root:root0644。可审计输入为candidate-file-contexts.fragment和candidate-ueventd.fragment，尚未应用；原vendor没有file_contexts.bin旁路缓存。需要在最终镜像验证真实标签和完整命名空间入口。

实际原厂vendor保存83个rfsa/adsp文件以及camera QNN V69 skeleton，SNPE/QNN V69均为ELF32 Hexagon DSP代码，文件哈希、架构、label见dsp-assets-review.json。新RPC保留原三目录搜索路径，额外新前缀不存在不能推成全部路径缺失。vendor EROFS中dsp/firmware_mnt为空是挂载点；实际6.6启动已经只读挂载sde12/sde7，并且adsp2.mdt、cdsp.mdt、slpi2.mdt成功启动和打开RPMSG。因此不是DSP主固件根本没有启动。

后续用户PD的fastrpc_shell_*/fastrpc_shell_unsigned_*具体文件清单及选择协议仍未采集，不能从主DSP已经up推导会话成功。新库dlopen通过也不能推出SNPE异常展开或相机已经修复。SPHAL入口、非空FD Parcel、DSP invoke/mmap/FD和实际拍照仍是独立门禁；32位/MDSP并未被三个ARM64库覆盖。此方案不改Data、keymint、metadata或固件。

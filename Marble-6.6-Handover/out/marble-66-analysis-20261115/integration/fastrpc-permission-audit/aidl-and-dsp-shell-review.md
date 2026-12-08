新 RPC 库成功打开现有四个新设备节点时直接返回 FD，绕过 AIDL 服务；不需要为了这条路径新增服务。原系统已有的 HIDL DSP 服务不能替代失败回退分支所需的 AIDL。详见 aidl-and-dsp-shell-review.json 的逐地址分支记录。

libadsprpc 的实际反汇编明确先尝试 /vendor/dsp/<shell>，失败后继续尝试 /vendor/dsp/<adsp|mdsp|sdsp|cdsp>/<shell>。现采集的 adsp/fastrpc_shell_0、cdsp/fastrpc_shell_3、cdsp/fastrpc_shell_unsigned_3、sdsp/fastrpc_shell_2 均命中后一路径。/dsp 不存在不阻断此路径，无需改 DSP/固件分区。文件存在不证明 user-PD shell ABI、符号或 RPC 调用已经兼容。

最小候选应保留 enforcing，三个 secure 节点精确映射既有 vendor_xdsp_device 与 system:system0644，普通 cdsp 节点映射 vendor_qdsp_device 与 system:system0664；新增三个依赖库精确使用 same_process_hal_file，不加泛化 allow。新库 open flags 为 0x800（只读加非阻塞），原 CIL 的 read/open/ioctl 允许可复用；完整 xperm 检查见 ioctl-xperm-review.json。

实际 Android linker / SPHAL namespace / AT_SECURE=1 的离线加载和缺依赖负控已通过。仍需实际新节点权限、DSP 会话/shell、ioctl/FD/mmap/SNPE、重复相机预览拍照验收。非空 FD Parcel 尚无本地 Binder 驱动实证；32 位与 MDSP 不在本次三个 ARM64 库替换范围。可以生成独立离线相机测试候选，不能称相机已修好。本审查未访问手机，未改策略、镜像、Data、keymint 或固件。

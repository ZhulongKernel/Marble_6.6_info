# RPC64 离线兼容中间包

此目录提供已构建的六个 ARM64 ELF 和可重跑的验证。它尚未合入任何分区镜像，也不是下一正式内核包。冻结的 v7、手机和用户数据均未改动。

## 已定位的相机兼容缺口

相机 provider 两次在 `libcamera_scene → SNPEFactory::isRuntimeAvailable → libSNPE → C++ unwind` 路径崩溃；第二次同一线程紧邻出现 domain3 节点 ENOENT。provider 断开后全部七个 camera 设备被移除。传感器启动与 First SOF 已成功，预览实际收到 frame1..6，不能称完全未出帧。异常展开为何跳到不可执行栈仍未完全解释，不能仅凭该先后关系宣布相机根因已闭合。

原 RPC 库寻找旧 `*rpc-smd` 节点，新 `frpc_adsprpc` 注册 `fastrpc-*`。实际原库 GETINFO 为 `0xc0045208`；新模块 nr8 已是无参数 SNS attach，GET_DSP_INFO 改为 `0xc01c520d`。Pixel 配套库实际使用后一请求。因此仅改名或放开权限不能完成适配。固定模块源码 commit 为 `65014260f19ab34922f2a3a2069a90fc0191bf95`，本目录 `module-fastrpc.c/.h` 是该外部模块证据；`kernel-fastrpc.*` 仅参考，并非正在运行的模块。

## 六个文件及最小变更

`prepared-rpc` 中的文件拟安装在 `/vendor/lib64/`：

| 文件 | 来源与变更 |
|---|---|
| libadsprpc.so、libcdsprpc.so、libsdsprpc.so | Pixel 配套库，仅将依赖字符串 libdmabufheap.so 改为 libmrpc_heap.so；每库13字节变化，代码、大小、程序头、dynamic/RELRO 位置不变 |
| libmrpc_heap.so | 本地构建私有桥，只导出缺失的 DmabufSetName；其他 heap API 继续由原系统 libdmabufheap 提供 |
| vendor.qti.hardware.dsp-V1-ndk.so | 原样 Pixel DSP AIDL 库 |
| android.hardware.common-V2-ndk.so | 原 ROM VNDK32 的 android.hardware.common-V2-ndk_platform.so 原样字节，以所需文件名提供；内部 SONAME 保持原样 |

私有桥遵循实际 donor 二进制：空 allocator 返回 -EINVAL；name 截断为31字节加 NUL；发送 `0x40086201`；只对 EINTR 重试；真实失败、errno 和返回值原样传播。没有替换全局 libc++ 或 libdmabufheap。后续固定官方源码的截断语义可对照 [BufferAllocator.cpp](https://android.googlesource.com/platform/system/memory/libdmabufheap/+/1dcf764415558bc4d61a8acc8626420aff49098c/BufferAllocator.cpp)。本目录 `aosp15-BufferAllocator.cpp` 的旧版本长度处理不同，不能拿它证明 donor 截断行为；实际 donor 反汇编才是本包实现的直接依据。

## 已通过的离线检查

`verify-prepared-rpc.sh` 退出0。实际原 ROM Android linker64、系统/APEX/VNDK32 库和实机 ld.config 在本地 chroot/QEMU 下验证了：

- 三个 RPC 库一起及各自独立进程的 RTLD_NOW 加载；原44个导出全部保留，类型、绑定、可见性及符号版本名称未丢失。
- 私有桥空指针、空字符串、31字节截断、精确请求/fd、EINTR、真实失败/errno、原始返回值；Android 环境下桥与直接 ioctl 失败一致。
- stock CommonV2 的 NativeHandle 实际 writeToParcel/readFromParcel 空 FD 向量加三个整数往返。
- 移走私有桥或 Common 依赖时，初次加载严格因对应依赖缺失退出71，排除了测试主程序预先加载这些库掩盖缺依赖。
- 私有桥具备 GNU_RELRO、BIND_NOW 和不可执行栈；三个 donor 库原 segment/RELRO 位置未改。没有声称已实测设备上的映射权限。

真实输入库、命名空间文件和工具版本哈希在 `android-loader-inputs.json`。`recursive-closure.json` 和 `namespace-closure.json` 是早期静态模型，曾不能完整模拟命名空间内 C++ 依赖；最终结论以实际 Android 加载测试为准，不能把这些旧模型当作发布门禁。

## 尚未闭合的范围

此包只覆盖上述三个64位 RPC 库。实际 vendor 扫描发现32个32位直接 RPC 消费者、103个64位直接消费者；Pixel 没有32位 RPC 和64位 mdsprpc，不能据此宣布原系统全部 RPC 适配。扫描不包含运行时 dlopen、APK 内 ELF 或其他分区。

已另用实际 system 可执行入口、设备原始 linkerconfig、真实 Android linker64 和 AT_SECURE=1，取得 exported `sphal` namespace 后通过 `android_dlopen_ext` 对三个最终 RPC 库执行 RTLD_NOW，并核对 remote_handle_open 导出。六个最终 ELF 的字节与准备包一致；分别移除私有 heap bridge 和 CommonV2 的负控均在 sphal 中拒载，退出71。证据为 `android-sphal-secure.log`、两份 `android-sphal-missing-*.log` 与可重跑的 `run-sphal.sh`。此测试不模拟 Android SELinux，也不覆盖 ART/APK classloader namespace。

CommonV2 的非空 FD Parcel 往返因离线环境没有 Binder 驱动而未通过，失败记录保留在 `android-parcel-fd-test-environment-limit.log`；本包没有伪造通过。实际 DSP 固件会话、内存映射、RPC invoke/异步/FD 传递、SNPE 与相机恢复均未在设备验证。AIDL DSP 服务可用性及失败分支、具体用户 PD shell 搜索也需单独闭合，不能把成功加载库称为相机已修复。

若以后集成，需要先落实 `../fastrpc-permission-audit/review.json` 的窄节点映射及对应真实镜像检查：secure 三节点 → 原 vendor_xdsp_device、0644 system:system；nonsecure cdsp → 原 vendor_qdsp_device、0664 system:system。实际新库设备 open flags 为0x800，即 O_RDONLY|O_NONBLOCK，不需通过增加 chr_file write 授权解决。保留原 enforcing 和现有 allow；不要泛化 device 类型授权。三份新增库应逐路径评审 same_process_hal_file 标签，以覆盖原 RPC 的 SPHAL 需求；尚未在镜像中应用或编译验证新增标签。

下一正式候选还必须真实编译 SukiSU Ultra、SuSFS、KPM 主内核及匹配模块。此中间包不满足该门槛，不允许把 donor 内核和原441模块直接宣称满足新增要求。若内核 UAPI 随新编译而变，本包也须针对最终模块重新验证。

权威状态与文件哈希见 `prepared-rpc-manifest.json`。当前只完成离线 ELF 中间包，不具备完整 ROM 兼容或上机成功结论。

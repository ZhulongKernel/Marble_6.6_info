**最终离线门禁：真实 Android AT_SECURE=1、CFI、根组NODELETE关闭/重开及缺shim负控已通过；手机显示验收仍待进行。**

**最新状态：真实 Android 根加载组生命周期门禁已通过；AT_SECURE与负控测试由独立审查继续，手机显示验收未进行。** 当前正式私有core为 libsdmcore.nodelete.so，SHA4d22ad51207b668088821c1ce1aa012d775b9a1cf8d98de6e8130aac2ba56b4b。

# 亮度恢复路径：离线修复与证据

状态：**离线行为及 ELF 门禁通过，Android 安全加载与手机显示验证尚未完成**。未操作手机，未改任何冻结候选。

原厂 libsdmcore.so 的 HWPeripheralDRM::SetPanelBrightness(int) 位于 0xb8e0c。0xb8f5c 对非零亮度直接跳至 0xb91c0，只打开并写 OEM brightness_clone；失败在 0xb922c 跳 0xb9410 并返回8，尚未写标准亮度节点。零亮度分支才先写标准 brightness。这解释已捕获的“灭屏正常、非零调光及唤醒不亮”路径，且与手动写307能显示正常画面的物理反例一致。与其它 HAL 崩溃的因果关系不混同。

GetHWPanelMaxBrightness(0xbb888) 只读取 max_brightness_clone，缺失保留默认255。原 DisplayBuiltIn 的有效归一化范围[0,1]映射 round(1+(max-1)*f)，-1为关屏0。故修复必须成对回退 brightness 与 max_brightness，不能只将前者指向最大4095的新驱动节点。原缩放、缓存、热限制及写入函数保持字节不变。

构建产物是实际 Android AArch64 CFI 库 libmb_blfix.so 与私有 libsdmcore.nodelete.so。composer 的 AT_SECURE=1，使用私有 DT_NEEDED 加载，未使用 LD_PRELOAD。原 libsdmcore 唯一 libhidltransport.so 依赖字符串在原位置替换为 libmb_blfix.so，依赖字符串改15字节，另将现有 DT_FLAGS_1 的单字节0x01改0x09以固定根加载组；程序头、动态表布局、代码和重定位未动。新库继续依赖原 libhidltransport 与 libsdmutils，所以原依赖仍在闭包内。

新库构造函数仅保存并替换 libsdmutils 导出的 Sys::open_ 对象（0xd480，在可写.data，原 RELRO 截至0xd000）。包装器保持原变参签名，只在两个精确 panel0 OEM 路径的原 open 返回 ENOENT 后，按原 flags/mode 重试标准面板 brightness 或 max_brightness。其它面板、无关路径、EACCES/EIO 均保留原行为。无需 mprotect、GOT 补丁、驱动别名或放宽 SELinux。

AArch64/QEMU 实际执行了兼容库代码和交叉 DSO CFI 检查。原调用点 typeid 0x240acecfb1b2bc95 被接受，错 typeid 子进程触发预期 trap。测试覆盖缺失节点读取4095、旧节点存在读取1023、默认255错误路径、归一化边界、307/1024/25/4095/1/0/307/307/2000序列、旧路径保留、两节点EACCES/EIO不回退、回退错误透传、其它面板与创建mode。aarch64-test-result.json 为实际结果。

**测试边界**：测试副本仅把两个 DT_NEEDED 标签改为 DT_DEBUG，使用 GNU 测试装载器和假的 Sys::open_ /文件后端，其余代码与 CFI 完全相同。HAL 行为使用反汇编对应的分支模型，不是执行原专有函数；普通文件通过截断模拟 sysfs 数字写入，不模拟完整 HAL fd 生命周期与异步热控。因此这不是 Android AT_SECURE 装载、最终 SELinux/DAC 或真实屏幕验收。

复现：在现有 WSL Ubuntu-26.04 执行 bash build-offline.sh，然后 python3 verify_and_test.py。原厂库路径由 build-offline.sh 明示，生成独立文件；patch_private_dependency.py 对原 SHA256 固定且拒绝覆盖已有输出。生产二进制严禁混入带 test-deps 的测试副本。正式集成只替换私有候选 vendor/lib64/libsdmcore.so 并新增 vendor/lib64/libmb_blfix.so，保留原文件元数据，新增库沿实际调用范围的精确上下文（默认 vendor_file；若真实 SPHAL 闭包需要则另核），不泛化安全策略。最终应在真实 Android linker/namespace 下 RTLD_NOW，确认服务域标准 sysfs 节点读写权限，再验收反复滑块调光及息屏唤醒。

该结果不代表新主内核完成编译。用户要求的 SukiSU Ultra、SuSFS、KPM 实际源码编译及同钥签名模块仍是独立必过门禁。所有哈希、边界及打包限制见 review.json。

生命周期补充：生产库带 DF_1_NODELETE，明确进程内不能被 dlclose 卸载，避免 Sys::open_ 指向已卸载代码。构造器先检查已保存原指针/已安装 wrapper，重复调用不会保存 wrapper。实际 AArch64 测试反复调用原 init_array，dlclose 后 NOLOAD 查驻留并调用包装器，再 dlopen，全部通过；Android linker 是否接受该标志仍属于真实装载门禁。当前库 SHA256 418b94e82414929f5529059df278f018244b965ab8ee17655b8c01ae7ca3fd4f。

真实 Bionic 纠正记录：初版 core SHA01031b... 仅 child shim NODELETE，实际 dlclose 仍卸载 wrapper 并留下悬空 Sys::open_，已判失败且禁止打包。修正版仅再将原 core FLAGS1@848056 从1改9以固定根 localgroup，已由独立 Android linker 测试确认 maps/dladdr、NOLOAD、关闭句柄后的两条实际函数指针读取及重开均通过。生成器精确复现相同4d22ad...哈希，旧失败产物保留审计。

权限独立复核：live标准brightness为system:system0644、max为0444，均vendor_sysfs_graphics。原composer rc使用user system；已有vendor CIL535将hal_graphics_composer_default列入hal_graphics_composer，4759/4760允许该域对应目录search及文件open/read/write。新增shim沿原core的root:root0644/vendor_file，无需改SELinux。此为实测节点元数据+静态策略核验，真实composer运行仍需检查AVC和实际调光。

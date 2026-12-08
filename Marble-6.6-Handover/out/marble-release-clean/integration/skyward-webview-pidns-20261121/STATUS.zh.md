# Skyward WebView PID namespace 验证

## 内核和虚拟机

在 WSL ext4 上从 Marble 6.6.144 基线完整编译了 `Image` 和内核模块。配置仅新增 `CONFIG_PID_NS=y`。最终镜像保留基线的内核版本和本地模块签名证书。4861 个导出项的符号、CRC、导出类型和命名空间均一致。

断网 QEMU 10.2.1 ARM64 客体使用最终镜像完成启动验收。子进程在独立 PID namespace 中成为 PID 1，独立的 Binder、HwBinder、VndBinder 均返回协议 8，Data 使用 tmpfs。官方 OS3.0.5.0 的 `product` 以只读 EROFS 挂载，两个 WebView 组件的 SHA-256 均与事先核对的签名文件一致。

离线 Android 客体以只读方式挂载官方系统分区，另设内存 Data。首次捕获的 `vold` 日志显示，链接器尝试读取被 SELinux 拒绝的 vendor `libmisight.so`。原因是客体用软链接创建 `/dev/ptmx`，`logwrapper` 的 PTY 初始化被拒，导致 `linkerconfig` 未执行。将它改为 Android 预期的 5:2 字符设备后，链接配置正常生成，`vdc` 立即连接上 `vold`，`checkpoint` 命令成功，Android 越过 Data 和 APEX 初始化。

Cortex-A57 模型随后在 `lmkd` 间接依赖的 `libcameraopt.so` 中遇到 `ldaprb`，四次 SIGILL 导致 init 结束启动。反汇编和故障 PC 均指向 `0x50044`。改用 QEMU 的 `max` CPU 后，`lmkd` 启动，Zygote 和 SurfaceFlinger 首次启动。原厂显示分配服务反复退出，init 按其重启规则连带重启 SurfaceFlinger 和 Zygote。420 秒内未出现 Android 启动完成或 WebView 首帧。[原厂客体串口日志](stock-android-vm-ptmx-max.log) · [客体 Android 日志](stock-android-vm-logcat-ptmx-max.txt)

备用对照是官方 ARM64 Cuttlefish 16968706。镜像和对应的 x86_64 宿主工具通过压缩完整性及 SHA-256 复查。启动脚本给 QEMU 的 SLIRP 提供受限子网，只映射 Cuttlefish 使用的 `vhost-vsock`，私有网络命名空间没有外部路由。新客体通过 ADB 验证 `sys.boot_completed=1`，SurfaceFlinger 枚举到了 QEMU 的显示设备，日志确认 SwiftShader 渲染。

官方 OS3.0.5.0 的 `product.img` 作为额外只读 EROFS 盘直接挂进客体。其 WebView 和 Trichrome APK 按原路径加载，SHA-256 与前期审计一致。客体的 Android 17 框架通过仅替换 WebView 提供方 XML 的 AOSP 测试签名资源包读取同一个原厂配置。预标记的只读目录解决了此前 tmpfs 文件系统上下文被拒的问题。Data 使用 Cuttlefish 本轮新建的 4 GiB F2FS 镜像。

第二轮实测记录了 `WebViewFactory` 加载原厂 `com.google.android.webview 131.0.6778.260`，渲染子进程启动，探针收到页面加载完成回调。旧探针依赖 `requestAnimationFrame` 设置 JavaScript 测试值，页面完成后未得到该值，PixelCopy 尚未开始。新探针独立检查 JavaScript 执行与真实像素，亮屏设置仅用于实验客体。保留了[首轮启动超时记录](cuttlefish-lab/trial-screen-sleep/host-timeout.log)和[第二轮脚本失败记录](cuttlefish-lab/trial-awake-raf/result.json)。

第三轮在同一离线 ARM64 Cuttlefish 配置上通过首帧验收。`WebViewFactory` 加载官方 `com.google.android.webview 131.0.6778.260`（`677826033`），内置脚本返回预期值，随后 PixelCopy 从窗口取得 240×120 的三色画面。PNG SHA-256 为 `119d4333009cfe302893990f8556b82e5aa039d7ac41e8ff8f270ff4325b1dfd`。[首帧](cuttlefish-lab/final/first-frame.png) · [验收 JSON](cuttlefish-lab/final/result.json) · [运行日志](cuttlefish-lab/final/probe-log.txt)

首帧后的功能测试在安装浏览器 APK 时遇到 ADB 75 秒超时。尝试复用实验 Data 的一轮未通过独立 Data 镜像校验，后续统一新建实验 Data。触控、视频与下载均尚未在该客体验收。已退出 QEMU，保留首帧与日志，清理约 21 GiB 的实验实例文件并释放 WSL 文件缓存。脚本默认配额已改为 4 个虚拟核心、3 GiB 客体内存和 576×1024、30 Hz 虚拟显示。内存清理后没有重新启动虚拟机，低占用配置尚待启动验证。[首次安装超时](cuttlefish-lab/final/functional-install-timeout.txt) · [复测日志](cuttlefish-lab/final/browser-retry-host.log)

## Marble 临时启动

当前 A 槽的 boot、recovery、vendor_boot、vbmeta 均已备份并核对 SHA-256。Fastboot 确认是已解锁的 Marble 真正引导程序模式，并核对 boot 和 Recovery 的分区容量。使用 `fastboot boot` 临时运行新内核配原 Recovery ramdisk。实机探针验证了 PID namespace、独立 BinderFS 和内存 Data。测试后主动回读四个分区，哈希均与原备份一致。

实机当前安装的 product 中 WebView APK 哈希与官方 OS3.0.5.0 版本不同。该项实机验证仅覆盖内核和隔离功能。Skyward 主进程所处环境中尚无 Zygote 和 SurfaceFlinger，首帧、WLAN 浏览器入口及触控、视频、下载待验收。

r30 的 `crates/skyward/src/ui.rs` 中，`Pages` 同时持有 `KmsSurface` 和触控输入。`KmsSurface` 的析构会解除缓冲映射，显示与触控的交接仍需专门验证。上面的 Cuttlefish 路线使用软件渲染和虚拟显示，验证范围为 Android WebView 提供方和测试应用。Recovery 端需验证其 Android 客体能够驱动 Marble 的显示，退出后原 Recovery 界面和按键恢复，再把入口接入 `crates/skyward-ui/src/pages.rs` 的 WLAN 页面。

## 低内存测试和切换实机

第一轮仅设置 3 GiB 客体内存，组装镜像时 WSL 文件缓存导致 Windows 可用内存骤降，监控主动停机。随后用 systemd 单元限制整个 Cuttlefish 进程组，软上限 4 GiB，硬上限 5 GiB，禁用该组 swap。Windows 可用内存低于 8 GiB 时停机。四核客体在 WebView Zygote 预加载的 socket 读取超时后，两次触发 `system_server` 空指针重启。六核对照仍保持 3 GiB 客体内存，原厂 WebView 预加载通过。按用户指令在交互验收前停止虚拟机并删除约 16 GiB 的临时实例文件。[四核日志](cuttlefish-lab/low-memory-cgroup-run/guest-logcat.gz) · [六核日志](cuttlefish-lab/low-memory-6core-run/guest-logcat.gz) · [内存采样](cuttlefish-lab/low-memory-6core-run/host-memory.csv)

Marble 正常 Android 实机使用系统选中的 `com.google.android.webview 158.0.8127.46`。本地页面绘制及 JavaScript 执行成功，ADB 触控点按触发无声 VP8 视频实际出帧，点按确认的下载文件与测试样本逐字节一致。测试 APK 已卸载，ADB 反向映射已清理，未重启或刷写手机。[实机功能日志](marble-live-browser-20261121/functional-smoke.txt) · [实机截图](marble-live-browser-20261121/browser.png)

实机 `product` 分区自带 WebView 150.0.7871.181，APK 自带 ARM64 `libwebviewchromium.so`。老 OS3.0.5.0 的离线样本则由 WebView 和 Trichrome 两份 APK 组成。生产接入应由隔离 Android 包管理器按固件的版本和依赖选择提供方。实机当前 Android 内核确认启用 PID namespace 和 BinderFS。Skyward 场景仍待完成隔离 Android 框架启动及显示、触控交接，WLAN 入口尚未接入。[实机组件布局](marble-live-browser-20261121/factory-webview.txt)

临时测试完成后已重新进入普通 Fastboot，再启动原 A 槽 Recovery。原内核未启用 PID namespace，Recovery 分区 SHA-256 与备份一致。

# Skyward 系统 WebView 原型

`Skyward-System-WebView-0.1.0-test.apk` 是普通 Android 测试应用。APK 约 16 KiB，包含界面和调用代码。浏览器由系统选中的 WebView 提供方渲染，应用在日志里记录其包名和版本。

功能包括地址栏和搜索、前进与后退、表单和 JavaScript、视频全屏、系统文件选择器和经确认的 HTTP/HTTPS 下载。下载交给 Android DownloadManager，保存到系统的「下载」。依赖登录 Cookie 的下载、本地 Blob 下载和有声视频待验证。

## APK 构建和验证

使用 Platform 35、Build Tools 35.0.0 和 JDK。运行 `build.ps1` 指定 SDK、输出目录和已有的 Android 调试证书路径。签名只用于测试。已通过 APK 对齐和签名验证，以及 12 项 URL 协议与输入边界检查。

`adb-smoke.py` 接受明确选中的 Android 模拟器，或显式使用 `--marble-android` 的正常 Android 系统。脚本通过本地 HTTP 站点检查 WebView 提供方、JavaScript、视频出帧和下载文件内容。它会移除本轮专用的测试应用、ADB 端口映射和测试文件。

2026-11-21 实机 Android 17 使用 `com.google.android.webview 158.0.8127.46`。页面绘制、JavaScript、无声 VP8 视频出帧和下载文件逐字节核对均通过。正在使用的 WebView 位于 `/data/app`。隔离 Android 可以先读取固件 `product` 中的内置版，复用用户已更新的版本时需单独提供匹配的 WebView 和 Trichrome 安装包。

## Recovery 隔离试验

`recovery-namespace-probe.c` 默认只读检查。其 `--exercise` 试验要求 Recovery root 和 Skyward 标志，在私有挂载命名空间创建临时 BinderFS 节点，并核对它们与 Recovery 当前使用的节点不同。临时 Data 位于 tmpfs，试验结束后卸载。

已交叉编译 ARM64 探针，并在 WSL 的 ARM64 模拟执行环境跑过只读检查。WSL 内核没有注册 BinderFS。2026-11-21 在手机 Skyward 中复测，独立的 binder、hwbinder、vndbinder 节点都返回协议 8，临时 Data 位于单独的 tmpfs。试验前后主 Recovery 的 `/data`、`/metadata` 挂载和两个服务管理器 PID 一致。

实机内核配置显示 `CONFIG_PID_NS` 未启用，Recovery root 实际执行 `unshare(CLONE_NEWPID)` 返回 `EINVAL`。独立 AOSP init 需要自己的 PID 1。另一条路线是单独管理 Android 启动所需的进程和属性，该路线仍需验证 ART、包管理、WebView 选择与图形服务。

官方 OS3.0.5.0 镜像的 `product` 分区已确认包含 `WebViewGoogle64.apk` 和 `TrichromeLibrary64.apk`。Recovery 集成尚未启动 Android framework，也未加入 WLAN 里的「浏览器」入口。测试过程中没有刷写手机。

## 官方 product 首帧验收

运行 `build.ps1 -FirstFrame` 可构建独立的首帧测试 APK。该应用离线执行页面脚本，再通过 PixelCopy 读取窗口实际绘制的三列颜色。只接受官方 `product` 提供方和验收传入的版本号。成功后输出状态 JSON 及首帧 PNG。

`first-frame-smoke.py` 仅接受专用 ADB 服务上的 ARM64 模拟客体。客体启动参数须带 `androidboot.skyward_webview_guest=1`，并已启动 Android framework。脚本核对临时 `/data`、只读提供方挂载和两个 APK 的哈希，测试完成后卸载探针。在没有客体的情况下，首帧仍待验证。

官方 OS3.0.5.0 的提供方为 WebView 131.0.6778.260，静态库 Trichrome 的版本和签名摘要与依赖声明相符。详细摘要保存在本轮产物的 `official-product.json` 中。WSL ext4 最小配置试编只启用了 `CONFIG_PID_NS`，PID namespace 与 BinderFS 对象均已编译。此试编尚未链接完整内核或启动客体。

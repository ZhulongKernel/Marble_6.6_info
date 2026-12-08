# Skyward 浏览器离线原型

原型以 ARM64 WebKitGTK 6.0 渲染网页，提供地址栏、前进、后退、刷新、HTML 视频全屏处理和文件下载。下载通过 WebKit 的原生下载接口写入指定目录，使用净化后的文件名并禁止覆盖。测试使用 WebKitGTK 2.52.6。

Android 系统 WebView 的 APK 依赖 Android 应用进程、已注册的 WebView 提供方和框架服务。Skyward 当前直接使用 DRM/KMS 渲染，也没有启动这些服务。把系统 WebView APK 加进 Recovery 不会提供可运行的 WebView。[AOSP WebViewFactory](https://android.googlesource.com/platform/frameworks/base/%2B/refs/heads/android15-release/core/java/android/webkit/WebViewFactory.java)

## 离线复现

在 WSL 运行 `bash test-headless.sh`。默认使用本机 ARM64 Linux rootfs，可通过 `SKYWARD_ARM64_ROOTFS` 指定路径。需要宿主 bubblewrap、ARM64 binfmt/QEMU，以及 rootfs 里的 GTK4、WebKitGTK 6、Phoc、D-Bus 和 GStreamer VP8/WebM 插件。

测试将 rootfs 只读挂载，在隔离的网络命名空间使用本地 HTTP 测试站点，把临时缓存和下载写到临时目录并在退出时清理。默认仅在这一受限的离线测试环境绕过 WebKit 内层沙箱。设置 `SKYWARD_NATIVE_SANDBOX=1` 可检查 WebKit 自带的进程隔离。

[最终离线日志](headless-test-final.log)记录了成功加载页面、执行 JavaScript、从解码视频帧读取预期像素，以及 33 字节下载文件逐字节核对通过。

[内层沙箱试验](headless-sandbox.log)在 WSL/QEMU 中因嵌套的 bubblewrap 无法创建命名空间而退出，Marble Recovery 上的进程隔离仍待验证。

## Recovery 验收范围

此原型独立于 Recovery 镜像。实机集成需要浏览器和 Skyward 交接显示与触控、提供软键盘和音频输出，使用限定目录保存下载，并隔离网页进程与刷机设备、已解密的个人文件。真机合成显示、声音、H.264/AAC 及 DRM 视频还没有通过验证。

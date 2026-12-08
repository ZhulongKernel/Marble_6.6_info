# Marble 休眠日志

适用 Android 9 及以上。录制内核日志、读取 pstore 需要 ROM 提供 `su`，并由用户在 root 管理器里授权。App 使用前台服务维持主动发起的录制，通知栏可停止。

1. 打开 App，点「开始录制内核日志」。状态显示「内核日志录制中」后，拔掉充电线并息屏复现。
2. 能唤醒时点「停止录制」。如果完全睡死，恢复开机后直接打开 App，不必再开一次录制。
3. 点「导出日志 ZIP」，通过系统文件选择器保存。把故障时间、电量和 ROM 版本与 ZIP 一起发给维护者。

ZIP 包含设备和版本信息、最多四段内核实时录制、pstore 上次启动记录及可读取的休眠计数和唤醒源。文件轮换上限为四段、每段 8 MiB。录制不持有唤醒锁，只有收到日志时才写入数据，刷盘间隔至少 30 秒，停止时同步结尾。硬卡死或彻底断电时，最后的实时记录和 pstore 可能缺失。日志含内核和应用活动信息，宜私发。

## 构建

Windows PowerShell，使用 Android SDK Platform 35、Build Tools 35.0.0 和 JDK 21。构建无第三方应用库和网络依赖。签名凭据在指定的本地目录下生成并复用，分发时只发送 APK。

```powershell
.\build.ps1 -Sdk $sdk -Jdk $env:JAVA_HOME -OutputDir .\release -SigningDir $privateSigningDirectory
```

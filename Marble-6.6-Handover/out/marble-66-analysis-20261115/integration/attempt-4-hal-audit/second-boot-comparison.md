# 第二次启动成功反例对照

实际保存的第二次启动 `status.txt` 已确认同一版本 **6.6.144-android15-8-g225ffe72c6f3-4k**、boot_completed=1、CE=true、encrypted/file。用户同时确认原密码解锁且个人资料可用。这是6.6下完成启动并使用保留数据的正面证据，不能外推为全部硬件和休眠恢复已通过。

| 保存快照 | 首次 wake-failure | 第二次成功解锁 |
|---|---:|---:|
| citsensor 相同 SIGSEGV | 19 | 51 |
| disp_feature 打开失败日志 | 3 | 18 |
| sscrpcd domain2 ENOENT | 2864 | 2820 |
| sda30 rescue EXT4 bitmap错误 | 1 | 1 |
| Framework wakefulness | Dozing | Awake |
| 最后 sleep reason | timeout | application（lastSleepTime=0，不据此推实际睡眠） |
| WM useractivity timeout override | 10000ms | -1 |
| screenOffTimeout setting | 600000ms | 600000ms |
| Display state/brightness | OFF / 0 | ON / 0.09942313 |

计数来自各自日志缓冲区，覆盖时间不同且有高频覆盖，不能当故障率比较。第二次crash缓冲中51个 citsensor 顶层栈全部仍为同BuildId `f8761d6684c20373a168a3cd5fd1d68c` 的 `frameBufferCallback+104` @0xad18c。

成功反例说明：OEM显示事件缺失、citsensor空向量读取和DSP接口错误仍是真实兼容缺陷，**但这些错误单独存在，不足以解释必然黑屏或不能解锁CE**。不能把解决某个HAL崩溃等同于已解决第一次黑屏。也不能因此排除它们可能参与其他功能异常。

两次直接差异在首次framework超时休眠及WM的10秒override。为什么设置该值，是否锁屏策略/应用请求或恢复路径问题，仍需窗口、Keyguard与电源时间线支持，当前不作根因断言。第二次snapshot还保存2次camera provider native fatal；进系统和解锁不代表相机已通过，且没有证据把这些fatal直接连到USB消失。

全部输入哈希、行号、首末事件与限制见 `second-boot-comparison.json`。本轮仅离线读取和报告；未访问手机、未改镜像、未改CE或SELinux设置。

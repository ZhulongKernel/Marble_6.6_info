本轮首帧崩溃来自 libXMFaceFocus，而非早先 libcamera_scene：同一相机进程线程20465先创建 signed CDSP userPD，线程20544请求 unsigned 被拒绝（error5），随后1ms内在 SNPE 异常展开中跳入不可执行栈页。会话模式冲突是直接触发线索；跨库状态/绑定和异常ABI的完整根因尚未闭合。

原版库提供两项可选功能旁路：`persist.vendor.camera.facesdk.fddisable=1` 和 `persist.vendor.camera.aiscene.disable.function=1`。人脸detect入口真实分支在SNPE检测前返回；场景初始化各重载在实际建模前返回。`aiscene.disable.debug` 仅控制日志，不能替代功能开关。没有使用 fake 人脸开关，也不伪造DSP成功。

精确二进制字节、分支目标和属性字符串的离线断言通过，脚本 `verify_snpe_bypass.py` 可复跑。这不是手机上的开关或拍摄验证。主代理如测试应先备份两属性旧值/是否存在、先采日志、只重启相机服务，保留现有RPC对传感器的收益和亮度修复；失败恢复旧值并保留日志。即便基本拍摄恢复，也只能称暂时禁用可选人脸/AI场景的降级方案，不能称完整HAL或DSP修复。

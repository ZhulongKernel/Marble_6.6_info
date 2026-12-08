# CDSP 会话冲突返回码兼容候选

状态：**离线验证通过，尚未合入镜像或接受实机验收**。本目录未触碰手机、冻结镜像或传感器候选。

## 可合入文件

仅替换下一独立候选中的 `/vendor/lib64/libcdsprpc.so`，文件为本目录 `libcdsprpc.so`：

- 大小：497592 字节。
- SHA256：`b043faa34779c3c82264e3415a66b96db5ce55024d270ad80dc8bd55ac4107f7`。
- 输入为先前 `prepared-rpc/libcdsprpc.so`，SHA256 `b76a26cd356204bf76b27d6e8deeed9803c1d4498828e0922950282085e8717d`。
- 只改 VA/文件偏移 `0x45f94` 的日志参数及 `0x45fa0` 的返回值立即数：5→14，共4字节。两个位置均属于 `set_unsigned_pd_attribute` 已开会话且请求模式不匹配的独立分支。
- 完整 guard、所有跳转/比较/状态写入、其他错误、导出/依赖/SONAME、程序头、段布局、RELRO、不可执行栈和 unwind 数据字节均保持。原 ELF build-id 保留，必须以本候选 SHA256 识别修改版本。

这不是对所有返回5的错误进行统一改写，也没有返回成功或改变已开会话的 signed/unsigned 模式。原厂库同样拒绝这次切换但返回14；原厂 HTP V68/V69 专门容忍14并继续。候选恢复这一现有调用契约，**不代表已创建 unsigned PD，也不证明在已存在的 signed session 上实际模型推理可用**。

## 已取得的实际执行证据

均为独立 WSL rootfs，真实原 ROM Android linker64、libc 和设备原始 namespace 配置，通过 QEMU 执行 ARM64：

| 检查 | 结果 |
|---|---|
| 修改前以原厂14契约运行192组公共 API 用例 | 退出80，64个模式冲突精确失败，保留 `new-expect14.log` |
| 原厂公共 `remote_session_control` | 96组通过 |
| 新库公共 API | 192组通过其自身5契约 |
| 候选公共 API | 192组通过14契约；原厂共通96组输出完全相同 |
| 行为差异核对 | 仅64个已开会话模式冲突5→14；长度、空指针、无效domain仍14，未知命令仍20 |
| 原厂 V68/V69 的真实机器码入口 `0x15720` | stock14→caller0；新库5→caller6；候选14→caller0，均实际执行 |
| 会话状态保护 | 每次已开会话调用后整个 session entry 字节一致；dev/mode没有改变 |
| HTP capability 不支持负控 | 两版本均返回3，不调用 session API |
| AT_SECURE=1、实际 exported SPHAL | CDSP、ADSP、SDSP、V68、V69 五个库均 RTLD_NOW 加载通过 |
| SPHAL 依赖负控 | 移走私有 heap bridge 或 CommonV2 均初次加载拒绝，退出71 |

公共 API 回归只给真实库已初始化的会话表注入测试状态；不连接DSP。HTP 回归仅在测试进程临时替换其 capability 查询导入槽，提供支持/不支持两种输入；session 导入槽的追踪包装器始终调用真实公共 API，未注入返回码。HTP code bytes 与生产候选 GOT/RELRO 都未改；测试恢复原导入槽与页权限。该控制边界是为了隔离实际硬件查询，不能将其当作真DSP支持证据。

`manifest.json` 给出逐条补丁；`*-htp.json/.log` 记录实际运行和输入 SHA；`snpe-inputs.json` 锁定原厂两个stub；`secure-loader-results.json` 锁定加载输入；`verify_results.py` 对结果和完整文件差异进行断言，汇总为 `review.json`。

## 重跑

Windows：`python build_candidate.py`；Linux/WSL（需要现有rootfs、clang-21、QEMU及sudo）：

```text
sudo python3 run_tests.py --version new
# 预期退出80（失败基线）
sudo python3 run_tests.py --version new --expect-conflict 5 --htp
sudo python3 run_tests.py --version stock --htp
sudo python3 run_tests.py --version candidate --htp
sudo python3 run_secure_loader.py
python3 verify_results.py
```

请用脚本的绝对路径调用，它们不会重建或改写冻结镜像。新兼容文件应与传感器 guard 和既有 ROM 必需变更在后续独立候选中统一集成；不要覆盖其他候选或将任何未验证 donor 内核/模块包称为通过。

## 仍需真实验收

1. 最终签名候选内文件 SHA 与此处一致，依赖和实际标签/权限正确，主内核与模块 ABI 匹配，并保留 OEM Fastboot 恢复路径。
2. 去除两项 bypass 后，真实 camera provider 启动、持续预览、拍照及反复重启应用/provider；确认实际输出文件及相机日志。
3. 真DSP capability、PD创建、session回退和 RPC invoke；确认不再出现该guard的5且无 provider death。
4. 完整 SNPE 的其他失败与 C++ 异常展开仍未验证。这里实际运行的是原HTP这一个错误码处理函数的正常返回，未复制 `libSNPE` 全部异常路径，也没有复现/证明其此前的不可执行栈异常已修复。

REA 能识别固定 ARM64 输入及SHA，但该会话的Windows深度引擎不支持此ELF；因此本候选依据既有及本轮 LLVM 实际反汇编、完整字节断言和 Bionic 实际执行，不将 REA 拒绝的反编译声称为成功。

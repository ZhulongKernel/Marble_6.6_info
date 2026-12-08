# RPC ioctl扩展权限门禁

已从本地原system/system_ext/product镜像只读提取完整CIL，并与vendor/public-versioned CIL一起检查全部allowx规则。平台13条、system_ext1条、product0条、vendor7条字符设备ioctl扩展规则，目标全部为binder/devpts/tun/dmabuf/rpmb/loop等，**没有匹配vendor_qdsp_device或vendor_xdsp_device的目标类型或属性**。所有生成CIL中的allowx均已计数核对，没有漏掉缩进行。

精确225ffe72内核源码说明：hooks.c3695–3696把u16命令拆为driver与nr，3763–3764走FILE__IOCTL；avc.c1059–1061在该主体/客体/类没有扩展权限定义时只考虑一般AV授权。只有该元组已有xperm而driver不在位图或nr不被允许时，1073–1075/1089–1090才移除权限。因此当前原版静态DSP元组无需因新0x5201..0x520d而新增allowx白名单；旧新nr8虽然语义不同，权限投影均0x5208，新nr13为0x520d。**SELinux允许不等于RPC ABI兼容。**

仍需新版库open flags门禁：如果O_RDONLY，既有read/open/map/ioctl规则及原DAC可复用；如果O_RDWR，现有camera/sensors/RPCdaemons所列DSP规则缺write，DAC与SELinux都必须过，不能仅改label后宣称可用，也不能无证据泛增write。image agent负责精确反汇编确认flags。secure0644保留media:media的audioadsprpcd读权限，改0640会造成另一处DAC阻断；不使用0666。

原/vendor/lib(64)?/libadsprpc.so与libcdsprpc.so明确标签same_process_hal_file，规则359/360行。原路径替换应保持标签及mode/owner；新增依赖应逐件核标签/namespace/符号，不能默认为普通vendor_file即可装载。

本机未安装secilc/sesearch，本结论基于完整原生成CIL和精确内核语义，不冒称读取了livecompiledpolicy。原有root组件可能修改运行策略，仍是证据边界。全部规则、输入SHA、源码行与状态见ioctl-xperm-review.json；当前未改策略、未改镜像、未访问手机。


更新：image agent已由精确donor反汇编确认secure与fallback节点的open flags均0x800（O_RDONLY|O_NONBLOCK），不是O_RDWR；因此上述新增write阻挡已解除，无需为新版库增加chr_file write。地址与证据见JSON。新增DSP/Common NDK依赖仍须闭合真实caller/namespace与精确文件标签，若供same-process调用建议两条精确same_process_hal_file规则，不泛化vendor库目录。

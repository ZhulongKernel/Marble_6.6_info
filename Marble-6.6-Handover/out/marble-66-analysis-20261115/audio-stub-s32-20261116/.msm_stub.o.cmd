savedcmd_<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.o := clang -Wp,-MMD,<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/.msm_stub.o.d -nostdinc -I<WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include -I./arch/arm64/include/generated -I<WSL_HOME>/marble66-root-build-20261116/sm8450/include -I./include -I<WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi -I./arch/arm64/include/generated/uapi -I<WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi -I./include/generated/uapi -include <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/compiler-version.h -include <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kconfig.h -include <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/compiler_types.h -D__KERNEL__ --target=aarch64-linux-gnu -fintegrated-as -Werror=unknown-warning-option -Werror=ignored-optimization-argument -Werror=option-ignored -Werror=unused-command-line-argument -mlittle-endian -DKASAN_SHADOW_SCALE_SHIFT= -fmacro-prefix-map=<WSL_HOME>/marble66-root-build-20261116/sm8450/= -Werror -std=gnu11 -fshort-wchar -funsigned-char -fno-common -fno-PIE -fno-strict-aliasing -mgeneral-regs-only -DCONFIG_CC_HAS_K_CONSTRAINT=1 -Wno-psabi -fasynchronous-unwind-tables -mbranch-protection=pac-ret -Wa,-march=armv8.5-a -DARM64_ASM_ARCH='"armv8.5-a"' -ffixed-x18 -DKASAN_SHADOW_SCALE_SHIFT= -fno-delete-null-pointer-checks -O2 -fstack-protector-strong -fno-omit-frame-pointer -fno-optimize-sibling-calls -ftrivial-auto-var-init=zero -fsanitize=kcfi -falign-functions=4 -fstrict-flex-arrays=3 -fno-strict-overflow -fno-stack-check -fno-builtin-wcslen -Wall -Wundef -Werror=implicit-function-declaration -Werror=implicit-int -Werror=return-type -Werror=strict-prototypes -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wframe-larger-than=2048 -Wno-gnu -Wno-unused-but-set-variable -Wno-unused-const-variable -Wvla -Wno-pointer-sign -Wcast-function-type -Wimplicit-fallthrough -Werror=date-time -Werror=incompatible-pointer-types -Wenum-conversion -Wno-unused-but-set-variable -Wno-unused-const-variable -Wno-pointer-to-enum-cast -Wno-tautological-constant-out-of-range-compare -Wno-unaligned-access -Wno-cast-function-type-strict -Wno-enum-compare-conditional -Wno-missing-field-initializers -Wno-type-limits -Wno-shift-negative-value -Wno-enum-enum-conversion -Wno-initializer-overrides -Wno-sign-compare -g -gdwarf-5 -gz=zstd -mstack-protector-guard=sysreg -mstack-protector-guard-reg=sp_el0 -mstack-protector-guard-offset=1568  -fsanitize=array-bounds -fsanitize=local-bounds -fsanitize-undefined-trap-on-error  -DMODULE  -DKBUILD_BASENAME='"msm_stub"' -DKBUILD_MODNAME='"stub_dlkm"' -D__KBUILD_MODNAME=kmod_stub_dlkm -c -o <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.o <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.c  

source_<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.o := <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.c

deps_<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.o := \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/compiler-version.h \
    $(wildcard include/config/CC_VERSION_TEXT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kconfig.h \
    $(wildcard include/config/CPU_BIG_ENDIAN) \
    $(wildcard include/config/BOOGER) \
    $(wildcard include/config/FOO) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/compiler_types.h \
    $(wildcard include/config/DEBUG_INFO_BTF) \
    $(wildcard include/config/PAHOLE_HAS_BTF_TAG) \
    $(wildcard include/config/FUNCTION_ALIGNMENT) \
    $(wildcard include/config/CC_IS_GCC) \
    $(wildcard include/config/X86_64) \
    $(wildcard include/config/ARM64) \
    $(wildcard include/config/HAVE_ARCH_COMPILER_H) \
    $(wildcard include/config/CC_HAS_COUNTED_BY) \
    $(wildcard include/config/CC_HAS_ASM_INLINE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/compiler_attributes.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/compiler-clang.h \
    $(wildcard include/config/ARCH_USE_BUILTIN_BSWAP) \
    $(wildcard include/config/CLANG_VERSION) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/compiler.h \
    $(wildcard include/config/ARM64_PTR_AUTH_KERNEL) \
    $(wildcard include/config/ARM64_PTR_AUTH) \
    $(wildcard include/config/BUILTIN_RETURN_ADDRESS_STRIPS_PAC) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/platform_device.h \
    $(wildcard include/config/HAS_IOMEM) \
    $(wildcard include/config/SUSPEND) \
    $(wildcard include/config/HIBERNATE_CALLBACKS) \
    $(wildcard include/config/PM_SLEEP) \
    $(wildcard include/config/SUPERH) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/device.h \
    $(wildcard include/config/GENERIC_MSI_IRQ) \
    $(wildcard include/config/ENERGY_MODEL) \
    $(wildcard include/config/PINCTRL) \
    $(wildcard include/config/DMA_OPS) \
    $(wildcard include/config/DMA_DECLARE_COHERENT) \
    $(wildcard include/config/DMA_CMA) \
    $(wildcard include/config/SWIOTLB) \
    $(wildcard include/config/SWIOTLB_DYNAMIC) \
    $(wildcard include/config/NUMA) \
    $(wildcard include/config/ARCH_HAS_SYNC_DMA_FOR_DEVICE) \
    $(wildcard include/config/ARCH_HAS_SYNC_DMA_FOR_CPU) \
    $(wildcard include/config/ARCH_HAS_SYNC_DMA_FOR_CPU_ALL) \
    $(wildcard include/config/DMA_OPS_BYPASS) \
    $(wildcard include/config/PM) \
    $(wildcard include/config/OF) \
    $(wildcard include/config/LOCKDEP) \
    $(wildcard include/config/DEVTMPFS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/dev_printk.h \
    $(wildcard include/config/PRINTK) \
    $(wildcard include/config/DYNAMIC_DEBUG) \
    $(wildcard include/config/DYNAMIC_DEBUG_CORE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/compiler.h \
    $(wildcard include/config/TRACE_BRANCH_PROFILING) \
    $(wildcard include/config/PROFILE_ALL_BRANCHES) \
    $(wildcard include/config/OBJTOOL) \
    $(wildcard include/config/64BIT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/rwonce.h \
    $(wildcard include/config/LTO) \
    $(wildcard include/config/AS_HAS_LDAPR) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/rwonce.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kasan-checks.h \
    $(wildcard include/config/KASAN_GENERIC) \
    $(wildcard include/config/KASAN_SW_TAGS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/types.h \
    $(wildcard include/config/HAVE_UID16) \
    $(wildcard include/config/UID16) \
    $(wildcard include/config/ARCH_DMA_ADDR_T_64BIT) \
    $(wildcard include/config/PHYS_ADDR_T_64BIT) \
    $(wildcard include/config/ARCH_32BIT_USTAT_F_TINODE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/types.h \
  arch/arm64/include/generated/uapi/asm/types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/int-ll64.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/int-ll64.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/bitsperlong.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitsperlong.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/bitsperlong.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/posix_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/stddef.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/stddef.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/posix_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/posix_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kcsan-checks.h \
    $(wildcard include/config/KCSAN) \
    $(wildcard include/config/KCSAN_WEAK_MEMORY) \
    $(wildcard include/config/KCSAN_IGNORE_ATOMICS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/ratelimit.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/ratelimit_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/bits.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/const.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/const.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/const.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/bits.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/build_bug.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/overflow.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/limits.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/limits.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/limits.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/param.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/param.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/param.h \
    $(wildcard include/config/HZ) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/param.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/spinlock_types_raw.h \
    $(wildcard include/config/SMP) \
    $(wildcard include/config/DEBUG_SPINLOCK) \
    $(wildcard include/config/DEBUG_LOCK_ALLOC) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/spinlock_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/qspinlock_types.h \
    $(wildcard include/config/NR_CPUS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/qrwlock_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/byteorder.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/byteorder/little_endian.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/byteorder/little_endian.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/swab.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/swab.h \
  arch/arm64/include/generated/uapi/asm/swab.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/swab.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/byteorder/generic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/lockdep_types.h \
    $(wildcard include/config/PROVE_RAW_LOCK_NESTING) \
    $(wildcard include/config/LOCK_STAT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched.h \
    $(wildcard include/config/DEBUG_ATOMIC_SLEEP) \
    $(wildcard include/config/PREEMPT_RT) \
    $(wildcard include/config/VIRT_CPU_ACCOUNTING_NATIVE) \
    $(wildcard include/config/SCHED_INFO) \
    $(wildcard include/config/SCHEDSTATS) \
    $(wildcard include/config/SCHED_CORE) \
    $(wildcard include/config/FAIR_GROUP_SCHED) \
    $(wildcard include/config/RT_GROUP_SCHED) \
    $(wildcard include/config/RT_MUTEXES) \
    $(wildcard include/config/UCLAMP_TASK) \
    $(wildcard include/config/UCLAMP_BUCKETS_COUNT) \
    $(wildcard include/config/KMAP_LOCAL) \
    $(wildcard include/config/THREAD_INFO_IN_TASK) \
    $(wildcard include/config/CGROUP_SCHED) \
    $(wildcard include/config/PREEMPT_NOTIFIERS) \
    $(wildcard include/config/BLK_DEV_IO_TRACE) \
    $(wildcard include/config/PREEMPT_RCU) \
    $(wildcard include/config/TASKS_RCU) \
    $(wildcard include/config/TASKS_TRACE_RCU) \
    $(wildcard include/config/MEMCG) \
    $(wildcard include/config/LRU_GEN) \
    $(wildcard include/config/COMPAT_BRK) \
    $(wildcard include/config/CGROUPS) \
    $(wildcard include/config/BLK_CGROUP) \
    $(wildcard include/config/PSI) \
    $(wildcard include/config/PAGE_OWNER) \
    $(wildcard include/config/EVENTFD) \
    $(wildcard include/config/IOMMU_SVA) \
    $(wildcard include/config/CPU_SUP_INTEL) \
    $(wildcard include/config/TASK_DELAY_ACCT) \
    $(wildcard include/config/STACKPROTECTOR) \
    $(wildcard include/config/ARCH_HAS_SCALED_CPUTIME) \
    $(wildcard include/config/CPU_FREQ_TIMES) \
    $(wildcard include/config/VIRT_CPU_ACCOUNTING_GEN) \
    $(wildcard include/config/NO_HZ_FULL) \
    $(wildcard include/config/POSIX_CPUTIMERS) \
    $(wildcard include/config/POSIX_CPU_TIMERS_TASK_WORK) \
    $(wildcard include/config/KEYS) \
    $(wildcard include/config/SYSVIPC) \
    $(wildcard include/config/DETECT_HUNG_TASK) \
    $(wildcard include/config/IO_URING) \
    $(wildcard include/config/AUDIT) \
    $(wildcard include/config/AUDITSYSCALL) \
    $(wildcard include/config/DEBUG_MUTEXES) \
    $(wildcard include/config/TRACE_IRQFLAGS) \
    $(wildcard include/config/UBSAN) \
    $(wildcard include/config/UBSAN_TRAP) \
    $(wildcard include/config/COMPACTION) \
    $(wildcard include/config/TASK_XACCT) \
    $(wildcard include/config/CPUSETS) \
    $(wildcard include/config/X86_CPU_RESCTRL) \
    $(wildcard include/config/FUTEX) \
    $(wildcard include/config/COMPAT) \
    $(wildcard include/config/PERF_EVENTS) \
    $(wildcard include/config/DEBUG_PREEMPT) \
    $(wildcard include/config/NUMA_BALANCING) \
    $(wildcard include/config/RSEQ) \
    $(wildcard include/config/SCHED_MM_CID) \
    $(wildcard include/config/FAULT_INJECTION) \
    $(wildcard include/config/LATENCYTOP) \
    $(wildcard include/config/KMSAN) \
    $(wildcard include/config/KUNIT) \
    $(wildcard include/config/FUNCTION_GRAPH_TRACER) \
    $(wildcard include/config/TRACING) \
    $(wildcard include/config/KCOV) \
    $(wildcard include/config/UPROBES) \
    $(wildcard include/config/BCACHE) \
    $(wildcard include/config/MMU) \
    $(wildcard include/config/VMAP_STACK) \
    $(wildcard include/config/LIVEPATCH) \
    $(wildcard include/config/SECURITY) \
    $(wildcard include/config/BPF_SYSCALL) \
    $(wildcard include/config/GCC_PLUGIN_STACKLEAK) \
    $(wildcard include/config/X86_MCE) \
    $(wildcard include/config/KRETPROBES) \
    $(wildcard include/config/RETHOOK) \
    $(wildcard include/config/ARCH_HAS_PARANOID_L1D_FLUSH) \
    $(wildcard include/config/RV) \
    $(wildcard include/config/USER_EVENTS) \
    $(wildcard include/config/ARCH_TASK_STRUCT_ON_STACK) \
    $(wildcard include/config/PREEMPTION) \
    $(wildcard include/config/PREEMPT_DYNAMIC) \
    $(wildcard include/config/HAVE_PREEMPT_DYNAMIC_CALL) \
    $(wildcard include/config/HAVE_PREEMPT_DYNAMIC_KEY) \
    $(wildcard include/config/PREEMPT_NONE) \
    $(wildcard include/config/PREEMPT_VOLUNTARY) \
    $(wildcard include/config/PREEMPT) \
    $(wildcard include/config/MEMBARRIER) \
    $(wildcard include/config/DEBUG_RSEQ) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/sched.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/current.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/pid.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rculist.h \
    $(wildcard include/config/PROVE_RCU_LIST) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/list.h \
    $(wildcard include/config/LIST_HARDENED) \
    $(wildcard include/config/DEBUG_LIST) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/container_of.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/poison.h \
    $(wildcard include/config/ILLEGAL_POINTER_VALUE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/barrier.h \
    $(wildcard include/config/ARM64_PSEUDO_NMI) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/alternative-macros.h \
  arch/arm64/include/generated/asm/cpucaps.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/insn-def.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/brk-imm.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/stringify.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/barrier.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rcupdate.h \
    $(wildcard include/config/TINY_RCU) \
    $(wildcard include/config/RCU_STRICT_GRACE_PERIOD) \
    $(wildcard include/config/RCU_LAZY) \
    $(wildcard include/config/TASKS_RCU_GENERIC) \
    $(wildcard include/config/RCU_STALL_COMMON) \
    $(wildcard include/config/GENERIC_ENTRY) \
    $(wildcard include/config/KVM_XFER_TO_GUEST_WORK) \
    $(wildcard include/config/RCU_NOCB_CPU) \
    $(wildcard include/config/TASKS_RUDE_RCU) \
    $(wildcard include/config/TREE_RCU) \
    $(wildcard include/config/DEBUG_OBJECTS_RCU_HEAD) \
    $(wildcard include/config/HOTPLUG_CPU) \
    $(wildcard include/config/PROVE_RCU) \
    $(wildcard include/config/ARCH_WEAK_RELEASE_ACQUIRE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/atomic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/atomic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/cmpxchg.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/lse.h \
    $(wildcard include/config/ARM64_LSE_ATOMICS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/atomic_ll_sc.h \
    $(wildcard include/config/CC_HAS_K_CONSTRAINT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/export.h \
    $(wildcard include/config/MODVERSIONS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/linkage.h \
    $(wildcard include/config/ARCH_USE_SYM_ANNOTATIONS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/linkage.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/alternative.h \
    $(wildcard include/config/MODULES) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/init.h \
    $(wildcard include/config/MEMORY_HOTPLUG) \
    $(wildcard include/config/HAVE_ARCH_PREL32_RELOCATIONS) \
    $(wildcard include/config/STRICT_KERNEL_RWX) \
    $(wildcard include/config/STRICT_MODULE_RWX) \
    $(wildcard include/config/LTO_CLANG) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/atomic_lse.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/atomic/atomic-arch-fallback.h \
    $(wildcard include/config/GENERIC_ATOMIC64) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/atomic/atomic-long.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/atomic/atomic-instrumented.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/instrumented.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kmsan-checks.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/irqflags.h \
    $(wildcard include/config/PROVE_LOCKING) \
    $(wildcard include/config/IRQSOFF_TRACER) \
    $(wildcard include/config/PREEMPT_TRACER) \
    $(wildcard include/config/DEBUG_IRQFLAGS) \
    $(wildcard include/config/TRACE_IRQFLAGS_SUPPORT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/typecheck.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/cleanup.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/irqflags.h \
    $(wildcard include/config/ARM64_DEBUG_PRIORITY_MASKING) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/ptrace.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/cpufeature.h \
    $(wildcard include/config/ARM64_PAN) \
    $(wildcard include/config/ARM64_SW_TTBR0_PAN) \
    $(wildcard include/config/ARM64_SVE) \
    $(wildcard include/config/ARM64_SME) \
    $(wildcard include/config/ARM64_CNP) \
    $(wildcard include/config/ARM64_MTE) \
    $(wildcard include/config/ARM64_BTI) \
    $(wildcard include/config/ARM64_TLB_RANGE) \
    $(wildcard include/config/ARM64_PA_BITS) \
    $(wildcard include/config/ARM64_HW_AFDBM) \
    $(wildcard include/config/ARM64_AMU_EXTN) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/cputype.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/sysreg.h \
    $(wildcard include/config/BROKEN_GAS_INST) \
    $(wildcard include/config/ARM64_PA_BITS_52) \
    $(wildcard include/config/ARM64_4K_PAGES) \
    $(wildcard include/config/ARM64_16K_PAGES) \
    $(wildcard include/config/ARM64_64K_PAGES) \
    $(wildcard include/config/KASAN_HW_TAGS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kasan-tags.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/gpr-num.h \
  arch/arm64/include/generated/asm/sysreg-defs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/bitfield.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/hwcap.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/hwcap.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/log2.h \
    $(wildcard include/config/ARCH_HAS_ILOG2_U32) \
    $(wildcard include/config/ARCH_HAS_ILOG2_U64) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/bitops.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/kernel.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/sysinfo.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/generic-non-atomic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/bitops.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/builtin-__ffs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/builtin-ffs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/builtin-__fls.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/builtin-fls.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/ffz.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/fls64.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/sched.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/hweight.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/arch_hweight.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/const_hweight.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/atomic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/instrumented-atomic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/lock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/instrumented-lock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/non-atomic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/non-instrumented-non-atomic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/le.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bitops/ext2-atomic-setbit.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/bug.h \
    $(wildcard include/config/GENERIC_BUG) \
    $(wildcard include/config/BUG_ON_DATA_CORRUPTION) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/bug.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/asm-bug.h \
    $(wildcard include/config/DEBUG_BUGVERBOSE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/bug.h \
    $(wildcard include/config/BUG) \
    $(wildcard include/config/GENERIC_BUG_RELATIVE_POINTERS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/instrumentation.h \
    $(wildcard include/config/NOINSTR_VALIDATION) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/once_lite.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/panic.h \
    $(wildcard include/config/PANIC_TIMEOUT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/printk.h \
    $(wildcard include/config/MESSAGE_LOGLEVEL_DEFAULT) \
    $(wildcard include/config/CONSOLE_LOGLEVEL_DEFAULT) \
    $(wildcard include/config/CONSOLE_LOGLEVEL_QUIET) \
    $(wildcard include/config/EARLY_PRINTK) \
    $(wildcard include/config/PRINTK_INDEX) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/stdarg.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kern_levels.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/dynamic_debug.h \
    $(wildcard include/config/JUMP_LABEL) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/jump_label.h \
    $(wildcard include/config/HAVE_ARCH_JUMP_LABEL_RELATIVE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/jump_label.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/insn.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kernel.h \
    $(wildcard include/config/PREEMPT_VOLUNTARY_BUILD) \
    $(wildcard include/config/PREEMPT_) \
    $(wildcard include/config/FTRACE_MCOUNT_RECORD) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/align.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/array_size.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/hex.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kstrtox.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/math.h \
  arch/arm64/include/generated/asm/div64.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/div64.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/minmax.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sprintf.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/static_call_types.h \
    $(wildcard include/config/HAVE_STATIC_CALL) \
    $(wildcard include/config/HAVE_STATIC_CALL_INLINE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/instruction_pointer.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/ptrace.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/sve_context.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/percpu.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/preempt.h \
    $(wildcard include/config/PREEMPT_COUNT) \
    $(wildcard include/config/TRACE_PREEMPT_TOGGLE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/preempt.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/thread_info.h \
    $(wildcard include/config/HAVE_ARCH_WITHIN_STACK_FRAMES) \
    $(wildcard include/config/HARDENED_USERCOPY) \
    $(wildcard include/config/SH) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/restart_block.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/time64.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/math64.h \
    $(wildcard include/config/ARCH_SUPPORTS_INT128) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/math64.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/time64.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/time.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/time_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/errno.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/errno.h \
  arch/arm64/include/generated/uapi/asm/errno.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/errno.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/errno-base.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/thread_info.h \
    $(wildcard include/config/SHADOW_CALL_STACK) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/memory.h \
    $(wildcard include/config/ARM64_VA_BITS) \
    $(wildcard include/config/KASAN_SHADOW_OFFSET) \
    $(wildcard include/config/KASAN) \
    $(wildcard include/config/RANDOMIZE_BASE) \
    $(wildcard include/config/DEBUG_VIRTUAL) \
    $(wildcard include/config/EFI) \
    $(wildcard include/config/ARM_GIC_V3_ITS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sizes.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/page-def.h \
    $(wildcard include/config/ARM64_PAGE_SHIFT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mmdebug.h \
    $(wildcard include/config/DEBUG_VM) \
    $(wildcard include/config/DEBUG_VM_IRQSOFF) \
    $(wildcard include/config/DEBUG_VM_PGFLAGS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/boot.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/memory_model.h \
    $(wildcard include/config/FLATMEM) \
    $(wildcard include/config/SPARSEMEM_VMEMMAP) \
    $(wildcard include/config/SPARSEMEM) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/pfn.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/stack_pointer.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/percpu.h \
    $(wildcard include/config/HAVE_SETUP_PER_CPU_AREA) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/threads.h \
    $(wildcard include/config/BASE_SMALL) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/percpu-defs.h \
    $(wildcard include/config/DEBUG_FORCE_WEAK_PER_CPU) \
    $(wildcard include/config/AMD_MEM_ENCRYPT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/bottom_half.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/lockdep.h \
    $(wildcard include/config/DEBUG_LOCKING_API_SELFTESTS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/smp.h \
    $(wildcard include/config/UP_LATE_INIT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/cpumask.h \
    $(wildcard include/config/FORCE_NR_CPUS) \
    $(wildcard include/config/DEBUG_PER_CPU_MAPS) \
    $(wildcard include/config/CPUMASK_OFFSTACK) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/bitmap.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/find.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/string.h \
    $(wildcard include/config/BINARY_PRINTF) \
    $(wildcard include/config/FORTIFY_SOURCE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/err.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/string.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/string.h \
    $(wildcard include/config/ARCH_HAS_UACCESS_FLUSHCACHE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/fortify-string.h \
    $(wildcard include/config/CC_HAS_KASAN_MEMINTRINSIC_PREFIX) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/gfp_types.h \
    $(wildcard include/config/CMA) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/numa.h \
    $(wildcard include/config/NODES_SHIFT) \
    $(wildcard include/config/NUMA_KEEP_MEMINFO) \
    $(wildcard include/config/HAVE_ARCH_NODE_DEV_GROUP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/smp_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/llist.h \
    $(wildcard include/config/ARCH_HAVE_NMI_SAFE_CMPXCHG) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/smp.h \
    $(wildcard include/config/ARM64_ACPI_PARKING_PROTOCOL) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/processor.h \
    $(wildcard include/config/KUSER_HELPERS) \
    $(wildcard include/config/ARM64_FORCE_52BIT) \
    $(wildcard include/config/HAVE_HW_BREAKPOINT) \
    $(wildcard include/config/ARM64_TAGGED_ADDR_ABI) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/cache.h \
    $(wildcard include/config/ARCH_HAS_CACHE_LINE_SIZE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/cache.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kasan-enabled.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/static_key.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/mte-def.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/android_vendor.h \
    $(wildcard include/config/ANDROID_VENDOR_OEM_DATA) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/processor.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/vdso/processor.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/hw_breakpoint.h \
    $(wildcard include/config/CPU_PM) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/virt.h \
    $(wildcard include/config/KVM) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/sections.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/sections.h \
    $(wildcard include/config/HAVE_FUNCTION_DESCRIPTORS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/kasan.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/mte-kasan.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/pgtable-types.h \
    $(wildcard include/config/PGTABLE_LEVELS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/pgtable-nopud.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/pgtable-nop4d.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/pgtable-hwdef.h \
    $(wildcard include/config/ARM64_CONT_PTE_SHIFT) \
    $(wildcard include/config/ARM64_CONT_PMD_SHIFT) \
    $(wildcard include/config/ARM64_VA_BITS_52) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/pointer_auth.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/prctl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/random.h \
    $(wildcard include/config/VMGENID) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/random.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/ioctl.h \
  arch/arm64/include/generated/uapi/asm/ioctl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/ioctl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/ioctl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/irqnr.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/irqnr.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/prandom.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/once.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/percpu.h \
    $(wildcard include/config/RANDOM_KMALLOC_CACHES) \
    $(wildcard include/config/NEED_PER_CPU_PAGE_FIRST_CHUNK) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/spectre.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/fpsimd.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/sigcontext.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/context_tracking_irq.h \
    $(wildcard include/config/CONTEXT_TRACKING_IDLE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rcutree.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/wait.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/spinlock.h \
  arch/arm64/include/generated/asm/mmiowb.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/mmiowb.h \
    $(wildcard include/config/MMIOWB) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/spinlock_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rwlock_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/spinlock.h \
  arch/arm64/include/generated/asm/qspinlock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/qspinlock.h \
  arch/arm64/include/generated/asm/qrwlock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/qrwlock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rwlock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/spinlock_api_smp.h \
    $(wildcard include/config/INLINE_SPIN_LOCK) \
    $(wildcard include/config/INLINE_SPIN_LOCK_BH) \
    $(wildcard include/config/INLINE_SPIN_LOCK_IRQ) \
    $(wildcard include/config/INLINE_SPIN_LOCK_IRQSAVE) \
    $(wildcard include/config/INLINE_SPIN_TRYLOCK) \
    $(wildcard include/config/INLINE_SPIN_TRYLOCK_BH) \
    $(wildcard include/config/UNINLINE_SPIN_UNLOCK) \
    $(wildcard include/config/INLINE_SPIN_UNLOCK_BH) \
    $(wildcard include/config/INLINE_SPIN_UNLOCK_IRQ) \
    $(wildcard include/config/INLINE_SPIN_UNLOCK_IRQRESTORE) \
    $(wildcard include/config/GENERIC_LOCKBREAK) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rwlock_api_smp.h \
    $(wildcard include/config/INLINE_READ_LOCK) \
    $(wildcard include/config/INLINE_WRITE_LOCK) \
    $(wildcard include/config/INLINE_READ_LOCK_BH) \
    $(wildcard include/config/INLINE_WRITE_LOCK_BH) \
    $(wildcard include/config/INLINE_READ_LOCK_IRQ) \
    $(wildcard include/config/INLINE_WRITE_LOCK_IRQ) \
    $(wildcard include/config/INLINE_READ_LOCK_IRQSAVE) \
    $(wildcard include/config/INLINE_WRITE_LOCK_IRQSAVE) \
    $(wildcard include/config/INLINE_READ_TRYLOCK) \
    $(wildcard include/config/INLINE_WRITE_TRYLOCK) \
    $(wildcard include/config/INLINE_READ_UNLOCK) \
    $(wildcard include/config/INLINE_WRITE_UNLOCK) \
    $(wildcard include/config/INLINE_READ_UNLOCK_BH) \
    $(wildcard include/config/INLINE_WRITE_UNLOCK_BH) \
    $(wildcard include/config/INLINE_READ_UNLOCK_IRQ) \
    $(wildcard include/config/INLINE_WRITE_UNLOCK_IRQ) \
    $(wildcard include/config/INLINE_READ_UNLOCK_IRQRESTORE) \
    $(wildcard include/config/INLINE_WRITE_UNLOCK_IRQRESTORE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/wait.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/refcount.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sem.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/sem.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/ipc.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/uidgid.h \
    $(wildcard include/config/MULTIUSER) \
    $(wildcard include/config/USER_NS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/highuid.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rhashtable-types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mutex.h \
    $(wildcard include/config/MUTEX_SPIN_ON_OWNER) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/osq_lock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/debug_locks.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/workqueue.h \
    $(wildcard include/config/DEBUG_OBJECTS_WORK) \
    $(wildcard include/config/FREEZER) \
    $(wildcard include/config/SYSFS) \
    $(wildcard include/config/WQ_WATCHDOG) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/timer.h \
    $(wildcard include/config/DEBUG_OBJECTS_TIMERS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/ktime.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/time.h \
    $(wildcard include/config/POSIX_TIMERS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/time32.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/timex.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/timex.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/timex.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/arch_timer.h \
    $(wildcard include/config/ARM_ARCH_TIMER_OOL_WORKAROUND) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/clocksource/arm_arch_timer.h \
    $(wildcard include/config/ARM_ARCH_TIMER) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/timecounter.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/timex.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/time32.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/time.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/jiffies.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/jiffies.h \
  include/generated/timeconst.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/vdso/ktime.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/timekeeping.h \
    $(wildcard include/config/GENERIC_CMOS_UPDATE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/clocksource_ids.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/debugobjects.h \
    $(wildcard include/config/DEBUG_OBJECTS) \
    $(wildcard include/config/DEBUG_OBJECTS_FREE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/android_kabi.h \
    $(wildcard include/config/ANDROID_KABI_RESERVE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/ipc.h \
  arch/arm64/include/generated/uapi/asm/ipcbuf.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/ipcbuf.h \
  arch/arm64/include/generated/uapi/asm/sembuf.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/sembuf.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/shm.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/page.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/personality.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/personality.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/getorder.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/shm.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/hugetlb_encode.h \
  arch/arm64/include/generated/uapi/asm/shmbuf.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/shmbuf.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/shmparam.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/shmparam.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kmsan_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/plist.h \
    $(wildcard include/config/DEBUG_PLIST) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/hrtimer.h \
    $(wildcard include/config/HIGH_RES_TIMERS) \
    $(wildcard include/config/TIME_LOW_RES) \
    $(wildcard include/config/TIMERFD) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/hrtimer_defs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rbtree.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rbtree_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/seqlock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/timerqueue.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/seccomp.h \
    $(wildcard include/config/SECCOMP) \
    $(wildcard include/config/HAVE_ARCH_SECCOMP_FILTER) \
    $(wildcard include/config/SECCOMP_FILTER) \
    $(wildcard include/config/CHECKPOINT_RESTORE) \
    $(wildcard include/config/SECCOMP_CACHE_DEBUG) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/seccomp.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/seccomp.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/unistd.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/unistd.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/unistd.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/seccomp.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/unistd.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/nodemask.h \
    $(wildcard include/config/HIGHMEM) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/resource.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/resource.h \
  arch/arm64/include/generated/uapi/asm/resource.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/resource.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/resource.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/latencytop.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/prio.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/signal_types.h \
    $(wildcard include/config/OLD_SIGACTION) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/signal.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/signal.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/signal.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/signal.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/signal.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/signal-defs.h \
  arch/arm64/include/generated/uapi/asm/siginfo.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/siginfo.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/syscall_user_dispatch.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mm_types_task.h \
    $(wildcard include/config/ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH) \
    $(wildcard include/config/SPLIT_PTLOCK_CPUS) \
    $(wildcard include/config/ARCH_ENABLE_SPLIT_PMD_PTLOCK) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/tlbbatch.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/task_io_accounting.h \
    $(wildcard include/config/TASK_IO_ACCOUNTING) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/posix-timers.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/alarmtimer.h \
    $(wildcard include/config/RTC_CLASS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/rseq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kcsan.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rv.h \
    $(wildcard include/config/RV_REACTORS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/livepatch_sched.h \
  arch/arm64/include/generated/asm/kmap_size.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/kmap_size.h \
    $(wildcard include/config/DEBUG_KMAP_LOCAL) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/energy_model.h \
    $(wildcard include/config/SCHED_DEBUG) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kobject.h \
    $(wildcard include/config/UEVENT_HELPER) \
    $(wildcard include/config/DEBUG_KOBJECT_RELEASE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sysfs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kernfs.h \
    $(wildcard include/config/KERNFS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/idr.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/radix-tree.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/xarray.h \
    $(wildcard include/config/XARRAY_MULTI) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/gfp.h \
    $(wildcard include/config/ZONE_DMA) \
    $(wildcard include/config/ZONE_DMA32) \
    $(wildcard include/config/ZONE_DEVICE) \
    $(wildcard include/config/CONTIG_ALLOC) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mmzone.h \
    $(wildcard include/config/ARCH_FORCE_MAX_ORDER) \
    $(wildcard include/config/PAGE_BLOCK_ORDER) \
    $(wildcard include/config/MEMORY_ISOLATION) \
    $(wildcard include/config/UNACCEPTED_MEMORY) \
    $(wildcard include/config/SWAP) \
    $(wildcard include/config/TRANSPARENT_HUGEPAGE) \
    $(wildcard include/config/LRU_GEN_STATS) \
    $(wildcard include/config/MEMORY_FAILURE) \
    $(wildcard include/config/PAGE_EXTENSION) \
    $(wildcard include/config/DEFERRED_STRUCT_PAGE_INIT) \
    $(wildcard include/config/HAVE_MEMORYLESS_NODES) \
    $(wildcard include/config/SPARSEMEM_EXTREME) \
    $(wildcard include/config/HAVE_ARCH_PFN_VALID) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/list_nulls.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/pageblock-flags.h \
    $(wildcard include/config/HUGETLB_PAGE) \
    $(wildcard include/config/HUGETLB_PAGE_SIZE_VARIABLE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/page-flags-layout.h \
  include/generated/bounds.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/sparsemem.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mm_types.h \
    $(wildcard include/config/HAVE_ALIGNED_STRUCT_PAGE) \
    $(wildcard include/config/HUGETLB_PMD_PAGE_TABLE_SHARING) \
    $(wildcard include/config/USERFAULTFD) \
    $(wildcard include/config/PER_VMA_LOCK) \
    $(wildcard include/config/ANON_VMA_NAME) \
    $(wildcard include/config/HAVE_ARCH_COMPAT_MMAP_BASES) \
    $(wildcard include/config/AIO) \
    $(wildcard include/config/MMU_NOTIFIER) \
    $(wildcard include/config/KSM) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/auxvec.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/auxvec.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/auxvec.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kref.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/maple_tree.h \
    $(wildcard include/config/MAPLE_RCU_DISABLED) \
    $(wildcard include/config/DEBUG_MAPLE_TREE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rwsem.h \
    $(wildcard include/config/RWSEM_SPIN_ON_OWNER) \
    $(wildcard include/config/DEBUG_RWSEMS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/completion.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/swait.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/uprobes.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/uprobes.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/debug-monitors.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/esr.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/probes.h \
    $(wildcard include/config/KPROBES) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/percpu_counter.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/mmu.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/page-flags.h \
    $(wildcard include/config/ARCH_USES_PG_UNCACHED) \
    $(wildcard include/config/PAGE_IDLE_FLAG) \
    $(wildcard include/config/ARCH_USES_PG_ARCH_X) \
    $(wildcard include/config/HUGETLB_PAGE_OPTIMIZE_VMEMMAP) \
    $(wildcard include/config/DEBUG_KMAP_LOCAL_FORCE_MAP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/local_lock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/local_lock_internal.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/memory_hotplug.h \
    $(wildcard include/config/HAVE_ARCH_NODEDATA_EXTENSION) \
    $(wildcard include/config/ARCH_HAS_ADD_PAGES) \
    $(wildcard include/config/MEMORY_HOTREMOVE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/notifier.h \
    $(wildcard include/config/TREE_SRCU) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/srcu.h \
    $(wildcard include/config/TINY_SRCU) \
    $(wildcard include/config/NEED_SRCU_NMI_SAFE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rcu_segcblist.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/srcutree.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rcu_node_tree.h \
    $(wildcard include/config/RCU_FANOUT) \
    $(wildcard include/config/RCU_FANOUT_LEAF) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/topology.h \
    $(wildcard include/config/USE_PERCPU_NUMA_NODE_ID) \
    $(wildcard include/config/SCHED_SMT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/arch_topology.h \
    $(wildcard include/config/ACPI_CPPC_LIB) \
    $(wildcard include/config/GENERIC_ARCH_TOPOLOGY) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/topology.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/topology.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/mm.h \
    $(wildcard include/config/MMU_LAZY_TLB_REFCOUNT) \
    $(wildcard include/config/ARCH_HAS_MEMBARRIER_CALLBACKS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sync_core.h \
    $(wildcard include/config/ARCH_HAS_SYNC_CORE_BEFORE_USERMODE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kobject_ns.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/stat.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/stat.h \
  arch/arm64/include/generated/uapi/asm/stat.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/stat.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/compat.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/compat.h \
    $(wildcard include/config/COMPAT_FOR_U64_ALIGNMENT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/task_stack.h \
    $(wildcard include/config/STACK_GROWSUP) \
    $(wildcard include/config/DEBUG_STACK_USAGE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/magic.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kasan.h \
    $(wildcard include/config/KASAN_STACK) \
    $(wildcard include/config/KASAN_VMALLOC) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/stat.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/cpufreq.h \
    $(wildcard include/config/CPU_FREQ) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/topology.h \
    $(wildcard include/config/SCHED_CLUSTER) \
    $(wildcard include/config/SCHED_MC) \
    $(wildcard include/config/CPU_FREQ_GOV_SCHEDUTIL) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/idle.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/sd_flags.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/ioport.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/klist.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/pm.h \
    $(wildcard include/config/VT_CONSOLE_SLEEP) \
    $(wildcard include/config/CXL_SUSPEND) \
    $(wildcard include/config/PM_CLK) \
    $(wildcard include/config/PM_GENERIC_DOMAINS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/device/bus.h \
    $(wildcard include/config/ACPI) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/device/class.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/device/driver.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/module.h \
    $(wildcard include/config/MODULES_TREE_LOOKUP) \
    $(wildcard include/config/STACKTRACE_BUILD_ID) \
    $(wildcard include/config/ARCH_USES_CFI_TRAPS) \
    $(wildcard include/config/KALLSYMS) \
    $(wildcard include/config/TRACEPOINTS) \
    $(wildcard include/config/BPF_EVENTS) \
    $(wildcard include/config/DEBUG_INFO_BTF_MODULES) \
    $(wildcard include/config/EVENT_TRACING) \
    $(wildcard include/config/MODULE_UNLOAD) \
    $(wildcard include/config/MITIGATION_ITS) \
    $(wildcard include/config/CONSTRUCTORS) \
    $(wildcard include/config/FUNCTION_ERROR_INJECTION) \
    $(wildcard include/config/RETPOLINE) \
    $(wildcard include/config/MODULE_SIG) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/buildid.h \
    $(wildcard include/config/CRASH_CORE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kmod.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/umh.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sysctl.h \
    $(wildcard include/config/SYSCTL) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/sysctl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/elf.h \
    $(wildcard include/config/ARCH_USE_GNU_PROPERTY) \
    $(wildcard include/config/ARCH_HAVE_ELF_PROT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/elf.h \
    $(wildcard include/config/COMPAT_VDSO) \
  arch/arm64/include/generated/asm/user.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/user.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/elf.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/elf-em.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/fs.h \
    $(wildcard include/config/READ_ONLY_THP_FOR_FS) \
    $(wildcard include/config/FS_POSIX_ACL) \
    $(wildcard include/config/CGROUP_WRITEBACK) \
    $(wildcard include/config/IMA) \
    $(wildcard include/config/FILE_LOCKING) \
    $(wildcard include/config/FSNOTIFY) \
    $(wildcard include/config/FS_ENCRYPTION) \
    $(wildcard include/config/FS_VERITY) \
    $(wildcard include/config/EPOLL) \
    $(wildcard include/config/UNICODE) \
    $(wildcard include/config/QUOTA) \
    $(wildcard include/config/FS_DAX) \
    $(wildcard include/config/BLOCK) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/wait_bit.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/kdev_t.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/kdev_t.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/dcache.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rculist_bl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/list_bl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/bit_spinlock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/lockref.h \
    $(wildcard include/config/ARCH_USE_CMPXCHG_LOCKREF) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/stringhash.h \
    $(wildcard include/config/DCACHE_WORD_ACCESS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/hash.h \
    $(wildcard include/config/HAVE_ARCH_HASH) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/path.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/list_lru.h \
    $(wildcard include/config/MEMCG_KMEM) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/shrinker.h \
    $(wildcard include/config/SHRINKER_DEBUG) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/capability.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/capability.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/semaphore.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/fcntl.h \
    $(wildcard include/config/ARCH_32BIT_OFF_T) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/fcntl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/uapi/asm/fcntl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/fcntl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/openat2.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/migrate_mode.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/percpu-rwsem.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rcuwait.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/signal.h \
    $(wildcard include/config/SCHED_AUTOGROUP) \
    $(wildcard include/config/BSD_PROCESS_ACCT) \
    $(wildcard include/config/TASKSTATS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/signal.h \
    $(wildcard include/config/DYNAMIC_SIGFRAME) \
    $(wildcard include/config/PROC_FS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/jobctl.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/task.h \
    $(wildcard include/config/GKI_DYNAMIC_TASK_STRUCT_SIZE) \
    $(wildcard include/config/GKI_TASK_STRUCT_VENDOR_SIZE_MAX) \
    $(wildcard include/config/HAVE_EXIT_THREAD) \
    $(wildcard include/config/ARCH_WANTS_DYNAMIC_TASK_STRUCT) \
    $(wildcard include/config/HAVE_ARCH_THREAD_STRUCT_WHITELIST) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/uaccess.h \
    $(wildcard include/config/ARCH_HAS_SUBPAGE_FAULTS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/fault-inject-usercopy.h \
    $(wildcard include/config/FAULT_INJECTION_USERCOPY) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/uaccess.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/kernel-pgtable.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/asm-extable.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/mte.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/extable.h \
    $(wildcard include/config/BPF_JIT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/access_ok.h \
    $(wildcard include/config/ALTERNATE_USER_ADDRESS_SPACE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/cred.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/key.h \
    $(wildcard include/config/KEY_NOTIFICATIONS) \
    $(wildcard include/config/NET) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/assoc_array.h \
    $(wildcard include/config/ASSOCIATIVE_ARRAY) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/user.h \
    $(wildcard include/config/VFIO_PCI_ZDEV_KVM) \
    $(wildcard include/config/IOMMUFD) \
    $(wildcard include/config/WATCH_QUEUE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rcu_sync.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/delayed_call.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/uuid.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/errseq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/ioprio.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/rt.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/iocontext.h \
    $(wildcard include/config/BLK_ICQ) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/ioprio.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/fs_types.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mount.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mnt_idmapping.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/slab.h \
    $(wildcard include/config/DEBUG_SLAB) \
    $(wildcard include/config/SLUB_TINY) \
    $(wildcard include/config/FAILSLAB) \
    $(wildcard include/config/KFENCE) \
    $(wildcard include/config/SLAB) \
    $(wildcard include/config/SLUB) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/percpu-refcount.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rw_hint.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/fs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/quota.h \
    $(wildcard include/config/QUOTA_NETLINK_INTERFACE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/dqblk_xfs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/dqblk_v1.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/dqblk_v2.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/dqblk_qtree.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/projid.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/quota.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/moduleparam.h \
    $(wildcard include/config/ALPHA) \
    $(wildcard include/config/IA64) \
    $(wildcard include/config/PPC64) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/rbtree_latch.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/error-injection.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/error-injection.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/tracepoint-defs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/module.h \
    $(wildcard include/config/DYNAMIC_FTRACE) \
    $(wildcard include/config/ARM64_ERRATUM_843419) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/module.h \
    $(wildcard include/config/HAVE_MOD_ARCH_SPECIFIC) \
    $(wildcard include/config/MODULES_USE_ELF_REL) \
    $(wildcard include/config/MODULES_USE_ELF_RELA) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/device.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/pm_wakeup.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/of_device.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/of_platform.h \
    $(wildcard include/config/OF_ADDRESS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mod_devicetable.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/mei.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/mei_uuid.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/of.h \
    $(wildcard include/config/OF_DYNAMIC) \
    $(wildcard include/config/SPARC) \
    $(wildcard include/config/OF_PROMTREE) \
    $(wildcard include/config/OF_KOBJ) \
    $(wildcard include/config/OF_NUMA) \
    $(wildcard include/config/OF_OVERLAY) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/property.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/fwnode.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/core.h \
    $(wildcard include/config/SND_DYNAMIC_MINORS) \
    $(wildcard include/config/SND_MAX_CARDS) \
    $(wildcard include/config/SND_MAJOR) \
    $(wildcard include/config/SND_CTL_FAST_LOOKUP) \
    $(wildcard include/config/SND_DEBUG) \
    $(wildcard include/config/SND_MIXER_OSS) \
    $(wildcard include/config/SND_OSSEMUL) \
    $(wildcard include/config/ISA_DMA_API) \
    $(wildcard include/config/SND_VERBOSE_PRINTK) \
    $(wildcard include/config/SND_DEBUG_VERBOSE) \
    $(wildcard include/config/GAMEPORT) \
    $(wildcard include/config/PCI) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/pcm.h \
    $(wildcard include/config/SND_PCM_OSS) \
    $(wildcard include/config/SND_VERBOSE_PROCFS) \
    $(wildcard include/config/SND_PCM_XRUN_DEBUG) \
    $(wildcard include/config/X86) \
    $(wildcard include/config/PPC) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/asound.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/sound/asound.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/memalloc.h \
    $(wildcard include/config/GENERIC_ALLOCATOR) \
    $(wildcard include/config/SND_DMA_SGBUF) \
    $(wildcard include/config/HAS_DMA) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/dma-direction.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/minors.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/poll.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/poll.h \
  arch/arm64/include/generated/uapi/asm/poll.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/asm-generic/poll.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/eventpoll.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mm.h \
    $(wildcard include/config/HAVE_ARCH_MMAP_RND_BITS) \
    $(wildcard include/config/HAVE_ARCH_MMAP_RND_COMPAT_BITS) \
    $(wildcard include/config/MEM_SOFT_DIRTY) \
    $(wildcard include/config/ARCH_USES_HIGH_VMA_FLAGS) \
    $(wildcard include/config/ARCH_HAS_PKEYS) \
    $(wildcard include/config/X86_USER_SHADOW_STACK) \
    $(wildcard include/config/PARISC) \
    $(wildcard include/config/SPARC64) \
    $(wildcard include/config/HAVE_ARCH_USERFAULTFD_MINOR) \
    $(wildcard include/config/SHMEM) \
    $(wildcard include/config/MIGRATION) \
    $(wildcard include/config/ARCH_HAS_PTE_SPECIAL) \
    $(wildcard include/config/ARCH_HAS_PTE_DEVMAP) \
    $(wildcard include/config/DEBUG_VM_RB) \
    $(wildcard include/config/PAGE_POISONING) \
    $(wildcard include/config/INIT_ON_ALLOC_DEFAULT_ON) \
    $(wildcard include/config/INIT_ON_FREE_DEFAULT_ON) \
    $(wildcard include/config/DEBUG_PAGEALLOC) \
    $(wildcard include/config/ARCH_WANT_OPTIMIZE_DAX_VMEMMAP) \
    $(wildcard include/config/HUGETLBFS) \
    $(wildcard include/config/MAPPING_DIRTY_HELPERS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mmap_lock.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/range.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/page_ext.h \
    $(wildcard include/config/PAGE_PINNER) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/stacktrace.h \
    $(wildcard include/config/ARCH_STACKWALK) \
    $(wildcard include/config/STACKTRACE) \
    $(wildcard include/config/HAVE_RELIABLE_STACKTRACE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/stackdepot.h \
    $(wildcard include/config/STACKDEPOT_ALWAYS_INIT) \
    $(wildcard include/config/STACKDEPOT) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/page_ref.h \
    $(wildcard include/config/DEBUG_PAGE_REF) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/pgtable.h \
    $(wildcard include/config/HIGHPTE) \
    $(wildcard include/config/ARCH_HAS_NONLEAF_PMD_YOUNG) \
    $(wildcard include/config/GUP_GET_PXX_LOW_HIGH) \
    $(wildcard include/config/ARCH_WANT_PMD_MKWRITE) \
    $(wildcard include/config/HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD) \
    $(wildcard include/config/HAVE_ARCH_SOFT_DIRTY) \
    $(wildcard include/config/ARCH_ENABLE_THP_MIGRATION) \
    $(wildcard include/config/HAVE_ARCH_HUGE_VMAP) \
    $(wildcard include/config/X86_ESPFIX64) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/pgtable.h \
    $(wildcard include/config/PAGE_TABLE_CHECK) \
    $(wildcard include/config/ARM64_CONTPTE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/proc-fns.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/pgtable-prot.h \
    $(wildcard include/config/ARM64_BTI_KERNEL) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/tlbflush.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/mmu_notifier.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/interval_tree.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/fixmap.h \
    $(wildcard include/config/ACPI_APEI_GHES) \
    $(wildcard include/config/ARM_SDE_INTERFACE) \
    $(wildcard include/config/UNMAP_KERNEL_AT_EL0) \
    $(wildcard include/config/RELOCATABLE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/fixmap.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/page_table_check.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/pgtable_uffd.h \
    $(wildcard include/config/HAVE_ARCH_USERFAULTFD_WP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/pgsize_migration_inline.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/page_pinner.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/memremap.h \
    $(wildcard include/config/DEVICE_PRIVATE) \
    $(wildcard include/config/PCI_P2PDMA) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/huge_mm.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/sched/coredump.h \
    $(wildcard include/config/CORE_DUMP_DEFAULT_ELF_HEADERS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/vmstat.h \
    $(wildcard include/config/VM_EVENT_COUNTERS) \
    $(wildcard include/config/DEBUG_TLBFLUSH) \
    $(wildcard include/config/PER_VMA_LOCK_STATS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/vm_event_item.h \
    $(wildcard include/config/MEMORY_BALLOON) \
    $(wildcard include/config/BALLOON_COMPACTION) \
    $(wildcard include/config/ZSWAP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/pm_qos.h \
    $(wildcard include/config/CPU_IDLE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/uio.h \
    $(wildcard include/config/ARCH_HAS_COPY_MC) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/linux/uio.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/soc.h \
    $(wildcard include/config/SND_SOC_COMPRESS) \
    $(wildcard include/config/DMI) \
    $(wildcard include/config/SND_SOC_AC97_BUS) \
    $(wildcard include/config/SND_SOC_TOPOLOGY) \
    $(wildcard include/config/DEBUG_FS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/interrupt.h \
    $(wildcard include/config/IRQ_FORCED_THREADING) \
    $(wildcard include/config/RT_SOFTIRQ_AWARE_SCHED) \
    $(wildcard include/config/GENERIC_IRQ_PROBE) \
    $(wildcard include/config/IRQ_TIMINGS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/irqreturn.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/hardirq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/context_tracking_state.h \
    $(wildcard include/config/CONTEXT_TRACKING_USER) \
    $(wildcard include/config/CONTEXT_TRACKING) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/ftrace_irq.h \
    $(wildcard include/config/HWLAT_TRACER) \
    $(wildcard include/config/OSNOISE_TRACER) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/vtime.h \
    $(wildcard include/config/VIRT_CPU_ACCOUNTING) \
    $(wildcard include/config/IRQ_TIME_ACCOUNTING) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/hardirq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/irq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/irq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/kvm_arm.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/hardirq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/irq.h \
    $(wildcard include/config/GENERIC_IRQ_EFFECTIVE_AFF_MASK) \
    $(wildcard include/config/GENERIC_IRQ_IPI) \
    $(wildcard include/config/IRQ_DOMAIN_HIERARCHY) \
    $(wildcard include/config/DEPRECATED_IRQ_CPU_ONOFFLINE) \
    $(wildcard include/config/GENERIC_IRQ_MIGRATION) \
    $(wildcard include/config/GENERIC_PENDING_IRQ) \
    $(wildcard include/config/HARDIRQS_SW_RESEND) \
    $(wildcard include/config/GENERIC_IRQ_LEGACY) \
    $(wildcard include/config/GENERIC_IRQ_MULTI_HANDLER) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/irqhandler.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/io.h \
    $(wildcard include/config/HAS_IOPORT_MAP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/io.h \
  arch/arm64/include/generated/asm/early_ioremap.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/early_ioremap.h \
    $(wildcard include/config/GENERIC_EARLY_IOREMAP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/io.h \
    $(wildcard include/config/GENERIC_IOMAP) \
    $(wildcard include/config/TRACE_MMIO_ACCESS) \
    $(wildcard include/config/GENERIC_IOREMAP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/pci_iomap.h \
    $(wildcard include/config/NO_GENERIC_PCI_IOPORT_MAP) \
    $(wildcard include/config/GENERIC_PCI_IOMAP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/logic_pio.h \
    $(wildcard include/config/INDIRECT_PIO) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/vmalloc.h \
    $(wildcard include/config/HAVE_ARCH_HUGE_VMALLOC) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/arch/arm64/include/asm/vmalloc.h \
    $(wildcard include/config/PTDUMP_DEBUGFS) \
  arch/arm64/include/generated/asm/irq_regs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/irq_regs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/irqdesc.h \
    $(wildcard include/config/GENERIC_IRQ_DEBUGFS) \
    $(wildcard include/config/SPARSE_IRQ) \
    $(wildcard include/config/IRQ_DOMAIN) \
  arch/arm64/include/generated/asm/hw_irq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/hw_irq.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/regmap.h \
    $(wildcard include/config/REGMAP) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/delay.h \
  arch/arm64/include/generated/asm/delay.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/asm-generic/delay.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/iopoll.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/compress_driver.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/sound/compress_offload.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/sound/compress_params.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/control.h \
    $(wildcard include/config/SND_CTL_DEBUG) \
    $(wildcard include/config/SND_CTL_LED) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/nospec.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/ac97_codec.h \
    $(wildcard include/config/SND_AC97_POWER_SAVE) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/ac97/regs.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/info.h \
    $(wildcard include/config/SND_PROC_FS) \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/seq_file.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/string_helpers.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/ctype.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/linux/string_choices.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/soc-dapm.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/soc-topology.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/uapi/sound/asoc.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/soc-dpcm.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/soc-dai.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/soc-component.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/soc-card.h \
  <WSL_HOME>/marble66-root-build-20261116/sm8450/include/sound/soc-jack.h \
    $(wildcard include/config/GPIOLIB) \

<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.o: $(deps_<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.o)

$(deps_<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/audio-stub-s32-20261116/msm_stub.o):

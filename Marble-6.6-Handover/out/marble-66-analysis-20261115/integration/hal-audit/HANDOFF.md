# Offline binary adaptation handoff

Install only into experimental candidate-v4, never onto the connected phone:

| Source | Candidate vendor path | Label / mode |
|---|---|---|
| `touchfeature-hal.compat-relro` | `/vendor/bin/hw/vendor.xiaomi.hw.touchfeature@1.0-service` | Preserve original `hal_touchfeature_xiaomi_default_exec`, 0755 |
| `libmarble_touch_compat.so` | `/vendor/lib64/libmarble_touch_compat.so` | `vendor_file`, 0644 |

Do not install the intermediate `touchfeature-hal.compat`, which lacks protection for the relocated dynamic table. No init environment change is required. The actual service has AT_SECURE=1: Android15 ignores LD_PRELOAD, so that approach was rejected. The selected ELF has the shim as its first DT_NEEDED dependency before libc; the shim exports ioctl@@LIBC. Existing vendor namespace permits /vendor/lib64. SELinux mapping/readlink behavior has not been tested inside the actual service.

## Actual supported scope

Only a verified `/dev/xiaomi-touch` fd and unsized legacy T commands are adapted. Primary id0, mode14 doubletap and21 singletap map to native modes1 and0. SET validates boolean values. GET returns the native result in the first legacy buffer word. Other legacy modes/commands on this fd return EOPNOTSUPP, other ids or invalid booleans EINVAL. Identity-read failure fails closed and preserves its errno. Other device fds and native commands are forwarded unchanged through bionic syscall. Buffer parsing assumes the audited official HAL's valid local buffers; arbitrary invalid non-null pointers are not safely probed. No modes are fabricated as successful no-ops. Underlying native setter's pre-existing callback-error handling is unchanged.

This is a partial touch adaptation, NOT complete HAL compatibility. Do not mark gaming, report rate, grip, FOD, nonui, reset/default/min/max as supported. No target kernel rebuild is necessary for this userspace experiment; the earlier kernel source patch remains separate and unapplied.

## Verification and reproduction

From WSL, run:

```
cd <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/hal-audit
sh reproduce_binary.sh
```

Requires local clang21, lld, cc, Python3, llvm-readelf, qemu-aarch64, locally extracted patchelf and the read-only copied handset Android linker (already present). It performs no phone operations.

Observed tests:

- Host mocked actual shim: exit0, correct translation/GET/unsupported/id/value/fd scope/native forwarding/error propagation.
- Original kernel-function harness: fails first legacy SET decoding assertion as expected; patched source-function harness exit0.
- Actual Android linker64 under QEMU with mock syscall/readlink: translated request test exit0. This is Android loader execution, not actual touchscreen execution.
- Same QEMU probe with moved unprotected dynamic table: maps rw-p, expected exit72.
- Same QEMU probe with added second RELRO: maps r--p, exit0; translation remains correct.
- ELF verifier exit0: original code, PLT, Android packed RELA/RELR, PLT relocations, version tables and original GOT/arrays remain byte-identical. PT_LOAD alignment and no W+X checks pass. Original RELRO is unchanged; dedicated second RELRO protects only new metadata0x10000..0x12000. Header insertion uses checked unused range0x388..0x3c0, not code. AOSP Android15 linker_phdr.cpp1130 loops all RELRO headers.
- `touchservice-exact-delta.json` reconstructs the selected service byte-for-byte with SHA256 preconditions. `binary-adaptation-evidence.json` supplies hashes and scope.

The QEMU environment lacks the phone's generated namespace config and prints a configuration warning; native vendor namespace compatibility is separately based on the read-only captured ld.config.txt. No actual HAL process, authentication, boot or SELinux runtime acceptance was performed.

## Firmware and fingerprint findings

All four named Goodix firmware/config files extracted from official EROFS and Pixel ext4 vendor images match byte-for-byte. Firmware header PID9916R at offset17 and version00800294 match the read-only handset observation. The matched source maps compatible9916S by substring9916 to BerlinD; R/S naming alone is not a firmware mismatch. This is static evidence, not a touch-driver runtime acceptance.

Official fingerprint dependency chain is fingerprint.goodix.so -> libgf_hal.so. Its core ioctl numbers match new gf_spi.h, including INIT80016700, reset6702, IRQ6703/6704, SPI40046705/6706, power6707/6708, chip-info4008670d. However official gf_hal_send_key_event uses40086709 (libgf_hal.asm address2c2d8); stock goodix_3626 implements it, while the supplied6.6 goodix_tee source compiles out SUPPORT_NAV_EVENT and the binary has no key-event branch. Fingerprint navigation is an identified gap. TEE transport, authentication, power and netlink behavior remain unvalidated. Do not apply a speculative fingerprint binary patch.

Keep all originals, source snapshots, disassemblies, tests and intermediate artifacts for review. No files need cleanup.

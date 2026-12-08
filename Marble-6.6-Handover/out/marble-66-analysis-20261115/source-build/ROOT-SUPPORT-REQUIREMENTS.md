# Main-kernel build requirements — user update 2026-11-15

The rebuilt Marble Android 15 / Linux 6.6 main kernel must include:

- SukiSU Ultra
- SuSFS kernel support
- KPM support

These are required source-build features, not claims about the currently reused
PixelOS donor kernel. Existing candidate-v1/v2/v3 and the staged touch-service
compatibility candidate do not satisfy these additions merely by packaging a
manager APK or adding configuration text.

Integration gates:

1. Pin official upstream commits for SukiSU Ultra, its supported SuSFS branch,
   and the KPM implementation referenced by that SukiSU version. Read setup
   scripts before applying their changes; do not execute remote pipe-to-shell.
2. Review patch applicability to exact donor commit
   225ffe72c6f3d2a285bb682b33157d9b85daf52b and android15-6.6, including existing
   CFI, shadow-call-stack, module-version and signing settings.
3. Resolve source conflicts explicitly; inspect effective generated .config,
   build logs, final kernel symbols and required KPM postprocessing. A requested
   Kconfig fragment alone is not evidence that a feature was compiled in.
4. Rebuild required modules against the resulting kernel. Compare symbol CRCs
   and export availability before reusing any signed donor module.
5. Repack boot from the newly built kernel, update AVB descriptors and the full
   candidate manifest, then repeat offline checks. Preserve official generic
   ramdisk, storage/encryption configuration and validated board DT selection.
6. Do not flash, reboot, install software on the phone, change its hiding setup,
   or claim root/hiding/KPM runtime functionality from offline tests alone.

Model allocation requested by user: Luna for downloads/inventories, Sol for
routine build/image integration, Astra only for difficult driver/ABI work.

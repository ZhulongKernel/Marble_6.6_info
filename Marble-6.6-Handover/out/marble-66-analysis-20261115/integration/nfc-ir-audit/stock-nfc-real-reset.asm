
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ir-audit/stock/lib64/nfc_nci.nqx.default.hw.v1.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000047248 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType>:
   47248: d503233f     	paciasp
   4724c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
   47250: a90157f6     	stp	x22, x21, [sp, #0x10]
   47254: a9024ff4     	stp	x20, x19, [sp, #0x20]
   47258: 910003fd     	mov	x29, sp
   4725c: b0000088     	adrp	x8, 0x58000
   47260: f945fd08     	ldr	x8, [x8, #0xbf8]
   47264: b0000096     	adrp	x22, 0x58000
   47268: aa0203f4     	mov	x20, x2
   4726c: aa0103f5     	mov	x21, x1
   47270: 39400108     	ldrb	w8, [x8]
   47274: f945f6d6     	ldr	x22, [x22, #0xbe8]
   47278: aa0003f3     	mov	x19, x0
   4727c: 350002c8     	cbnz	w8, 0x472d4 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x8c>
   47280: 394012c8     	ldrb	w8, [x22, #0x4]
   47284: 71000d1f     	cmp	w8, #0x3
   47288: 54000262     	b.hs	0x472d4 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x8c>
   4728c: b40003b5     	cbz	x21, 0x47300 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0xb8>
   47290: 529d2021     	mov	w1, #0xe901             // =59649
   47294: 72a80081     	movk	w1, #0x4004, lsl #16
   47298: 2a1503e0     	mov	w0, w21
   4729c: aa1403e2     	mov	x2, x20
   472a0: 9400421c     	bl	0x57b10 <ioctl@plt>
   472a4: 2a0003f5     	mov	w21, w0
   472a8: 37f80300     	tbnz	w0, #0x1f, 0x47308 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0xc0>
   472ac: 350005b5     	cbnz	w21, 0x47360 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x118>
   472b0: f1000a9f     	cmp	x20, #0x2
   472b4: 54000060     	b.eq	0x472c0 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x78>
   472b8: f100129f     	cmp	x20, #0x4
   472bc: 54000441     	b.ne	0x47344 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0xfc>
   472c0: d0fffe60     	adrp	x0, 0x15000
   472c4: b0fffe61     	adrp	x1, 0x14000
   472c8: 913fa800     	add	x0, x0, #0xfea
   472cc: 91013821     	add	x1, x1, #0x4e
   472d0: 14000022     	b	0x47358 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x110>
   472d4: b0000088     	adrp	x8, 0x58000
   472d8: f946d508     	ldr	x8, [x8, #0xda8]
   472dc: 90fffe42     	adrp	x2, 0xf000
   472e0: d0fffe63     	adrp	x3, 0x15000
   472e4: 9127a442     	add	x2, x2, #0x9e9
   472e8: f9400101     	ldr	x1, [x8]
   472ec: 911f8063     	add	x3, x3, #0x7e0
   472f0: 52800060     	mov	w0, #0x3                // =3
   472f4: aa1403e4     	mov	x4, x20
   472f8: 94003eaa     	bl	0x56da0 <__android_log_print@plt>
   472fc: b5fffcb5     	cbnz	x21, 0x47290 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x48>
   47300: 12800015     	mov	w21, #-0x1              // =-1
   47304: 14000017     	b	0x47360 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x118>
   47308: 394012c8     	ldrb	w8, [x22, #0x4]
   4730c: 340002a8     	cbz	w8, 0x47360 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x118>
   47310: b0000088     	adrp	x8, 0x58000
   47314: f946d508     	ldr	x8, [x8, #0xda8]
   47318: f9400113     	ldr	x19, [x8]
   4731c: 94003f59     	bl	0x57080 <__errno@plt>
   47320: b9400004     	ldr	w4, [x0]
   47324: b0fffe62     	adrp	x2, 0x14000
   47328: d0fffe63     	adrp	x3, 0x15000
   4732c: 9137a442     	add	x2, x2, #0xde9
   47330: 911f8063     	add	x3, x3, #0x7e0
   47334: 528000c0     	mov	w0, #0x6                // =6
   47338: aa1303e1     	mov	x1, x19
   4733c: 94003e99     	bl	0x56da0 <__android_log_print@plt>
   47340: 14000008     	b	0x47360 <_ZN16NfccI2cTransport9NfccResetEPv13NfccResetType+0x118>
   47344: d0fffe60     	adrp	x0, 0x15000
   47348: d0fffe61     	adrp	x1, 0x15000
   4734c: 3900227f     	strb	wzr, [x19, #0x8]
   47350: 913fa800     	add	x0, x0, #0xfea
   47354: 91333c21     	add	x1, x1, #0xccf
   47358: 94003f9a     	bl	0x571c0 <__system_property_set@plt>
   4735c: 2a1f03f5     	mov	w21, wzr
   47360: 2a1503e0     	mov	w0, w21
   47364: a9424ff4     	ldp	x20, x19, [sp, #0x20]
   47368: a94157f6     	ldp	x22, x21, [sp, #0x10]
   4736c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
   47370: d50323bf     	autiasp
   47374: d65f03c0     	ret

0000000000047378 <_ZN16NfccI2cTransport8EseResetEPv12EseResetType>:
   47378: d503233f     	paciasp
   4737c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
   47380: f9000bf5     	str	x21, [sp, #0x10]
   47384: a9024ff4     	stp	x20, x19, [sp, #0x20]
   47388: 910003fd     	mov	x29, sp
   4738c: b0000088     	adrp	x8, 0x58000
   47390: f945fd08     	ldr	x8, [x8, #0xbf8]
   47394: b0000095     	adrp	x21, 0x58000
   47398: aa0203f3     	mov	x19, x2
   4739c: aa0103f4     	mov	x20, x1
   473a0: 39400108     	ldrb	w8, [x8]
   473a4: f945f6b5     	ldr	x21, [x21, #0xbe8]
   473a8: 35000368     	cbnz	w8, 0x47414 <_ZN16NfccI2cTransport8EseResetEPv12EseResetType+0x9c>
   473ac: 394012a8     	ldrb	w8, [x21, #0x4]
   473b0: 71000d1f     	cmp	w8, #0x3
   473b4: 54000302     	b.hs	0x47414 <_ZN16NfccI2cTransport8EseResetEPv12EseResetType+0x9c>
   473b8: b4000454     	cbz	x20, 0x47440 <_ZN16NfccI2cTransport8EseResetEPv12EseResetType+0xc8>
   473bc: 529d2041     	mov	w1, #0xe902             // =59650
   473c0: 72a80081     	movk	w1, #0x4004, lsl #16
   473c4: 2a1403e0     	mov	w0, w20
   473c8: aa1303e2     	mov	x2, x19
   473cc: 940041d1     	bl	0x57b10 <ioctl@plt>
   473d0: 2a0003f3     	mov	w19, w0
   473d4: 36f80380     	tbz	w0, #0x1f, 0x47444 <_ZN16NfccI2cTransport8EseResetEPv12EseResetType+0xcc>
   473d8: 394012a8     	ldrb	w8, [x21, #0x4]
   473dc: 34000348     	cbz	w8, 0x47444 <_ZN16NfccI2cTransport8EseResetEPv12EseResetType+0xcc>
   473e0: b0000088     	adrp	x8, 0x58000
   473e4: f946d508     	ldr	x8, [x8, #0xda8]
   473e8: f9400114     	ldr	x20, [x8]
   473ec: 94003f25     	bl	0x57080 <__errno@plt>
   473f0: b9400004     	ldr	w4, [x0]
   473f4: b0fffe62     	adrp	x2, 0x14000
   473f8: d0fffe43     	adrp	x3, 0x11000
   473fc: 9137a442     	add	x2, x2, #0xde9
   47400: 911fdc63     	add	x3, x3, #0x7f7
   47404: 528000c0     	mov	w0, #0x6                // =6
   47408: aa1403e1     	mov	x1, x20
   4740c: 94003e65     	bl	0x56da0 <__android_log_print@plt>
   47410: 1400000d     	b	0x47444 <_ZN16NfccI2cTransport8EseResetEPv12EseResetType+0xcc>
   47414: b0000088     	adrp	x8, 0x58000
   47418: f946d508     	ldr	x8, [x8, #0xda8]
   4741c: f0fffe62     	adrp	x2, 0x16000
   47420: d0fffe43     	adrp	x3, 0x11000
   47424: 91166042     	add	x2, x2, #0x598
   47428: f9400101     	ldr	x1, [x8]
   4742c: 911fdc63     	add	x3, x3, #0x7f7
   47430: 52800060     	mov	w0, #0x3                // =3
   47434: aa1303e4     	mov	x4, x19
   47438: 94003e5a     	bl	0x56da0 <__android_log_print@plt>
   4743c: b5fffc14     	cbnz	x20, 0x473bc <_ZN16NfccI2cTransport8EseResetEPv12EseResetType+0x44>
   47440: 12800013     	mov	w19, #-0x1              // =-1
   47444: 2a1303e0     	mov	w0, w19
   47448: a9424ff4     	ldp	x20, x19, [sp, #0x20]
   4744c: f9400bf5     	ldr	x21, [sp, #0x10]
   47450: a8c37bfd     	ldp	x29, x30, [sp], #0x30
   47454: d50323bf     	autiasp
   47458: d65f03c0     	ret

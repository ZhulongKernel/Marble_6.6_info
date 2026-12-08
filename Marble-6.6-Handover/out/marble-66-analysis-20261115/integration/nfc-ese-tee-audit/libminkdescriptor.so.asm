
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/lib64/libminkdescriptor.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000004000 <.text>:
    4000: d503245f     	bti	c
    4004: b0000020     	adrp	x0, 0x9000
    4008: 91000000     	add	x0, x0, #0x0
    400c: 140012ad     	b	0x8ac0 <__cxa_finalize@plt>
    4010: d503245f     	bti	c
    4014: d65f03c0     	ret
    4018: d503245f     	bti	c
    401c: 17fffffd     	b	0x4010 <.text+0x10>
    4020: d503233f     	paciasp
    4024: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    4028: 910003fd     	mov	x29, sp
    402c: b40000e0     	cbz	x0, 0x4048 <.text+0x48>
    4030: 39400008     	ldrb	w8, [x0]
    4034: 7100151f     	cmp	w8, #0x5
    4038: 54000083     	b.lo	0x4048 <.text+0x48>
    403c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    4040: d50323bf     	autiasp
    4044: d65f03c0     	ret
    4048: 52800040     	mov	w0, #0x2                // =2
    404c: 940012a1     	bl	0x8ad0 <abort@plt>
    4050: d503245f     	bti	c
    4054: aa0003e2     	mov	x2, x0
    4058: 52800080     	mov	w0, #0x4                // =4
    405c: 52820001     	mov	w1, #0x1000             // =4096
    4060: 140012a0     	b	0x8ae0 <MinkDescriptor_getRootEnv@plt>
    4064: d503245f     	bti	c
    4068: 1400129e     	b	0x8ae0 <MinkDescriptor_getRootEnv@plt>
    406c: d503233f     	paciasp
    4070: d104c3ff     	sub	sp, sp, #0x130
    4074: a90d7bfd     	stp	x29, x30, [sp, #0xd0]
    4078: a90e6ffc     	stp	x28, x27, [sp, #0xe0]
    407c: a90f67fa     	stp	x26, x25, [sp, #0xf0]
    4080: a9105ff8     	stp	x24, x23, [sp, #0x100]
    4084: a91157f6     	stp	x22, x21, [sp, #0x110]
    4088: a9124ff4     	stp	x20, x19, [sp, #0x120]
    408c: 910343fd     	add	x29, sp, #0xd0
    4090: d53bd05a     	mrs	x26, TPIDR_EL0
    4094: f9401748     	ldr	x8, [x26, #0x28]
    4098: aa0003f3     	mov	x19, x0
    409c: 910023e2     	add	x2, sp, #0x8
    40a0: 52800080     	mov	w0, #0x4                // =4
    40a4: 52820001     	mov	w1, #0x1000             // =4096
    40a8: f81e83a8     	stur	x8, [x29, #-0x18]
    40ac: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    40b0: 9400128c     	bl	0x8ae0 <MinkDescriptor_getRootEnv@plt>
    40b4: 34000120     	cbz	w0, 0x40d8 <.text+0xd8>
    40b8: d0ffffe1     	adrp	x1, 0x2000
    40bc: d0ffffe2     	adrp	x2, 0x2000
    40c0: 9129b421     	add	x1, x1, #0xa6d
    40c4: 912bfc42     	add	x2, x2, #0xaff
    40c8: 528000c0     	mov	w0, #0x6                // =6
    40cc: 52800023     	mov	w3, #0x1                // =1
    40d0: 94001288     	bl	0x8af0 <__android_log_print@plt>
    40d4: 140000ab     	b	0x4380 <.text+0x380>
    40d8: d29ef9f7     	mov	x23, #0xf7cf            // =63439
    40dc: f2bc6a77     	movk	x23, #0xe353, lsl #16
    40e0: f2d374b7     	movk	x23, #0x9ba5, lsl #32
    40e4: aa1f03f6     	mov	x22, xzr
    40e8: aa1f03f4     	mov	x20, xzr
    40ec: 9100c3e8     	add	x8, sp, #0x30
    40f0: 6f00e400     	movi	v0.2d, #0000000000000000
    40f4: f2e41897     	movk	x23, #0x20c4, lsl #48
    40f8: f9005bff     	str	xzr, [sp, #0xb0]
    40fc: a901ffff     	stp	xzr, xzr, [sp, #0x18]
    4100: f90017ff     	str	xzr, [sp, #0x28]
    4104: ad030100     	stp	q0, q0, [x8, #0x60]
    4108: ad0383e0     	stp	q0, q0, [sp, #0x70]
    410c: ad0283e0     	stp	q0, q0, [sp, #0x50]
    4110: ad0183e0     	stp	q0, q0, [sp, #0x30]
    4114: b14006d5     	adds	x21, x22, #0x1, lsl #12 // =0x1000
    4118: 54001522     	b.hs	0x43bc <.text+0x3bc>
    411c: aa1403e0     	mov	x0, x20
    4120: 94001278     	bl	0x8b00 <free@plt>
    4124: 52800020     	mov	w0, #0x1                // =1
    4128: aa1503e1     	mov	x1, x21
    412c: 94001279     	bl	0x8b10 <calloc@plt>
    4130: b4000f60     	cbz	x0, 0x431c <.text+0x31c>
    4134: aa0003f4     	mov	x20, x0
    4138: 9100c3e0     	add	x0, sp, #0x30
    413c: aa1403e1     	mov	x1, x20
    4140: aa1503e2     	mov	x2, x21
    4144: 94001277     	bl	0x8b20 <QCBOREncode_Init@plt>
    4148: 9100c3e0     	add	x0, sp, #0x30
    414c: 92f00002     	mov	x2, #0x7fffffffffffffff // =9223372036854775807
    4150: 92800003     	mov	x3, #-0x1               // =-1
    4154: aa1f03e1     	mov	x1, xzr
    4158: 2a1f03e4     	mov	w4, wzr
    415c: 94001275     	bl	0x8b30 <QCBOREncode_OpenMap_3@plt>
    4160: 94001278     	bl	0x8b40 <getuid@plt>
    4164: 2a0003e4     	mov	w4, w0
    4168: 9100c3e0     	add	x0, sp, #0x30
    416c: 52800022     	mov	w2, #0x1                // =1
    4170: 92800003     	mov	x3, #-0x1               // =-1
    4174: aa1f03e1     	mov	x1, xzr
    4178: 94001276     	bl	0x8b50 <QCBOREncode_AddInt64_3@plt>
    417c: 94001279     	bl	0x8b60 <_ZNSt3__16chrono12system_clock3nowEv@plt>
    4180: 9b577c08     	smulh	x8, x0, x23
    4184: 9347fd09     	asr	x9, x8, #7
    4188: 8b48fd24     	add	x4, x9, x8, lsr #63
    418c: 9100c3e0     	add	x0, sp, #0x30
    4190: 528000c2     	mov	w2, #0x6                // =6
    4194: 92800003     	mov	x3, #-0x1               // =-1
    4198: aa1f03e1     	mov	x1, xzr
    419c: 9400126d     	bl	0x8b50 <QCBOREncode_AddInt64_3@plt>
    41a0: 9100c3e0     	add	x0, sp, #0x30
    41a4: 94001273     	bl	0x8b70 <QCBOREncode_CloseArray@plt>
    41a8: 9100c3e0     	add	x0, sp, #0x30
    41ac: 910063e1     	add	x1, sp, #0x18
    41b0: 94001274     	bl	0x8b80 <QCBOREncode_Finish2@plt>
    41b4: 7100041f     	cmp	w0, #0x1
    41b8: 914006d6     	add	x22, x22, #0x1, lsl #12 // =0x1000
    41bc: 54fffac0     	b.eq	0x4114 <.text+0x114>
    41c0: f94013f9     	ldr	x25, [sp, #0x20]
    41c4: 52800300     	mov	w0, #0x18               // =24
    41c8: 94001272     	bl	0x8b90 <_Znwm@plt>
    41cc: 52800028     	mov	w8, #0x1                // =1
    41d0: aa0003f5     	mov	x21, x0
    41d4: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    41d8: f900001f     	str	xzr, [x0]
    41dc: b9000008     	str	w8, [x0]
    41e0: aa1903e0     	mov	x0, x25
    41e4: 9400126f     	bl	0x8ba0 <_Znam@plt>
    41e8: aa1403e1     	mov	x1, x20
    41ec: aa1903e2     	mov	x2, x25
    41f0: aa0003f6     	mov	x22, x0
    41f4: f9000ab9     	str	x25, [x21, #0x10]
    41f8: 9400126e     	bl	0x8bb0 <memcpy@plt>
    41fc: f90006b6     	str	x22, [x21, #0x8]
    4200: a940dff6     	ldp	x22, x23, [sp, #0x8]
    4204: 9000002a     	adrp	x10, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    4208: 9100c3e8     	add	x8, sp, #0x30
    420c: 9129e14a     	add	x10, x10, #0xa78
    4210: 9100411c     	add	x28, x8, #0x10
    4214: cb0a02c8     	sub	x8, x22, x10
    4218: 90000029     	adrp	x9, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    421c: 93c80d1b     	ror	x27, x8, #0x3
    4220: 912a0129     	add	x9, x9, #0xa80
    4224: f1000f7f     	cmp	x27, #0x3
    4228: a9047fff     	stp	xzr, xzr, [sp, #0x40]
    422c: a90357e9     	stp	x9, x21, [sp, #0x30]
    4230: 54000d82     	b.hs	0x43e0 <.text+0x3e0>
    4234: 9100c3e2     	add	x2, sp, #0x30
    4238: 52800041     	mov	w1, #0x2                // =2
    423c: 52822003     	mov	w3, #0x1100             // =4352
    4240: aa1703e0     	mov	x0, x23
    4244: d63f02c0     	blr	x22
    4248: 3dc00380     	ldr	q0, [x28]
    424c: 7100081f     	cmp	w0, #0x2
    4250: 3d800260     	str	q0, [x19]
    4254: 54000080     	b.eq	0x4264 <.text+0x264>
    4258: 2a0003f8     	mov	w24, w0
    425c: 3101701f     	cmn	w0, #0x5c
    4260: 54000361     	b.ne	0x42cc <.text+0x2cc>
    4264: d0ffffe1     	adrp	x1, 0x2000
    4268: d0ffffe2     	adrp	x2, 0x2000
    426c: 9129b421     	add	x1, x1, #0xa6d
    4270: 9125f442     	add	x2, x2, #0x97d
    4274: 52800060     	mov	w0, #0x3                // =3
    4278: 9400121e     	bl	0x8af0 <__android_log_print@plt>
    427c: f1000f7f     	cmp	x27, #0x3
    4280: a9007f9f     	stp	xzr, xzr, [x28]
    4284: a90367f4     	stp	x20, x25, [sp, #0x30]
    4288: 54000c82     	b.hs	0x4418 <.text+0x418>
    428c: 9100c3e2     	add	x2, sp, #0x30
    4290: 52800021     	mov	w1, #0x1                // =1
    4294: 52820023     	mov	w3, #0x1001             // =4097
    4298: aa1703e0     	mov	x0, x23
    429c: d63f02c0     	blr	x22
    42a0: 3dc00380     	ldr	q0, [x28]
    42a4: 2a0003f8     	mov	w24, w0
    42a8: 3d800260     	str	q0, [x19]
    42ac: 34000100     	cbz	w0, 0x42cc <.text+0x2cc>
    42b0: d0ffffe1     	adrp	x1, 0x2000
    42b4: d0ffffe2     	adrp	x2, 0x2000
    42b8: 9129b421     	add	x1, x1, #0xa6d
    42bc: 91374842     	add	x2, x2, #0xdd2
    42c0: 528000c0     	mov	w0, #0x6                // =6
    42c4: 2a1803e3     	mov	w3, w24
    42c8: 9400120a     	bl	0x8af0 <__android_log_print@plt>
    42cc: aa1403e0     	mov	x0, x20
    42d0: 9400120c     	bl	0x8b00 <free@plt>
    42d4: f1000f7f     	cmp	x27, #0x3
    42d8: 54000922     	b.hs	0x43fc <.text+0x3fc>
    42dc: 529fffe1     	mov	w1, #0xffff             // =65535
    42e0: aa1703e0     	mov	x0, x23
    42e4: aa1f03e2     	mov	x2, xzr
    42e8: 2a1f03e3     	mov	w3, wzr
    42ec: d63f02c0     	blr	x22
    42f0: 885ffea8     	ldaxr	w8, [x21]
    42f4: 71000508     	subs	w8, w8, #0x1
    42f8: 8809fea8     	stlxr	w9, w8, [x21]
    42fc: 35ffffa9     	cbnz	w9, 0x42f0 <.text+0x2f0>
    4300: 54000421     	b.ne	0x4384 <.text+0x384>
    4304: f94006a0     	ldr	x0, [x21, #0x8]
    4308: b4000040     	cbz	x0, 0x4310 <.text+0x310>
    430c: 9400122d     	bl	0x8bc0 <_ZdaPv@plt>
    4310: aa1503e0     	mov	x0, x21
    4314: 9400122f     	bl	0x8bd0 <_ZdlPv@plt>
    4318: 1400001b     	b	0x4384 <.text+0x384>
    431c: d0fffff3     	adrp	x19, 0x2000
    4320: 9129b673     	add	x19, x19, #0xa6d
    4324: d0ffffe2     	adrp	x2, 0x2000
    4328: 91308c42     	add	x2, x2, #0xc23
    432c: 528000c0     	mov	w0, #0x6                // =6
    4330: aa1303e1     	mov	x1, x19
    4334: aa1503e3     	mov	x3, x21
    4338: 940011ee     	bl	0x8af0 <__android_log_print@plt>
    433c: d0ffffe2     	adrp	x2, 0x2000
    4340: 91300042     	add	x2, x2, #0xc00
    4344: 528000c0     	mov	w0, #0x6                // =6
    4348: aa1303e1     	mov	x1, x19
    434c: 940011e9     	bl	0x8af0 <__android_log_print@plt>
    4350: a940d3f3     	ldp	x19, x20, [sp, #0x8]
    4354: 90000028     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    4358: 9129e108     	add	x8, x8, #0xa78
    435c: cb080268     	sub	x8, x19, x8
    4360: 93c80d08     	ror	x8, x8, #0x3
    4364: f1000d1f     	cmp	x8, #0x3
    4368: 540002e2     	b.hs	0x43c4 <.text+0x3c4>
    436c: 529fffe1     	mov	w1, #0xffff             // =65535
    4370: aa1403e0     	mov	x0, x20
    4374: aa1f03e2     	mov	x2, xzr
    4378: 2a1f03e3     	mov	w3, wzr
    437c: d63f0260     	blr	x19
    4380: 12800018     	mov	w24, #-0x1              // =-1
    4384: f9401748     	ldr	x8, [x26, #0x28]
    4388: f85e83a9     	ldur	x9, [x29, #-0x18]
    438c: eb09011f     	cmp	x8, x9
    4390: 54000521     	b.ne	0x4434 <.text+0x434>
    4394: 2a1803e0     	mov	w0, w24
    4398: a9524ff4     	ldp	x20, x19, [sp, #0x120]
    439c: a95157f6     	ldp	x22, x21, [sp, #0x110]
    43a0: a9505ff8     	ldp	x24, x23, [sp, #0x100]
    43a4: a94f67fa     	ldp	x26, x25, [sp, #0xf0]
    43a8: a94e6ffc     	ldp	x28, x27, [sp, #0xe0]
    43ac: a94d7bfd     	ldp	x29, x30, [sp, #0xd0]
    43b0: 9104c3ff     	add	sp, sp, #0x130
    43b4: d50323bf     	autiasp
    43b8: d65f03c0     	ret
    43bc: 2a1f03e0     	mov	w0, wzr
    43c0: 940011c4     	bl	0x8ad0 <abort@plt>
    43c4: d2955a80     	mov	x0, #0xaad4             // =43732
    43c8: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    43cc: f2c518a0     	movk	x0, #0x28c5, lsl #32
    43d0: f2e4cac0     	movk	x0, #0x2656, lsl #48
    43d4: aa1303e1     	mov	x1, x19
    43d8: 94001202     	bl	0x8be0 <__cfi_slowpath@plt>
    43dc: 17ffffe4     	b	0x436c <.text+0x36c>
    43e0: d2955a80     	mov	x0, #0xaad4             // =43732
    43e4: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    43e8: f2c518a0     	movk	x0, #0x28c5, lsl #32
    43ec: f2e4cac0     	movk	x0, #0x2656, lsl #48
    43f0: aa1603e1     	mov	x1, x22
    43f4: 940011fb     	bl	0x8be0 <__cfi_slowpath@plt>
    43f8: 17ffff8f     	b	0x4234 <.text+0x234>
    43fc: d2955a80     	mov	x0, #0xaad4             // =43732
    4400: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    4404: f2c518a0     	movk	x0, #0x28c5, lsl #32
    4408: f2e4cac0     	movk	x0, #0x2656, lsl #48
    440c: aa1603e1     	mov	x1, x22
    4410: 940011f4     	bl	0x8be0 <__cfi_slowpath@plt>
    4414: 17ffffb2     	b	0x42dc <.text+0x2dc>
    4418: d2955a80     	mov	x0, #0xaad4             // =43732
    441c: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    4420: f2c518a0     	movk	x0, #0x28c5, lsl #32
    4424: f2e4cac0     	movk	x0, #0x2656, lsl #48
    4428: aa1603e1     	mov	x1, x22
    442c: 940011ed     	bl	0x8be0 <__cfi_slowpath@plt>
    4430: 17ffff97     	b	0x428c <.text+0x28c>
    4434: 940011ef     	bl	0x8bf0 <__stack_chk_fail@plt>
    4438: d503233f     	paciasp
    443c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    4440: f9000bf5     	str	x21, [sp, #0x10]
    4444: a9024ff4     	stp	x20, x19, [sp, #0x20]
    4448: 910003fd     	mov	x29, sp
    444c: 2a0003f4     	mov	w20, w0
    4450: 37f801e0     	tbnz	w0, #0x1f, 0x448c <.text+0x48c>
    4454: aa0103f3     	mov	x19, x1
    4458: b40001a1     	cbz	x1, 0x448c <.text+0x48c>
    445c: 52800020     	mov	w0, #0x1                // =1
    4460: 52800181     	mov	w1, #0xc                // =12
    4464: 52800035     	mov	w21, #0x1               // =1
    4468: 940011aa     	bl	0x8b10 <calloc@plt>
    446c: b4000220     	cbz	x0, 0x44b0 <.text+0x4b0>
    4470: 90000029     	adrp	x9, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    4474: aa0003e8     	mov	x8, x0
    4478: 2a1f03e0     	mov	w0, wzr
    447c: 912a2129     	add	x9, x9, #0xa88
    4480: b9000115     	str	w21, [x8]
    4484: b9000914     	str	w20, [x8, #0x8]
    4488: 14000012     	b	0x44d0 <.text+0x4d0>
    448c: d0ffffe1     	adrp	x1, 0x2000
    4490: d0ffffe2     	adrp	x2, 0x2000
    4494: 9129b421     	add	x1, x1, #0xa6d
    4498: 91206442     	add	x2, x2, #0x819
    449c: 528000c0     	mov	w0, #0x6                // =6
    44a0: 2a1403e3     	mov	w3, w20
    44a4: 94001193     	bl	0x8af0 <__android_log_print@plt>
    44a8: 52800020     	mov	w0, #0x1                // =1
    44ac: 1400000a     	b	0x44d4 <.text+0x4d4>
    44b0: d0ffffe2     	adrp	x2, 0x2000
    44b4: 91293442     	add	x2, x2, #0xa4d
    44b8: 528000c0     	mov	w0, #0x6                // =6
    44bc: aa1f03e1     	mov	x1, xzr
    44c0: 9400118c     	bl	0x8af0 <__android_log_print@plt>
    44c4: aa1f03e9     	mov	x9, xzr
    44c8: aa1f03e8     	mov	x8, xzr
    44cc: 12800c00     	mov	w0, #-0x61              // =-97
    44d0: a9002269     	stp	x9, x8, [x19]
    44d4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    44d8: f9400bf5     	ldr	x21, [sp, #0x10]
    44dc: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    44e0: d50323bf     	autiasp
    44e4: d65f03c0     	ret
		...

0000000000005000 <__cfi_check>:
    5000: d503245f     	bti	c
    5004: d29156e8     	mov	x8, #0x8ab7             // =35511
    5008: f2b257c8     	movk	x8, #0x92be, lsl #16
    500c: f2d49aa8     	movk	x8, #0xa4d5, lsl #32
    5010: f2ffbae8     	movk	x8, #0xfdd7, lsl #48
    5014: eb08001f     	cmp	x0, x8
    5018: 5400038c     	b.gt	0x5088 <__cfi_check+0x88>
    501c: d2872d28     	mov	x8, #0x3969             // =14697
    5020: f2ac4388     	movk	x8, #0x621c, lsl #16
    5024: f2cf8768     	movk	x8, #0x7c3b, lsl #32
    5028: f2f75808     	movk	x8, #0xbac0, lsl #48
    502c: eb08001f     	cmp	x0, x8
    5030: 540006ac     	b.gt	0x5104 <__cfi_check+0x104>
    5034: d29ea7e8     	mov	x8, #0xf53f             // =62783
    5038: f2ad07e8     	movk	x8, #0x683f, lsl #16
    503c: f2cc55c8     	movk	x8, #0x62ae, lsl #32
    5040: f2f19668     	movk	x8, #0x8cb3, lsl #48
    5044: eb08001f     	cmp	x0, x8
    5048: 54000aac     	b.gt	0x519c <__cfi_check+0x19c>
    504c: d28c83e8     	mov	x8, #0x641f             // =25631
    5050: f2ad2d88     	movk	x8, #0x696c, lsl #16
    5054: f2cad3a8     	movk	x8, #0x569d, lsl #32
    5058: f2f03ae8     	movk	x8, #0x81d7, lsl #48
    505c: eb08001f     	cmp	x0, x8
    5060: 540012c0     	b.eq	0x52b8 <__cfi_check+0x2b8>
    5064: d28d60a8     	mov	x8, #0x6b05             // =27397
    5068: f2a42c48     	movk	x8, #0x2162, lsl #16
    506c: f2c23d68     	movk	x8, #0x11eb, lsl #32
    5070: f2f0d728     	movk	x8, #0x86b9, lsl #48
    5074: eb08001f     	cmp	x0, x8
    5078: 540010a1     	b.ne	0x528c <__cfi_check+0x28c>
    507c: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5080: 91290108     	add	x8, x8, #0xa40
    5084: 1400009e     	b	0x52fc <__cfi_check+0x2fc>
    5088: d284b828     	mov	x8, #0x25c1             // =9665
    508c: f2b268a8     	movk	x8, #0x9345, lsl #16
    5090: f2c94428     	movk	x8, #0x4a21, lsl #32
    5094: f2eb93e8     	movk	x8, #0x5c9f, lsl #48
    5098: eb08001f     	cmp	x0, x8
    509c: 5400056c     	b.gt	0x5148 <__cfi_check+0x148>
    50a0: d299b908     	mov	x8, #0xcdc8             // =52680
    50a4: f2b1ba08     	movk	x8, #0x8dd0, lsl #16
    50a8: f2dbac88     	movk	x8, #0xdd64, lsl #32
    50ac: f2e65648     	movk	x8, #0x32b2, lsl #48
    50b0: eb08001f     	cmp	x0, x8
    50b4: 5400092c     	b.gt	0x51d8 <__cfi_check+0x1d8>
    50b8: d2915708     	mov	x8, #0x8ab8             // =35512
    50bc: f2b257c8     	movk	x8, #0x92be, lsl #16
    50c0: f2d49aa8     	movk	x8, #0xa4d5, lsl #32
    50c4: f2ffbae8     	movk	x8, #0xfdd7, lsl #48
    50c8: eb08001f     	cmp	x0, x8
    50cc: 54000fc0     	b.eq	0x52c4 <__cfi_check+0x2c4>
    50d0: d2955a88     	mov	x8, #0xaad4             // =43732
    50d4: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    50d8: f2c518a8     	movk	x8, #0x28c5, lsl #32
    50dc: f2e4cac8     	movk	x8, #0x2656, lsl #48
    50e0: eb08001f     	cmp	x0, x8
    50e4: 54000d41     	b.ne	0x528c <__cfi_check+0x28c>
    50e8: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    50ec: 9129e108     	add	x8, x8, #0xa78
    50f0: cb080028     	sub	x8, x1, x8
    50f4: 93c80d08     	ror	x8, x8, #0x3
    50f8: f1000d1f     	cmp	x8, #0x3
    50fc: 54001043     	b.lo	0x5304 <__cfi_check+0x304>
    5100: 14000063     	b	0x528c <__cfi_check+0x28c>
    5104: d280d108     	mov	x8, #0x688              // =1672
    5108: f2b7d6e8     	movk	x8, #0xbeb7, lsl #16
    510c: f2cd3908     	movk	x8, #0x69c8, lsl #32
    5110: f2fce188     	movk	x8, #0xe70c, lsl #48
    5114: eb08001f     	cmp	x0, x8
    5118: 5400076c     	b.gt	0x5204 <__cfi_check+0x204>
    511c: d2872d48     	mov	x8, #0x396a             // =14698
    5120: f2ac4388     	movk	x8, #0x621c, lsl #16
    5124: f2cf8768     	movk	x8, #0x7c3b, lsl #32
    5128: f2f75808     	movk	x8, #0xbac0, lsl #48
    512c: eb08001f     	cmp	x0, x8
    5130: 54000bc0     	b.eq	0x52a8 <__cfi_check+0x2a8>
    5134: d29fe028     	mov	x8, #0xff01             // =65281
    5138: f2a2cb28     	movk	x8, #0x1659, lsl #16
    513c: f2d31168     	movk	x8, #0x988b, lsl #32
    5140: f2fa0ec8     	movk	x8, #0xd076, lsl #48
    5144: 1400003a     	b	0x522c <__cfi_check+0x22c>
    5148: d288af88     	mov	x8, #0x457c             // =17788
    514c: f2bf7148     	movk	x8, #0xfb8a, lsl #16
    5150: f2ceb388     	movk	x8, #0x759c, lsl #32
    5154: f2ee4d88     	movk	x8, #0x726c, lsl #48
    5158: eb08001f     	cmp	x0, x8
    515c: 5400074c     	b.gt	0x5244 <__cfi_check+0x244>
    5160: d284b848     	mov	x8, #0x25c2             // =9666
    5164: f2b268a8     	movk	x8, #0x9345, lsl #16
    5168: f2c94428     	movk	x8, #0x4a21, lsl #32
    516c: f2eb93e8     	movk	x8, #0x5c9f, lsl #48
    5170: eb08001f     	cmp	x0, x8
    5174: 54000ae0     	b.eq	0x52d0 <__cfi_check+0x2d0>
    5178: d2889b68     	mov	x8, #0x44db             // =17627
    517c: f2a65188     	movk	x8, #0x328c, lsl #16
    5180: f2cc62e8     	movk	x8, #0x6317, lsl #32
    5184: f2eddb28     	movk	x8, #0x6ed9, lsl #48
    5188: eb08001f     	cmp	x0, x8
    518c: 54000801     	b.ne	0x528c <__cfi_check+0x28c>
    5190: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5194: 91288108     	add	x8, x8, #0xa20
    5198: 14000039     	b	0x527c <__cfi_check+0x27c>
    519c: d29ea808     	mov	x8, #0xf540             // =62784
    51a0: f2ad07e8     	movk	x8, #0x683f, lsl #16
    51a4: f2cc55c8     	movk	x8, #0x62ae, lsl #32
    51a8: f2f19668     	movk	x8, #0x8cb3, lsl #48
    51ac: eb08001f     	cmp	x0, x8
    51b0: 54000960     	b.eq	0x52dc <__cfi_check+0x2dc>
    51b4: d28c4d88     	mov	x8, #0x626c             // =25196
    51b8: f2bf0f28     	movk	x8, #0xf879, lsl #16
    51bc: f2c16ce8     	movk	x8, #0xb67, lsl #32
    51c0: f2f5c288     	movk	x8, #0xae14, lsl #48
    51c4: eb08001f     	cmp	x0, x8
    51c8: 54000621     	b.ne	0x528c <__cfi_check+0x28c>
    51cc: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    51d0: 91296108     	add	x8, x8, #0xa58
    51d4: 1400004a     	b	0x52fc <__cfi_check+0x2fc>
    51d8: d299b928     	mov	x8, #0xcdc9             // =52681
    51dc: f2b1ba08     	movk	x8, #0x8dd0, lsl #16
    51e0: f2dbac88     	movk	x8, #0xdd64, lsl #32
    51e4: f2e65648     	movk	x8, #0x32b2, lsl #48
    51e8: eb08001f     	cmp	x0, x8
    51ec: 540007e0     	b.eq	0x52e8 <__cfi_check+0x2e8>
    51f0: d2863608     	mov	x8, #0x31b0             // =12720
    51f4: f2bba0c8     	movk	x8, #0xdd06, lsl #16
    51f8: f2d6de28     	movk	x8, #0xb6f1, lsl #32
    51fc: f2ea8028     	movk	x8, #0x5401, lsl #48
    5200: 1400000b     	b	0x522c <__cfi_check+0x22c>
    5204: d280d128     	mov	x8, #0x689              // =1673
    5208: f2b7d6e8     	movk	x8, #0xbeb7, lsl #16
    520c: f2cd3908     	movk	x8, #0x69c8, lsl #32
    5210: f2fce188     	movk	x8, #0xe70c, lsl #48
    5214: eb08001f     	cmp	x0, x8
    5218: 54000480     	b.eq	0x52a8 <__cfi_check+0x2a8>
    521c: d29a0908     	mov	x8, #0xd048             // =53320
    5220: f2b11d68     	movk	x8, #0x88eb, lsl #16
    5224: f2d743c8     	movk	x8, #0xba1e, lsl #32
    5228: f2ff4288     	movk	x8, #0xfa14, lsl #48
    522c: eb08001f     	cmp	x0, x8
    5230: 540002e1     	b.ne	0x528c <__cfi_check+0x28c>
    5234: 90000028     	adrp	x8, 0x9000
    5238: 91028108     	add	x8, x8, #0xa0
    523c: 91004108     	add	x8, x8, #0x10
    5240: 1400002f     	b	0x52fc <__cfi_check+0x2fc>
    5244: d288afa8     	mov	x8, #0x457d             // =17789
    5248: f2bf7148     	movk	x8, #0xfb8a, lsl #16
    524c: f2ceb388     	movk	x8, #0x759c, lsl #32
    5250: f2ee4d88     	movk	x8, #0x726c, lsl #48
    5254: eb08001f     	cmp	x0, x8
    5258: 540004e0     	b.eq	0x52f4 <__cfi_check+0x2f4>
    525c: d2944a68     	mov	x8, #0xa253             // =41555
    5260: f2ad5928     	movk	x8, #0x6ac9, lsl #16
    5264: f2c967a8     	movk	x8, #0x4b3d, lsl #32
    5268: f2eeeb48     	movk	x8, #0x775a, lsl #48
    526c: eb08001f     	cmp	x0, x8
    5270: 540000e1     	b.ne	0x528c <__cfi_check+0x28c>
    5274: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5278: 91292108     	add	x8, x8, #0xa48
    527c: cb080028     	sub	x8, x1, x8
    5280: 93c80d08     	ror	x8, x8, #0x3
    5284: f100091f     	cmp	x8, #0x2
    5288: 540003e3     	b.lo	0x5304 <__cfi_check+0x304>
    528c: d503233f     	paciasp
    5290: f81f0ffe     	str	x30, [sp, #-0x10]!
    5294: aa0203e0     	mov	x0, x2
    5298: 97fffb62     	bl	0x4020 <.text+0x20>
    529c: f84107fe     	ldr	x30, [sp], #0x10
    52a0: d50323bf     	autiasp
    52a4: d65f03c0     	ret
    52a8: 90000028     	adrp	x8, 0x9000
    52ac: 9101e108     	add	x8, x8, #0x78
    52b0: 91004108     	add	x8, x8, #0x10
    52b4: 14000012     	b	0x52fc <__cfi_check+0x2fc>
    52b8: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    52bc: 91298108     	add	x8, x8, #0xa60
    52c0: 1400000f     	b	0x52fc <__cfi_check+0x2fc>
    52c4: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    52c8: 9129a108     	add	x8, x8, #0xa68
    52cc: 1400000c     	b	0x52fc <__cfi_check+0x2fc>
    52d0: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    52d4: 9128c108     	add	x8, x8, #0xa30
    52d8: 14000009     	b	0x52fc <__cfi_check+0x2fc>
    52dc: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    52e0: 9128e108     	add	x8, x8, #0xa38
    52e4: 14000006     	b	0x52fc <__cfi_check+0x2fc>
    52e8: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    52ec: 912a4108     	add	x8, x8, #0xa90
    52f0: 14000003     	b	0x52fc <__cfi_check+0x2fc>
    52f4: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    52f8: 9129c108     	add	x8, x8, #0xa70
    52fc: eb08003f     	cmp	x1, x8
    5300: 54fffc61     	b.ne	0x528c <__cfi_check+0x28c>
    5304: d65f03c0     	ret
    5308: d503245f     	bti	c
    530c: 90000021     	adrp	x1, 0x9000
    5310: 90000020     	adrp	x0, 0x9000
    5314: f9418821     	ldr	x1, [x1, #0x310]
    5318: f9418c00     	ldr	x0, [x0, #0x318]
    531c: 90000028     	adrp	x8, 0x9000
    5320: 9101e108     	add	x8, x8, #0x78
    5324: 90000022     	adrp	x2, 0x9000
    5328: 91004108     	add	x8, x8, #0x10
    532c: 91000042     	add	x2, x2, #0x0
    5330: f9000028     	str	x8, [x1]
    5334: 14000e33     	b	0x8c00 <__cxa_atexit@plt>
    5338: d503233f     	paciasp
    533c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    5340: f9000bf3     	str	x19, [sp, #0x10]
    5344: 910003fd     	mov	x29, sp
    5348: aa0003f3     	mov	x19, x0
    534c: 94000e31     	bl	0x8c10 <_ZNSt9exceptionD2Ev@plt>
    5350: aa1303e0     	mov	x0, x19
    5354: f9400bf3     	ldr	x19, [sp, #0x10]
    5358: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    535c: d50323bf     	autiasp
    5360: 14000e1c     	b	0x8bd0 <_ZdlPv@plt>
    5364: d503245f     	bti	c
    5368: b0ffffe0     	adrp	x0, 0x2000
    536c: 911ff800     	add	x0, x0, #0x7fe
    5370: d65f03c0     	ret

0000000000005374 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi>:
    5374: d503233f     	paciasp
    5378: d10243ff     	sub	sp, sp, #0x90
    537c: a9037bfd     	stp	x29, x30, [sp, #0x30]
    5380: a9046ffc     	stp	x28, x27, [sp, #0x40]
    5384: a90567fa     	stp	x26, x25, [sp, #0x50]
    5388: a9065ff8     	stp	x24, x23, [sp, #0x60]
    538c: a90757f6     	stp	x22, x21, [sp, #0x70]
    5390: a9084ff4     	stp	x20, x19, [sp, #0x80]
    5394: 9100c3fd     	add	x29, sp, #0x30
    5398: d53bd059     	mrs	x25, TPIDR_EL0
    539c: f9401728     	ldr	x8, [x25, #0x28]
    53a0: f81f83a8     	stur	x8, [x29, #-0x8]
    53a4: b40002e3     	cbz	x3, 0x5400 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x8c>
    53a8: 91016015     	add	x21, x0, #0x58
    53ac: aa0003f3     	mov	x19, x0
    53b0: aa1503e0     	mov	x0, x21
    53b4: aa0303f7     	mov	x23, x3
    53b8: aa0203f4     	mov	x20, x2
    53bc: aa0103f6     	mov	x22, x1
    53c0: 94000e18     	bl	0x8c20 <pthread_mutex_lock@plt>
    53c4: aa1303f8     	mov	x24, x19
    53c8: f8420f09     	ldr	x9, [x24, #0x20]!
    53cc: f9400708     	ldr	x8, [x24, #0x8]
    53d0: eb09010a     	subs	x10, x8, x9
    53d4: 54000260     	b.eq	0x5420 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0xac>
    53d8: aa1f03fb     	mov	x27, xzr
    53dc: aa1f03fa     	mov	x26, xzr
    53e0: 9344fd4a     	asr	x10, x10, #4
    53e4: f87b692b     	ldr	x11, [x9, x27]
    53e8: b400022b     	cbz	x11, 0x542c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0xb8>
    53ec: 9100075a     	add	x26, x26, #0x1
    53f0: eb0a035f     	cmp	x26, x10
    53f4: 9100437b     	add	x27, x27, #0x10
    53f8: 54ffff63     	b.lo	0x53e4 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x70>
    53fc: 1400002d     	b	0x54b0 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x13c>
    5400: b0ffffe1     	adrp	x1, 0x2000
    5404: b0ffffe2     	adrp	x2, 0x2000
    5408: 912ac821     	add	x1, x1, #0xab2
    540c: 91343c42     	add	x2, x2, #0xd0f
    5410: 528000c0     	mov	w0, #0x6                // =6
    5414: 94000db7     	bl	0x8af0 <__android_log_print@plt>
    5418: 12800b60     	mov	w0, #-0x5c              // =-92
    541c: 1400005f     	b	0x5598 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x224>
    5420: aa1f03fa     	mov	x26, xzr
    5424: aa0803e9     	mov	x9, x8
    5428: 14000022     	b	0x54b0 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x13c>
    542c: 12800028     	mov	w8, #-0x2               // =-2
    5430: 4b1a0108     	sub	w8, w8, w26
    5434: b90002e8     	str	w8, [x23]
    5438: f940031c     	ldr	x28, [x24]
    543c: f000000a     	adrp	x10, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5440: 9129e14a     	add	x10, x10, #0xa78
    5444: f87b6b88     	ldr	x8, [x28, x27]
    5448: b40001a8     	cbz	x8, 0x547c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x108>
    544c: 8b1b0389     	add	x9, x28, x27
    5450: f9400520     	ldr	x0, [x9, #0x8]
    5454: cb0a0109     	sub	x9, x8, x10
    5458: 93c90d29     	ror	x9, x9, #0x3
    545c: f1000d3f     	cmp	x9, #0x3
    5460: 54000da2     	b.hs	0x5614 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x2a0>
    5464: 529fffe1     	mov	w1, #0xffff             // =65535
    5468: aa1f03e2     	mov	x2, xzr
    546c: 2a1f03e3     	mov	w3, wzr
    5470: d63f0100     	blr	x8
    5474: f000000a     	adrp	x10, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5478: 9129e14a     	add	x10, x10, #0xa78
    547c: b4000156     	cbz	x22, 0x54a4 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x130>
    5480: cb0a02c8     	sub	x8, x22, x10
    5484: 93c80d08     	ror	x8, x8, #0x3
    5488: f1000d1f     	cmp	x8, #0x3
    548c: 54000d62     	b.hs	0x5638 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x2c4>
    5490: 529fffc1     	mov	w1, #0xfffe             // =65534
    5494: aa1403e0     	mov	x0, x20
    5498: aa1f03e2     	mov	x2, xzr
    549c: 2a1f03e3     	mov	w3, wzr
    54a0: d63f02c0     	blr	x22
    54a4: 8b1b0388     	add	x8, x28, x27
    54a8: a9005116     	stp	x22, x20, [x8]
    54ac: a9422269     	ldp	x9, x8, [x19, #0x20]
    54b0: cb090109     	sub	x9, x8, x9
    54b4: eb89135f     	cmp	x26, x9, asr #4
    54b8: 54000621     	b.ne	0x557c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x208>
    54bc: a901ffff     	stp	xzr, xzr, [sp, #0x18]
    54c0: f9401a69     	ldr	x9, [x19, #0x30]
    54c4: eb09011f     	cmp	x8, x9
    54c8: 540000e2     	b.hs	0x54e4 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x170>
    54cc: 3cc183e0     	ldur	q0, [sp, #0x18]
    54d0: 3d800100     	str	q0, [x8]
    54d4: f9401668     	ldr	x8, [x19, #0x28]
    54d8: 91004108     	add	x8, x8, #0x10
    54dc: f9001668     	str	x8, [x19, #0x28]
    54e0: 14000004     	b	0x54f0 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x17c>
    54e4: 910063e1     	add	x1, sp, #0x18
    54e8: aa1803e0     	mov	x0, x24
    54ec: 94000dd1     	bl	0x8c30 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_@plt>
    54f0: 92800028     	mov	x8, #-0x2               // =-2
    54f4: eb1a0108     	subs	x8, x8, x26
    54f8: 540006e3     	b.lo	0x55d4 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x260>
    54fc: b90002e8     	str	w8, [x23]
    5500: f940031b     	ldr	x27, [x24]
    5504: 8b1a137c     	add	x28, x27, x26, lsl #4
    5508: f9400397     	ldr	x23, [x28]
    550c: b40001b7     	cbz	x23, 0x5540 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x1cc>
    5510: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5514: f9400798     	ldr	x24, [x28, #0x8]
    5518: 9129e108     	add	x8, x8, #0xa78
    551c: cb0802e8     	sub	x8, x23, x8
    5520: 93c80d08     	ror	x8, x8, #0x3
    5524: f1000d1f     	cmp	x8, #0x3
    5528: 540005a2     	b.hs	0x55dc <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x268>
    552c: 529fffe1     	mov	w1, #0xffff             // =65535
    5530: aa1803e0     	mov	x0, x24
    5534: aa1f03e2     	mov	x2, xzr
    5538: 2a1f03e3     	mov	w3, wzr
    553c: d63f02e0     	blr	x23
    5540: b4000196     	cbz	x22, 0x5570 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x1fc>
    5544: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5548: 9129e108     	add	x8, x8, #0xa78
    554c: cb0802c8     	sub	x8, x22, x8
    5550: 93c80d08     	ror	x8, x8, #0x3
    5554: f1000d1f     	cmp	x8, #0x3
    5558: 54000502     	b.hs	0x55f8 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x284>
    555c: 529fffc1     	mov	w1, #0xfffe             // =65534
    5560: aa1403e0     	mov	x0, x20
    5564: aa1f03e2     	mov	x2, xzr
    5568: 2a1f03e3     	mov	w3, wzr
    556c: d63f02c0     	blr	x22
    5570: 8b1a1368     	add	x8, x27, x26, lsl #4
    5574: f9000396     	str	x22, [x28]
    5578: f9000514     	str	x20, [x8, #0x8]
    557c: b9403a68     	ldr	w8, [x19, #0x38]
    5580: 31000508     	adds	w8, w8, #0x1
    5584: 54000246     	b.vs	0x55cc <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x258>
    5588: aa1503e0     	mov	x0, x21
    558c: b9003a68     	str	w8, [x19, #0x38]
    5590: 94000dac     	bl	0x8c40 <pthread_mutex_unlock@plt>
    5594: 2a1f03e0     	mov	w0, wzr
    5598: f9401728     	ldr	x8, [x25, #0x28]
    559c: f85f83a9     	ldur	x9, [x29, #-0x8]
    55a0: eb09011f     	cmp	x8, x9
    55a4: 54000581     	b.ne	0x5654 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x2e0>
    55a8: a9484ff4     	ldp	x20, x19, [sp, #0x80]
    55ac: a94757f6     	ldp	x22, x21, [sp, #0x70]
    55b0: a9465ff8     	ldp	x24, x23, [sp, #0x60]
    55b4: a94567fa     	ldp	x26, x25, [sp, #0x50]
    55b8: a9446ffc     	ldp	x28, x27, [sp, #0x40]
    55bc: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    55c0: 910243ff     	add	sp, sp, #0x90
    55c4: d50323bf     	autiasp
    55c8: d65f03c0     	ret
    55cc: 2a1f03e0     	mov	w0, wzr
    55d0: 94000d40     	bl	0x8ad0 <abort@plt>
    55d4: 528002a0     	mov	w0, #0x15               // =21
    55d8: 94000d3e     	bl	0x8ad0 <abort@plt>
    55dc: d2955a80     	mov	x0, #0xaad4             // =43732
    55e0: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    55e4: f2c518a0     	movk	x0, #0x28c5, lsl #32
    55e8: f2e4cac0     	movk	x0, #0x2656, lsl #48
    55ec: aa1703e1     	mov	x1, x23
    55f0: 94000d7c     	bl	0x8be0 <__cfi_slowpath@plt>
    55f4: 17ffffce     	b	0x552c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x1b8>
    55f8: d2955a80     	mov	x0, #0xaad4             // =43732
    55fc: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    5600: f2c518a0     	movk	x0, #0x28c5, lsl #32
    5604: f2e4cac0     	movk	x0, #0x2656, lsl #48
    5608: aa1603e1     	mov	x1, x22
    560c: 94000d75     	bl	0x8be0 <__cfi_slowpath@plt>
    5610: 17ffffd3     	b	0x555c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x1e8>
    5614: a90083e8     	stp	x8, x0, [sp, #0x8]
    5618: d2955a80     	mov	x0, #0xaad4             // =43732
    561c: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    5620: f2c518a0     	movk	x0, #0x28c5, lsl #32
    5624: f2e4cac0     	movk	x0, #0x2656, lsl #48
    5628: aa0803e1     	mov	x1, x8
    562c: 94000d6d     	bl	0x8be0 <__cfi_slowpath@plt>
    5630: a94083e8     	ldp	x8, x0, [sp, #0x8]
    5634: 17ffff8c     	b	0x5464 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0xf0>
    5638: d2955a80     	mov	x0, #0xaad4             // =43732
    563c: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    5640: f2c518a0     	movk	x0, #0x28c5, lsl #32
    5644: f2e4cac0     	movk	x0, #0x2656, lsl #48
    5648: aa1603e1     	mov	x1, x22
    564c: 94000d65     	bl	0x8be0 <__cfi_slowpath@plt>
    5650: 17ffff90     	b	0x5490 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x11c>
    5654: 94000d67     	bl	0x8bf0 <__stack_chk_fail@plt>

0000000000005658 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_>:
    5658: d503233f     	paciasp
    565c: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    5660: a90167fa     	stp	x26, x25, [sp, #0x10]
    5664: a9025ff8     	stp	x24, x23, [sp, #0x20]
    5668: a90357f6     	stp	x22, x21, [sp, #0x30]
    566c: a9044ff4     	stp	x20, x19, [sp, #0x40]
    5670: 910003fd     	mov	x29, sp
    5674: a9402013     	ldp	x19, x8, [x0]
    5678: cb13011a     	sub	x26, x8, x19
    567c: 9344ff59     	asr	x25, x26, #4
    5680: b1000728     	adds	x8, x25, #0x1
    5684: 54000782     	b.hs	0x5774 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0x11c>
    5688: aa0003f4     	mov	x20, x0
    568c: d37cfd09     	lsr	x9, x8, #60
    5690: b5000769     	cbnz	x9, 0x577c <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0x124>
    5694: f9400a97     	ldr	x23, [x20, #0x10]
    5698: b27fe7ea     	mov	x10, #0x7fffffffffffffe // =576460752303423486
    569c: aa0103f5     	mov	x21, x1
    56a0: cb1302e9     	sub	x9, x23, x19
    56a4: eb89115f     	cmp	x10, x9, asr #4
    56a8: 54000062     	b.hs	0x56b4 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0x5c>
    56ac: 92fe0018     	mov	x24, #0xfffffffffffffff // =1152921504606846975
    56b0: 14000005     	b	0x56c4 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0x6c>
    56b4: 9343fd29     	asr	x9, x9, #3
    56b8: eb08013f     	cmp	x9, x8
    56bc: 9a893118     	csel	x24, x8, x9, lo
    56c0: b4000538     	cbz	x24, 0x5764 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0x10c>
    56c4: d37cef00     	lsl	x0, x24, #4
    56c8: 94000d32     	bl	0x8b90 <_Znwm@plt>
    56cc: aa0003f6     	mov	x22, x0
    56d0: 3dc002a0     	ldr	q0, [x21]
    56d4: 8b1912d5     	add	x21, x22, x25, lsl #4
    56d8: f100075f     	cmp	x26, #0x1
    56dc: 3d8002a0     	str	q0, [x21]
    56e0: 5400012b     	b.lt	0x5704 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0xac>
    56e4: eb59f3ff     	cmp	xzr, x25, lsr #60
    56e8: 54000421     	b.ne	0x576c <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0x114>
    56ec: d37cef22     	lsl	x2, x25, #4
    56f0: aa1603e0     	mov	x0, x22
    56f4: aa1303e1     	mov	x1, x19
    56f8: 94000d2e     	bl	0x8bb0 <memcpy@plt>
    56fc: f9400293     	ldr	x19, [x20]
    5700: f9400a97     	ldr	x23, [x20, #0x10]
    5704: 8b1812c8     	add	x8, x22, x24, lsl #4
    5708: 910042a9     	add	x9, x21, #0x10
    570c: a9002696     	stp	x22, x9, [x20]
    5710: f9000a88     	str	x8, [x20, #0x10]
    5714: b40001b3     	cbz	x19, 0x5748 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0xf0>
    5718: cb1302e8     	sub	x8, x23, x19
    571c: 9344fd08     	asr	x8, x8, #4
    5720: d37cfd08     	lsr	x8, x8, #60
    5724: b5000248     	cbnz	x8, 0x576c <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0x114>
    5728: aa1303e0     	mov	x0, x19
    572c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    5730: a94357f6     	ldp	x22, x21, [sp, #0x30]
    5734: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    5738: a94167fa     	ldp	x26, x25, [sp, #0x10]
    573c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    5740: d50323bf     	autiasp
    5744: 14000d23     	b	0x8bd0 <_ZdlPv@plt>
    5748: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    574c: a94357f6     	ldp	x22, x21, [sp, #0x30]
    5750: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    5754: a94167fa     	ldp	x26, x25, [sp, #0x10]
    5758: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    575c: d50323bf     	autiasp
    5760: d65f03c0     	ret
    5764: aa1f03f6     	mov	x22, xzr
    5768: 17ffffda     	b	0x56d0 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_+0x78>
    576c: 52800180     	mov	w0, #0xc                // =12
    5770: 94000cd8     	bl	0x8ad0 <abort@plt>
    5774: 2a1f03e0     	mov	w0, wzr
    5778: 94000cd6     	bl	0x8ad0 <abort@plt>
    577c: aa1403e0     	mov	x0, x20
    5780: 94000d34     	bl	0x8c50 <_ZNKSt3__120__vector_base_commonILb1EE20__throw_length_errorEv@plt>

0000000000005784 <_ZN13MinkCBContext13clearLocalObjEi>:
    5784: d503233f     	paciasp
    5788: d10103ff     	sub	sp, sp, #0x40
    578c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    5790: a90257f6     	stp	x22, x21, [sp, #0x20]
    5794: a9034ff4     	stp	x20, x19, [sp, #0x30]
    5798: 910043fd     	add	x29, sp, #0x10
    579c: 92800028     	mov	x8, #-0x2               // =-2
    57a0: eb21c116     	subs	x22, x8, w1, sxtw
    57a4: 54000763     	b.lo	0x5890 <_ZN13MinkCBContext13clearLocalObjEi+0x10c>
    57a8: 2a0103f5     	mov	w21, w1
    57ac: 3100043f     	cmn	w1, #0x1
    57b0: 5400014b     	b.lt	0x57d8 <_ZN13MinkCBContext13clearLocalObjEi+0x54>
    57b4: b0ffffe1     	adrp	x1, 0x2000
    57b8: b0ffffe2     	adrp	x2, 0x2000
    57bc: 912ac821     	add	x1, x1, #0xab2
    57c0: 911e6442     	add	x2, x2, #0x799
    57c4: 528000c0     	mov	w0, #0x6                // =6
    57c8: 2a1503e3     	mov	w3, w21
    57cc: 94000cc9     	bl	0x8af0 <__android_log_print@plt>
    57d0: 12800b75     	mov	w21, #-0x5c             // =-92
    57d4: 14000028     	b	0x5874 <_ZN13MinkCBContext13clearLocalObjEi+0xf0>
    57d8: 91016013     	add	x19, x0, #0x58
    57dc: aa0003f4     	mov	x20, x0
    57e0: aa1303e0     	mov	x0, x19
    57e4: 94000d0f     	bl	0x8c20 <pthread_mutex_lock@plt>
    57e8: a9422688     	ldp	x8, x9, [x20, #0x20]
    57ec: cb080129     	sub	x9, x9, x8
    57f0: eb8912df     	cmp	x22, x9, asr #4
    57f4: 540002c2     	b.hs	0x584c <_ZN13MinkCBContext13clearLocalObjEi+0xc8>
    57f8: 8b161116     	add	x22, x8, x22, lsl #4
    57fc: f94002d5     	ldr	x21, [x22]
    5800: b4000195     	cbz	x21, 0x5830 <_ZN13MinkCBContext13clearLocalObjEi+0xac>
    5804: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5808: f94006c0     	ldr	x0, [x22, #0x8]
    580c: 9129e108     	add	x8, x8, #0xa78
    5810: cb0802a8     	sub	x8, x21, x8
    5814: 93c80d08     	ror	x8, x8, #0x3
    5818: f1000d1f     	cmp	x8, #0x3
    581c: 540003e2     	b.hs	0x5898 <_ZN13MinkCBContext13clearLocalObjEi+0x114>
    5820: 529fffe1     	mov	w1, #0xffff             // =65535
    5824: aa1f03e2     	mov	x2, xzr
    5828: 2a1f03e3     	mov	w3, wzr
    582c: d63f02a0     	blr	x21
    5830: a9007edf     	stp	xzr, xzr, [x22]
    5834: b9403a88     	ldr	w8, [x20, #0x38]
    5838: 71000508     	subs	w8, w8, #0x1
    583c: 540002a6     	b.vs	0x5890 <_ZN13MinkCBContext13clearLocalObjEi+0x10c>
    5840: 2a1f03f5     	mov	w21, wzr
    5844: b9003a88     	str	w8, [x20, #0x38]
    5848: 14000009     	b	0x586c <_ZN13MinkCBContext13clearLocalObjEi+0xe8>
    584c: b0ffffe1     	adrp	x1, 0x2000
    5850: b0ffffe2     	adrp	x2, 0x2000
    5854: 912ac821     	add	x1, x1, #0xab2
    5858: 91357442     	add	x2, x2, #0xd5d
    585c: 528000c0     	mov	w0, #0x6                // =6
    5860: 2a1503e3     	mov	w3, w21
    5864: 94000ca3     	bl	0x8af0 <__android_log_print@plt>
    5868: 12800b75     	mov	w21, #-0x5c             // =-92
    586c: aa1303e0     	mov	x0, x19
    5870: 94000cf4     	bl	0x8c40 <pthread_mutex_unlock@plt>
    5874: 2a1503e0     	mov	w0, w21
    5878: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    587c: a94257f6     	ldp	x22, x21, [sp, #0x20]
    5880: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    5884: 910103ff     	add	sp, sp, #0x40
    5888: d50323bf     	autiasp
    588c: d65f03c0     	ret
    5890: 528002a0     	mov	w0, #0x15               // =21
    5894: 94000c8f     	bl	0x8ad0 <abort@plt>
    5898: f90007e0     	str	x0, [sp, #0x8]
    589c: d2955a80     	mov	x0, #0xaad4             // =43732
    58a0: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    58a4: f2c518a0     	movk	x0, #0x28c5, lsl #32
    58a8: f2e4cac0     	movk	x0, #0x2656, lsl #48
    58ac: aa1503e1     	mov	x1, x21
    58b0: 94000ccc     	bl	0x8be0 <__cfi_slowpath@plt>
    58b4: f94007e0     	ldr	x0, [sp, #0x8]
    58b8: 17ffffda     	b	0x5820 <_ZN13MinkCBContext13clearLocalObjEi+0x9c>

00000000000058bc <_ZN13MinkCBContext11getLocalObjEiP6Object>:
    58bc: d503233f     	paciasp
    58c0: d10143ff     	sub	sp, sp, #0x50
    58c4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    58c8: a9025ff8     	stp	x24, x23, [sp, #0x20]
    58cc: a90357f6     	stp	x22, x21, [sp, #0x30]
    58d0: a9044ff4     	stp	x20, x19, [sp, #0x40]
    58d4: 910043fd     	add	x29, sp, #0x10
    58d8: 2a0103f6     	mov	w22, w1
    58dc: 3100083f     	cmn	w1, #0x2
    58e0: 5400058c     	b.gt	0x5990 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xd4>
    58e4: aa0203f4     	mov	x20, x2
    58e8: b4000542     	cbz	x2, 0x5990 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xd4>
    58ec: 91016013     	add	x19, x0, #0x58
    58f0: aa0003f5     	mov	x21, x0
    58f4: 92800028     	mov	x8, #-0x2               // =-2
    58f8: aa1303e0     	mov	x0, x19
    58fc: cb36c117     	sub	x23, x8, w22, sxtw
    5900: 94000cc8     	bl	0x8c20 <pthread_mutex_lock@plt>
    5904: a94226a8     	ldp	x8, x9, [x21, #0x20]
    5908: cb080129     	sub	x9, x9, x8
    590c: eb8912ff     	cmp	x23, x9, asr #4
    5910: 54000522     	b.hs	0x59b4 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xf8>
    5914: d37ceee9     	lsl	x9, x23, #4
    5918: f8696915     	ldr	x21, [x8, x9]
    591c: b40004d5     	cbz	x21, 0x59b4 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xf8>
    5920: 8b171109     	add	x9, x8, x23, lsl #4
    5924: f9400288     	ldr	x8, [x20]
    5928: f9400536     	ldr	x22, [x9, #0x8]
    592c: f0000018     	adrp	x24, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5930: 9129e318     	add	x24, x24, #0xa78
    5934: b4000168     	cbz	x8, 0x5960 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xa4>
    5938: f9400697     	ldr	x23, [x20, #0x8]
    593c: cb180109     	sub	x9, x8, x24
    5940: 93c90d29     	ror	x9, x9, #0x3
    5944: f1000d3f     	cmp	x9, #0x3
    5948: 54000682     	b.hs	0x5a18 <_ZN13MinkCBContext11getLocalObjEiP6Object+0x15c>
    594c: 529fffe1     	mov	w1, #0xffff             // =65535
    5950: aa1703e0     	mov	x0, x23
    5954: aa1f03e2     	mov	x2, xzr
    5958: 2a1f03e3     	mov	w3, wzr
    595c: d63f0100     	blr	x8
    5960: cb1802a8     	sub	x8, x21, x24
    5964: 93c80d08     	ror	x8, x8, #0x3
    5968: f1000d1f     	cmp	x8, #0x3
    596c: 54000482     	b.hs	0x59fc <_ZN13MinkCBContext11getLocalObjEiP6Object+0x140>
    5970: 529fffc1     	mov	w1, #0xfffe             // =65534
    5974: aa1603e0     	mov	x0, x22
    5978: aa1f03e2     	mov	x2, xzr
    597c: 2a1f03e3     	mov	w3, wzr
    5980: d63f02a0     	blr	x21
    5984: 2a1f03f7     	mov	w23, wzr
    5988: a9005a95     	stp	x21, x22, [x20]
    598c: 14000012     	b	0x59d4 <_ZN13MinkCBContext11getLocalObjEiP6Object+0x118>
    5990: b0ffffe1     	adrp	x1, 0x2000
    5994: b0ffffe2     	adrp	x2, 0x2000
    5998: 912ac821     	add	x1, x1, #0xab2
    599c: 9126d442     	add	x2, x2, #0x9b5
    59a0: 528000c0     	mov	w0, #0x6                // =6
    59a4: 2a1603e3     	mov	w3, w22
    59a8: 94000c52     	bl	0x8af0 <__android_log_print@plt>
    59ac: 12800b77     	mov	w23, #-0x5c             // =-92
    59b0: 1400000b     	b	0x59dc <_ZN13MinkCBContext11getLocalObjEiP6Object+0x120>
    59b4: b0ffffe1     	adrp	x1, 0x2000
    59b8: b0ffffe2     	adrp	x2, 0x2000
    59bc: 912ac821     	add	x1, x1, #0xab2
    59c0: 91357442     	add	x2, x2, #0xd5d
    59c4: 528000c0     	mov	w0, #0x6                // =6
    59c8: 2a1603e3     	mov	w3, w22
    59cc: 94000c49     	bl	0x8af0 <__android_log_print@plt>
    59d0: 12800b77     	mov	w23, #-0x5c             // =-92
    59d4: aa1303e0     	mov	x0, x19
    59d8: 94000c9a     	bl	0x8c40 <pthread_mutex_unlock@plt>
    59dc: 2a1703e0     	mov	w0, w23
    59e0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    59e4: a94357f6     	ldp	x22, x21, [sp, #0x30]
    59e8: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    59ec: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    59f0: 910143ff     	add	sp, sp, #0x50
    59f4: d50323bf     	autiasp
    59f8: d65f03c0     	ret
    59fc: d2955a80     	mov	x0, #0xaad4             // =43732
    5a00: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    5a04: f2c518a0     	movk	x0, #0x28c5, lsl #32
    5a08: f2e4cac0     	movk	x0, #0x2656, lsl #48
    5a0c: aa1503e1     	mov	x1, x21
    5a10: 94000c74     	bl	0x8be0 <__cfi_slowpath@plt>
    5a14: 17ffffd7     	b	0x5970 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xb4>
    5a18: d2955a80     	mov	x0, #0xaad4             // =43732
    5a1c: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    5a20: f2c518a0     	movk	x0, #0x28c5, lsl #32
    5a24: f2e4cac0     	movk	x0, #0x2656, lsl #48
    5a28: aa0803e1     	mov	x1, x8
    5a2c: f90007e8     	str	x8, [sp, #0x8]
    5a30: 94000c6c     	bl	0x8be0 <__cfi_slowpath@plt>
    5a34: f94007e8     	ldr	x8, [sp, #0x8]
    5a38: 17ffffc5     	b	0x594c <_ZN13MinkCBContext11getLocalObjEiP6Object+0x90>

0000000000005a3c <_ZN13MinkCBContext16check_dma_buf_fdEi>:
    5a3c: d503233f     	paciasp
    5a40: d100c3ff     	sub	sp, sp, #0x30
    5a44: a9017bfd     	stp	x29, x30, [sp, #0x10]
    5a48: f90013f3     	str	x19, [sp, #0x20]
    5a4c: 910043fd     	add	x29, sp, #0x10
    5a50: d53bd053     	mrs	x19, TPIDR_EL0
    5a54: f9401668     	ldr	x8, [x19, #0x28]
    5a58: 2a0103e0     	mov	w0, w1
    5a5c: 528c4001     	mov	w1, #0x6200             // =25088
    5a60: 928000e9     	mov	x9, #-0x8               // =-8
    5a64: 910003e2     	mov	x2, sp
    5a68: 72a80101     	movk	w1, #0x4008, lsl #16
    5a6c: f90007e8     	str	x8, [sp, #0x8]
    5a70: f90003e9     	str	x9, [sp]
    5a74: 94000c7b     	bl	0x8c60 <ioctl@plt>
    5a78: 340000e0     	cbz	w0, 0x5a94 <_ZN13MinkCBContext16check_dma_buf_fdEi+0x58>
    5a7c: 94000c7d     	bl	0x8c70 <__errno@plt>
    5a80: b9400008     	ldr	w8, [x0]
    5a84: 7100591f     	cmp	w8, #0x16
    5a88: 54000061     	b.ne	0x5a94 <_ZN13MinkCBContext16check_dma_buf_fdEi+0x58>
    5a8c: 52800020     	mov	w0, #0x1                // =1
    5a90: 14000002     	b	0x5a98 <_ZN13MinkCBContext16check_dma_buf_fdEi+0x5c>
    5a94: 2a1f03e0     	mov	w0, wzr
    5a98: f9401668     	ldr	x8, [x19, #0x28]
    5a9c: f94007e9     	ldr	x9, [sp, #0x8]
    5aa0: eb09011f     	cmp	x8, x9
    5aa4: 540000c1     	b.ne	0x5abc <_ZN13MinkCBContext16check_dma_buf_fdEi+0x80>
    5aa8: f94013f3     	ldr	x19, [sp, #0x20]
    5aac: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    5ab0: 9100c3ff     	add	sp, sp, #0x30
    5ab4: d50323bf     	autiasp
    5ab8: d65f03c0     	ret
    5abc: 94000c4d     	bl	0x8bf0 <__stack_chk_fail@plt>

0000000000005ac0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object>:
    5ac0: d503233f     	paciasp
    5ac4: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    5ac8: f9000bf9     	str	x25, [sp, #0x10]
    5acc: a9025ff8     	stp	x24, x23, [sp, #0x20]
    5ad0: a90357f6     	stp	x22, x21, [sp, #0x30]
    5ad4: a9044ff4     	stp	x20, x19, [sp, #0x40]
    5ad8: 910003fd     	mov	x29, sp
    5adc: aa0203f3     	mov	x19, x2
    5ae0: 3100043f     	cmn	w1, #0x1
    5ae4: 540005a0     	b.eq	0x5b98 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd8>
    5ae8: 2a0103f4     	mov	w20, w1
    5aec: 37f80781     	tbnz	w1, #0x1f, 0x5bdc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x11c>
    5af0: f9400408     	ldr	x8, [x0, #0x8]
    5af4: b4000cc8     	cbz	x8, 0x5c8c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1cc>
    5af8: f9400019     	ldr	x25, [x0]
    5afc: aa0803e0     	mov	x0, x8
    5b00: 94000c60     	bl	0x8c80 <_ZNSt3__119__shared_weak_count4lockEv@plt>
    5b04: b4000c40     	cbz	x0, 0x5c8c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1cc>
    5b08: aa0003f5     	mov	x21, x0
    5b0c: 52800020     	mov	w0, #0x1                // =1
    5b10: 52800f01     	mov	w1, #0x78               // =120
    5b14: 52800037     	mov	w23, #0x1               // =1
    5b18: 94000bfe     	bl	0x8b10 <calloc@plt>
    5b1c: aa0003f6     	mov	x22, x0
    5b20: b40006e0     	cbz	x0, 0x5bfc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x13c>
    5b24: 910022b8     	add	x24, x21, #0x8
    5b28: 29005ed4     	stp	w20, w23, [x22]
    5b2c: c85f7f08     	ldxr	x8, [x24]
    5b30: 91000508     	add	x8, x8, #0x1
    5b34: c8097f08     	stxr	w9, x8, [x24]
    5b38: 35ffffa9     	cbnz	w9, 0x5b2c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x6c>
    5b3c: f9400ad7     	ldr	x23, [x22, #0x10]
    5b40: a900d6d9     	stp	x25, x21, [x22, #0x8]
    5b44: b40001b7     	cbz	x23, 0x5b78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xb8>
    5b48: 910022e8     	add	x8, x23, #0x8
    5b4c: c85ffd09     	ldaxr	x9, [x8]
    5b50: d100052a     	sub	x10, x9, #0x1
    5b54: c80bfd0a     	stlxr	w11, x10, [x8]
    5b58: 35ffffab     	cbnz	w11, 0x5b4c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8c>
    5b5c: b50000e9     	cbnz	x9, 0x5b78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xb8>
    5b60: f94002e8     	ldr	x8, [x23]
    5b64: aa1703e0     	mov	x0, x23
    5b68: f9400908     	ldr	x8, [x8, #0x10]
    5b6c: d63f0100     	blr	x8
    5b70: aa1703e0     	mov	x0, x23
    5b74: 94000c47     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    5b78: 52800028     	mov	w8, #0x1                // =1
    5b7c: 910072c0     	add	x0, x22, #0x1c
    5b80: b9001ac8     	str	w8, [x22, #0x18]
    5b84: aa1f03e1     	mov	x1, xzr
    5b88: 94000c46     	bl	0x8ca0 <pthread_mutex_init@plt>
    5b8c: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5b90: 9129e108     	add	x8, x8, #0xa78
    5b94: 1400001b     	b	0x5c00 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x140>
    5b98: f9400274     	ldr	x20, [x19]
    5b9c: b40001b4     	cbz	x20, 0x5bd0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x110>
    5ba0: f0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    5ba4: f9400675     	ldr	x21, [x19, #0x8]
    5ba8: 9129e108     	add	x8, x8, #0xa78
    5bac: cb080288     	sub	x8, x20, x8
    5bb0: 93c80d08     	ror	x8, x8, #0x3
    5bb4: f1000d1f     	cmp	x8, #0x3
    5bb8: 540006c2     	b.hs	0x5c90 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1d0>
    5bbc: 529fffe1     	mov	w1, #0xffff             // =65535
    5bc0: aa1503e0     	mov	x0, x21
    5bc4: aa1f03e2     	mov	x2, xzr
    5bc8: 2a1f03e3     	mov	w3, wzr
    5bcc: d63f0280     	blr	x20
    5bd0: 2a1f03f5     	mov	w21, wzr
    5bd4: a9007e7f     	stp	xzr, xzr, [x19]
    5bd8: 14000025     	b	0x5c6c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1ac>
    5bdc: 2a1403e1     	mov	w1, w20
    5be0: aa1303e2     	mov	x2, x19
    5be4: 94000c33     	bl	0x8cb0 <_ZN13MinkCBContext11getLocalObjEiP6Object@plt>
    5be8: f9400268     	ldr	x8, [x19]
    5bec: b4000308     	cbz	x8, 0x5c4c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x18c>
    5bf0: 2a0003f5     	mov	w21, w0
    5bf4: 350002e0     	cbnz	w0, 0x5c50 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x190>
    5bf8: 1400001d     	b	0x5c6c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1ac>
    5bfc: aa1f03e8     	mov	x8, xzr
    5c00: a9005a68     	stp	x8, x22, [x19]
    5c04: 910022a8     	add	x8, x21, #0x8
    5c08: c85ffd09     	ldaxr	x9, [x8]
    5c0c: d100052a     	sub	x10, x9, #0x1
    5c10: c80bfd0a     	stlxr	w11, x10, [x8]
    5c14: 35ffffab     	cbnz	w11, 0x5c08 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x148>
    5c18: b40000a9     	cbz	x9, 0x5c2c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x16c>
    5c1c: f9400268     	ldr	x8, [x19]
    5c20: b4000168     	cbz	x8, 0x5c4c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x18c>
    5c24: 2a1f03f5     	mov	w21, wzr
    5c28: 14000011     	b	0x5c6c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1ac>
    5c2c: f94002a8     	ldr	x8, [x21]
    5c30: aa1503e0     	mov	x0, x21
    5c34: f9400908     	ldr	x8, [x8, #0x10]
    5c38: d63f0100     	blr	x8
    5c3c: aa1503e0     	mov	x0, x21
    5c40: 94000c14     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    5c44: f9400268     	ldr	x8, [x19]
    5c48: b5fffee8     	cbnz	x8, 0x5c24 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x164>
    5c4c: 12800b75     	mov	w21, #-0x5c             // =-92
    5c50: b0ffffe1     	adrp	x1, 0x2000
    5c54: b0ffffe2     	adrp	x2, 0x2000
    5c58: 912ac821     	add	x1, x1, #0xab2
    5c5c: 911eb042     	add	x2, x2, #0x7ac
    5c60: 528000c0     	mov	w0, #0x6                // =6
    5c64: 2a1403e3     	mov	w3, w20
    5c68: 94000ba2     	bl	0x8af0 <__android_log_print@plt>
    5c6c: 2a1503e0     	mov	w0, w21
    5c70: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    5c74: a94357f6     	ldp	x22, x21, [sp, #0x30]
    5c78: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    5c7c: f9400bf9     	ldr	x25, [sp, #0x10]
    5c80: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    5c84: d50323bf     	autiasp
    5c88: d65f03c0     	ret
    5c8c: 94000016     	bl	0x5ce4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x224>
    5c90: d2955a80     	mov	x0, #0xaad4             // =43732
    5c94: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    5c98: f2c518a0     	movk	x0, #0x28c5, lsl #32
    5c9c: f2e4cac0     	movk	x0, #0x2656, lsl #48
    5ca0: aa1403e1     	mov	x1, x20
    5ca4: 94000bcf     	bl	0x8be0 <__cfi_slowpath@plt>
    5ca8: 17ffffc5     	b	0x5bbc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfc>
    5cac: aa0003f3     	mov	x19, x0
    5cb0: c85fff08     	ldaxr	x8, [x24]
    5cb4: d1000509     	sub	x9, x8, #0x1
    5cb8: c80aff09     	stlxr	w10, x9, [x24]
    5cbc: 35ffffaa     	cbnz	w10, 0x5cb0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1f0>
    5cc0: b50000e8     	cbnz	x8, 0x5cdc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x21c>
    5cc4: f94002a8     	ldr	x8, [x21]
    5cc8: aa1503e0     	mov	x0, x21
    5ccc: f9400908     	ldr	x8, [x8, #0x10]
    5cd0: d63f0100     	blr	x8
    5cd4: aa1503e0     	mov	x0, x21
    5cd8: 94000bee     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    5cdc: aa1303e0     	mov	x0, x19
    5ce0: 94000bf8     	bl	0x8cc0 <_Unwind_Resume@plt>
    5ce4: d503233f     	paciasp
    5ce8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    5cec: 910003fd     	mov	x29, sp
    5cf0: 52800100     	mov	w0, #0x8                // =8
    5cf4: 94000bf7     	bl	0x8cd0 <__cxa_allocate_exception@plt>
    5cf8: 90000028     	adrp	x8, 0x9000
    5cfc: f9419108     	ldr	x8, [x8, #0x320]
    5d00: 90000021     	adrp	x1, 0x9000
    5d04: 90000022     	adrp	x2, 0x9000
    5d08: 91004108     	add	x8, x8, #0x10
    5d0c: f9000008     	str	x8, [x0]
    5d10: f9419421     	ldr	x1, [x1, #0x328]
    5d14: f9419842     	ldr	x2, [x2, #0x330]
    5d18: 94000bf2     	bl	0x8ce0 <__cxa_throw@plt>
    5d1c: d503233f     	paciasp
    5d20: d10503ff     	sub	sp, sp, #0x140
    5d24: a90e7bfd     	stp	x29, x30, [sp, #0xe0]
    5d28: a90f6ffc     	stp	x28, x27, [sp, #0xf0]
    5d2c: a91067fa     	stp	x26, x25, [sp, #0x100]
    5d30: a9115ff8     	stp	x24, x23, [sp, #0x110]
    5d34: a91257f6     	stp	x22, x21, [sp, #0x120]
    5d38: a9134ff4     	stp	x20, x19, [sp, #0x130]
    5d3c: 910383fd     	add	x29, sp, #0xe0
    5d40: d53bd05b     	mrs	x27, TPIDR_EL0
    5d44: 12000c69     	and	w9, w3, #0xf
    5d48: 53041c6a     	ubfx	w10, w3, #4, #4
    5d4c: f9401768     	ldr	x8, [x27, #0x28]
    5d50: 53082c7a     	ubfx	w26, w3, #8, #4
    5d54: 0b090154     	add	w20, w10, w9
    5d58: 530c3c7c     	ubfx	w28, w3, #12, #4
    5d5c: 0b1a0295     	add	w21, w20, w26
    5d60: 2a0303f8     	mov	w24, w3
    5d64: aa0203f7     	mov	x23, x2
    5d68: 2a0103f9     	mov	w25, w1
    5d6c: aa0003f3     	mov	x19, x0
    5d70: 0b1c02b6     	add	w22, w21, w28
    5d74: 29052be9     	stp	w9, w10, [sp, #0x28]
    5d78: f81f03a8     	stur	x8, [x29, #-0x10]
    5d7c: a904ffff     	stp	xzr, xzr, [sp, #0x48]
    5d80: f9002fff     	str	xzr, [sp, #0x58]
    5d84: 340000dc     	cbz	w28, 0x5d9c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x2dc>
    5d88: cb1502c8     	sub	x8, x22, x21
    5d8c: 8b1512e0     	add	x0, x23, x21, lsl #4
    5d90: d37ced02     	lsl	x2, x8, #4
    5d94: 2a1f03e1     	mov	w1, wzr
    5d98: 94000bd6     	bl	0x8cf0 <memset@plt>
    5d9c: b40006f3     	cbz	x19, 0x5e78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x3b8>
    5da0: 377807d9     	tbnz	w25, #0xf, 0x5e98 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x3d8>
    5da4: 52800201     	mov	w1, #0x10               // =16
    5da8: aa1603e0     	mov	x0, x22
    5dac: f9000ff7     	str	x23, [sp, #0x18]
    5db0: 52800217     	mov	w23, #0x10              // =16
    5db4: 94000b57     	bl	0x8b10 <calloc@plt>
    5db8: b40017c0     	cbz	x0, 0x60b0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5f0>
    5dbc: 2a1403ec     	mov	w12, w20
    5dc0: f9000bfb     	str	x27, [sp, #0x10]
    5dc4: 290963f9     	stp	w25, w24, [sp, #0x48]
    5dc8: b90057f7     	str	w23, [sp, #0x54]
    5dcc: f9002fe0     	str	x0, [sp, #0x58]
    5dd0: 34000174     	cbz	w20, 0x5dfc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x33c>
    5dd4: f9400fe9     	ldr	x9, [sp, #0x18]
    5dd8: 91002008     	add	x8, x0, #0x8
    5ddc: aa0c03ea     	mov	x10, x12
    5de0: 91002129     	add	x9, x9, #0x8
    5de4: f85f812d     	ldur	x13, [x9, #-0x8]
    5de8: f841052b     	ldr	x11, [x9], #0x10
    5dec: f100054a     	subs	x10, x10, #0x1
    5df0: a93fad0d     	stp	x13, x11, [x8, #-0x8]
    5df4: 91004108     	add	x8, x8, #0x10
    5df8: 54ffff61     	b.ne	0x5de4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x324>
    5dfc: f90007ec     	str	x12, [sp, #0x8]
    5e00: f90013e0     	str	x0, [sp, #0x20]
    5e04: 3400073a     	cbz	w26, 0x5ee8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x428>
    5e08: f94007fa     	ldr	x26, [sp, #0x8]
    5e0c: a941a7ea     	ldp	x10, x9, [sp, #0x18]
    5e10: 12800014     	mov	w20, #-0x1              // =-1
    5e14: d37cef48     	lsl	x8, x26, #4
    5e18: 8b090109     	add	x9, x8, x9
    5e1c: 8b080148     	add	x8, x10, x8
    5e20: 91002137     	add	x23, x9, #0x8
    5e24: 9100211b     	add	x27, x8, #0x8
    5e28: 14000006     	b	0x5e40 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x380>
    5e2c: 9100075a     	add	x26, x26, #0x1
    5e30: 910042f7     	add	x23, x23, #0x10
    5e34: eb15035f     	cmp	x26, x21
    5e38: 9100437b     	add	x27, x27, #0x10
    5e3c: 54000562     	b.hs	0x5ee8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x428>
    5e40: b90063f4     	str	w20, [sp, #0x60]
    5e44: f9400660     	ldr	x0, [x19, #0x8]
    5e48: a97f8b61     	ldp	x1, x2, [x27, #-0x8]
    5e4c: 910183e3     	add	x3, sp, #0x60
    5e50: 94000bac     	bl	0x8d00 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi@plt>
    5e54: 35001440     	cbnz	w0, 0x60dc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x61c>
    5e58: b98063e8     	ldrsw	x8, [sp, #0x60]
    5e5c: 3100091f     	cmn	w8, #0x2
    5e60: f81f82e8     	stur	x8, [x23, #-0x8]
    5e64: 54fffe4c     	b.gt	0x5e2c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x36c>
    5e68: f9400668     	ldr	x8, [x19, #0x8]
    5e6c: b9401108     	ldr	w8, [x8, #0x10]
    5e70: b90002e8     	str	w8, [x23]
    5e74: 17ffffee     	b	0x5e2c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x36c>
    5e78: b0ffffe1     	adrp	x1, 0x2000
    5e7c: b0ffffe2     	adrp	x2, 0x2000
    5e80: 912ac821     	add	x1, x1, #0xab2
    5e84: 9135f442     	add	x2, x2, #0xd7d
    5e88: 528000c0     	mov	w0, #0x6                // =6
    5e8c: 94000b19     	bl	0x8af0 <__android_log_print@plt>
    5e90: 12800b60     	mov	w0, #-0x5c              // =-92
    5e94: 1400014a     	b	0x63bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8fc>
    5e98: 12003f28     	and	w8, w25, #0xffff
    5e9c: 529fff89     	mov	w9, #0xfffc             // =65532
    5ea0: 6b09011f     	cmp	w8, w9
    5ea4: 540013e0     	b.eq	0x6120 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x660>
    5ea8: 529fffe9     	mov	w9, #0xffff             // =65535
    5eac: 6b09011f     	cmp	w8, w9
    5eb0: 540017e0     	b.eq	0x61ac <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x6ec>
    5eb4: 529fffc9     	mov	w9, #0xfffe             // =65534
    5eb8: 6b09011f     	cmp	w8, w9
    5ebc: 54001741     	b.ne	0x61a4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x6e4>
    5ec0: b8404e68     	ldr	w8, [x19, #0x4]!
    5ec4: 12b00009     	mov	w9, #0x7fffffff         // =2147483647
    5ec8: 6b09011f     	cmp	w8, w9
    5ecc: 540018e0     	b.eq	0x61e8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x728>
    5ed0: 2a1f03e0     	mov	w0, wzr
    5ed4: 885ffe68     	ldaxr	w8, [x19]
    5ed8: 11000508     	add	w8, w8, #0x1
    5edc: 8809fe68     	stlxr	w9, w8, [x19]
    5ee0: 35ffffa9     	cbnz	w9, 0x5ed4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x414>
    5ee4: 14000136     	b	0x63bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8fc>
    5ee8: f94013f7     	ldr	x23, [sp, #0x20]
    5eec: 3400011c     	cbz	w28, 0x5f0c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x44c>
    5ef0: 8b1512e8     	add	x8, x23, x21, lsl #4
    5ef4: 92800009     	mov	x9, #-0x1               // =-1
    5ef8: aa1503ea     	mov	x10, x21
    5efc: 9100054a     	add	x10, x10, #0x1
    5f00: eb16015f     	cmp	x10, x22
    5f04: f8010509     	str	x9, [x8], #0x10
    5f08: 54ffffa3     	b.lo	0x5efc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x43c>
    5f0c: b9401a68     	ldr	w8, [x19, #0x18]
    5f10: 340007e8     	cbz	w8, 0x600c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x54c>
    5f14: 9100727b     	add	x27, x19, #0x1c
    5f18: aa1b03e0     	mov	x0, x27
    5f1c: 94000b41     	bl	0x8c20 <pthread_mutex_lock@plt>
    5f20: f9403a68     	ldr	x8, [x19, #0x70]
    5f24: b4000708     	cbz	x8, 0x6004 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x544>
    5f28: 6f00e400     	movi	v0.2d, #0000000000000000
    5f2c: b900c3ff     	str	wzr, [sp, #0xc0]
    5f30: a9037fff     	stp	xzr, xzr, [sp, #0x30]
    5f34: ad0503e0     	stp	q0, q0, [sp, #0xa0]
    5f38: ad0403e0     	stp	q0, q0, [sp, #0x80]
    5f3c: ad0303e0     	stp	q0, q0, [sp, #0x60]
    5f40: f90023ff     	str	xzr, [sp, #0x40]
    5f44: f9403668     	ldr	x8, [x19, #0x68]
    5f48: f9402a69     	ldr	x9, [x19, #0x50]
    5f4c: b202c7ea     	mov	x10, #-0x3f3f3f3f3f3f3f40 // =-4557430888798830400
    5f50: f298182a     	movk	x10, #0xc0c1
    5f54: 9bca7d0a     	umulh	x10, x8, x10
    5f58: d347fd4a     	lsr	x10, x10, #7
    5f5c: f86a7929     	ldr	x9, [x9, x10, lsl #3]
    5f60: 5280154b     	mov	w11, #0xaa              // =170
    5f64: 9b0ba148     	msub	x8, x10, x11, x8
    5f68: 5280030a     	mov	w10, #0x18              // =24
    5f6c: 9b0a2501     	madd	x1, x8, x10, x9
    5f70: 9100c3e0     	add	x0, sp, #0x30
    5f74: 9101227a     	add	x26, x19, #0x48
    5f78: 9100c3f4     	add	x20, sp, #0x30
    5f7c: 94000b65     	bl	0x8d10 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>
    5f80: aa1a03e0     	mov	x0, x26
    5f84: 94000b67     	bl	0x8d20 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv@plt>
    5f88: 3940c3e8     	ldrb	w8, [sp, #0x30]
    5f8c: f94023e9     	ldr	x9, [sp, #0x40]
    5f90: b9400264     	ldr	w4, [x19]
    5f94: b240028a     	orr	x10, x20, #0x1
    5f98: 7200011f     	tst	w8, #0x1
    5f9c: 9a890147     	csel	x7, x10, x9, eq
    5fa0: 910183e0     	add	x0, sp, #0x60
    5fa4: 2a1903e5     	mov	w5, w25
    5fa8: 2a1803e6     	mov	w6, w24
    5fac: 9400021e     	bl	0x6824 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv+0xc8>
    5fb0: b9400260     	ldr	w0, [x19]
    5fb4: 52931fe1     	mov	w1, #0x98ff             // =39167
    5fb8: 910183e2     	add	x2, sp, #0x60
    5fbc: 72b80c81     	movk	w1, #0xc064, lsl #16
    5fc0: 94000b28     	bl	0x8c60 <ioctl@plt>
    5fc4: 2a0003e5     	mov	w5, w0
    5fc8: 34000160     	cbz	w0, 0x5ff4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x534>
    5fcc: b0ffffe1     	adrp	x1, 0x2000
    5fd0: b0ffffe2     	adrp	x2, 0x2000
    5fd4: b0ffffe3     	adrp	x3, 0x2000
    5fd8: 912ac821     	add	x1, x1, #0xab2
    5fdc: 9128a842     	add	x2, x2, #0xa2a
    5fe0: 912f1063     	add	x3, x3, #0xbc4
    5fe4: 910183e4     	add	x4, sp, #0x60
    5fe8: 528000c0     	mov	w0, #0x6                // =6
    5fec: 94000ac1     	bl	0x8af0 <__android_log_print@plt>
    5ff0: b9001a7f     	str	wzr, [x19, #0x18]
    5ff4: 3940c3e8     	ldrb	w8, [sp, #0x30]
    5ff8: 36000068     	tbz	w8, #0x0, 0x6004 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x544>
    5ffc: f94023e0     	ldr	x0, [sp, #0x40]
    6000: 94000af4     	bl	0x8bd0 <_ZdlPv@plt>
    6004: aa1b03e0     	mov	x0, x27
    6008: 94000b0e     	bl	0x8c40 <pthread_mutex_unlock@plt>
    600c: b9400260     	ldr	w0, [x19]
    6010: 52930021     	mov	w1, #0x9801             // =38913
    6014: 910123e2     	add	x2, sp, #0x48
    6018: 72b80301     	movk	w1, #0xc018, lsl #16
    601c: 94000b11     	bl	0x8c60 <ioctl@plt>
    6020: b94053f8     	ldr	w24, [sp, #0x50]
    6024: 340006e0     	cbz	w0, 0x6100 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x640>
    6028: 2a0003f9     	mov	w25, w0
    602c: 94000b11     	bl	0x8c70 <__errno@plt>
    6030: b9400005     	ldr	w5, [x0]
    6034: 90ffffe1     	adrp	x1, 0x2000
    6038: 90ffffe2     	adrp	x2, 0x2000
    603c: aa0003f3     	mov	x19, x0
    6040: 912ac821     	add	x1, x1, #0xab2
    6044: 91232042     	add	x2, x2, #0x8c8
    6048: 528000c0     	mov	w0, #0x6                // =6
    604c: 2a1903e3     	mov	w3, w25
    6050: 2a1803e4     	mov	w4, w24
    6054: 94000aa7     	bl	0x8af0 <__android_log_print@plt>
    6058: 3400031c     	cbz	w28, 0x60b8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5f8>
    605c: 8b1512f4     	add	x20, x23, x21, lsl #4
    6060: 90fffff7     	adrp	x23, 0x2000
    6064: 90fffff8     	adrp	x24, 0x2000
    6068: 912acaf7     	add	x23, x23, #0xab2
    606c: 91221f18     	add	x24, x24, #0x887
    6070: 14000005     	b	0x6084 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5c4>
    6074: 910006b5     	add	x21, x21, #0x1
    6078: eb1602bf     	cmp	x21, x22
    607c: 91004294     	add	x20, x20, #0x10
    6080: 540001c2     	b.hs	0x60b8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5f8>
    6084: f9400299     	ldr	x25, [x20]
    6088: b7ffff79     	tbnz	x25, #0x3f, 0x6074 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5b4>
    608c: 528000c0     	mov	w0, #0x6                // =6
    6090: aa1703e1     	mov	x1, x23
    6094: aa1803e2     	mov	x2, x24
    6098: aa1503e3     	mov	x3, x21
    609c: 2a1903e4     	mov	w4, w25
    60a0: 94000a94     	bl	0x8af0 <__android_log_print@plt>
    60a4: 2a1903e0     	mov	w0, w25
    60a8: 94000b22     	bl	0x8d30 <close@plt>
    60ac: 17fffff2     	b	0x6074 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5b4>
    60b0: 12800c00     	mov	w0, #-0x61              // =-97
    60b4: 140000c2     	b	0x63bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8fc>
    60b8: b9400268     	ldr	w8, [x19]
    60bc: 12800be9     	mov	w9, #-0x60              // =-96
    60c0: 12800c4a     	mov	w10, #-0x63             // =-99
    60c4: 7100411f     	cmp	w8, #0x10
    60c8: 1a890149     	csel	w9, w10, w9, eq
    60cc: 7100311f     	cmp	w8, #0xc
    60d0: 12800c08     	mov	w8, #-0x61              // =-97
    60d4: 1a890118     	csel	w24, w8, w9, eq
    60d8: 1400000c     	b	0x6108 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x648>
    60dc: 90ffffe1     	adrp	x1, 0x2000
    60e0: 90ffffe2     	adrp	x2, 0x2000
    60e4: 912ac821     	add	x1, x1, #0xab2
    60e8: 9129f442     	add	x2, x2, #0xa7d
    60ec: 528000c0     	mov	w0, #0x6                // =6
    60f0: aa1a03e3     	mov	x3, x26
    60f4: 94000a7f     	bl	0x8af0 <__android_log_print@plt>
    60f8: 12800b78     	mov	w24, #-0x5c             // =-92
    60fc: 14000003     	b	0x6108 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x648>
    6100: 34000798     	cbz	w24, 0x61f0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x730>
    6104: 2a1f03f8     	mov	w24, wzr
    6108: f94013e0     	ldr	x0, [sp, #0x20]
    610c: 94000a7d     	bl	0x8b00 <free@plt>
    6110: b94053e8     	ldr	w8, [sp, #0x50]
    6114: f9400bfb     	ldr	x27, [sp, #0x10]
    6118: 2a180100     	orr	w0, w8, w24
    611c: 140000a8     	b	0x63bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8fc>
    6120: b9401a68     	ldr	w8, [x19, #0x18]
    6124: 34000408     	cbz	w8, 0x61a4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x6e4>
    6128: 7100071f     	cmp	w24, #0x1
    612c: 54000c81     	b.ne	0x62bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x7fc>
    6130: f94006e4     	ldr	x4, [x23, #0x8]
    6134: f100e09f     	cmp	x4, #0x38
    6138: 54000163     	b.lo	0x6164 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x6a4>
    613c: f94002e6     	ldr	x6, [x23]
    6140: 90ffffe1     	adrp	x1, 0x2000
    6144: 90ffffe2     	adrp	x2, 0x2000
    6148: 90ffffe3     	adrp	x3, 0x2000
    614c: 912ac821     	add	x1, x1, #0xab2
    6150: 91244842     	add	x2, x2, #0x912
    6154: 912f1063     	add	x3, x3, #0xbc4
    6158: 528000c0     	mov	w0, #0x6                // =6
    615c: 528006e5     	mov	w5, #0x37               // =55
    6160: 94000a64     	bl	0x8af0 <__android_log_print@plt>
    6164: 91007279     	add	x25, x19, #0x1c
    6168: aa1903e0     	mov	x0, x25
    616c: 94000aad     	bl	0x8c20 <pthread_mutex_lock@plt>
    6170: a94052f6     	ldp	x22, x20, [x23]
    6174: a9067fff     	stp	xzr, xzr, [sp, #0x60]
    6178: f9003bff     	str	xzr, [sp, #0x70]
    617c: 93407e95     	sxtw	x21, w20
    6180: b10042bf     	cmn	x21, #0x10
    6184: 540017a2     	b.hs	0x6478 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9b8>
    6188: f1005abf     	cmp	x21, #0x16
    618c: 54000b08     	b.hi	0x62ec <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x82c>
    6190: 531f7a88     	lsl	w8, w20, #1
    6194: 910183e9     	add	x9, sp, #0x60
    6198: 390183e8     	strb	w8, [sp, #0x60]
    619c: b2400137     	orr	x23, x9, #0x1
    61a0: 14000061     	b	0x6324 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x864>
    61a4: 12800c20     	mov	w0, #-0x62              // =-98
    61a8: 14000085     	b	0x63bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8fc>
    61ac: aa1303e8     	mov	x8, x19
    61b0: b8404d09     	ldr	w9, [x8, #0x4]!
    61b4: 7100053f     	cmp	w9, #0x1
    61b8: 5400018b     	b.lt	0x61e8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x728>
    61bc: 885ffd09     	ldaxr	w9, [x8]
    61c0: 5100052a     	sub	w10, w9, #0x1
    61c4: 880bfd0a     	stlxr	w11, w10, [x8]
    61c8: 35ffffab     	cbnz	w11, 0x61bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x6fc>
    61cc: 7100053f     	cmp	w9, #0x1
    61d0: 54000ca1     	b.ne	0x6364 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8a4>
    61d4: b9400261     	ldr	w1, [x19]
    61d8: 37f80ca1     	tbnz	w1, #0x1f, 0x636c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8ac>
    61dc: 2a0103e0     	mov	w0, w1
    61e0: 94000ad4     	bl	0x8d30 <close@plt>
    61e4: 14000064     	b	0x6374 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8b4>
    61e8: 12800bc0     	mov	w0, #-0x5f              // =-95
    61ec: 14000074     	b	0x63bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8fc>
    61f0: f9402fe8     	ldr	x8, [sp, #0x58]
    61f4: f9400ff4     	ldr	x20, [sp, #0x18]
    61f8: b9402fe9     	ldr	w9, [sp, #0x2c]
    61fc: f94007ed     	ldr	x13, [sp, #0x8]
    6200: 340001a9     	cbz	w9, 0x6234 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x774>
    6204: b9402be9     	ldr	w9, [sp, #0x28]
    6208: 2a0903e9     	mov	w9, w9
    620c: d37ced2a     	lsl	x10, x9, #4
    6210: 8b0a028b     	add	x11, x20, x10
    6214: 8b0a010c     	add	x12, x8, x10
    6218: 9100216a     	add	x10, x11, #0x8
    621c: 9100218b     	add	x11, x12, #0x8
    6220: f841056c     	ldr	x12, [x11], #0x10
    6224: 91000529     	add	x9, x9, #0x1
    6228: eb0d013f     	cmp	x9, x13
    622c: f801054c     	str	x12, [x10], #0x10
    6230: 54ffff83     	b.lo	0x6220 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x760>
    6234: 34fff69c     	cbz	w28, 0x6104 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x644>
    6238: d37ceea9     	lsl	x9, x21, #4
    623c: 90fffffa     	adrp	x26, 0x2000
    6240: 8b09029c     	add	x28, x20, x9
    6244: 8b09011b     	add	x27, x8, x9
    6248: 91227b5a     	add	x26, x26, #0x89e
    624c: aa1503f9     	mov	x25, x21
    6250: 14000007     	b	0x626c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x7ac>
    6254: 91000739     	add	x25, x25, #0x1
    6258: 2a1f03f8     	mov	w24, wzr
    625c: 9100439c     	add	x28, x28, #0x10
    6260: eb16033f     	cmp	x25, x22
    6264: 9100437b     	add	x27, x27, #0x10
    6268: 54fff502     	b.hs	0x6108 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x648>
    626c: f9400660     	ldr	x0, [x19, #0x8]
    6270: b9400361     	ldr	w1, [x27]
    6274: aa1c03e2     	mov	x2, x28
    6278: 94000ab2     	bl	0x8d40 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object@plt>
    627c: f9400364     	ldr	x4, [x27]
    6280: 35000b80     	cbnz	w0, 0x63f0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x930>
    6284: b100089f     	cmn	x4, #0x2
    6288: 54fffe6c     	b.gt	0x6254 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x794>
    628c: f9400668     	ldr	x8, [x19, #0x8]
    6290: 52930081     	mov	w1, #0x9804             // =38916
    6294: 72b80081     	movk	w1, #0xc004, lsl #16
    6298: aa1b03e2     	mov	x2, x27
    629c: b9401100     	ldr	w0, [x8, #0x10]
    62a0: 94000a70     	bl	0x8c60 <ioctl@plt>
    62a4: 34fffd80     	cbz	w0, 0x6254 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x794>
    62a8: f9400364     	ldr	x4, [x27]
    62ac: 90fffffa     	adrp	x26, 0x2000
    62b0: 2a0003f8     	mov	w24, w0
    62b4: 9127675a     	add	x26, x26, #0x9d9
    62b8: 1400004f     	b	0x63f4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x934>
    62bc: 90ffffe1     	adrp	x1, 0x2000
    62c0: 90ffffe2     	adrp	x2, 0x2000
    62c4: 90ffffe3     	adrp	x3, 0x2000
    62c8: 912ac821     	add	x1, x1, #0xab2
    62cc: 91347042     	add	x2, x2, #0xd1c
    62d0: 912f1063     	add	x3, x3, #0xbc4
    62d4: 528000c0     	mov	w0, #0x6                // =6
    62d8: 2a1903e4     	mov	w4, w25
    62dc: 2a1803e5     	mov	w5, w24
    62e0: 94000a04     	bl	0x8af0 <__android_log_print@plt>
    62e4: 12800c20     	mov	w0, #-0x62              // =-98
    62e8: 14000035     	b	0x63bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8fc>
    62ec: b10006a8     	adds	x8, x21, #0x1
    62f0: 54000c82     	b.hs	0x6480 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9c0>
    62f4: b1003d08     	adds	x8, x8, #0xf
    62f8: 54000c42     	b.hs	0x6480 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9c0>
    62fc: 927ced08     	and	x8, x8, #0xfffffffffffffff0
    6300: f1000508     	subs	x8, x8, #0x1
    6304: 54000c23     	b.lo	0x6488 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9c8>
    6308: 91000518     	add	x24, x8, #0x1
    630c: aa1803e0     	mov	x0, x24
    6310: 94000a20     	bl	0x8b90 <_Znwm@plt>
    6314: aa0003f7     	mov	x23, x0
    6318: b2400308     	orr	x8, x24, #0x1
    631c: a90683f5     	stp	x21, x0, [sp, #0x68]
    6320: f90033e8     	str	x8, [sp, #0x60]
    6324: d3607e88     	lsl	x8, x20, #32
    6328: b40000a8     	cbz	x8, 0x633c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x87c>
    632c: aa1703e0     	mov	x0, x23
    6330: aa1603e1     	mov	x1, x22
    6334: aa1503e2     	mov	x2, x21
    6338: 94000a1e     	bl	0x8bb0 <memcpy@plt>
    633c: 91012260     	add	x0, x19, #0x48
    6340: 38356aff     	strb	wzr, [x23, x21]
    6344: 910183e1     	add	x1, sp, #0x60
    6348: 94000a82     	bl	0x8d50 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_@plt>
    634c: aa1903e0     	mov	x0, x25
    6350: 94000a3c     	bl	0x8c40 <pthread_mutex_unlock@plt>
    6354: 394183e8     	ldrb	w8, [sp, #0x60]
    6358: 36000068     	tbz	w8, #0x0, 0x6364 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8a4>
    635c: f9403be0     	ldr	x0, [sp, #0x70]
    6360: 94000a1c     	bl	0x8bd0 <_ZdlPv@plt>
    6364: 2a1f03e0     	mov	w0, wzr
    6368: 14000015     	b	0x63bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8fc>
    636c: f9400660     	ldr	x0, [x19, #0x8]
    6370: 94000a7c     	bl	0x8d60 <_ZN13MinkCBContext13clearLocalObjEi@plt>
    6374: f9400a75     	ldr	x21, [x19, #0x10]
    6378: a900fe7f     	stp	xzr, xzr, [x19, #0x8]
    637c: b40001b5     	cbz	x21, 0x63b0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8f0>
    6380: 910022a8     	add	x8, x21, #0x8
    6384: c85ffd09     	ldaxr	x9, [x8]
    6388: d100052a     	sub	x10, x9, #0x1
    638c: c80bfd0a     	stlxr	w11, x10, [x8]
    6390: 35ffffab     	cbnz	w11, 0x6384 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8c4>
    6394: b50000e9     	cbnz	x9, 0x63b0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8f0>
    6398: f94002a8     	ldr	x8, [x21]
    639c: aa1503e0     	mov	x0, x21
    63a0: f9400908     	ldr	x8, [x8, #0x10]
    63a4: d63f0100     	blr	x8
    63a8: aa1503e0     	mov	x0, x21
    63ac: 94000a39     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    63b0: aa1303e0     	mov	x0, x19
    63b4: 940009d3     	bl	0x8b00 <free@plt>
    63b8: 2a1f03e0     	mov	w0, wzr
    63bc: f9401768     	ldr	x8, [x27, #0x28]
    63c0: f85f03a9     	ldur	x9, [x29, #-0x10]
    63c4: eb09011f     	cmp	x8, x9
    63c8: 54000641     	b.ne	0x6490 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9d0>
    63cc: a9534ff4     	ldp	x20, x19, [sp, #0x130]
    63d0: a95257f6     	ldp	x22, x21, [sp, #0x120]
    63d4: a9515ff8     	ldp	x24, x23, [sp, #0x110]
    63d8: a95067fa     	ldp	x26, x25, [sp, #0x100]
    63dc: a94f6ffc     	ldp	x28, x27, [sp, #0xf0]
    63e0: a94e7bfd     	ldp	x29, x30, [sp, #0xe0]
    63e4: 910503ff     	add	sp, sp, #0x140
    63e8: d50323bf     	autiasp
    63ec: d65f03c0     	ret
    63f0: 2a0003f8     	mov	w24, w0
    63f4: 90ffffe1     	adrp	x1, 0x2000
    63f8: 912ac821     	add	x1, x1, #0xab2
    63fc: 528000c0     	mov	w0, #0x6                // =6
    6400: aa1a03e2     	mov	x2, x26
    6404: aa1903e3     	mov	x3, x25
    6408: 940009ba     	bl	0x8af0 <__android_log_print@plt>
    640c: d0000019     	adrp	x25, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    6410: 8b151294     	add	x20, x20, x21, lsl #4
    6414: 9129e339     	add	x25, x25, #0xa78
    6418: 1400000a     	b	0x6440 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x980>
    641c: 529fffe1     	mov	w1, #0xffff             // =65535
    6420: aa1703e0     	mov	x0, x23
    6424: aa1f03e2     	mov	x2, xzr
    6428: 2a1f03e3     	mov	w3, wzr
    642c: d63f0260     	blr	x19
    6430: 910006b5     	add	x21, x21, #0x1
    6434: a8817e9f     	stp	xzr, xzr, [x20], #0x10
    6438: eb1602bf     	cmp	x21, x22
    643c: 54ffe662     	b.hs	0x6108 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x648>
    6440: f9400293     	ldr	x19, [x20]
    6444: b4ffff73     	cbz	x19, 0x6430 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x970>
    6448: f9400697     	ldr	x23, [x20, #0x8]
    644c: cb190268     	sub	x8, x19, x25
    6450: 93c80d08     	ror	x8, x8, #0x3
    6454: f1000d1f     	cmp	x8, #0x3
    6458: 54fffe23     	b.lo	0x641c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x95c>
    645c: d2955a80     	mov	x0, #0xaad4             // =43732
    6460: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    6464: f2c518a0     	movk	x0, #0x28c5, lsl #32
    6468: f2e4cac0     	movk	x0, #0x2656, lsl #48
    646c: aa1303e1     	mov	x1, x19
    6470: 940009dc     	bl	0x8be0 <__cfi_slowpath@plt>
    6474: 17ffffea     	b	0x641c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x95c>
    6478: 910183e0     	add	x0, sp, #0x60
    647c: 94000a3d     	bl	0x8d70 <_ZNKSt3__121__basic_string_commonILb1EE20__throw_length_errorEv@plt>
    6480: 2a1f03e0     	mov	w0, wzr
    6484: 94000993     	bl	0x8ad0 <abort@plt>
    6488: 528002a0     	mov	w0, #0x15               // =21
    648c: 94000991     	bl	0x8ad0 <abort@plt>
    6490: 940009d8     	bl	0x8bf0 <__stack_chk_fail@plt>
    6494: 394183e8     	ldrb	w8, [sp, #0x60]
    6498: aa0003f3     	mov	x19, x0
    649c: 36000108     	tbz	w8, #0x0, 0x64bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9fc>
    64a0: f9403be0     	ldr	x0, [sp, #0x70]
    64a4: 14000005     	b	0x64b8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9f8>
    64a8: 3940c3e8     	ldrb	w8, [sp, #0x30]
    64ac: aa0003f3     	mov	x19, x0
    64b0: 36000068     	tbz	w8, #0x0, 0x64bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9fc>
    64b4: f94023e0     	ldr	x0, [sp, #0x40]
    64b8: 940009c6     	bl	0x8bd0 <_ZdlPv@plt>
    64bc: aa1303e0     	mov	x0, x19
    64c0: 94000a00     	bl	0x8cc0 <_Unwind_Resume@plt>

00000000000064c4 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_>:
    64c4: d503233f     	paciasp
    64c8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    64cc: a9014ff4     	stp	x20, x19, [sp, #0x10]
    64d0: 910003fd     	mov	x29, sp
    64d4: a940a009     	ldp	x9, x8, [x0, #0x8]
    64d8: aa0003f3     	mov	x19, x0
    64dc: aa0103f4     	mov	x20, x1
    64e0: eb090108     	subs	x8, x8, x9
    64e4: 54000140     	b.eq	0x650c <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0x48>
    64e8: 9343fd08     	asr	x8, x8, #3
    64ec: 52801549     	mov	w9, #0xaa               // =170
    64f0: 9bc97d0a     	umulh	x10, x8, x9
    64f4: eb0a03ff     	cmp	xzr, x10
    64f8: 540005a1     	b.ne	0x65ac <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0xe8>
    64fc: 9b097d08     	mul	x8, x8, x9
    6500: f100050a     	subs	x10, x8, #0x1
    6504: 54000062     	b.hs	0x6510 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0x4c>
    6508: 14000027     	b	0x65a4 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0xe0>
    650c: aa1f03ea     	mov	x10, xzr
    6510: a9422269     	ldp	x9, x8, [x19, #0x20]
    6514: ab08012b     	adds	x11, x9, x8
    6518: 54000422     	b.hs	0x659c <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0xd8>
    651c: eb0b014a     	subs	x10, x10, x11
    6520: 54000423     	b.lo	0x65a4 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0xe0>
    6524: b500008a     	cbnz	x10, 0x6534 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0x70>
    6528: aa1303e0     	mov	x0, x19
    652c: 94000a15     	bl	0x8d80 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv@plt>
    6530: a9422269     	ldp	x9, x8, [x19, #0x20]
    6534: ab090108     	adds	x8, x8, x9
    6538: 54000322     	b.hs	0x659c <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0xd8>
    653c: a940aa69     	ldp	x9, x10, [x19, #0x8]
    6540: eb09015f     	cmp	x10, x9
    6544: 54000160     	b.eq	0x6570 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0xac>
    6548: b202c7ea     	mov	x10, #-0x3f3f3f3f3f3f3f40 // =-4557430888798830400
    654c: f298182a     	movk	x10, #0xc0c1
    6550: 9bca7d0a     	umulh	x10, x8, x10
    6554: d347fd4a     	lsr	x10, x10, #7
    6558: f86a7929     	ldr	x9, [x9, x10, lsl #3]
    655c: 5280154b     	mov	w11, #0xaa              // =170
    6560: 9b0ba148     	msub	x8, x10, x11, x8
    6564: 5280030a     	mov	w10, #0x18              // =24
    6568: 9b0a2500     	madd	x0, x8, x10, x9
    656c: 14000002     	b	0x6574 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0xb0>
    6570: aa1f03e0     	mov	x0, xzr
    6574: aa1403e1     	mov	x1, x20
    6578: 940009e6     	bl	0x8d10 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>
    657c: f9401668     	ldr	x8, [x19, #0x28]
    6580: b1000508     	adds	x8, x8, #0x1
    6584: 540000c2     	b.hs	0x659c <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_+0xd8>
    6588: f9001668     	str	x8, [x19, #0x28]
    658c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    6590: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    6594: d50323bf     	autiasp
    6598: d65f03c0     	ret
    659c: 2a1f03e0     	mov	w0, wzr
    65a0: 9400094c     	bl	0x8ad0 <abort@plt>
    65a4: 528002a0     	mov	w0, #0x15               // =21
    65a8: 9400094a     	bl	0x8ad0 <abort@plt>
    65ac: 52800180     	mov	w0, #0xc                // =12
    65b0: 94000948     	bl	0x8ad0 <abort@plt>

00000000000065b4 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi>:
    65b4: d503233f     	paciasp
    65b8: d10183ff     	sub	sp, sp, #0x60
    65bc: a9027bfd     	stp	x29, x30, [sp, #0x20]
    65c0: f9001bf7     	str	x23, [sp, #0x30]
    65c4: a90457f6     	stp	x22, x21, [sp, #0x40]
    65c8: a9054ff4     	stp	x20, x19, [sp, #0x50]
    65cc: 910083fd     	add	x29, sp, #0x20
    65d0: d53bd057     	mrs	x23, TPIDR_EL0
    65d4: f94016e8     	ldr	x8, [x23, #0x28]
    65d8: aa0303f3     	mov	x19, x3
    65dc: aa0103f5     	mov	x21, x1
    65e0: f81f83a8     	stur	x8, [x29, #-0x8]
    65e4: b4000481     	cbz	x1, 0x6674 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0xc0>
    65e8: d0000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    65ec: 9129e108     	add	x8, x8, #0xa78
    65f0: aa0203f4     	mov	x20, x2
    65f4: eb0802bf     	cmp	x21, x8
    65f8: 54000440     	b.eq	0x6680 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0xcc>
    65fc: d0000009     	adrp	x9, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    6600: 9129e129     	add	x9, x9, #0xa78
    6604: cb0902a9     	sub	x9, x21, x9
    6608: 93c90d29     	ror	x9, x9, #0x3
    660c: aa0003f6     	mov	x22, x0
    6610: 52800088     	mov	w8, #0x4                // =4
    6614: f1000d3f     	cmp	x9, #0x3
    6618: a900a3f3     	stp	x19, x8, [sp, #0x8]
    661c: 54000902     	b.hs	0x673c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x188>
    6620: 910023e2     	add	x2, sp, #0x8
    6624: 529fffa1     	mov	w1, #0xfffd             // =65533
    6628: 52800203     	mov	w3, #0x10               // =16
    662c: aa1403e0     	mov	x0, x20
    6630: d63f02a0     	blr	x21
    6634: 35000300     	cbnz	w0, 0x6694 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0xe0>
    6638: b9400260     	ldr	w0, [x19]
    663c: 37f802c0     	tbnz	w0, #0x1f, 0x6694 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0xe0>
    6640: 528c4001     	mov	w1, #0x6200             // =25088
    6644: 928000e8     	mov	x8, #-0x8               // =-8
    6648: 910023e2     	add	x2, sp, #0x8
    664c: 72a80101     	movk	w1, #0x4008, lsl #16
    6650: f90007e8     	str	x8, [sp, #0x8]
    6654: 94000983     	bl	0x8c60 <ioctl@plt>
    6658: 340003c0     	cbz	w0, 0x66d0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x11c>
    665c: 94000985     	bl	0x8c70 <__errno@plt>
    6660: b9400008     	ldr	w8, [x0]
    6664: 7100591f     	cmp	w8, #0x16
    6668: 54000341     	b.ne	0x66d0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x11c>
    666c: 2a1f03f5     	mov	w21, wzr
    6670: 14000027     	b	0x670c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x158>
    6674: 12800008     	mov	w8, #-0x1               // =-1
    6678: b9000268     	str	w8, [x19]
    667c: 14000024     	b	0x670c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x158>
    6680: b4000374     	cbz	x20, 0x66ec <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x138>
    6684: b9400288     	ldr	w8, [x20]
    6688: 2a1f03f5     	mov	w21, wzr
    668c: b9000268     	str	w8, [x19]
    6690: 1400001f     	b	0x670c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x158>
    6694: aa1603e0     	mov	x0, x22
    6698: aa1503e1     	mov	x1, x21
    669c: aa1403e2     	mov	x2, x20
    66a0: aa1303e3     	mov	x3, x19
    66a4: 940009bb     	bl	0x8d90 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi@plt>
    66a8: 2a0003f5     	mov	w21, w0
    66ac: 34000300     	cbz	w0, 0x670c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x158>
    66b0: 90ffffe1     	adrp	x1, 0x2000
    66b4: 90ffffe2     	adrp	x2, 0x2000
    66b8: 912ac821     	add	x1, x1, #0xab2
    66bc: 91314842     	add	x2, x2, #0xc52
    66c0: 528000c0     	mov	w0, #0x6                // =6
    66c4: 2a1503e3     	mov	w3, w21
    66c8: 9400090a     	bl	0x8af0 <__android_log_print@plt>
    66cc: 14000010     	b	0x670c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x158>
    66d0: b9400263     	ldr	w3, [x19]
    66d4: 90ffffe1     	adrp	x1, 0x2000
    66d8: 90ffffe2     	adrp	x2, 0x2000
    66dc: 912ac821     	add	x1, x1, #0xab2
    66e0: 9137b842     	add	x2, x2, #0xdee
    66e4: 528000c0     	mov	w0, #0x6                // =6
    66e8: 14000007     	b	0x6704 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x150>
    66ec: 90ffffe1     	adrp	x1, 0x2000
    66f0: 90ffffe2     	adrp	x2, 0x2000
    66f4: 912ac821     	add	x1, x1, #0xab2
    66f8: 911f3042     	add	x2, x2, #0x7cc
    66fc: 528000c0     	mov	w0, #0x6                // =6
    6700: 2a1f03e3     	mov	w3, wzr
    6704: 940008fb     	bl	0x8af0 <__android_log_print@plt>
    6708: 12800b75     	mov	w21, #-0x5c             // =-92
    670c: f94016e8     	ldr	x8, [x23, #0x28]
    6710: f85f83a9     	ldur	x9, [x29, #-0x8]
    6714: eb09011f     	cmp	x8, x9
    6718: 54000201     	b.ne	0x6758 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x1a4>
    671c: 2a1503e0     	mov	w0, w21
    6720: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    6724: a94457f6     	ldp	x22, x21, [sp, #0x40]
    6728: f9401bf7     	ldr	x23, [sp, #0x30]
    672c: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    6730: 910183ff     	add	sp, sp, #0x60
    6734: d50323bf     	autiasp
    6738: d65f03c0     	ret
    673c: d2955a80     	mov	x0, #0xaad4             // =43732
    6740: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    6744: f2c518a0     	movk	x0, #0x28c5, lsl #32
    6748: f2e4cac0     	movk	x0, #0x2656, lsl #48
    674c: aa1503e1     	mov	x1, x21
    6750: 94000924     	bl	0x8be0 <__cfi_slowpath@plt>
    6754: 17ffffb3     	b	0x6620 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x6c>
    6758: 94000926     	bl	0x8bf0 <__stack_chk_fail@plt>

000000000000675c <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv>:
    675c: d503233f     	paciasp
    6760: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    6764: f9000bf3     	str	x19, [sp, #0x10]
    6768: 910003fd     	mov	x29, sp
    676c: f9401009     	ldr	x9, [x0, #0x20]
    6770: f9400408     	ldr	x8, [x0, #0x8]
    6774: b202c7ea     	mov	x10, #-0x3f3f3f3f3f3f3f40 // =-4557430888798830400
    6778: f298182a     	movk	x10, #0xc0c1
    677c: 9bca7d2a     	umulh	x10, x9, x10
    6780: d347fd4a     	lsr	x10, x10, #7
    6784: f86a7908     	ldr	x8, [x8, x10, lsl #3]
    6788: 5280154b     	mov	w11, #0xaa              // =170
    678c: 9b0ba549     	msub	x9, x10, x11, x9
    6790: 5280030a     	mov	w10, #0x18              // =24
    6794: 9b0a7d2a     	mul	x10, x9, x10
    6798: 386a690a     	ldrb	w10, [x8, x10]
    679c: aa0003f3     	mov	x19, x0
    67a0: 360000aa     	tbz	w10, #0x0, 0x67b4 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv+0x58>
    67a4: 5280030a     	mov	w10, #0x18              // =24
    67a8: 9b0a2128     	madd	x8, x9, x10, x8
    67ac: f9400900     	ldr	x0, [x8, #0x10]
    67b0: 94000908     	bl	0x8bd0 <_ZdlPv@plt>
    67b4: f9401668     	ldr	x8, [x19, #0x28]
    67b8: f1000508     	subs	x8, x8, #0x1
    67bc: 540002c3     	b.lo	0x6814 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv+0xb8>
    67c0: f9401269     	ldr	x9, [x19, #0x20]
    67c4: f9001668     	str	x8, [x19, #0x28]
    67c8: b1000529     	adds	x9, x9, #0x1
    67cc: 54000282     	b.hs	0x681c <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv+0xc0>
    67d0: f105513f     	cmp	x9, #0x154
    67d4: f9001269     	str	x9, [x19, #0x20]
    67d8: 54000163     	b.lo	0x6804 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv+0xa8>
    67dc: f9400668     	ldr	x8, [x19, #0x8]
    67e0: f9400100     	ldr	x0, [x8]
    67e4: 940008fb     	bl	0x8bd0 <_ZdlPv@plt>
    67e8: f9400668     	ldr	x8, [x19, #0x8]
    67ec: f9401269     	ldr	x9, [x19, #0x20]
    67f0: 9100210a     	add	x10, x8, #0x8
    67f4: f102a928     	subs	x8, x9, #0xaa
    67f8: f900066a     	str	x10, [x19, #0x8]
    67fc: 540000c3     	b.lo	0x6814 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv+0xb8>
    6800: f9001268     	str	x8, [x19, #0x20]
    6804: f9400bf3     	ldr	x19, [sp, #0x10]
    6808: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    680c: d50323bf     	autiasp
    6810: d65f03c0     	ret
    6814: 528002a0     	mov	w0, #0x15               // =21
    6818: 940008ae     	bl	0x8ad0 <abort@plt>
    681c: 2a1f03e0     	mov	w0, wzr
    6820: 940008ac     	bl	0x8ad0 <abort@plt>
    6824: d503233f     	paciasp
    6828: d10443ff     	sub	sp, sp, #0x110
    682c: a90f7bfd     	stp	x29, x30, [sp, #0xf0]
    6830: a9104ffc     	stp	x28, x19, [sp, #0x100]
    6834: 9103c3fd     	add	x29, sp, #0xf0
    6838: a93917a4     	stp	x4, x5, [x29, #-0x70]
    683c: a93a1fa6     	stp	x6, x7, [x29, #-0x60]
    6840: ad0007e0     	stp	q0, q1, [sp]
    6844: ad010fe2     	stp	q2, q3, [sp, #0x20]
    6848: ad0217e4     	stp	q4, q5, [sp, #0x40]
    684c: ad031fe6     	stp	q6, q7, [sp, #0x60]
    6850: d53bd053     	mrs	x19, TPIDR_EL0
    6854: f9401668     	ldr	x8, [x19, #0x28]
    6858: d101c3aa     	sub	x10, x29, #0x70
    685c: 910003eb     	mov	x11, sp
    6860: 6f00e400     	movi	v0.2d, #0000000000000000
    6864: f81f83a8     	stur	x8, [x29, #-0x8]
    6868: 928003e8     	mov	x8, #-0x20              // =-32
    686c: 910083a9     	add	x9, x29, #0x20
    6870: f2dff008     	movk	x8, #0xff80, lsl #32
    6874: 9100814a     	add	x10, x10, #0x20
    6878: 9102016b     	add	x11, x11, #0x80
    687c: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    6880: a93d2ba9     	stp	x9, x10, [x29, #-0x30]
    6884: a93e23ab     	stp	x11, x8, [x29, #-0x20]
    6888: ad7e87a0     	ldp	q0, q1, [x29, #-0x30]
    688c: 90ffffe2     	adrp	x2, 0x2000
    6890: 9131ec42     	add	x2, x2, #0xc7b
    6894: d10143a3     	sub	x3, x29, #0x50
    6898: 52800c81     	mov	w1, #0x64               // =100
    689c: ad3d87a0     	stp	q0, q1, [x29, #-0x50]
    68a0: 94000940     	bl	0x8da0 <vsnprintf@plt>
    68a4: f9401668     	ldr	x8, [x19, #0x28]
    68a8: f85f83a9     	ldur	x9, [x29, #-0x8]
    68ac: eb09011f     	cmp	x8, x9
    68b0: 540000c1     	b.ne	0x68c8 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv+0x16c>
    68b4: a9504ffc     	ldp	x28, x19, [sp, #0x100]
    68b8: a94f7bfd     	ldp	x29, x30, [sp, #0xf0]
    68bc: 910443ff     	add	sp, sp, #0x110
    68c0: d50323bf     	autiasp
    68c4: d65f03c0     	ret
    68c8: 940008ca     	bl	0x8bf0 <__stack_chk_fail@plt>

00000000000068cc <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv>:
    68cc: d503233f     	paciasp
    68d0: d101c3ff     	sub	sp, sp, #0x70
    68d4: a9047bfd     	stp	x29, x30, [sp, #0x40]
    68d8: a90557f6     	stp	x22, x21, [sp, #0x50]
    68dc: a9064ff4     	stp	x20, x19, [sp, #0x60]
    68e0: 910103fd     	add	x29, sp, #0x40
    68e4: d53bd055     	mrs	x21, TPIDR_EL0
    68e8: f94016a8     	ldr	x8, [x21, #0x28]
    68ec: aa0003f3     	mov	x19, x0
    68f0: f81f83a8     	stur	x8, [x29, #-0x8]
    68f4: f9401008     	ldr	x8, [x0, #0x20]
    68f8: f102a908     	subs	x8, x8, #0xaa
    68fc: 54000143     	b.lo	0x6924 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x58>
    6900: f9400669     	ldr	x9, [x19, #0x8]
    6904: f9001268     	str	x8, [x19, #0x20]
    6908: f8408528     	ldr	x8, [x9], #0x8
    690c: f9000be8     	str	x8, [sp, #0x10]
    6910: f9000669     	str	x9, [x19, #0x8]
    6914: 910043e1     	add	x1, sp, #0x10
    6918: aa1303e0     	mov	x0, x19
    691c: 94000074     	bl	0x6aec <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x220>
    6920: 14000044     	b	0x6a30 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x164>
    6924: a9412668     	ldp	x8, x9, [x19, #0x10]
    6928: a9402a6b     	ldp	x11, x10, [x19]
    692c: cb0a0116     	sub	x22, x8, x10
    6930: cb0b012a     	sub	x10, x9, x11
    6934: eb0a02df     	cmp	x22, x10
    6938: 54000142     	b.hs	0x6960 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x94>
    693c: 5281fe00     	mov	w0, #0xff0              // =4080
    6940: eb08013f     	cmp	x9, x8
    6944: 540008a0     	b.eq	0x6a58 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x18c>
    6948: 94000892     	bl	0x8b90 <_Znwm@plt>
    694c: f9000be0     	str	x0, [sp, #0x10]
    6950: 910043e1     	add	x1, sp, #0x10
    6954: aa1303e0     	mov	x0, x19
    6958: 94000916     	bl	0x8db0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_@plt>
    695c: 14000035     	b	0x6a30 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x164>
    6960: 9343fd48     	asr	x8, x10, #3
    6964: ab080108     	adds	x8, x8, x8
    6968: 54000b82     	b.hs	0x6ad8 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x20c>
    696c: f100011f     	cmp	x8, #0x0
    6970: 9a9f1508     	csinc	x8, x8, xzr, ne
    6974: d37df114     	lsl	x20, x8, #3
    6978: 91006269     	add	x9, x19, #0x18
    697c: aa1403e0     	mov	x0, x20
    6980: f9001be9     	str	x9, [sp, #0x30]
    6984: 94000883     	bl	0x8b90 <_Znwm@plt>
    6988: 8b160008     	add	x8, x0, x22
    698c: 8b140009     	add	x9, x0, x20
    6990: a90123e0     	stp	x0, x8, [sp, #0x10]
    6994: a90227e8     	stp	x8, x9, [sp, #0x20]
    6998: 5281fe00     	mov	w0, #0xff0              // =4080
    699c: 9400087d     	bl	0x8b90 <_Znwm@plt>
    69a0: aa0003f4     	mov	x20, x0
    69a4: f90007e0     	str	x0, [sp, #0x8]
    69a8: 910043e0     	add	x0, sp, #0x10
    69ac: 910023e1     	add	x1, sp, #0x8
    69b0: 94000904     	bl	0x8dc0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_@plt>
    69b4: f9400a74     	ldr	x20, [x19, #0x10]
    69b8: 91002296     	add	x22, x20, #0x8
    69bc: f9400668     	ldr	x8, [x19, #0x8]
    69c0: eb08029f     	cmp	x20, x8
    69c4: 540000e0     	b.eq	0x69e0 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x114>
    69c8: d1002294     	sub	x20, x20, #0x8
    69cc: d10022d6     	sub	x22, x22, #0x8
    69d0: 910043e0     	add	x0, sp, #0x10
    69d4: aa1403e1     	mov	x1, x20
    69d8: 940008fe     	bl	0x8dd0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_@plt>
    69dc: 17fffff8     	b	0x69bc <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0xf0>
    69e0: f9400260     	ldr	x0, [x19]
    69e4: 3dc007e1     	ldr	q1, [sp, #0x10]
    69e8: 3dc00be0     	ldr	q0, [sp, #0x20]
    69ec: a90153e0     	stp	x0, x20, [sp, #0x10]
    69f0: a9412269     	ldp	x9, x8, [x19, #0x10]
    69f4: eb14013f     	cmp	x9, x20
    69f8: a90223e9     	stp	x9, x8, [sp, #0x20]
    69fc: ad000261     	stp	q1, q0, [x19]
    6a00: 540000c0     	b.eq	0x6a18 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x14c>
    6a04: cb16012a     	sub	x10, x9, x22
    6a08: 9280000b     	mov	x11, #-0x1              // =-1
    6a0c: ca4a0d6a     	eor	x10, x11, x10, lsr #3
    6a10: 8b0a0d29     	add	x9, x9, x10, lsl #3
    6a14: f90013e9     	str	x9, [sp, #0x20]
    6a18: b40000c0     	cbz	x0, 0x6a30 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x164>
    6a1c: cb000108     	sub	x8, x8, x0
    6a20: 9343fd08     	asr	x8, x8, #3
    6a24: d37dfd08     	lsr	x8, x8, #61
    6a28: b5000588     	cbnz	x8, 0x6ad8 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x20c>
    6a2c: 94000869     	bl	0x8bd0 <_ZdlPv@plt>
    6a30: f94016a8     	ldr	x8, [x21, #0x28]
    6a34: f85f83a9     	ldur	x9, [x29, #-0x8]
    6a38: eb09011f     	cmp	x8, x9
    6a3c: 54000221     	b.ne	0x6a80 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x1b4>
    6a40: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    6a44: a94557f6     	ldp	x22, x21, [sp, #0x50]
    6a48: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    6a4c: 9101c3ff     	add	sp, sp, #0x70
    6a50: d50323bf     	autiasp
    6a54: d65f03c0     	ret
    6a58: 9400084e     	bl	0x8b90 <_Znwm@plt>
    6a5c: f9000be0     	str	x0, [sp, #0x10]
    6a60: 910043e1     	add	x1, sp, #0x10
    6a64: aa1303e0     	mov	x0, x19
    6a68: 940008de     	bl	0x8de0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_@plt>
    6a6c: f9400668     	ldr	x8, [x19, #0x8]
    6a70: f8408509     	ldr	x9, [x8], #0x8
    6a74: f9000be9     	str	x9, [sp, #0x10]
    6a78: f9000668     	str	x8, [x19, #0x8]
    6a7c: 17ffffa6     	b	0x6914 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x48>
    6a80: 9400085c     	bl	0x8bf0 <__stack_chk_fail@plt>
    6a84: aa0003f3     	mov	x19, x0
    6a88: aa1403e0     	mov	x0, x20
    6a8c: 94000851     	bl	0x8bd0 <_ZdlPv@plt>
    6a90: 14000003     	b	0x6a9c <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x1d0>
    6a94: 14000001     	b	0x6a98 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x1cc>
    6a98: aa0003f3     	mov	x19, x0
    6a9c: a941a3e9     	ldp	x9, x8, [sp, #0x18]
    6aa0: eb090109     	subs	x9, x8, x9
    6aa4: 540000c0     	b.eq	0x6abc <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x1f0>
    6aa8: d1002129     	sub	x9, x9, #0x8
    6aac: 9280000a     	mov	x10, #-0x1              // =-1
    6ab0: ca490d49     	eor	x9, x10, x9, lsr #3
    6ab4: 8b090d08     	add	x8, x8, x9, lsl #3
    6ab8: f90013e8     	str	x8, [sp, #0x20]
    6abc: f9400be0     	ldr	x0, [sp, #0x10]
    6ac0: b4000120     	cbz	x0, 0x6ae4 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x218>
    6ac4: f94017e8     	ldr	x8, [sp, #0x28]
    6ac8: cb000108     	sub	x8, x8, x0
    6acc: 9343fd08     	asr	x8, x8, #3
    6ad0: d37dfd08     	lsr	x8, x8, #61
    6ad4: b4000068     	cbz	x8, 0x6ae0 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x214>
    6ad8: 52800180     	mov	w0, #0xc                // =12
    6adc: 940007fd     	bl	0x8ad0 <abort@plt>
    6ae0: 9400083c     	bl	0x8bd0 <_ZdlPv@plt>
    6ae4: aa1303e0     	mov	x0, x19
    6ae8: 94000876     	bl	0x8cc0 <_Unwind_Resume@plt>
    6aec: d503233f     	paciasp
    6af0: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    6af4: a90167fa     	stp	x26, x25, [sp, #0x10]
    6af8: a9025ff8     	stp	x24, x23, [sp, #0x20]
    6afc: a90357f6     	stp	x22, x21, [sp, #0x30]
    6b00: a9044ff4     	stp	x20, x19, [sp, #0x40]
    6b04: 910003fd     	mov	x29, sp
    6b08: a9412018     	ldp	x24, x8, [x0, #0x10]
    6b0c: aa0103f4     	mov	x20, x1
    6b10: aa0003f3     	mov	x19, x0
    6b14: eb08031f     	cmp	x24, x8
    6b18: aa1803e8     	mov	x8, x24
    6b1c: 540006e1     	b.ne	0x6bf8 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x32c>
    6b20: a9405676     	ldp	x22, x21, [x19]
    6b24: eb1602a8     	subs	x8, x21, x22
    6b28: 540002e9     	b.ls	0x6b84 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x2b8>
    6b2c: 9343fd08     	asr	x8, x8, #3
    6b30: 91000509     	add	x9, x8, #0x1
    6b34: 9100090a     	add	x10, x8, #0x2
    6b38: f100013f     	cmp	x9, #0x0
    6b3c: 9a88b548     	csinc	x8, x10, x8, lt
    6b40: eb150309     	subs	x9, x24, x21
    6b44: 9341fd18     	asr	x24, x8, #1
    6b48: cb180eb6     	sub	x22, x21, x24, lsl #3
    6b4c: 9343fd37     	asr	x23, x9, #3
    6b50: 54000100     	b.eq	0x6b70 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x2a4>
    6b54: eb57f7ff     	cmp	xzr, x23, lsr #61
    6b58: 54000681     	b.ne	0x6c28 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x35c>
    6b5c: d37df2e2     	lsl	x2, x23, #3
    6b60: aa1603e0     	mov	x0, x22
    6b64: aa1503e1     	mov	x1, x21
    6b68: 940008a2     	bl	0x8df0 <memmove@plt>
    6b6c: f9400675     	ldr	x21, [x19, #0x8]
    6b70: cb1803e9     	neg	x9, x24
    6b74: 8b170ec8     	add	x8, x22, x23, lsl #3
    6b78: 8b090ea9     	add	x9, x21, x9, lsl #3
    6b7c: a900a269     	stp	x9, x8, [x19, #0x8]
    6b80: 1400001e     	b	0x6bf8 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x32c>
    6b84: cb160308     	sub	x8, x24, x22
    6b88: 9343fd19     	asr	x25, x8, #3
    6b8c: ab190328     	adds	x8, x25, x25
    6b90: 540004c2     	b.hs	0x6c28 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x35c>
    6b94: f100011f     	cmp	x8, #0x0
    6b98: 9a9f1508     	csinc	x8, x8, xzr, ne
    6b9c: d37df117     	lsl	x23, x8, #3
    6ba0: d37ff909     	lsl	x9, x8, #1
    6ba4: aa1703e0     	mov	x0, x23
    6ba8: 927df13a     	and	x26, x9, #0xfffffffffffffff8
    6bac: 940007f9     	bl	0x8b90 <_Znwm@plt>
    6bb0: 8b1a0009     	add	x9, x0, x26
    6bb4: eb1802bf     	cmp	x21, x24
    6bb8: 8b17000a     	add	x10, x0, x23
    6bbc: aa0903e8     	mov	x8, x9
    6bc0: 540000c0     	b.eq	0x6bd8 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x30c>
    6bc4: aa0903e8     	mov	x8, x9
    6bc8: f84086ab     	ldr	x11, [x21], #0x8
    6bcc: eb15031f     	cmp	x24, x21
    6bd0: f800850b     	str	x11, [x8], #0x8
    6bd4: 54ffffa1     	b.ne	0x6bc8 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x2fc>
    6bd8: a9002660     	stp	x0, x9, [x19]
    6bdc: a9012a68     	stp	x8, x10, [x19, #0x10]
    6be0: b40000d6     	cbz	x22, 0x6bf8 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x32c>
    6be4: d37dff28     	lsr	x8, x25, #61
    6be8: b5000208     	cbnz	x8, 0x6c28 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv+0x35c>
    6bec: aa1603e0     	mov	x0, x22
    6bf0: 940007f8     	bl	0x8bd0 <_ZdlPv@plt>
    6bf4: f9400a68     	ldr	x8, [x19, #0x10]
    6bf8: f9400289     	ldr	x9, [x20]
    6bfc: a94357f6     	ldp	x22, x21, [sp, #0x30]
    6c00: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    6c04: a94167fa     	ldp	x26, x25, [sp, #0x10]
    6c08: f9000109     	str	x9, [x8]
    6c0c: f9400a68     	ldr	x8, [x19, #0x10]
    6c10: 91002108     	add	x8, x8, #0x8
    6c14: f9000a68     	str	x8, [x19, #0x10]
    6c18: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    6c1c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    6c20: d50323bf     	autiasp
    6c24: d65f03c0     	ret
    6c28: 52800180     	mov	w0, #0xc                // =12
    6c2c: 940007a9     	bl	0x8ad0 <abort@plt>

0000000000006c30 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_>:
    6c30: d503233f     	paciasp
    6c34: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    6c38: a90167fa     	stp	x26, x25, [sp, #0x10]
    6c3c: a9025ff8     	stp	x24, x23, [sp, #0x20]
    6c40: a90357f6     	stp	x22, x21, [sp, #0x30]
    6c44: a9044ff4     	stp	x20, x19, [sp, #0x40]
    6c48: 910003fd     	mov	x29, sp
    6c4c: a9412018     	ldp	x24, x8, [x0, #0x10]
    6c50: aa0103f4     	mov	x20, x1
    6c54: aa0003f3     	mov	x19, x0
    6c58: eb08031f     	cmp	x24, x8
    6c5c: aa1803e8     	mov	x8, x24
    6c60: 540006e1     	b.ne	0x6d3c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0x10c>
    6c64: a9405676     	ldp	x22, x21, [x19]
    6c68: eb1602a8     	subs	x8, x21, x22
    6c6c: 540002e9     	b.ls	0x6cc8 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0x98>
    6c70: 9343fd08     	asr	x8, x8, #3
    6c74: 91000509     	add	x9, x8, #0x1
    6c78: 9100090a     	add	x10, x8, #0x2
    6c7c: f100013f     	cmp	x9, #0x0
    6c80: 9a88b548     	csinc	x8, x10, x8, lt
    6c84: eb150309     	subs	x9, x24, x21
    6c88: 9341fd18     	asr	x24, x8, #1
    6c8c: cb180eb6     	sub	x22, x21, x24, lsl #3
    6c90: 9343fd37     	asr	x23, x9, #3
    6c94: 54000100     	b.eq	0x6cb4 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0x84>
    6c98: eb57f7ff     	cmp	xzr, x23, lsr #61
    6c9c: 54000681     	b.ne	0x6d6c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0x13c>
    6ca0: d37df2e2     	lsl	x2, x23, #3
    6ca4: aa1603e0     	mov	x0, x22
    6ca8: aa1503e1     	mov	x1, x21
    6cac: 94000851     	bl	0x8df0 <memmove@plt>
    6cb0: f9400675     	ldr	x21, [x19, #0x8]
    6cb4: cb1803e9     	neg	x9, x24
    6cb8: 8b170ec8     	add	x8, x22, x23, lsl #3
    6cbc: 8b090ea9     	add	x9, x21, x9, lsl #3
    6cc0: a900a269     	stp	x9, x8, [x19, #0x8]
    6cc4: 1400001e     	b	0x6d3c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0x10c>
    6cc8: cb160308     	sub	x8, x24, x22
    6ccc: 9343fd19     	asr	x25, x8, #3
    6cd0: ab190328     	adds	x8, x25, x25
    6cd4: 540004c2     	b.hs	0x6d6c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0x13c>
    6cd8: f100011f     	cmp	x8, #0x0
    6cdc: 9a9f1508     	csinc	x8, x8, xzr, ne
    6ce0: d37df117     	lsl	x23, x8, #3
    6ce4: d37ff909     	lsl	x9, x8, #1
    6ce8: aa1703e0     	mov	x0, x23
    6cec: 927df13a     	and	x26, x9, #0xfffffffffffffff8
    6cf0: 940007a8     	bl	0x8b90 <_Znwm@plt>
    6cf4: 8b1a0009     	add	x9, x0, x26
    6cf8: eb1802bf     	cmp	x21, x24
    6cfc: 8b17000a     	add	x10, x0, x23
    6d00: aa0903e8     	mov	x8, x9
    6d04: 540000c0     	b.eq	0x6d1c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0xec>
    6d08: aa0903e8     	mov	x8, x9
    6d0c: f84086ab     	ldr	x11, [x21], #0x8
    6d10: eb15031f     	cmp	x24, x21
    6d14: f800850b     	str	x11, [x8], #0x8
    6d18: 54ffffa1     	b.ne	0x6d0c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0xdc>
    6d1c: a9002660     	stp	x0, x9, [x19]
    6d20: a9012a68     	stp	x8, x10, [x19, #0x10]
    6d24: b40000d6     	cbz	x22, 0x6d3c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0x10c>
    6d28: d37dff28     	lsr	x8, x25, #61
    6d2c: b5000208     	cbnz	x8, 0x6d6c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_+0x13c>
    6d30: aa1603e0     	mov	x0, x22
    6d34: 940007a7     	bl	0x8bd0 <_ZdlPv@plt>
    6d38: f9400a68     	ldr	x8, [x19, #0x10]
    6d3c: f9400289     	ldr	x9, [x20]
    6d40: a94357f6     	ldp	x22, x21, [sp, #0x30]
    6d44: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    6d48: a94167fa     	ldp	x26, x25, [sp, #0x10]
    6d4c: f9000109     	str	x9, [x8]
    6d50: f9400a68     	ldr	x8, [x19, #0x10]
    6d54: 91002108     	add	x8, x8, #0x8
    6d58: f9000a68     	str	x8, [x19, #0x10]
    6d5c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    6d60: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    6d64: d50323bf     	autiasp
    6d68: d65f03c0     	ret
    6d6c: 52800180     	mov	w0, #0xc                // =12
    6d70: 94000758     	bl	0x8ad0 <abort@plt>

0000000000006d74 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_>:
    6d74: d503233f     	paciasp
    6d78: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    6d7c: f9000bf9     	str	x25, [sp, #0x10]
    6d80: a9025ff8     	stp	x24, x23, [sp, #0x20]
    6d84: a90357f6     	stp	x22, x21, [sp, #0x30]
    6d88: a9044ff4     	stp	x20, x19, [sp, #0x40]
    6d8c: 910003fd     	mov	x29, sp
    6d90: a9405408     	ldp	x8, x21, [x0]
    6d94: aa0003f3     	mov	x19, x0
    6d98: aa0103f4     	mov	x20, x1
    6d9c: eb0802bf     	cmp	x21, x8
    6da0: 54000060     	b.eq	0x6dac <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x38>
    6da4: aa1503f6     	mov	x22, x21
    6da8: 14000039     	b	0x6e8c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x118>
    6dac: a9412278     	ldp	x24, x8, [x19, #0x10]
    6db0: eb08031f     	cmp	x24, x8
    6db4: 540002e2     	b.hs	0x6e10 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x9c>
    6db8: cb180108     	sub	x8, x8, x24
    6dbc: 9343fd08     	asr	x8, x8, #3
    6dc0: 91000509     	add	x9, x8, #0x1
    6dc4: 9100090a     	add	x10, x8, #0x2
    6dc8: f100013f     	cmp	x9, #0x0
    6dcc: 9a88b548     	csinc	x8, x10, x8, lt
    6dd0: 9341fd17     	asr	x23, x8, #1
    6dd4: eb150308     	subs	x8, x24, x21
    6dd8: 8b170f16     	add	x22, x24, x23, lsl #3
    6ddc: 54000140     	b.eq	0x6e04 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x90>
    6de0: 9343fd08     	asr	x8, x8, #3
    6de4: eb48f7ff     	cmp	xzr, x8, lsr #61
    6de8: 540006a1     	b.ne	0x6ebc <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x148>
    6dec: d37df102     	lsl	x2, x8, #3
    6df0: cb0202d6     	sub	x22, x22, x2
    6df4: aa1603e0     	mov	x0, x22
    6df8: aa1503e1     	mov	x1, x21
    6dfc: 940007fd     	bl	0x8df0 <memmove@plt>
    6e00: f9400a78     	ldr	x24, [x19, #0x10]
    6e04: 8b170f08     	add	x8, x24, x23, lsl #3
    6e08: a900a276     	stp	x22, x8, [x19, #0x8]
    6e0c: 14000020     	b	0x6e8c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x118>
    6e10: cb150108     	sub	x8, x8, x21
    6e14: 9343fd19     	asr	x25, x8, #3
    6e18: ab190328     	adds	x8, x25, x25
    6e1c: 54000502     	b.hs	0x6ebc <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x148>
    6e20: f100011f     	cmp	x8, #0x0
    6e24: 9a9f1508     	csinc	x8, x8, xzr, ne
    6e28: d37ff909     	lsl	x9, x8, #1
    6e2c: d37df117     	lsl	x23, x8, #3
    6e30: 91001929     	add	x9, x9, #0x6
    6e34: aa1703e0     	mov	x0, x23
    6e38: 927df136     	and	x22, x9, #0xfffffffffffffff8
    6e3c: 94000755     	bl	0x8b90 <_Znwm@plt>
    6e40: 8b160016     	add	x22, x0, x22
    6e44: eb1802bf     	cmp	x21, x24
    6e48: 8b170008     	add	x8, x0, x23
    6e4c: aa1603e9     	mov	x9, x22
    6e50: 540000e0     	b.eq	0x6e6c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0xf8>
    6e54: aa1603e9     	mov	x9, x22
    6e58: aa1503ea     	mov	x10, x21
    6e5c: f840854b     	ldr	x11, [x10], #0x8
    6e60: eb0a031f     	cmp	x24, x10
    6e64: f800852b     	str	x11, [x9], #0x8
    6e68: 54ffffa1     	b.ne	0x6e5c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0xe8>
    6e6c: a9005a60     	stp	x0, x22, [x19]
    6e70: a9012269     	stp	x9, x8, [x19, #0x10]
    6e74: b40000d5     	cbz	x21, 0x6e8c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x118>
    6e78: d37dff28     	lsr	x8, x25, #61
    6e7c: b5000208     	cbnz	x8, 0x6ebc <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_+0x148>
    6e80: aa1503e0     	mov	x0, x21
    6e84: 94000753     	bl	0x8bd0 <_ZdlPv@plt>
    6e88: f9400676     	ldr	x22, [x19, #0x8]
    6e8c: f9400288     	ldr	x8, [x20]
    6e90: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    6e94: f9400bf9     	ldr	x25, [sp, #0x10]
    6e98: f81f82c8     	stur	x8, [x22, #-0x8]
    6e9c: f9400668     	ldr	x8, [x19, #0x8]
    6ea0: a94357f6     	ldp	x22, x21, [sp, #0x30]
    6ea4: d1002108     	sub	x8, x8, #0x8
    6ea8: f9000668     	str	x8, [x19, #0x8]
    6eac: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    6eb0: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    6eb4: d50323bf     	autiasp
    6eb8: d65f03c0     	ret
    6ebc: 52800180     	mov	w0, #0xc                // =12
    6ec0: 94000704     	bl	0x8ad0 <abort@plt>

0000000000006ec4 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_>:
    6ec4: d503233f     	paciasp
    6ec8: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    6ecc: a90167fa     	stp	x26, x25, [sp, #0x10]
    6ed0: a9025ff8     	stp	x24, x23, [sp, #0x20]
    6ed4: a90357f6     	stp	x22, x21, [sp, #0x30]
    6ed8: a9044ff4     	stp	x20, x19, [sp, #0x40]
    6edc: 910003fd     	mov	x29, sp
    6ee0: a9412018     	ldp	x24, x8, [x0, #0x10]
    6ee4: aa0103f4     	mov	x20, x1
    6ee8: aa0003f3     	mov	x19, x0
    6eec: eb08031f     	cmp	x24, x8
    6ef0: aa1803e8     	mov	x8, x24
    6ef4: 540006e1     	b.ne	0x6fd0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0x10c>
    6ef8: a9405676     	ldp	x22, x21, [x19]
    6efc: eb1602a8     	subs	x8, x21, x22
    6f00: 540002e9     	b.ls	0x6f5c <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0x98>
    6f04: 9343fd08     	asr	x8, x8, #3
    6f08: 91000509     	add	x9, x8, #0x1
    6f0c: 9100090a     	add	x10, x8, #0x2
    6f10: f100013f     	cmp	x9, #0x0
    6f14: 9a88b548     	csinc	x8, x10, x8, lt
    6f18: eb150309     	subs	x9, x24, x21
    6f1c: 9341fd18     	asr	x24, x8, #1
    6f20: cb180eb6     	sub	x22, x21, x24, lsl #3
    6f24: 9343fd37     	asr	x23, x9, #3
    6f28: 54000100     	b.eq	0x6f48 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0x84>
    6f2c: eb57f7ff     	cmp	xzr, x23, lsr #61
    6f30: 54000681     	b.ne	0x7000 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0x13c>
    6f34: d37df2e2     	lsl	x2, x23, #3
    6f38: aa1603e0     	mov	x0, x22
    6f3c: aa1503e1     	mov	x1, x21
    6f40: 940007ac     	bl	0x8df0 <memmove@plt>
    6f44: f9400675     	ldr	x21, [x19, #0x8]
    6f48: cb1803e9     	neg	x9, x24
    6f4c: 8b170ec8     	add	x8, x22, x23, lsl #3
    6f50: 8b090ea9     	add	x9, x21, x9, lsl #3
    6f54: a900a269     	stp	x9, x8, [x19, #0x8]
    6f58: 1400001e     	b	0x6fd0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0x10c>
    6f5c: cb160308     	sub	x8, x24, x22
    6f60: 9343fd19     	asr	x25, x8, #3
    6f64: ab190328     	adds	x8, x25, x25
    6f68: 540004c2     	b.hs	0x7000 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0x13c>
    6f6c: f100011f     	cmp	x8, #0x0
    6f70: 9a9f1508     	csinc	x8, x8, xzr, ne
    6f74: d37df117     	lsl	x23, x8, #3
    6f78: d37ff909     	lsl	x9, x8, #1
    6f7c: aa1703e0     	mov	x0, x23
    6f80: 927df13a     	and	x26, x9, #0xfffffffffffffff8
    6f84: 94000703     	bl	0x8b90 <_Znwm@plt>
    6f88: 8b1a0009     	add	x9, x0, x26
    6f8c: eb1802bf     	cmp	x21, x24
    6f90: 8b17000a     	add	x10, x0, x23
    6f94: aa0903e8     	mov	x8, x9
    6f98: 540000c0     	b.eq	0x6fb0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0xec>
    6f9c: aa0903e8     	mov	x8, x9
    6fa0: f84086ab     	ldr	x11, [x21], #0x8
    6fa4: eb15031f     	cmp	x24, x21
    6fa8: f800850b     	str	x11, [x8], #0x8
    6fac: 54ffffa1     	b.ne	0x6fa0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0xdc>
    6fb0: a9002660     	stp	x0, x9, [x19]
    6fb4: a9012a68     	stp	x8, x10, [x19, #0x10]
    6fb8: b40000d6     	cbz	x22, 0x6fd0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0x10c>
    6fbc: d37dff28     	lsr	x8, x25, #61
    6fc0: b5000208     	cbnz	x8, 0x7000 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_+0x13c>
    6fc4: aa1603e0     	mov	x0, x22
    6fc8: 94000702     	bl	0x8bd0 <_ZdlPv@plt>
    6fcc: f9400a68     	ldr	x8, [x19, #0x10]
    6fd0: f9400289     	ldr	x9, [x20]
    6fd4: a94357f6     	ldp	x22, x21, [sp, #0x30]
    6fd8: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    6fdc: a94167fa     	ldp	x26, x25, [sp, #0x10]
    6fe0: f9000109     	str	x9, [x8]
    6fe4: f9400a68     	ldr	x8, [x19, #0x10]
    6fe8: 91002108     	add	x8, x8, #0x8
    6fec: f9000a68     	str	x8, [x19, #0x10]
    6ff0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    6ff4: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    6ff8: d50323bf     	autiasp
    6ffc: d65f03c0     	ret
    7000: 52800180     	mov	w0, #0xc                // =12
    7004: 940006b3     	bl	0x8ad0 <abort@plt>

0000000000007008 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_>:
    7008: d503233f     	paciasp
    700c: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    7010: f9000bf9     	str	x25, [sp, #0x10]
    7014: a9025ff8     	stp	x24, x23, [sp, #0x20]
    7018: a90357f6     	stp	x22, x21, [sp, #0x30]
    701c: a9044ff4     	stp	x20, x19, [sp, #0x40]
    7020: 910003fd     	mov	x29, sp
    7024: a9405408     	ldp	x8, x21, [x0]
    7028: aa0003f3     	mov	x19, x0
    702c: aa0103f4     	mov	x20, x1
    7030: eb0802bf     	cmp	x21, x8
    7034: 54000060     	b.eq	0x7040 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x38>
    7038: aa1503f6     	mov	x22, x21
    703c: 14000039     	b	0x7120 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x118>
    7040: a9412278     	ldp	x24, x8, [x19, #0x10]
    7044: eb08031f     	cmp	x24, x8
    7048: 540002e2     	b.hs	0x70a4 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x9c>
    704c: cb180108     	sub	x8, x8, x24
    7050: 9343fd08     	asr	x8, x8, #3
    7054: 91000509     	add	x9, x8, #0x1
    7058: 9100090a     	add	x10, x8, #0x2
    705c: f100013f     	cmp	x9, #0x0
    7060: 9a88b548     	csinc	x8, x10, x8, lt
    7064: 9341fd17     	asr	x23, x8, #1
    7068: eb150308     	subs	x8, x24, x21
    706c: 8b170f16     	add	x22, x24, x23, lsl #3
    7070: 54000140     	b.eq	0x7098 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x90>
    7074: 9343fd08     	asr	x8, x8, #3
    7078: eb48f7ff     	cmp	xzr, x8, lsr #61
    707c: 540006a1     	b.ne	0x7150 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x148>
    7080: d37df102     	lsl	x2, x8, #3
    7084: cb0202d6     	sub	x22, x22, x2
    7088: aa1603e0     	mov	x0, x22
    708c: aa1503e1     	mov	x1, x21
    7090: 94000758     	bl	0x8df0 <memmove@plt>
    7094: f9400a78     	ldr	x24, [x19, #0x10]
    7098: 8b170f08     	add	x8, x24, x23, lsl #3
    709c: a900a276     	stp	x22, x8, [x19, #0x8]
    70a0: 14000020     	b	0x7120 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x118>
    70a4: cb150108     	sub	x8, x8, x21
    70a8: 9343fd19     	asr	x25, x8, #3
    70ac: ab190328     	adds	x8, x25, x25
    70b0: 54000502     	b.hs	0x7150 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x148>
    70b4: f100011f     	cmp	x8, #0x0
    70b8: 9a9f1508     	csinc	x8, x8, xzr, ne
    70bc: d37ff909     	lsl	x9, x8, #1
    70c0: d37df117     	lsl	x23, x8, #3
    70c4: 91001929     	add	x9, x9, #0x6
    70c8: aa1703e0     	mov	x0, x23
    70cc: 927df136     	and	x22, x9, #0xfffffffffffffff8
    70d0: 940006b0     	bl	0x8b90 <_Znwm@plt>
    70d4: 8b160016     	add	x22, x0, x22
    70d8: eb1802bf     	cmp	x21, x24
    70dc: 8b170008     	add	x8, x0, x23
    70e0: aa1603e9     	mov	x9, x22
    70e4: 540000e0     	b.eq	0x7100 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0xf8>
    70e8: aa1603e9     	mov	x9, x22
    70ec: aa1503ea     	mov	x10, x21
    70f0: f840854b     	ldr	x11, [x10], #0x8
    70f4: eb0a031f     	cmp	x24, x10
    70f8: f800852b     	str	x11, [x9], #0x8
    70fc: 54ffffa1     	b.ne	0x70f0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0xe8>
    7100: a9005a60     	stp	x0, x22, [x19]
    7104: a9012269     	stp	x9, x8, [x19, #0x10]
    7108: b40000d5     	cbz	x21, 0x7120 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x118>
    710c: d37dff28     	lsr	x8, x25, #61
    7110: b5000208     	cbnz	x8, 0x7150 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_+0x148>
    7114: aa1503e0     	mov	x0, x21
    7118: 940006ae     	bl	0x8bd0 <_ZdlPv@plt>
    711c: f9400676     	ldr	x22, [x19, #0x8]
    7120: f9400288     	ldr	x8, [x20]
    7124: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    7128: f9400bf9     	ldr	x25, [sp, #0x10]
    712c: f81f82c8     	stur	x8, [x22, #-0x8]
    7130: f9400668     	ldr	x8, [x19, #0x8]
    7134: a94357f6     	ldp	x22, x21, [sp, #0x30]
    7138: d1002108     	sub	x8, x8, #0x8
    713c: f9000668     	str	x8, [x19, #0x8]
    7140: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    7144: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    7148: d50323bf     	autiasp
    714c: d65f03c0     	ret
    7150: 52800180     	mov	w0, #0xc                // =12
    7154: 9400065f     	bl	0x8ad0 <abort@plt>

0000000000007158 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg>:
    7158: d503233f     	paciasp
    715c: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    7160: a9015ff8     	stp	x24, x23, [sp, #0x10]
    7164: a90257f6     	stp	x22, x21, [sp, #0x20]
    7168: a9034ff4     	stp	x20, x19, [sp, #0x30]
    716c: 910003fd     	mov	x29, sp
    7170: b9401429     	ldr	w9, [x1, #0x14]
    7174: f9401428     	ldr	x8, [x1, #0x28]
    7178: aa0203f4     	mov	x20, x2
    717c: aa0103f3     	mov	x19, x1
    7180: 72000d3f     	tst	w9, #0xf
    7184: aa0003f5     	mov	x21, x0
    7188: 540001c0     	b.eq	0x71c0 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x68>
    718c: aa1f03ea     	mov	x10, xzr
    7190: 9100228b     	add	x11, x20, #0x8
    7194: 9100210d     	add	x13, x8, #0x8
    7198: f85f81a9     	ldur	x9, [x13, #-0x8]
    719c: 9100054a     	add	x10, x10, #0x1
    71a0: f81f8169     	stur	x9, [x11, #-0x8]
    71a4: f84105a9     	ldr	x9, [x13], #0x10
    71a8: f8010569     	str	x9, [x11], #0x10
    71ac: b9401669     	ldr	w9, [x19, #0x14]
    71b0: 92400d2c     	and	x12, x9, #0xf
    71b4: eb0c015f     	cmp	x10, x12
    71b8: 54ffff03     	b.lo	0x7198 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x40>
    71bc: 14000002     	b	0x71c4 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x6c>
    71c0: 2a1f03ec     	mov	w12, wzr
    71c4: 12000d2a     	and	w10, w9, #0xf
    71c8: 53041d2b     	ubfx	w11, w9, #4, #4
    71cc: 0b0a016a     	add	w10, w11, w10
    71d0: 6b0a019f     	cmp	w12, w10
    71d4: 54000262     	b.hs	0x7220 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0xc8>
    71d8: 2a0c03e9     	mov	w9, w12
    71dc: d37ced2a     	lsl	x10, x9, #4
    71e0: 8b0a028b     	add	x11, x20, x10
    71e4: 8b0a010a     	add	x10, x8, x10
    71e8: 9100216b     	add	x11, x11, #0x8
    71ec: 9100214c     	add	x12, x10, #0x8
    71f0: f85f818a     	ldur	x10, [x12, #-0x8]
    71f4: 91000529     	add	x9, x9, #0x1
    71f8: f81f816a     	stur	x10, [x11, #-0x8]
    71fc: f841058a     	ldr	x10, [x12], #0x10
    7200: f801056a     	str	x10, [x11], #0x10
    7204: b940166d     	ldr	w13, [x19, #0x14]
    7208: 92400daa     	and	x10, x13, #0xf
    720c: d3441dae     	ubfx	x14, x13, #4, #4
    7210: 8b0a01ca     	add	x10, x14, x10
    7214: eb0a013f     	cmp	x9, x10
    7218: 54fffec3     	b.lo	0x71f0 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x98>
    721c: 2a0d03e9     	mov	w9, w13
    7220: 12000d2b     	and	w11, w9, #0xf
    7224: 53041d2c     	ubfx	w12, w9, #4, #4
    7228: 0b0b018b     	add	w11, w12, w11
    722c: 53082d29     	ubfx	w9, w9, #8, #4
    7230: 0b090169     	add	w9, w11, w9
    7234: 6b09015f     	cmp	w10, w9
    7238: 540002a2     	b.hs	0x728c <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x134>
    723c: 2a0a03f7     	mov	w23, w10
    7240: d37ceee9     	lsl	x9, x23, #4
    7244: 8b090296     	add	x22, x20, x9
    7248: 8b090118     	add	x24, x8, x9
    724c: b9400301     	ldr	w1, [x24]
    7250: aa1503e0     	mov	x0, x21
    7254: aa1603e2     	mov	x2, x22
    7258: 940006ba     	bl	0x8d40 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object@plt>
    725c: b9401668     	ldr	w8, [x19, #0x14]
    7260: 350001a0     	cbnz	w0, 0x7294 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x13c>
    7264: 92400d09     	and	x9, x8, #0xf
    7268: d3441d0a     	ubfx	x10, x8, #4, #4
    726c: d3482d08     	ubfx	x8, x8, #8, #4
    7270: 8b090149     	add	x9, x10, x9
    7274: 910006f7     	add	x23, x23, #0x1
    7278: 8b080128     	add	x8, x9, x8
    727c: 910042d6     	add	x22, x22, #0x10
    7280: eb0802ff     	cmp	x23, x8
    7284: 91004318     	add	x24, x24, #0x10
    7288: 54fffe23     	b.lo	0x724c <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0xf4>
    728c: 2a1f03e0     	mov	w0, wzr
    7290: 14000028     	b	0x7330 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x1d8>
    7294: 72180d1f     	tst	w8, #0xf00
    7298: 540004a0     	b.eq	0x732c <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x1d4>
    729c: d3441d09     	ubfx	x9, x8, #4, #4
    72a0: 92400d08     	and	x8, x8, #0xf
    72a4: 8b080136     	add	x22, x9, x8
    72a8: b0000018     	adrp	x24, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    72ac: 8b161297     	add	x23, x20, x22, lsl #4
    72b0: 9129e318     	add	x24, x24, #0xa78
    72b4: 14000010     	b	0x72f4 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x19c>
    72b8: 529fffe1     	mov	w1, #0xffff             // =65535
    72bc: aa1503e0     	mov	x0, x21
    72c0: aa1f03e2     	mov	x2, xzr
    72c4: 2a1f03e3     	mov	w3, wzr
    72c8: d63f0280     	blr	x20
    72cc: a8817eff     	stp	xzr, xzr, [x23], #0x10
    72d0: b9401668     	ldr	w8, [x19, #0x14]
    72d4: 910006d6     	add	x22, x22, #0x1
    72d8: 92400d09     	and	x9, x8, #0xf
    72dc: d3441d0a     	ubfx	x10, x8, #4, #4
    72e0: 8b090149     	add	x9, x10, x9
    72e4: d3482d08     	ubfx	x8, x8, #8, #4
    72e8: 8b080128     	add	x8, x9, x8
    72ec: eb0802df     	cmp	x22, x8
    72f0: 540001e2     	b.hs	0x732c <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x1d4>
    72f4: f94002f4     	ldr	x20, [x23]
    72f8: b4fffeb4     	cbz	x20, 0x72cc <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x174>
    72fc: f94006f5     	ldr	x21, [x23, #0x8]
    7300: cb180288     	sub	x8, x20, x24
    7304: 93c80d08     	ror	x8, x8, #0x3
    7308: f1000d1f     	cmp	x8, #0x3
    730c: 54fffd63     	b.lo	0x72b8 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x160>
    7310: d2955a80     	mov	x0, #0xaad4             // =43732
    7314: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    7318: f2c518a0     	movk	x0, #0x28c5, lsl #32
    731c: f2e4cac0     	movk	x0, #0x2656, lsl #48
    7320: aa1403e1     	mov	x1, x20
    7324: 9400062f     	bl	0x8be0 <__cfi_slowpath@plt>
    7328: 17ffffe4     	b	0x72b8 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x160>
    732c: 12800b60     	mov	w0, #-0x5c              // =-92
    7330: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    7334: a94257f6     	ldp	x22, x21, [sp, #0x20]
    7338: a9415ff8     	ldp	x24, x23, [sp, #0x10]
    733c: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    7340: d50323bf     	autiasp
    7344: d65f03c0     	ret

0000000000007348 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg>:
    7348: d503233f     	paciasp
    734c: d101c3ff     	sub	sp, sp, #0x70
    7350: a9017bfd     	stp	x29, x30, [sp, #0x10]
    7354: f90013fb     	str	x27, [sp, #0x20]
    7358: a90367fa     	stp	x26, x25, [sp, #0x30]
    735c: a9045ff8     	stp	x24, x23, [sp, #0x40]
    7360: a90557f6     	stp	x22, x21, [sp, #0x50]
    7364: a9064ff4     	stp	x20, x19, [sp, #0x60]
    7368: 910043fd     	add	x29, sp, #0x10
    736c: d53bd056     	mrs	x22, TPIDR_EL0
    7370: f94016c8     	ldr	x8, [x22, #0x28]
    7374: aa0103f3     	mov	x19, x1
    7378: aa0003f4     	mov	x20, x0
    737c: f90007e8     	str	x8, [sp, #0x8]
    7380: b9401429     	ldr	w9, [x1, #0x14]
    7384: f9401437     	ldr	x23, [x1, #0x28]
    7388: 53041d2a     	ubfx	w10, w9, #4, #4
    738c: 92400d28     	and	x8, x9, #0xf
    7390: 3400022a     	cbz	w10, 0x73d4 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x8c>
    7394: d37ced09     	lsl	x9, x8, #4
    7398: 8b0902ea     	add	x10, x23, x9
    739c: 8b09004b     	add	x11, x2, x9
    73a0: 91002149     	add	x9, x10, #0x8
    73a4: 9100216a     	add	x10, x11, #0x8
    73a8: f841054b     	ldr	x11, [x10], #0x10
    73ac: 91000508     	add	x8, x8, #0x1
    73b0: f801052b     	str	x11, [x9], #0x10
    73b4: b940166c     	ldr	w12, [x19, #0x14]
    73b8: 92400d8b     	and	x11, x12, #0xf
    73bc: d3441d8d     	ubfx	x13, x12, #4, #4
    73c0: 8b0b01ab     	add	x11, x13, x11
    73c4: eb0b011f     	cmp	x8, x11
    73c8: 54ffff03     	b.lo	0x73a8 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x60>
    73cc: 2a0c03e9     	mov	w9, w12
    73d0: 14000002     	b	0x73d8 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x90>
    73d4: 0b08014b     	add	w11, w10, w8
    73d8: 53082d2a     	ubfx	w10, w9, #8, #4
    73dc: 12000d2c     	and	w12, w9, #0xf
    73e0: 53041d2d     	ubfx	w13, w9, #4, #4
    73e4: 0b0a0168     	add	w8, w11, w10
    73e8: 0b0c01ab     	add	w11, w13, w12
    73ec: 0b0a016a     	add	w10, w11, w10
    73f0: 530c3d29     	ubfx	w9, w9, #12, #4
    73f4: 0b090149     	add	w9, w10, w9
    73f8: 6b09011f     	cmp	w8, w9
    73fc: 54000782     	b.hs	0x74ec <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1a4>
    7400: 2a0803f9     	mov	w25, w8
    7404: d37cef28     	lsl	x8, x25, #4
    7408: 8b0802e9     	add	x9, x23, x8
    740c: 8b080048     	add	x8, x2, x8
    7410: 2a1f03f5     	mov	w21, wzr
    7414: 9100213a     	add	x26, x9, #0x8
    7418: 9100211b     	add	x27, x8, #0x8
    741c: b90007ff     	str	wzr, [sp, #0x4]
    7420: a97f8b61     	ldp	x1, x2, [x27, #-0x8]
    7424: 910013e3     	add	x3, sp, #0x4
    7428: aa1403e0     	mov	x0, x20
    742c: 94000635     	bl	0x8d00 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi@plt>
    7430: b98007e8     	ldrsw	x8, [sp, #0x4]
    7434: 91000739     	add	x25, x25, #0x1
    7438: 2a150015     	orr	w21, w0, w21
    743c: 9100437b     	add	x27, x27, #0x10
    7440: f81f8348     	stur	x8, [x26, #-0x8]
    7444: b9401288     	ldr	w8, [x20, #0x10]
    7448: b8010748     	str	w8, [x26], #0x10
    744c: b9401668     	ldr	w8, [x19, #0x14]
    7450: 92400d09     	and	x9, x8, #0xf
    7454: d3441d0a     	ubfx	x10, x8, #4, #4
    7458: 8b090149     	add	x9, x10, x9
    745c: d3482d0a     	ubfx	x10, x8, #8, #4
    7460: 8b0a0138     	add	x24, x9, x10
    7464: d34c3d09     	ubfx	x9, x8, #12, #4
    7468: 8b090309     	add	x9, x24, x9
    746c: eb09033f     	cmp	x25, x9
    7470: 54fffd63     	b.lo	0x741c <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0xd4>
    7474: 340003f5     	cbz	w21, 0x74f0 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1a8>
    7478: 12000d09     	and	w9, w8, #0xf
    747c: 53041d0a     	ubfx	w10, w8, #4, #4
    7480: 53082d0b     	ubfx	w11, w8, #8, #4
    7484: 0b090149     	add	w9, w10, w9
    7488: 0b0b0129     	add	w9, w9, w11
    748c: 530c3d0a     	ubfx	w10, w8, #12, #4
    7490: 0b0a0129     	add	w9, w9, w10
    7494: 6b09031f     	cmp	w24, w9
    7498: 540002c2     	b.hs	0x74f0 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1a8>
    749c: 8b1812f7     	add	x23, x23, x24, lsl #4
    74a0: 1400000c     	b	0x74d0 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x188>
    74a4: 12000d09     	and	w9, w8, #0xf
    74a8: 53041d0a     	ubfx	w10, w8, #4, #4
    74ac: 53082d0b     	ubfx	w11, w8, #8, #4
    74b0: 0b090149     	add	w9, w10, w9
    74b4: 0b0b0129     	add	w9, w9, w11
    74b8: 530c3d0a     	ubfx	w10, w8, #12, #4
    74bc: 91000718     	add	x24, x24, #0x1
    74c0: 0b0a0129     	add	w9, w9, w10
    74c4: eb09031f     	cmp	x24, x9
    74c8: 910042f7     	add	x23, x23, #0x10
    74cc: 54000122     	b.hs	0x74f0 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1a8>
    74d0: f94002e1     	ldr	x1, [x23]
    74d4: b100083f     	cmn	x1, #0x2
    74d8: 54fffe6c     	b.gt	0x74a4 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x15c>
    74dc: aa1403e0     	mov	x0, x20
    74e0: 94000620     	bl	0x8d60 <_ZN13MinkCBContext13clearLocalObjEi@plt>
    74e4: b9401668     	ldr	w8, [x19, #0x14]
    74e8: 17ffffef     	b	0x74a4 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x15c>
    74ec: 2a1f03f5     	mov	w21, wzr
    74f0: f94016c8     	ldr	x8, [x22, #0x28]
    74f4: f94007e9     	ldr	x9, [sp, #0x8]
    74f8: eb09011f     	cmp	x8, x9
    74fc: 54000161     	b.ne	0x7528 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1e0>
    7500: 2a1503e0     	mov	w0, w21
    7504: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    7508: a94557f6     	ldp	x22, x21, [sp, #0x50]
    750c: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    7510: a94367fa     	ldp	x26, x25, [sp, #0x30]
    7514: f94013fb     	ldr	x27, [sp, #0x20]
    7518: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    751c: 9101c3ff     	add	sp, sp, #0x70
    7520: d50323bf     	autiasp
    7524: d65f03c0     	ret
    7528: 940005b2     	bl	0x8bf0 <__stack_chk_fail@plt>

000000000000752c <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv>:
    752c: d503233f     	paciasp
    7530: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    7534: f9000bf5     	str	x21, [sp, #0x10]
    7538: a9024ff4     	stp	x20, x19, [sp, #0x20]
    753c: 910003fd     	mov	x29, sp
    7540: 9102a013     	add	x19, x0, #0xa8
    7544: aa0003f4     	mov	x20, x0
    7548: aa1303e0     	mov	x0, x19
    754c: 940005b5     	bl	0x8c20 <pthread_mutex_lock@plt>
    7550: 39440288     	ldrb	w8, [x20, #0x100]
    7554: 350000e8     	cbnz	w8, 0x7570 <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv+0x44>
    7558: 91034295     	add	x21, x20, #0xd0
    755c: aa1503e0     	mov	x0, x21
    7560: aa1303e1     	mov	x1, x19
    7564: 94000627     	bl	0x8e00 <pthread_cond_wait@plt>
    7568: 39440288     	ldrb	w8, [x20, #0x100]
    756c: 34ffff88     	cbz	w8, 0x755c <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv+0x30>
    7570: aa1303e0     	mov	x0, x19
    7574: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    7578: f9400bf5     	ldr	x21, [sp, #0x10]
    757c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    7580: d50323bf     	autiasp
    7584: 140005af     	b	0x8c40 <pthread_mutex_unlock@plt>
    7588: d503233f     	paciasp
    758c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    7590: 910003fd     	mov	x29, sp
    7594: aa0003e1     	mov	x1, x0
    7598: 9400061e     	bl	0x8e10 <_ZN13MinkCBContext7worker2EPS_@plt>
    759c: aa1f03e0     	mov	x0, xzr
    75a0: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    75a4: d50323bf     	autiasp
    75a8: d65f03c0     	ret

00000000000075ac <_ZN13MinkCBContext7worker2EPS_>:
    75ac: d503233f     	paciasp
    75b0: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    75b4: a9016ffc     	stp	x28, x27, [sp, #0x10]
    75b8: a90267fa     	stp	x26, x25, [sp, #0x20]
    75bc: a9035ff8     	stp	x24, x23, [sp, #0x30]
    75c0: a90457f6     	stp	x22, x21, [sp, #0x40]
    75c4: a9054ff4     	stp	x20, x19, [sp, #0x50]
    75c8: 910003fd     	mov	x29, sp
    75cc: d11103ff     	sub	sp, sp, #0x440
    75d0: d53bd057     	mrs	x23, TPIDR_EL0
    75d4: f94016e8     	ldr	x8, [x23, #0x28]
    75d8: aa0103f5     	mov	x21, x1
    75dc: aa0003f4     	mov	x20, x0
    75e0: 9101c3e0     	add	x0, sp, #0x70
    75e4: 52807802     	mov	w2, #0x3c0              // =960
    75e8: 2a1f03e1     	mov	w1, wzr
    75ec: f81f03a8     	stur	x8, [x29, #-0x10]
    75f0: 940005c0     	bl	0x8cf0 <memset@plt>
    75f4: 9400060b     	bl	0x8e20 <pthread_self@plt>
    75f8: 6f00e400     	movi	v0.2d, #0000000000000000
    75fc: 52800208     	mov	w8, #0x10               // =16
    7600: ad0203e0     	stp	q0, q0, [sp, #0x40]
    7604: 3d801be0     	str	q0, [sp, #0x60]
    7608: b9005fe8     	str	w8, [sp, #0x5c]
    760c: f9400e96     	ldr	x22, [x20, #0x18]
    7610: aa0003f3     	mov	x19, x0
    7614: 52800021     	mov	w1, #0x1                // =1
    7618: aa1603e0     	mov	x0, x22
    761c: f90033f6     	str	x22, [sp, #0x60]
    7620: 9400053c     	bl	0x8b10 <calloc@plt>
    7624: f90037e0     	str	x0, [sp, #0x68]
    7628: b50002c0     	cbnz	x0, 0x7680 <_ZN13MinkCBContext7worker2EPS_+0xd4>
    762c: f0ffffc1     	adrp	x1, 0x2000
    7630: f0ffffc2     	adrp	x2, 0x2000
    7634: 912ac821     	add	x1, x1, #0xab2
    7638: 9120f042     	add	x2, x2, #0x83c
    763c: 528000c0     	mov	w0, #0x6                // =6
    7640: aa1603e3     	mov	x3, x22
    7644: 9400052b     	bl	0x8af0 <__android_log_print@plt>
    7648: f94016e8     	ldr	x8, [x23, #0x28]
    764c: f85f03a9     	ldur	x9, [x29, #-0x10]
    7650: eb09011f     	cmp	x8, x9
    7654: 54001c81     	b.ne	0x79e4 <_ZN13MinkCBContext7worker2EPS_+0x438>
    7658: aa1f03e0     	mov	x0, xzr
    765c: 911103ff     	add	sp, sp, #0x440
    7660: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    7664: a94457f6     	ldp	x22, x21, [sp, #0x40]
    7668: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    766c: a94267fa     	ldp	x26, x25, [sp, #0x20]
    7670: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    7674: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    7678: d50323bf     	autiasp
    767c: d65f03c0     	ret
    7680: 394406a8     	ldrb	w8, [x21, #0x101]
    7684: 350019a8     	cbnz	w8, 0x79b8 <_ZN13MinkCBContext7worker2EPS_+0x40c>
    7688: 9101c3e8     	add	x8, sp, #0x70
    768c: b0000017     	adrp	x23, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    7690: f0ffffd6     	adrp	x22, 0x2000
    7694: f0ffffd9     	adrp	x25, 0x2000
    7698: f0ffffd8     	adrp	x24, 0x2000
    769c: f0ffffda     	adrp	x26, 0x2000
    76a0: 5280003c     	mov	w28, #0x1               // =1
    76a4: 9129e2f7     	add	x23, x23, #0xa78
    76a8: 912acad6     	add	x22, x22, #0xab2
    76ac: 912c7b39     	add	x25, x25, #0xb1e
    76b0: 912a3718     	add	x24, x24, #0xa8d
    76b4: 91002108     	add	x8, x8, #0x8
    76b8: 912f5b5a     	add	x26, x26, #0xbd6
    76bc: f90017e8     	str	x8, [sp, #0x28]
    76c0: 14000009     	b	0x76e4 <_ZN13MinkCBContext7worker2EPS_+0x138>
    76c4: f0ffffc2     	adrp	x2, 0x2000
    76c8: 52800060     	mov	w0, #0x3                // =3
    76cc: aa1603e1     	mov	x1, x22
    76d0: 91362842     	add	x2, x2, #0xd8a
    76d4: aa1303e3     	mov	x3, x19
    76d8: 94000506     	bl	0x8af0 <__android_log_print@plt>
    76dc: 394406a8     	ldrb	w8, [x21, #0x101]
    76e0: 350016c8     	cbnz	w8, 0x79b8 <_ZN13MinkCBContext7worker2EPS_+0x40c>
    76e4: b9401280     	ldr	w0, [x20, #0x10]
    76e8: 52930041     	mov	w1, #0x9802             // =38914
    76ec: 910103e2     	add	x2, sp, #0x40
    76f0: 72b80601     	movk	w1, #0xc030, lsl #16
    76f4: 9400055b     	bl	0x8c60 <ioctl@plt>
    76f8: 34000200     	cbz	w0, 0x7738 <_ZN13MinkCBContext7worker2EPS_+0x18c>
    76fc: 2a0003fb     	mov	w27, w0
    7700: 9400055c     	bl	0x8c70 <__errno@plt>
    7704: b9400005     	ldr	w5, [x0]
    7708: 710010bf     	cmp	w5, #0x4
    770c: 54fffdc0     	b.eq	0x76c4 <_ZN13MinkCBContext7worker2EPS_+0x118>
    7710: 71002cbf     	cmp	w5, #0xb
    7714: 540011a1     	b.ne	0x7948 <_ZN13MinkCBContext7worker2EPS_+0x39c>
    7718: 52800060     	mov	w0, #0x3                // =3
    771c: 52800164     	mov	w4, #0xb                // =11
    7720: aa1603e1     	mov	x1, x22
    7724: aa1a03e2     	mov	x2, x26
    7728: aa1303e3     	mov	x3, x19
    772c: 940004f1     	bl	0x8af0 <__android_log_print@plt>
    7730: b90043ff     	str	wzr, [sp, #0x40]
    7734: 17ffffea     	b	0x76dc <_ZN13MinkCBContext7worker2EPS_+0x130>
    7738: 7940a3e8     	ldrh	w8, [sp, #0x50]
    773c: b90043fc     	str	w28, [sp, #0x40]
    7740: 52003d08     	eor	w8, w8, #0xffff
    7744: 350000a8     	cbnz	w8, 0x7758 <_ZN13MinkCBContext7worker2EPS_+0x1ac>
    7748: b9404fe1     	ldr	w1, [sp, #0x4c]
    774c: aa1403e0     	mov	x0, x20
    7750: 94000584     	bl	0x8d60 <_ZN13MinkCBContext13clearLocalObjEi@plt>
    7754: 17ffffe2     	b	0x76dc <_ZN13MinkCBContext7worker2EPS_+0x130>
    7758: b9404fe1     	ldr	w1, [sp, #0x4c]
    775c: 9100c3e2     	add	x2, sp, #0x30
    7760: aa1403e0     	mov	x0, x20
    7764: a9037fff     	stp	xzr, xzr, [sp, #0x30]
    7768: 94000552     	bl	0x8cb0 <_ZN13MinkCBContext11getLocalObjEiP6Object@plt>
    776c: b9004be0     	str	w0, [sp, #0x48]
    7770: 340000e0     	cbz	w0, 0x778c <_ZN13MinkCBContext7worker2EPS_+0x1e0>
    7774: b9404fe3     	ldr	w3, [sp, #0x4c]
    7778: 528000c0     	mov	w0, #0x6                // =6
    777c: aa1603e1     	mov	x1, x22
    7780: aa1803e2     	mov	x2, x24
    7784: 940004db     	bl	0x8af0 <__android_log_print@plt>
    7788: 17ffffd5     	b	0x76dc <_ZN13MinkCBContext7worker2EPS_+0x130>
    778c: 9101c3e0     	add	x0, sp, #0x70
    7790: 52807802     	mov	w2, #0x3c0              // =960
    7794: 2a1f03e1     	mov	w1, wzr
    7798: 94000556     	bl	0x8cf0 <memset@plt>
    779c: 910103e1     	add	x1, sp, #0x40
    77a0: 9101c3e2     	add	x2, sp, #0x70
    77a4: aa1403e0     	mov	x0, x20
    77a8: 940005a2     	bl	0x8e30 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg@plt>
    77ac: b9004be0     	str	w0, [sp, #0x48]
    77b0: 340000e0     	cbz	w0, 0x77cc <_ZN13MinkCBContext7worker2EPS_+0x220>
    77b4: 2a0003e3     	mov	w3, w0
    77b8: 528000c0     	mov	w0, #0x6                // =6
    77bc: aa1603e1     	mov	x1, x22
    77c0: aa1903e2     	mov	x2, x25
    77c4: 940004cb     	bl	0x8af0 <__android_log_print@plt>
    77c8: 17ffffc5     	b	0x76dc <_ZN13MinkCBContext7worker2EPS_+0x130>
    77cc: a94303fb     	ldp	x27, x0, [sp, #0x30]
    77d0: 294a0fe1     	ldp	w1, w3, [sp, #0x50]
    77d4: cb170368     	sub	x8, x27, x23
    77d8: 93c80d08     	ror	x8, x8, #0x3
    77dc: f1000d1f     	cmp	x8, #0x3
    77e0: 540007c2     	b.hs	0x78d8 <_ZN13MinkCBContext7worker2EPS_+0x32c>
    77e4: 9101c3e2     	add	x2, sp, #0x70
    77e8: d63f0360     	blr	x27
    77ec: b94057e8     	ldr	w8, [sp, #0x54]
    77f0: b9004be0     	str	w0, [sp, #0x48]
    77f4: 72180d1f     	tst	w8, #0xf00
    77f8: 54000500     	b.eq	0x7898 <_ZN13MinkCBContext7worker2EPS_+0x2ec>
    77fc: d3441d09     	ubfx	x9, x8, #4, #4
    7800: 92400d08     	and	x8, x8, #0xf
    7804: 8b080138     	add	x24, x9, x8
    7808: f94017e8     	ldr	x8, [sp, #0x28]
    780c: 8b181119     	add	x25, x8, x24, lsl #4
    7810: a97f833b     	ldp	x27, x0, [x25, #-0x8]
    7814: cb170368     	sub	x8, x27, x23
    7818: 93c80d08     	ror	x8, x8, #0x3
    781c: f1000d1f     	cmp	x8, #0x3
    7820: 54000202     	b.hs	0x7860 <_ZN13MinkCBContext7worker2EPS_+0x2b4>
    7824: 529fffe1     	mov	w1, #0xffff             // =65535
    7828: aa1f03e2     	mov	x2, xzr
    782c: 2a1f03e3     	mov	w3, wzr
    7830: d63f0360     	blr	x27
    7834: b94057e8     	ldr	w8, [sp, #0x54]
    7838: 91000718     	add	x24, x24, #0x1
    783c: 91004339     	add	x25, x25, #0x10
    7840: 92400d09     	and	x9, x8, #0xf
    7844: d3441d0a     	ubfx	x10, x8, #4, #4
    7848: 8b090149     	add	x9, x10, x9
    784c: d3482d08     	ubfx	x8, x8, #8, #4
    7850: 8b080128     	add	x8, x9, x8
    7854: eb08031f     	cmp	x24, x8
    7858: 54fffdc3     	b.lo	0x7810 <_ZN13MinkCBContext7worker2EPS_+0x264>
    785c: 1400000a     	b	0x7884 <_ZN13MinkCBContext7worker2EPS_+0x2d8>
    7860: f90013e0     	str	x0, [sp, #0x20]
    7864: d2955a80     	mov	x0, #0xaad4             // =43732
    7868: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    786c: f2c518a0     	movk	x0, #0x28c5, lsl #32
    7870: f2e4cac0     	movk	x0, #0x2656, lsl #48
    7874: aa1b03e1     	mov	x1, x27
    7878: 940004da     	bl	0x8be0 <__cfi_slowpath@plt>
    787c: f94013e0     	ldr	x0, [sp, #0x20]
    7880: 17ffffe9     	b	0x7824 <_ZN13MinkCBContext7worker2EPS_+0x278>
    7884: b9404be0     	ldr	w0, [sp, #0x48]
    7888: f0ffffd9     	adrp	x25, 0x2000
    788c: f0ffffd8     	adrp	x24, 0x2000
    7890: 912c7b39     	add	x25, x25, #0xb1e
    7894: 912a3718     	add	x24, x24, #0xa8d
    7898: 350000c0     	cbnz	w0, 0x78b0 <_ZN13MinkCBContext7worker2EPS_+0x304>
    789c: 910103e1     	add	x1, sp, #0x40
    78a0: 9101c3e2     	add	x2, sp, #0x70
    78a4: aa1403e0     	mov	x0, x20
    78a8: 94000566     	bl	0x8e40 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg@plt>
    78ac: b9004be0     	str	w0, [sp, #0x48]
    78b0: a94303fb     	ldp	x27, x0, [sp, #0x30]
    78b4: cb170368     	sub	x8, x27, x23
    78b8: 93c80d08     	ror	x8, x8, #0x3
    78bc: f1000d1f     	cmp	x8, #0x3
    78c0: 540002e2     	b.hs	0x791c <_ZN13MinkCBContext7worker2EPS_+0x370>
    78c4: 529fffe1     	mov	w1, #0xffff             // =65535
    78c8: aa1f03e2     	mov	x2, xzr
    78cc: 2a1f03e3     	mov	w3, wzr
    78d0: d63f0360     	blr	x27
    78d4: 17ffff82     	b	0x76dc <_ZN13MinkCBContext7worker2EPS_+0x130>
    78d8: f90013e0     	str	x0, [sp, #0x20]
    78dc: d2955a80     	mov	x0, #0xaad4             // =43732
    78e0: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    78e4: f2c518a0     	movk	x0, #0x28c5, lsl #32
    78e8: f2e4cac0     	movk	x0, #0x2656, lsl #48
    78ec: 2a0103f9     	mov	w25, w1
    78f0: aa1b03e1     	mov	x1, x27
    78f4: 2a0303f8     	mov	w24, w3
    78f8: 940004ba     	bl	0x8be0 <__cfi_slowpath@plt>
    78fc: f94013e0     	ldr	x0, [sp, #0x20]
    7900: 2a1803e3     	mov	w3, w24
    7904: f0ffffd8     	adrp	x24, 0x2000
    7908: 2a1903e1     	mov	w1, w25
    790c: f0ffffd9     	adrp	x25, 0x2000
    7910: 912a3718     	add	x24, x24, #0xa8d
    7914: 912c7b39     	add	x25, x25, #0xb1e
    7918: 17ffffb3     	b	0x77e4 <_ZN13MinkCBContext7worker2EPS_+0x238>
    791c: aa0003f8     	mov	x24, x0
    7920: d2955a80     	mov	x0, #0xaad4             // =43732
    7924: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    7928: f2c518a0     	movk	x0, #0x28c5, lsl #32
    792c: f2e4cac0     	movk	x0, #0x2656, lsl #48
    7930: aa1b03e1     	mov	x1, x27
    7934: 940004ab     	bl	0x8be0 <__cfi_slowpath@plt>
    7938: aa1803e0     	mov	x0, x24
    793c: f0ffffd8     	adrp	x24, 0x2000
    7940: 912a3718     	add	x24, x24, #0xa8d
    7944: 17ffffe0     	b	0x78c4 <_ZN13MinkCBContext7worker2EPS_+0x318>
    7948: 7101b0bf     	cmp	w5, #0x6c
    794c: 54000181     	b.ne	0x797c <_ZN13MinkCBContext7worker2EPS_+0x3d0>
    7950: b9401284     	ldr	w4, [x20, #0x10]
    7954: f0ffffc1     	adrp	x1, 0x2000
    7958: f0ffffc2     	adrp	x2, 0x2000
    795c: 912ac821     	add	x1, x1, #0xab2
    7960: 912b2c42     	add	x2, x2, #0xacb
    7964: 528000c0     	mov	w0, #0x6                // =6
    7968: aa1303e3     	mov	x3, x19
    796c: 94000461     	bl	0x8af0 <__android_log_print@plt>
    7970: b9401280     	ldr	w0, [x20, #0x10]
    7974: 940004ef     	bl	0x8d30 <close@plt>
    7978: 14000010     	b	0x79b8 <_ZN13MinkCBContext7worker2EPS_+0x40c>
    797c: 29481fe6     	ldp	w6, w7, [sp, #0x40]
    7980: 294927e8     	ldp	w8, w9, [sp, #0x48]
    7984: 294a2fea     	ldp	w10, w11, [sp, #0x50]
    7988: f0ffffc1     	adrp	x1, 0x2000
    798c: f0ffffc2     	adrp	x2, 0x2000
    7990: 912ac821     	add	x1, x1, #0xab2
    7994: 91327442     	add	x2, x2, #0xc9d
    7998: 528000c0     	mov	w0, #0x6                // =6
    799c: aa1303e3     	mov	x3, x19
    79a0: 2a1b03e4     	mov	w4, w27
    79a4: b9001beb     	str	w11, [sp, #0x18]
    79a8: b90013ea     	str	w10, [sp, #0x10]
    79ac: b9000be9     	str	w9, [sp, #0x8]
    79b0: b90003e8     	str	w8, [sp]
    79b4: 9400044f     	bl	0x8af0 <__android_log_print@plt>
    79b8: f94037e0     	ldr	x0, [sp, #0x68]
    79bc: 94000451     	bl	0x8b00 <free@plt>
    79c0: f0ffffc1     	adrp	x1, 0x2000
    79c4: f0ffffc2     	adrp	x2, 0x2000
    79c8: 912ac821     	add	x1, x1, #0xab2
    79cc: 912d1442     	add	x2, x2, #0xb45
    79d0: 528000c0     	mov	w0, #0x6                // =6
    79d4: aa1303e3     	mov	x3, x19
    79d8: 94000446     	bl	0x8af0 <__android_log_print@plt>
    79dc: aa1f03e0     	mov	x0, xzr
    79e0: 9400051c     	bl	0x8e50 <pthread_exit@plt>
    79e4: 94000483     	bl	0x8bf0 <__stack_chk_fail@plt>

00000000000079e8 <_ZN13MinkCBContext8shutdownEv>:
    79e8: d503233f     	paciasp
    79ec: d10143ff     	sub	sp, sp, #0x50
    79f0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    79f4: f90013f7     	str	x23, [sp, #0x20]
    79f8: a90357f6     	stp	x22, x21, [sp, #0x30]
    79fc: a9044ff4     	stp	x20, x19, [sp, #0x40]
    7a00: 910043fd     	add	x29, sp, #0x10
    7a04: 91020013     	add	x19, x0, #0x80
    7a08: aa0003f4     	mov	x20, x0
    7a0c: aa1303e0     	mov	x0, x19
    7a10: 94000484     	bl	0x8c20 <pthread_mutex_lock@plt>
    7a14: 91016295     	add	x21, x20, #0x58
    7a18: aa1503e0     	mov	x0, x21
    7a1c: 94000481     	bl	0x8c20 <pthread_mutex_lock@plt>
    7a20: a9422296     	ldp	x22, x8, [x20, #0x20]
    7a24: eb0802df     	cmp	x22, x8
    7a28: 540003c0     	b.eq	0x7aa0 <_ZN13MinkCBContext8shutdownEv+0xb8>
    7a2c: b0000017     	adrp	x23, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    7a30: 9129e2f7     	add	x23, x23, #0xa78
    7a34: 14000009     	b	0x7a58 <_ZN13MinkCBContext8shutdownEv+0x70>
    7a38: 529fffe1     	mov	w1, #0xffff             // =65535
    7a3c: aa1f03e2     	mov	x2, xzr
    7a40: 2a1f03e3     	mov	w3, wzr
    7a44: d63f0100     	blr	x8
    7a48: a8817edf     	stp	xzr, xzr, [x22], #0x10
    7a4c: f9401688     	ldr	x8, [x20, #0x28]
    7a50: eb0802df     	cmp	x22, x8
    7a54: 54000260     	b.eq	0x7aa0 <_ZN13MinkCBContext8shutdownEv+0xb8>
    7a58: f94002c8     	ldr	x8, [x22]
    7a5c: b4ffff68     	cbz	x8, 0x7a48 <_ZN13MinkCBContext8shutdownEv+0x60>
    7a60: f94006c0     	ldr	x0, [x22, #0x8]
    7a64: cb170109     	sub	x9, x8, x23
    7a68: 93c90d29     	ror	x9, x9, #0x3
    7a6c: f1000d3f     	cmp	x9, #0x3
    7a70: 54fffe43     	b.lo	0x7a38 <_ZN13MinkCBContext8shutdownEv+0x50>
    7a74: f9000fa0     	str	x0, [x29, #0x18]
    7a78: d2955a80     	mov	x0, #0xaad4             // =43732
    7a7c: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    7a80: f2c518a0     	movk	x0, #0x28c5, lsl #32
    7a84: f2e4cac0     	movk	x0, #0x2656, lsl #48
    7a88: aa0803e1     	mov	x1, x8
    7a8c: f90007e8     	str	x8, [sp, #0x8]
    7a90: 94000454     	bl	0x8be0 <__cfi_slowpath@plt>
    7a94: f9400fa0     	ldr	x0, [x29, #0x18]
    7a98: f94007e8     	ldr	x8, [sp, #0x8]
    7a9c: 17ffffe7     	b	0x7a38 <_ZN13MinkCBContext8shutdownEv+0x50>
    7aa0: aa1503e0     	mov	x0, x21
    7aa4: 94000467     	bl	0x8c40 <pthread_mutex_unlock@plt>
    7aa8: a9442289     	ldp	x9, x8, [x20, #0x40]
    7aac: 5280002a     	mov	w10, #0x1               // =1
    7ab0: 3904068a     	strb	w10, [x20, #0x101]
    7ab4: eb08013f     	cmp	x9, x8
    7ab8: 540001a0     	b.eq	0x7aec <_ZN13MinkCBContext8shutdownEv+0x104>
    7abc: f85f8115     	ldur	x21, [x8, #-0x8]
    7ac0: 52800141     	mov	w1, #0xa                // =10
    7ac4: aa1503e0     	mov	x0, x21
    7ac8: 940004e6     	bl	0x8e60 <pthread_kill@plt>
    7acc: aa1503e0     	mov	x0, x21
    7ad0: aa1f03e1     	mov	x1, xzr
    7ad4: 940004e7     	bl	0x8e70 <pthread_join@plt>
    7ad8: a9442289     	ldp	x9, x8, [x20, #0x40]
    7adc: d1002108     	sub	x8, x8, #0x8
    7ae0: eb08013f     	cmp	x9, x8
    7ae4: f9002688     	str	x8, [x20, #0x48]
    7ae8: 54fffea1     	b.ne	0x7abc <_ZN13MinkCBContext8shutdownEv+0xd4>
    7aec: b9401280     	ldr	w0, [x20, #0x10]
    7af0: 3100041f     	cmn	w0, #0x1
    7af4: 54000080     	b.eq	0x7b04 <_ZN13MinkCBContext8shutdownEv+0x11c>
    7af8: 9400048e     	bl	0x8d30 <close@plt>
    7afc: 12800008     	mov	w8, #-0x1               // =-1
    7b00: b9001288     	str	w8, [x20, #0x10]
    7b04: aa1303e0     	mov	x0, x19
    7b08: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    7b0c: a94357f6     	ldp	x22, x21, [sp, #0x30]
    7b10: f94013f7     	ldr	x23, [sp, #0x20]
    7b14: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    7b18: 910143ff     	add	sp, sp, #0x50
    7b1c: d50323bf     	autiasp
    7b20: 14000448     	b	0x8c40 <pthread_mutex_unlock@plt>
    7b24: d503245f     	bti	c
    7b28: d65f03c0     	ret

0000000000007b2c <_ZN13MinkCBContextC2Emmi>:
    7b2c: d503233f     	paciasp
    7b30: d10343ff     	sub	sp, sp, #0xd0
    7b34: a9077bfd     	stp	x29, x30, [sp, #0x70]
    7b38: f90043fb     	str	x27, [sp, #0x80]
    7b3c: a90967fa     	stp	x26, x25, [sp, #0x90]
    7b40: a90a5ff8     	stp	x24, x23, [sp, #0xa0]
    7b44: a90b57f6     	stp	x22, x21, [sp, #0xb0]
    7b48: a90c4ff4     	stp	x20, x19, [sp, #0xc0]
    7b4c: 9101c3fd     	add	x29, sp, #0x70
    7b50: d53bd05b     	mrs	x27, TPIDR_EL0
    7b54: f9401768     	ldr	x8, [x27, #0x28]
    7b58: aa0003f3     	mov	x19, x0
    7b5c: aa0003fa     	mov	x26, x0
    7b60: aa0003f4     	mov	x20, x0
    7b64: f81f83a8     	stur	x8, [x29, #-0x8]
    7b68: 910043e8     	add	x8, sp, #0x10
    7b6c: aa0103f5     	mov	x21, x1
    7b70: b9001003     	str	w3, [x0, #0x10]
    7b74: 6f00e400     	movi	v0.2d, #0000000000000000
    7b78: f9000c02     	str	x2, [x0, #0x18]
    7b7c: 91004100     	add	x0, x8, #0x10
    7b80: a9007e7f     	stp	xzr, xzr, [x19]
    7b84: f8020f5f     	str	xzr, [x26, #0x20]!
    7b88: f8040e9f     	str	xzr, [x20, #0x40]!
    7b8c: a902fe7f     	stp	xzr, xzr, [x19, #0x28]
    7b90: b9003a7f     	str	wzr, [x19, #0x38]
    7b94: a904fe7f     	stp	xzr, xzr, [x19, #0x48]
    7b98: f90033ff     	str	xzr, [sp, #0x60]
    7b9c: ad0203e0     	stp	q0, q0, [sp, #0x40]
    7ba0: ad0103e0     	stp	q0, q0, [sp, #0x20]
    7ba4: 3d8007e0     	str	q0, [sp, #0x10]
    7ba8: 940004b6     	bl	0x8e80 <sigemptyset@plt>
    7bac: b90013ff     	str	wzr, [sp, #0x10]
    7bb0: d0000008     	adrp	x8, 0x9000
    7bb4: f9419d08     	ldr	x8, [x8, #0x338]
    7bb8: f9000fe8     	str	x8, [sp, #0x18]
    7bbc: 910043e1     	add	x1, sp, #0x10
    7bc0: 52800140     	mov	w0, #0xa                // =10
    7bc4: aa1f03e2     	mov	x2, xzr
    7bc8: 940004b2     	bl	0x8e90 <sigaction@plt>
    7bcc: 52800140     	mov	w0, #0xa                // =10
    7bd0: 52800021     	mov	w1, #0x1                // =1
    7bd4: 940004b3     	bl	0x8ea0 <siginterrupt@plt>
    7bd8: 91016260     	add	x0, x19, #0x58
    7bdc: aa1f03e1     	mov	x1, xzr
    7be0: 94000430     	bl	0x8ca0 <pthread_mutex_init@plt>
    7be4: 91020260     	add	x0, x19, #0x80
    7be8: aa1f03e1     	mov	x1, xzr
    7bec: 9400042d     	bl	0x8ca0 <pthread_mutex_init@plt>
    7bf0: 9102a276     	add	x22, x19, #0xa8
    7bf4: aa1603e0     	mov	x0, x22
    7bf8: aa1f03e1     	mov	x1, xzr
    7bfc: 94000429     	bl	0x8ca0 <pthread_mutex_init@plt>
    7c00: aa1603e0     	mov	x0, x22
    7c04: 94000407     	bl	0x8c20 <pthread_mutex_lock@plt>
    7c08: 7902027f     	strh	wzr, [x19, #0x100]
    7c0c: aa1603e0     	mov	x0, x22
    7c10: 9400040c     	bl	0x8c40 <pthread_mutex_unlock@plt>
    7c14: 91034277     	add	x23, x19, #0xd0
    7c18: aa1703e0     	mov	x0, x23
    7c1c: aa1f03e1     	mov	x1, xzr
    7c20: 940004a4     	bl	0x8eb0 <pthread_cond_init@plt>
    7c24: 9100c3e0     	add	x0, sp, #0x30
    7c28: 940004a6     	bl	0x8ec0 <pthread_attr_init@plt>
    7c2c: 9100c3e0     	add	x0, sp, #0x30
    7c30: 2a1f03e1     	mov	w1, wzr
    7c34: 940004a7     	bl	0x8ed0 <pthread_attr_setdetachstate@plt>
    7c38: b4000375     	cbz	x21, 0x7ca4 <_ZN13MinkCBContextC2Emmi+0x178>
    7c3c: d0000019     	adrp	x25, 0x9000
    7c40: f941a339     	ldr	x25, [x25, #0x340]
    7c44: aa1f03f8     	mov	x24, xzr
    7c48: 14000009     	b	0x7c6c <_ZN13MinkCBContextC2Emmi+0x140>
    7c4c: f94007e9     	ldr	x9, [sp, #0x8]
    7c50: f9000109     	str	x9, [x8]
    7c54: f9402668     	ldr	x8, [x19, #0x48]
    7c58: 91002108     	add	x8, x8, #0x8
    7c5c: f9002668     	str	x8, [x19, #0x48]
    7c60: 91000718     	add	x24, x24, #0x1
    7c64: eb1802bf     	cmp	x21, x24
    7c68: 540001e0     	b.eq	0x7ca4 <_ZN13MinkCBContextC2Emmi+0x178>
    7c6c: f90007ff     	str	xzr, [sp, #0x8]
    7c70: 910023e0     	add	x0, sp, #0x8
    7c74: 9100c3e1     	add	x1, sp, #0x30
    7c78: aa1903e2     	mov	x2, x25
    7c7c: aa1303e3     	mov	x3, x19
    7c80: 94000498     	bl	0x8ee0 <pthread_create@plt>
    7c84: 350003a0     	cbnz	w0, 0x7cf8 <_ZN13MinkCBContextC2Emmi+0x1cc>
    7c88: a944a668     	ldp	x8, x9, [x19, #0x48]
    7c8c: eb09011f     	cmp	x8, x9
    7c90: 54fffde1     	b.ne	0x7c4c <_ZN13MinkCBContextC2Emmi+0x120>
    7c94: 910023e1     	add	x1, sp, #0x8
    7c98: aa1403e0     	mov	x0, x20
    7c9c: 94000495     	bl	0x8ef0 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_@plt>
    7ca0: 17fffff0     	b	0x7c60 <_ZN13MinkCBContextC2Emmi+0x134>
    7ca4: aa1603e0     	mov	x0, x22
    7ca8: 940003de     	bl	0x8c20 <pthread_mutex_lock@plt>
    7cac: 52800028     	mov	w8, #0x1                // =1
    7cb0: 39040268     	strb	w8, [x19, #0x100]
    7cb4: aa1603e0     	mov	x0, x22
    7cb8: 940003e2     	bl	0x8c40 <pthread_mutex_unlock@plt>
    7cbc: aa1703e0     	mov	x0, x23
    7cc0: 94000490     	bl	0x8f00 <pthread_cond_signal@plt>
    7cc4: f9401768     	ldr	x8, [x27, #0x28]
    7cc8: f85f83a9     	ldur	x9, [x29, #-0x8]
    7ccc: eb09011f     	cmp	x8, x9
    7cd0: 540003c1     	b.ne	0x7d48 <_ZN13MinkCBContextC2Emmi+0x21c>
    7cd4: a94c4ff4     	ldp	x20, x19, [sp, #0xc0]
    7cd8: a94b57f6     	ldp	x22, x21, [sp, #0xb0]
    7cdc: a94a5ff8     	ldp	x24, x23, [sp, #0xa0]
    7ce0: a94967fa     	ldp	x26, x25, [sp, #0x90]
    7ce4: f94043fb     	ldr	x27, [sp, #0x80]
    7ce8: a9477bfd     	ldp	x29, x30, [sp, #0x70]
    7cec: 910343ff     	add	sp, sp, #0xd0
    7cf0: d50323bf     	autiasp
    7cf4: d65f03c0     	ret
    7cf8: f0ffffc1     	adrp	x1, 0x2000
    7cfc: f0ffffc2     	adrp	x2, 0x2000
    7d00: 912ac821     	add	x1, x1, #0xab2
    7d04: 9136d042     	add	x2, x2, #0xdb4
    7d08: 528000c0     	mov	w0, #0x6                // =6
    7d0c: aa1803e3     	mov	x3, x24
    7d10: 94000378     	bl	0x8af0 <__android_log_print@plt>
    7d14: aa1303e0     	mov	x0, x19
    7d18: 9400047e     	bl	0x8f10 <_ZN13MinkCBContext8shutdownEv@plt>
    7d1c: 52800100     	mov	w0, #0x8                // =8
    7d20: 940003ec     	bl	0x8cd0 <__cxa_allocate_exception@plt>
    7d24: d0000008     	adrp	x8, 0x9000
    7d28: 9101e108     	add	x8, x8, #0x78
    7d2c: 91004108     	add	x8, x8, #0x10
    7d30: f9000008     	str	x8, [x0]
    7d34: d0000001     	adrp	x1, 0x9000
    7d38: d0000002     	adrp	x2, 0x9000
    7d3c: f941a421     	ldr	x1, [x1, #0x348]
    7d40: f9418c42     	ldr	x2, [x2, #0x318]
    7d44: 940003e7     	bl	0x8ce0 <__cxa_throw@plt>
    7d48: 940003aa     	bl	0x8bf0 <__stack_chk_fail@plt>
    7d4c: 14000002     	b	0x7d54 <_ZN13MinkCBContextC2Emmi+0x228>
    7d50: 14000001     	b	0x7d54 <_ZN13MinkCBContextC2Emmi+0x228>
    7d54: aa0003f5     	mov	x21, x0
    7d58: f9400280     	ldr	x0, [x20]
    7d5c: b4000100     	cbz	x0, 0x7d7c <_ZN13MinkCBContextC2Emmi+0x250>
    7d60: f9402a68     	ldr	x8, [x19, #0x50]
    7d64: f9002660     	str	x0, [x19, #0x48]
    7d68: cb000108     	sub	x8, x8, x0
    7d6c: 9343fd08     	asr	x8, x8, #3
    7d70: d37dfd08     	lsr	x8, x8, #61
    7d74: b5000148     	cbnz	x8, 0x7d9c <_ZN13MinkCBContextC2Emmi+0x270>
    7d78: 94000396     	bl	0x8bd0 <_ZdlPv@plt>
    7d7c: f9400340     	ldr	x0, [x26]
    7d80: b4000140     	cbz	x0, 0x7da8 <_ZN13MinkCBContextC2Emmi+0x27c>
    7d84: f9401a68     	ldr	x8, [x19, #0x30]
    7d88: f9001660     	str	x0, [x19, #0x28]
    7d8c: cb000108     	sub	x8, x8, x0
    7d90: 9344fd08     	asr	x8, x8, #4
    7d94: d37cfd08     	lsr	x8, x8, #60
    7d98: b4000068     	cbz	x8, 0x7da4 <_ZN13MinkCBContextC2Emmi+0x278>
    7d9c: 52800180     	mov	w0, #0xc                // =12
    7da0: 9400034c     	bl	0x8ad0 <abort@plt>
    7da4: 9400038b     	bl	0x8bd0 <_ZdlPv@plt>
    7da8: f9400660     	ldr	x0, [x19, #0x8]
    7dac: b4000040     	cbz	x0, 0x7db4 <_ZN13MinkCBContextC2Emmi+0x288>
    7db0: 940003b8     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    7db4: aa1503e0     	mov	x0, x21
    7db8: 940003c2     	bl	0x8cc0 <_Unwind_Resume@plt>

0000000000007dbc <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_>:
    7dbc: d503233f     	paciasp
    7dc0: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    7dc4: a90167fa     	stp	x26, x25, [sp, #0x10]
    7dc8: a9025ff8     	stp	x24, x23, [sp, #0x20]
    7dcc: a90357f6     	stp	x22, x21, [sp, #0x30]
    7dd0: a9044ff4     	stp	x20, x19, [sp, #0x40]
    7dd4: 910003fd     	mov	x29, sp
    7dd8: a9402013     	ldp	x19, x8, [x0]
    7ddc: cb13011a     	sub	x26, x8, x19
    7de0: 9343ff59     	asr	x25, x26, #3
    7de4: b1000728     	adds	x8, x25, #0x1
    7de8: 54000762     	b.hs	0x7ed4 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x118>
    7dec: aa0003f4     	mov	x20, x0
    7df0: d37dfd09     	lsr	x9, x8, #61
    7df4: b5000749     	cbnz	x9, 0x7edc <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x120>
    7df8: f9400a97     	ldr	x23, [x20, #0x10]
    7dfc: b27febea     	mov	x10, #0xffffffffffffffe // =1152921504606846974
    7e00: aa0103f5     	mov	x21, x1
    7e04: cb1302e9     	sub	x9, x23, x19
    7e08: eb890d5f     	cmp	x10, x9, asr #3
    7e0c: 54000062     	b.hs	0x7e18 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x5c>
    7e10: 92fc0018     	mov	x24, #0x1fffffffffffffff // =2305843009213693951
    7e14: 14000005     	b	0x7e28 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x6c>
    7e18: 9342fd29     	asr	x9, x9, #2
    7e1c: eb08013f     	cmp	x9, x8
    7e20: 9a893118     	csel	x24, x8, x9, lo
    7e24: b4000518     	cbz	x24, 0x7ec4 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x108>
    7e28: d37df300     	lsl	x0, x24, #3
    7e2c: 94000359     	bl	0x8b90 <_Znwm@plt>
    7e30: aa0003f6     	mov	x22, x0
    7e34: f94002a8     	ldr	x8, [x21]
    7e38: 8b190ed5     	add	x21, x22, x25, lsl #3
    7e3c: f100075f     	cmp	x26, #0x1
    7e40: f80086a8     	str	x8, [x21], #0x8
    7e44: 5400012b     	b.lt	0x7e68 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0xac>
    7e48: eb59f7ff     	cmp	xzr, x25, lsr #61
    7e4c: 54000401     	b.ne	0x7ecc <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x110>
    7e50: d37df322     	lsl	x2, x25, #3
    7e54: aa1603e0     	mov	x0, x22
    7e58: aa1303e1     	mov	x1, x19
    7e5c: 94000355     	bl	0x8bb0 <memcpy@plt>
    7e60: f9400293     	ldr	x19, [x20]
    7e64: f9400a97     	ldr	x23, [x20, #0x10]
    7e68: 8b180ec8     	add	x8, x22, x24, lsl #3
    7e6c: a9005696     	stp	x22, x21, [x20]
    7e70: f9000a88     	str	x8, [x20, #0x10]
    7e74: b40001b3     	cbz	x19, 0x7ea8 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0xec>
    7e78: cb1302e8     	sub	x8, x23, x19
    7e7c: 9343fd08     	asr	x8, x8, #3
    7e80: d37dfd08     	lsr	x8, x8, #61
    7e84: b5000248     	cbnz	x8, 0x7ecc <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x110>
    7e88: aa1303e0     	mov	x0, x19
    7e8c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    7e90: a94357f6     	ldp	x22, x21, [sp, #0x30]
    7e94: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    7e98: a94167fa     	ldp	x26, x25, [sp, #0x10]
    7e9c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    7ea0: d50323bf     	autiasp
    7ea4: 1400034b     	b	0x8bd0 <_ZdlPv@plt>
    7ea8: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    7eac: a94357f6     	ldp	x22, x21, [sp, #0x30]
    7eb0: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    7eb4: a94167fa     	ldp	x26, x25, [sp, #0x10]
    7eb8: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    7ebc: d50323bf     	autiasp
    7ec0: d65f03c0     	ret
    7ec4: aa1f03f6     	mov	x22, xzr
    7ec8: 17ffffdb     	b	0x7e34 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x78>
    7ecc: 52800180     	mov	w0, #0xc                // =12
    7ed0: 94000300     	bl	0x8ad0 <abort@plt>
    7ed4: 2a1f03e0     	mov	w0, wzr
    7ed8: 940002fe     	bl	0x8ad0 <abort@plt>
    7edc: aa1403e0     	mov	x0, x20
    7ee0: 9400035c     	bl	0x8c50 <_ZNKSt3__120__vector_base_commonILb1EE20__throw_length_errorEv@plt>
    7ee4: d503233f     	paciasp
    7ee8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    7eec: 910003fd     	mov	x29, sp
    7ef0: aa0003e8     	mov	x8, x0
    7ef4: f9400000     	ldr	x0, [x0]
    7ef8: b4000140     	cbz	x0, 0x7f20 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x164>
    7efc: f9400909     	ldr	x9, [x8, #0x10]
    7f00: f9000500     	str	x0, [x8, #0x8]
    7f04: cb000129     	sub	x9, x9, x0
    7f08: 9343fd29     	asr	x9, x9, #3
    7f0c: d37dfd29     	lsr	x9, x9, #61
    7f10: b50000e9     	cbnz	x9, 0x7f2c <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x170>
    7f14: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    7f18: d50323bf     	autiasp
    7f1c: 1400032d     	b	0x8bd0 <_ZdlPv@plt>
    7f20: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    7f24: d50323bf     	autiasp
    7f28: d65f03c0     	ret
    7f2c: 52800180     	mov	w0, #0xc                // =12
    7f30: 940002e8     	bl	0x8ad0 <abort@plt>
    7f34: d503233f     	paciasp
    7f38: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    7f3c: 910003fd     	mov	x29, sp
    7f40: aa0003e8     	mov	x8, x0
    7f44: f9400000     	ldr	x0, [x0]
    7f48: b4000140     	cbz	x0, 0x7f70 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x1b4>
    7f4c: f9400909     	ldr	x9, [x8, #0x10]
    7f50: f9000500     	str	x0, [x8, #0x8]
    7f54: cb000129     	sub	x9, x9, x0
    7f58: 9344fd29     	asr	x9, x9, #4
    7f5c: d37cfd29     	lsr	x9, x9, #60
    7f60: b50000e9     	cbnz	x9, 0x7f7c <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x1c0>
    7f64: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    7f68: d50323bf     	autiasp
    7f6c: 14000319     	b	0x8bd0 <_ZdlPv@plt>
    7f70: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    7f74: d50323bf     	autiasp
    7f78: d65f03c0     	ret
    7f7c: 52800180     	mov	w0, #0xc                // =12
    7f80: 940002d4     	bl	0x8ad0 <abort@plt>
    7f84: b4000040     	cbz	x0, 0x7f8c <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x1d0>
    7f88: 14000342     	b	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    7f8c: d65f03c0     	ret

0000000000007f90 <_ZN13MinkCBContextD2Ev>:
    7f90: d503233f     	paciasp
    7f94: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    7f98: a9014ff4     	stp	x20, x19, [sp, #0x10]
    7f9c: 910003fd     	mov	x29, sp
    7fa0: aa0003f3     	mov	x19, x0
    7fa4: 940003db     	bl	0x8f10 <_ZN13MinkCBContext8shutdownEv@plt>
    7fa8: f9402260     	ldr	x0, [x19, #0x40]
    7fac: b4000100     	cbz	x0, 0x7fcc <_ZN13MinkCBContextD2Ev+0x3c>
    7fb0: f9402a68     	ldr	x8, [x19, #0x50]
    7fb4: f9002660     	str	x0, [x19, #0x48]
    7fb8: cb000108     	sub	x8, x8, x0
    7fbc: 9343fd08     	asr	x8, x8, #3
    7fc0: d37dfd08     	lsr	x8, x8, #61
    7fc4: b50002a8     	cbnz	x8, 0x8018 <_ZN13MinkCBContextD2Ev+0x88>
    7fc8: 94000302     	bl	0x8bd0 <_ZdlPv@plt>
    7fcc: f9401260     	ldr	x0, [x19, #0x20]
    7fd0: b4000100     	cbz	x0, 0x7ff0 <_ZN13MinkCBContextD2Ev+0x60>
    7fd4: f9401a68     	ldr	x8, [x19, #0x30]
    7fd8: f9001660     	str	x0, [x19, #0x28]
    7fdc: cb000108     	sub	x8, x8, x0
    7fe0: 9344fd08     	asr	x8, x8, #4
    7fe4: d37cfd08     	lsr	x8, x8, #60
    7fe8: b5000188     	cbnz	x8, 0x8018 <_ZN13MinkCBContextD2Ev+0x88>
    7fec: 940002f9     	bl	0x8bd0 <_ZdlPv@plt>
    7ff0: f9400660     	ldr	x0, [x19, #0x8]
    7ff4: b40000a0     	cbz	x0, 0x8008 <_ZN13MinkCBContextD2Ev+0x78>
    7ff8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    7ffc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8000: d50323bf     	autiasp
    8004: 14000323     	b	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    8008: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    800c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8010: d50323bf     	autiasp
    8014: d65f03c0     	ret
    8018: 52800180     	mov	w0, #0xc                // =12
    801c: 940002ad     	bl	0x8ad0 <abort@plt>
    8020: aa0003f4     	mov	x20, x0
    8024: 91010260     	add	x0, x19, #0x40
    8028: 97ffffaf     	bl	0x7ee4 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x128>
    802c: 91008260     	add	x0, x19, #0x20
    8030: 97ffffc1     	bl	0x7f34 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x178>
    8034: f9400660     	ldr	x0, [x19, #0x8]
    8038: 97ffffd3     	bl	0x7f84 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_+0x1c8>
    803c: aa1403e0     	mov	x0, x20
    8040: 94000002     	bl	0x8048 <_ZN13MinkCBContextD2Ev+0xb8>
    8044: 00000000     	udf	#0x0
    8048: d503233f     	paciasp
    804c: f81f0ffe     	str	x30, [sp, #-0x10]!
    8050: 940003b4     	bl	0x8f20 <__cxa_begin_catch@plt>
    8054: 940003b7     	bl	0x8f30 <_ZSt9terminatev@plt>
    8058: d503233f     	paciasp
    805c: d10203ff     	sub	sp, sp, #0x80
    8060: a9037bfd     	stp	x29, x30, [sp, #0x30]
    8064: f90023f9     	str	x25, [sp, #0x40]
    8068: a9055ff8     	stp	x24, x23, [sp, #0x50]
    806c: a90657f6     	stp	x22, x21, [sp, #0x60]
    8070: a9074ff4     	stp	x20, x19, [sp, #0x70]
    8074: 9100c3fd     	add	x29, sp, #0x30
    8078: d53bd058     	mrs	x24, TPIDR_EL0
    807c: f9401708     	ldr	x8, [x24, #0x28]
    8080: aa0103f3     	mov	x19, x1
    8084: aa0203f5     	mov	x21, x2
    8088: f81f83a8     	stur	x8, [x29, #-0x8]
    808c: f81f03a0     	stur	x0, [x29, #-0x10]
    8090: d0ffffc0     	adrp	x0, 0x2000
    8094: f9000fe1     	str	x1, [sp, #0x18]
    8098: 91253800     	add	x0, x0, #0x94e
    809c: 52800041     	mov	w1, #0x2                // =2
    80a0: 940003a8     	bl	0x8f40 <__open_2@plt>
    80a4: 37f80360     	tbnz	w0, #0x1f, 0x8110 <_ZN13MinkCBContextD2Ev+0x180>
    80a8: 52930061     	mov	w1, #0x9803             // =38915
    80ac: 12800008     	mov	w8, #-0x1               // =-1
    80b0: 910043e2     	add	x2, sp, #0x10
    80b4: 72b80081     	movk	w1, #0xc004, lsl #16
    80b8: 2a0003f4     	mov	w20, w0
    80bc: 290223f3     	stp	w19, w8, [sp, #0x10]
    80c0: 940002e8     	bl	0x8c60 <ioctl@plt>
    80c4: b90017e0     	str	w0, [sp, #0x14]
    80c8: 37f80820     	tbnz	w0, #0x1f, 0x81cc <_ZN13MinkCBContextD2Ev+0x23c>
    80cc: 910003e8     	mov	x8, sp
    80d0: d10043a0     	sub	x0, x29, #0x10
    80d4: 910063e1     	add	x1, sp, #0x18
    80d8: 910053e2     	add	x2, sp, #0x14
    80dc: 9400039d     	bl	0x8f50 <_ZNSt3__110shared_ptrI13MinkCBContextE11make_sharedIJRmS4_RiEEES2_DpOT_@plt>
    80e0: a9404ff9     	ldp	x25, x19, [sp]
    80e4: b4001519     	cbz	x25, 0x8384 <_ZN13MinkCBContextD2Ev+0x3f4>
    80e8: 9102a336     	add	x22, x25, #0xa8
    80ec: aa1603e0     	mov	x0, x22
    80f0: 940002cc     	bl	0x8c20 <pthread_mutex_lock@plt>
    80f4: 91034337     	add	x23, x25, #0xd0
    80f8: 39440328     	ldrb	w8, [x25, #0x100]
    80fc: 350001e8     	cbnz	w8, 0x8138 <_ZN13MinkCBContextD2Ev+0x1a8>
    8100: aa1703e0     	mov	x0, x23
    8104: aa1603e1     	mov	x1, x22
    8108: 9400033e     	bl	0x8e00 <pthread_cond_wait@plt>
    810c: 17fffffb     	b	0x80f8 <_ZN13MinkCBContextD2Ev+0x168>
    8110: 940002d8     	bl	0x8c70 <__errno@plt>
    8114: b9400003     	ldr	w3, [x0]
    8118: d0ffffc1     	adrp	x1, 0x2000
    811c: d0ffffc2     	adrp	x2, 0x2000
    8120: 912ac821     	add	x1, x1, #0xab2
    8124: 911dc042     	add	x2, x2, #0x770
    8128: 528000c0     	mov	w0, #0x6                // =6
    812c: 94000271     	bl	0x8af0 <__android_log_print@plt>
    8130: 52800034     	mov	w20, #0x1               // =1
    8134: 140000a8     	b	0x83d4 <_ZN13MinkCBContextD2Ev+0x444>
    8138: aa1603e0     	mov	x0, x22
    813c: 940002c1     	bl	0x8c40 <pthread_mutex_unlock@plt>
    8140: b40000d3     	cbz	x19, 0x8158 <_ZN13MinkCBContextD2Ev+0x1c8>
    8144: 91002268     	add	x8, x19, #0x8
    8148: c85f7d09     	ldxr	x9, [x8]
    814c: 91000529     	add	x9, x9, #0x1
    8150: c80a7d09     	stxr	w10, x9, [x8]
    8154: 35ffffaa     	cbnz	w10, 0x8148 <_ZN13MinkCBContextD2Ev+0x1b8>
    8158: 52800020     	mov	w0, #0x1                // =1
    815c: 52800f01     	mov	w1, #0x78               // =120
    8160: 52800037     	mov	w23, #0x1               // =1
    8164: 9400026b     	bl	0x8b10 <calloc@plt>
    8168: aa0003f6     	mov	x22, x0
    816c: b40004c0     	cbz	x0, 0x8204 <_ZN13MinkCBContextD2Ev+0x274>
    8170: 29005ed4     	stp	w20, w23, [x22]
    8174: b4000513     	cbz	x19, 0x8214 <_ZN13MinkCBContextD2Ev+0x284>
    8178: 91002268     	add	x8, x19, #0x8
    817c: c85f7d09     	ldxr	x9, [x8]
    8180: 91000529     	add	x9, x9, #0x1
    8184: c80a7d09     	stxr	w10, x9, [x8]
    8188: 35ffffaa     	cbnz	w10, 0x817c <_ZN13MinkCBContextD2Ev+0x1ec>
    818c: f9400ad7     	ldr	x23, [x22, #0x10]
    8190: a900ced9     	stp	x25, x19, [x22, #0x8]
    8194: b4000437     	cbz	x23, 0x8218 <_ZN13MinkCBContextD2Ev+0x288>
    8198: 910022e8     	add	x8, x23, #0x8
    819c: c85ffd09     	ldaxr	x9, [x8]
    81a0: d100052a     	sub	x10, x9, #0x1
    81a4: c80bfd0a     	stlxr	w11, x10, [x8]
    81a8: 35ffffab     	cbnz	w11, 0x819c <_ZN13MinkCBContextD2Ev+0x20c>
    81ac: b5000369     	cbnz	x9, 0x8218 <_ZN13MinkCBContextD2Ev+0x288>
    81b0: f94002e8     	ldr	x8, [x23]
    81b4: aa1703e0     	mov	x0, x23
    81b8: f9400908     	ldr	x8, [x8, #0x10]
    81bc: d63f0100     	blr	x8
    81c0: aa1703e0     	mov	x0, x23
    81c4: 940002b3     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    81c8: 14000014     	b	0x8218 <_ZN13MinkCBContextD2Ev+0x288>
    81cc: f9400ff4     	ldr	x20, [sp, #0x18]
    81d0: 2a0003f3     	mov	w19, w0
    81d4: 940002a7     	bl	0x8c70 <__errno@plt>
    81d8: b9400005     	ldr	w5, [x0]
    81dc: d0ffffc1     	adrp	x1, 0x2000
    81e0: d0ffffc2     	adrp	x2, 0x2000
    81e4: 912ac821     	add	x1, x1, #0xab2
    81e8: 912d7042     	add	x2, x2, #0xb5c
    81ec: 528000c0     	mov	w0, #0x6                // =6
    81f0: aa1403e3     	mov	x3, x20
    81f4: 2a1303e4     	mov	w4, w19
    81f8: 9400023e     	bl	0x8af0 <__android_log_print@plt>
    81fc: 52800034     	mov	w20, #0x1               // =1
    8200: 14000075     	b	0x83d4 <_ZN13MinkCBContextD2Ev+0x444>
    8204: aa1f03e8     	mov	x8, xzr
    8208: a9005aa8     	stp	x8, x22, [x21]
    820c: b5000193     	cbnz	x19, 0x823c <_ZN13MinkCBContextD2Ev+0x2ac>
    8210: 14000011     	b	0x8254 <_ZN13MinkCBContextD2Ev+0x2c4>
    8214: a900ced9     	stp	x25, x19, [x22, #0x8]
    8218: 52800028     	mov	w8, #0x1                // =1
    821c: 910072c0     	add	x0, x22, #0x1c
    8220: b9001ac8     	str	w8, [x22, #0x18]
    8224: aa1f03e1     	mov	x1, xzr
    8228: 9400029e     	bl	0x8ca0 <pthread_mutex_init@plt>
    822c: 90000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    8230: 9129e108     	add	x8, x8, #0xa78
    8234: a9005aa8     	stp	x8, x22, [x21]
    8238: b40000f3     	cbz	x19, 0x8254 <_ZN13MinkCBContextD2Ev+0x2c4>
    823c: 91002268     	add	x8, x19, #0x8
    8240: c85ffd09     	ldaxr	x9, [x8]
    8244: d100052a     	sub	x10, x9, #0x1
    8248: c80bfd0a     	stlxr	w11, x10, [x8]
    824c: 35ffffab     	cbnz	w11, 0x8240 <_ZN13MinkCBContextD2Ev+0x2b0>
    8250: b40000c9     	cbz	x9, 0x8268 <_ZN13MinkCBContextD2Ev+0x2d8>
    8254: f94002a8     	ldr	x8, [x21]
    8258: b4000188     	cbz	x8, 0x8288 <_ZN13MinkCBContextD2Ev+0x2f8>
    825c: 2a1f03f4     	mov	w20, wzr
    8260: b5000a33     	cbnz	x19, 0x83a4 <_ZN13MinkCBContextD2Ev+0x414>
    8264: 1400005c     	b	0x83d4 <_ZN13MinkCBContextD2Ev+0x444>
    8268: f9400268     	ldr	x8, [x19]
    826c: aa1303e0     	mov	x0, x19
    8270: f9400908     	ldr	x8, [x8, #0x10]
    8274: d63f0100     	blr	x8
    8278: aa1303e0     	mov	x0, x19
    827c: 94000285     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    8280: f94002a8     	ldr	x8, [x21]
    8284: b5fffec8     	cbnz	x8, 0x825c <_ZN13MinkCBContextD2Ev+0x2cc>
    8288: 9400027a     	bl	0x8c70 <__errno@plt>
    828c: b9400003     	ldr	w3, [x0]
    8290: d0ffffc1     	adrp	x1, 0x2000
    8294: d0ffffc2     	adrp	x2, 0x2000
    8298: 912ac821     	add	x1, x1, #0xab2
    829c: 91257442     	add	x2, x2, #0x95d
    82a0: 528000c0     	mov	w0, #0x6                // =6
    82a4: 94000213     	bl	0x8af0 <__android_log_print@plt>
    82a8: 2a1403e0     	mov	w0, w20
    82ac: 940002a1     	bl	0x8d30 <close@plt>
    82b0: b40001b3     	cbz	x19, 0x82e4 <_ZN13MinkCBContextD2Ev+0x354>
    82b4: 91002268     	add	x8, x19, #0x8
    82b8: c85ffd09     	ldaxr	x9, [x8]
    82bc: d100052a     	sub	x10, x9, #0x1
    82c0: c80bfd0a     	stlxr	w11, x10, [x8]
    82c4: 35ffffab     	cbnz	w11, 0x82b8 <_ZN13MinkCBContextD2Ev+0x328>
    82c8: b50000e9     	cbnz	x9, 0x82e4 <_ZN13MinkCBContextD2Ev+0x354>
    82cc: f9400268     	ldr	x8, [x19]
    82d0: aa1303e0     	mov	x0, x19
    82d4: f9400908     	ldr	x8, [x8, #0x10]
    82d8: d63f0100     	blr	x8
    82dc: aa1303e0     	mov	x0, x19
    82e0: 9400026c     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    82e4: 52800034     	mov	w20, #0x1               // =1
    82e8: 1400003b     	b	0x83d4 <_ZN13MinkCBContextD2Ev+0x444>
    82ec: aa0003f4     	mov	x20, x0
    82f0: b4000b73     	cbz	x19, 0x845c <_ZN13MinkCBContextD2Ev+0x4cc>
    82f4: 91002268     	add	x8, x19, #0x8
    82f8: c85ffd09     	ldaxr	x9, [x8]
    82fc: d100052a     	sub	x10, x9, #0x1
    8300: c80bfd0a     	stlxr	w11, x10, [x8]
    8304: 35ffffab     	cbnz	w11, 0x82f8 <_ZN13MinkCBContextD2Ev+0x368>
    8308: b5000929     	cbnz	x9, 0x842c <_ZN13MinkCBContextD2Ev+0x49c>
    830c: f9400268     	ldr	x8, [x19]
    8310: aa1303e0     	mov	x0, x19
    8314: f9400908     	ldr	x8, [x8, #0x10]
    8318: d63f0100     	blr	x8
    831c: aa1303e0     	mov	x0, x19
    8320: 9400025c     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    8324: 14000042     	b	0x842c <_ZN13MinkCBContextD2Ev+0x49c>
    8328: 7100043f     	cmp	w1, #0x1
    832c: aa0003f4     	mov	x20, x0
    8330: 54000961     	b.ne	0x845c <_ZN13MinkCBContextD2Ev+0x4cc>
    8334: aa1403e0     	mov	x0, x20
    8338: 940002fa     	bl	0x8f20 <__cxa_begin_catch@plt>
    833c: f9400008     	ldr	x8, [x0]
    8340: f9400908     	ldr	x8, [x8, #0x10]
    8344: d63f0100     	blr	x8
    8348: aa0003e3     	mov	x3, x0
    834c: d0ffffc1     	adrp	x1, 0x2000
    8350: d0ffffc2     	adrp	x2, 0x2000
    8354: 912ac821     	add	x1, x1, #0xab2
    8358: 91285442     	add	x2, x2, #0xa15
    835c: 528000c0     	mov	w0, #0x6                // =6
    8360: 940001e4     	bl	0x8af0 <__android_log_print@plt>
    8364: d0ffffc1     	adrp	x1, 0x2000
    8368: d0ffffc2     	adrp	x2, 0x2000
    836c: 912ac821     	add	x1, x1, #0xab2
    8370: 9134ec42     	add	x2, x2, #0xd3b
    8374: 528000c0     	mov	w0, #0x6                // =6
    8378: 940001de     	bl	0x8af0 <__android_log_print@plt>
    837c: 940002f9     	bl	0x8f60 <__cxa_end_catch@plt>
    8380: aa1f03f3     	mov	x19, xzr
    8384: d0ffffc1     	adrp	x1, 0x2000
    8388: d0ffffc2     	adrp	x2, 0x2000
    838c: 912ac821     	add	x1, x1, #0xab2
    8390: 9121a042     	add	x2, x2, #0x868
    8394: 528000c0     	mov	w0, #0x6                // =6
    8398: 940001d6     	bl	0x8af0 <__android_log_print@plt>
    839c: 52800034     	mov	w20, #0x1               // =1
    83a0: b40001b3     	cbz	x19, 0x83d4 <_ZN13MinkCBContextD2Ev+0x444>
    83a4: 91002268     	add	x8, x19, #0x8
    83a8: c85ffd09     	ldaxr	x9, [x8]
    83ac: d100052a     	sub	x10, x9, #0x1
    83b0: c80bfd0a     	stlxr	w11, x10, [x8]
    83b4: 35ffffab     	cbnz	w11, 0x83a8 <_ZN13MinkCBContextD2Ev+0x418>
    83b8: b50000e9     	cbnz	x9, 0x83d4 <_ZN13MinkCBContextD2Ev+0x444>
    83bc: f9400268     	ldr	x8, [x19]
    83c0: aa1303e0     	mov	x0, x19
    83c4: f9400908     	ldr	x8, [x8, #0x10]
    83c8: d63f0100     	blr	x8
    83cc: aa1303e0     	mov	x0, x19
    83d0: 94000230     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    83d4: f9401708     	ldr	x8, [x24, #0x28]
    83d8: f85f83a9     	ldur	x9, [x29, #-0x8]
    83dc: eb09011f     	cmp	x8, x9
    83e0: 54000141     	b.ne	0x8408 <_ZN13MinkCBContextD2Ev+0x478>
    83e4: 2a1403e0     	mov	w0, w20
    83e8: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    83ec: a94657f6     	ldp	x22, x21, [sp, #0x60]
    83f0: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    83f4: f94023f9     	ldr	x25, [sp, #0x40]
    83f8: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    83fc: 910203ff     	add	sp, sp, #0x80
    8400: d50323bf     	autiasp
    8404: d65f03c0     	ret
    8408: 940001fa     	bl	0x8bf0 <__stack_chk_fail@plt>
    840c: 9400022d     	bl	0x8cc0 <_Unwind_Resume@plt>
    8410: aa0003f4     	mov	x20, x0
    8414: 940002d3     	bl	0x8f60 <__cxa_end_catch@plt>
    8418: 14000011     	b	0x845c <_ZN13MinkCBContextD2Ev+0x4cc>
    841c: 97ffff0b     	bl	0x8048 <_ZN13MinkCBContextD2Ev+0xb8>
    8420: 14000001     	b	0x8424 <_ZN13MinkCBContextD2Ev+0x494>
    8424: aa0003f4     	mov	x20, x0
    8428: b40001b3     	cbz	x19, 0x845c <_ZN13MinkCBContextD2Ev+0x4cc>
    842c: 91002268     	add	x8, x19, #0x8
    8430: c85ffd09     	ldaxr	x9, [x8]
    8434: d100052a     	sub	x10, x9, #0x1
    8438: c80bfd0a     	stlxr	w11, x10, [x8]
    843c: 35ffffab     	cbnz	w11, 0x8430 <_ZN13MinkCBContextD2Ev+0x4a0>
    8440: b50000e9     	cbnz	x9, 0x845c <_ZN13MinkCBContextD2Ev+0x4cc>
    8444: f9400268     	ldr	x8, [x19]
    8448: aa1303e0     	mov	x0, x19
    844c: f9400908     	ldr	x8, [x8, #0x10]
    8450: d63f0100     	blr	x8
    8454: aa1303e0     	mov	x0, x19
    8458: 9400020e     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    845c: aa1403e0     	mov	x0, x20
    8460: 94000218     	bl	0x8cc0 <_Unwind_Resume@plt>
    8464: d503233f     	paciasp
    8468: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    846c: a90167fa     	stp	x26, x25, [sp, #0x10]
    8470: a9025ff8     	stp	x24, x23, [sp, #0x20]
    8474: a90357f6     	stp	x22, x21, [sp, #0x30]
    8478: a9044ff4     	stp	x20, x19, [sp, #0x40]
    847c: 910003fd     	mov	x29, sp
    8480: aa0003f8     	mov	x24, x0
    8484: 52802400     	mov	w0, #0x120              // =288
    8488: aa0203f6     	mov	x22, x2
    848c: aa0103f7     	mov	x23, x1
    8490: aa0803f5     	mov	x21, x8
    8494: 940001bf     	bl	0x8b90 <_Znwm@plt>
    8498: b0000008     	adrp	x8, 0x9000
    849c: 91028108     	add	x8, x8, #0xa0
    84a0: aa0003f9     	mov	x25, x0
    84a4: aa0003fa     	mov	x26, x0
    84a8: aa0003f4     	mov	x20, x0
    84ac: 91004108     	add	x8, x8, #0x10
    84b0: f8008f3f     	str	xzr, [x25, #0x8]!
    84b4: f8010f5f     	str	xzr, [x26, #0x10]!
    84b8: f8018688     	str	x8, [x20], #0x18
    84bc: f9400301     	ldr	x1, [x24]
    84c0: f94002e2     	ldr	x2, [x23]
    84c4: b94002c3     	ldr	w3, [x22]
    84c8: aa0003f3     	mov	x19, x0
    84cc: aa1403e0     	mov	x0, x20
    84d0: 940002a8     	bl	0x8f70 <_ZN13MinkCBContextC2Emmi@plt>
    84d4: f9401260     	ldr	x0, [x19, #0x20]
    84d8: a9004eb4     	stp	x20, x19, [x21]
    84dc: b4000200     	cbz	x0, 0x851c <_ZN13MinkCBContextD2Ev+0x58c>
    84e0: f9400408     	ldr	x8, [x0, #0x8]
    84e4: b1000508     	adds	x8, x8, #0x1
    84e8: 540005c6     	b.vs	0x85a0 <_ZN13MinkCBContextD2Ev+0x610>
    84ec: b5000348     	cbnz	x8, 0x8554 <_ZN13MinkCBContextD2Ev+0x5c4>
    84f0: c85f7f28     	ldxr	x8, [x25]
    84f4: 91000508     	add	x8, x8, #0x1
    84f8: c8097f28     	stxr	w9, x8, [x25]
    84fc: 35ffffa9     	cbnz	w9, 0x84f0 <_ZN13MinkCBContextD2Ev+0x560>
    8500: c85f7f48     	ldxr	x8, [x26]
    8504: 91000508     	add	x8, x8, #0x1
    8508: c8097f48     	stxr	w9, x8, [x26]
    850c: 35ffffa9     	cbnz	w9, 0x8500 <_ZN13MinkCBContextD2Ev+0x570>
    8510: a901ce74     	stp	x20, x19, [x19, #0x18]
    8514: 940001df     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    8518: 1400000a     	b	0x8540 <_ZN13MinkCBContextD2Ev+0x5b0>
    851c: c85f7f28     	ldxr	x8, [x25]
    8520: 91000508     	add	x8, x8, #0x1
    8524: c8097f28     	stxr	w9, x8, [x25]
    8528: 35ffffa9     	cbnz	w9, 0x851c <_ZN13MinkCBContextD2Ev+0x58c>
    852c: c85f7f48     	ldxr	x8, [x26]
    8530: 91000508     	add	x8, x8, #0x1
    8534: c8097f48     	stxr	w9, x8, [x26]
    8538: 35ffffa9     	cbnz	w9, 0x852c <_ZN13MinkCBContextD2Ev+0x59c>
    853c: a901ce74     	stp	x20, x19, [x19, #0x18]
    8540: c85fff28     	ldaxr	x8, [x25]
    8544: d1000509     	sub	x9, x8, #0x1
    8548: c80aff29     	stlxr	w10, x9, [x25]
    854c: 35ffffaa     	cbnz	w10, 0x8540 <_ZN13MinkCBContextD2Ev+0x5b0>
    8550: b4000108     	cbz	x8, 0x8570 <_ZN13MinkCBContextD2Ev+0x5e0>
    8554: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    8558: a94357f6     	ldp	x22, x21, [sp, #0x30]
    855c: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    8560: a94167fa     	ldp	x26, x25, [sp, #0x10]
    8564: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    8568: d50323bf     	autiasp
    856c: d65f03c0     	ret
    8570: f9400268     	ldr	x8, [x19]
    8574: aa1303e0     	mov	x0, x19
    8578: f9400908     	ldr	x8, [x8, #0x10]
    857c: d63f0100     	blr	x8
    8580: aa1303e0     	mov	x0, x19
    8584: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    8588: a94357f6     	ldp	x22, x21, [sp, #0x30]
    858c: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    8590: a94167fa     	ldp	x26, x25, [sp, #0x10]
    8594: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    8598: d50323bf     	autiasp
    859c: 140001bd     	b	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    85a0: 2a1f03e0     	mov	w0, wzr
    85a4: 9400014b     	bl	0x8ad0 <abort@plt>
    85a8: aa0003f4     	mov	x20, x0
    85ac: aa1303e0     	mov	x0, x19
    85b0: 94000274     	bl	0x8f80 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    85b4: aa1303e0     	mov	x0, x19
    85b8: 94000186     	bl	0x8bd0 <_ZdlPv@plt>
    85bc: aa1403e0     	mov	x0, x20
    85c0: 940001c0     	bl	0x8cc0 <_Unwind_Resume@plt>
    85c4: d503233f     	paciasp
    85c8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    85cc: f9000bf3     	str	x19, [sp, #0x10]
    85d0: 910003fd     	mov	x29, sp
    85d4: b0000008     	adrp	x8, 0x9000
    85d8: 91028108     	add	x8, x8, #0xa0
    85dc: 91004108     	add	x8, x8, #0x10
    85e0: aa0003f3     	mov	x19, x0
    85e4: f8018408     	str	x8, [x0], #0x18
    85e8: 9400026a     	bl	0x8f90 <_ZN13MinkCBContextD2Ev@plt>
    85ec: aa1303e0     	mov	x0, x19
    85f0: f9400bf3     	ldr	x19, [sp, #0x10]
    85f4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    85f8: d50323bf     	autiasp
    85fc: 14000261     	b	0x8f80 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    8600: d503233f     	paciasp
    8604: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8608: f9000bf3     	str	x19, [sp, #0x10]
    860c: 910003fd     	mov	x29, sp
    8610: b0000008     	adrp	x8, 0x9000
    8614: 91028108     	add	x8, x8, #0xa0
    8618: 91004108     	add	x8, x8, #0x10
    861c: aa0003f3     	mov	x19, x0
    8620: f8018408     	str	x8, [x0], #0x18
    8624: 9400025b     	bl	0x8f90 <_ZN13MinkCBContextD2Ev@plt>
    8628: aa1303e0     	mov	x0, x19
    862c: 94000255     	bl	0x8f80 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    8630: aa1303e0     	mov	x0, x19
    8634: f9400bf3     	ldr	x19, [sp, #0x10]
    8638: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    863c: d50323bf     	autiasp
    8640: 14000164     	b	0x8bd0 <_ZdlPv@plt>
    8644: d503245f     	bti	c
    8648: 91006000     	add	x0, x0, #0x18
    864c: 14000251     	b	0x8f90 <_ZN13MinkCBContextD2Ev@plt>
    8650: d503245f     	bti	c
    8654: 1400015f     	b	0x8bd0 <_ZdlPv@plt>
    8658: d503233f     	paciasp
    865c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8660: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8664: 910003fd     	mov	x29, sp
    8668: 90000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    866c: 9129e108     	add	x8, x8, #0xa78
    8670: eb08001f     	cmp	x0, x8
    8674: 54000060     	b.eq	0x8680 <_ZN13MinkCBContextD2Ev+0x6f0>
    8678: 52800020     	mov	w0, #0x1                // =1
    867c: 1400001d     	b	0x86f0 <_ZN13MinkCBContextD2Ev+0x760>
    8680: aa0103f4     	mov	x20, x1
    8684: b4000281     	cbz	x1, 0x86d4 <_ZN13MinkCBContextD2Ev+0x744>
    8688: f9400680     	ldr	x0, [x20, #0x8]
    868c: 94000221     	bl	0x8f10 <_ZN13MinkCBContext8shutdownEv@plt>
    8690: f9400a93     	ldr	x19, [x20, #0x10]
    8694: a900fe9f     	stp	xzr, xzr, [x20, #0x8]
    8698: b40001b3     	cbz	x19, 0x86cc <_ZN13MinkCBContextD2Ev+0x73c>
    869c: 91002268     	add	x8, x19, #0x8
    86a0: c85ffd09     	ldaxr	x9, [x8]
    86a4: d100052a     	sub	x10, x9, #0x1
    86a8: c80bfd0a     	stlxr	w11, x10, [x8]
    86ac: 35ffffab     	cbnz	w11, 0x86a0 <_ZN13MinkCBContextD2Ev+0x710>
    86b0: b50000e9     	cbnz	x9, 0x86cc <_ZN13MinkCBContextD2Ev+0x73c>
    86b4: f9400268     	ldr	x8, [x19]
    86b8: aa1303e0     	mov	x0, x19
    86bc: f9400908     	ldr	x8, [x8, #0x10]
    86c0: d63f0100     	blr	x8
    86c4: aa1303e0     	mov	x0, x19
    86c8: 94000172     	bl	0x8c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    86cc: 2a1f03e0     	mov	w0, wzr
    86d0: 14000008     	b	0x86f0 <_ZN13MinkCBContextD2Ev+0x760>
    86d4: d0ffffc1     	adrp	x1, 0x2000
    86d8: d0ffffc2     	adrp	x2, 0x2000
    86dc: 912ac821     	add	x1, x1, #0xab2
    86e0: 912e6c42     	add	x2, x2, #0xb9b
    86e4: 528000c0     	mov	w0, #0x6                // =6
    86e8: 94000102     	bl	0x8af0 <__android_log_print@plt>
    86ec: 12800b60     	mov	w0, #-0x5c              // =-92
    86f0: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    86f4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    86f8: d50323bf     	autiasp
    86fc: d65f03c0     	ret
    8700: d503233f     	paciasp
    8704: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    8708: f9000bf7     	str	x23, [sp, #0x10]
    870c: a90257f6     	stp	x22, x21, [sp, #0x20]
    8710: a9034ff4     	stp	x20, x19, [sp, #0x30]
    8714: 910003fd     	mov	x29, sp
    8718: aa0003f5     	mov	x21, x0
    871c: 52800300     	mov	w0, #0x18               // =24
    8720: aa0203f3     	mov	x19, x2
    8724: aa0103f4     	mov	x20, x1
    8728: 9400011a     	bl	0x8b90 <_Znwm@plt>
    872c: 52800028     	mov	w8, #0x1                // =1
    8730: aa0003f6     	mov	x22, x0
    8734: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    8738: f900001f     	str	xzr, [x0]
    873c: b9000008     	str	w8, [x0]
    8740: aa1403e0     	mov	x0, x20
    8744: 94000117     	bl	0x8ba0 <_Znam@plt>
    8748: aa1503e1     	mov	x1, x21
    874c: aa1403e2     	mov	x2, x20
    8750: aa0003f7     	mov	x23, x0
    8754: f9000ad4     	str	x20, [x22, #0x10]
    8758: 94000116     	bl	0x8bb0 <memcpy@plt>
    875c: 90000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    8760: 912a0108     	add	x8, x8, #0xa80
    8764: f90006d7     	str	x23, [x22, #0x8]
    8768: a9005a68     	stp	x8, x22, [x19]
    876c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    8770: a94257f6     	ldp	x22, x21, [sp, #0x20]
    8774: f9400bf7     	ldr	x23, [sp, #0x10]
    8778: 2a1f03e0     	mov	w0, wzr
    877c: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    8780: d50323bf     	autiasp
    8784: d65f03c0     	ret
    8788: d503233f     	paciasp
    878c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    8790: f9000bf5     	str	x21, [sp, #0x10]
    8794: a9024ff4     	stp	x20, x19, [sp, #0x20]
    8798: 910003fd     	mov	x29, sp
    879c: 12003c28     	and	w8, w1, #0xffff
    87a0: aa0203f4     	mov	x20, x2
    87a4: aa0003f3     	mov	x19, x0
    87a8: 7100051f     	cmp	w8, #0x1
    87ac: 52800040     	mov	w0, #0x2                // =2
    87b0: 5400038d     	b.le	0x8820 <_ZN13MinkCBContextD2Ev+0x890>
    87b4: 7100091f     	cmp	w8, #0x2
    87b8: 54000620     	b.eq	0x887c <_ZN13MinkCBContextD2Ev+0x8ec>
    87bc: 529fffc9     	mov	w9, #0xfffe             // =65534
    87c0: 6b09011f     	cmp	w8, w9
    87c4: 54000220     	b.eq	0x8808 <_ZN13MinkCBContextD2Ev+0x878>
    87c8: 529fffe9     	mov	w9, #0xffff             // =65535
    87cc: 6b09011f     	cmp	w8, w9
    87d0: 540007a1     	b.ne	0x88c4 <_ZN13MinkCBContextD2Ev+0x934>
    87d4: 885ffe68     	ldaxr	w8, [x19]
    87d8: 51000509     	sub	w9, w8, #0x1
    87dc: 880afe69     	stlxr	w10, w9, [x19]
    87e0: 35ffffaa     	cbnz	w10, 0x87d4 <_ZN13MinkCBContextD2Ev+0x844>
    87e4: 7100051f     	cmp	w8, #0x1
    87e8: 54000181     	b.ne	0x8818 <_ZN13MinkCBContextD2Ev+0x888>
    87ec: f9400660     	ldr	x0, [x19, #0x8]
    87f0: b4000040     	cbz	x0, 0x87f8 <_ZN13MinkCBContextD2Ev+0x868>
    87f4: 940000f3     	bl	0x8bc0 <_ZdaPv@plt>
    87f8: aa1303e0     	mov	x0, x19
    87fc: 940000f5     	bl	0x8bd0 <_ZdlPv@plt>
    8800: 2a1f03e0     	mov	w0, wzr
    8804: 14000030     	b	0x88c4 <_ZN13MinkCBContextD2Ev+0x934>
    8808: 885ffe68     	ldaxr	w8, [x19]
    880c: 11000508     	add	w8, w8, #0x1
    8810: 8809fe68     	stlxr	w9, w8, [x19]
    8814: 35ffffa9     	cbnz	w9, 0x8808 <_ZN13MinkCBContextD2Ev+0x878>
    8818: 2a1f03e0     	mov	w0, wzr
    881c: 1400002a     	b	0x88c4 <_ZN13MinkCBContextD2Ev+0x934>
    8820: 340003c8     	cbz	w8, 0x8898 <_ZN13MinkCBContextD2Ev+0x908>
    8824: 7100051f     	cmp	w8, #0x1
    8828: 540004e1     	b.ne	0x88c4 <_ZN13MinkCBContextD2Ev+0x934>
    882c: 7100447f     	cmp	w3, #0x11
    8830: 54000481     	b.ne	0x88c0 <_ZN13MinkCBContextD2Ev+0x930>
    8834: f9400688     	ldr	x8, [x20, #0x8]
    8838: f100211f     	cmp	x8, #0x8
    883c: 54000421     	b.ne	0x88c0 <_ZN13MinkCBContextD2Ev+0x930>
    8840: f9400288     	ldr	x8, [x20]
    8844: f9400a69     	ldr	x9, [x19, #0x10]
    8848: f9400e95     	ldr	x21, [x20, #0x18]
    884c: f9400108     	ldr	x8, [x8]
    8850: eb080129     	subs	x9, x9, x8
    8854: 54000429     	b.ls	0x88d8 <_ZN13MinkCBContextD2Ev+0x948>
    8858: f940066a     	ldr	x10, [x19, #0x8]
    885c: f9400a80     	ldr	x0, [x20, #0x10]
    8860: eb15013f     	cmp	x9, x21
    8864: 9a953135     	csel	x21, x9, x21, lo
    8868: 8b080141     	add	x1, x10, x8
    886c: aa1503e2     	mov	x2, x21
    8870: 940000d0     	bl	0x8bb0 <memcpy@plt>
    8874: 2a1f03e0     	mov	w0, wzr
    8878: 14000019     	b	0x88dc <_ZN13MinkCBContextD2Ev+0x94c>
    887c: 7100087f     	cmp	w3, #0x2
    8880: 54000201     	b.ne	0x88c0 <_ZN13MinkCBContextD2Ev+0x930>
    8884: f9400688     	ldr	x8, [x20, #0x8]
    8888: f100211f     	cmp	x8, #0x8
    888c: 52800028     	mov	w8, #0x1                // =1
    8890: 1a880500     	cinc	w0, w8, ne
    8894: 1400000c     	b	0x88c4 <_ZN13MinkCBContextD2Ev+0x934>
    8898: 7100407f     	cmp	w3, #0x10
    889c: 54000121     	b.ne	0x88c0 <_ZN13MinkCBContextD2Ev+0x930>
    88a0: f9400688     	ldr	x8, [x20, #0x8]
    88a4: f100211f     	cmp	x8, #0x8
    88a8: 540000c1     	b.ne	0x88c0 <_ZN13MinkCBContextD2Ev+0x930>
    88ac: f9400288     	ldr	x8, [x20]
    88b0: f9400a69     	ldr	x9, [x19, #0x10]
    88b4: 2a1f03e0     	mov	w0, wzr
    88b8: f9000109     	str	x9, [x8]
    88bc: 14000002     	b	0x88c4 <_ZN13MinkCBContextD2Ev+0x934>
    88c0: 52800040     	mov	w0, #0x2                // =2
    88c4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    88c8: f9400bf5     	ldr	x21, [sp, #0x10]
    88cc: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    88d0: d50323bf     	autiasp
    88d4: d65f03c0     	ret
    88d8: 52800140     	mov	w0, #0xa                // =10
    88dc: f9000e95     	str	x21, [x20, #0x18]
    88e0: 17fffff9     	b	0x88c4 <_ZN13MinkCBContextD2Ev+0x934>
    88e4: d503245f     	bti	c
    88e8: 90000008     	adrp	x8, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    88ec: 912a2108     	add	x8, x8, #0xa88
    88f0: eb08001f     	cmp	x0, x8
    88f4: 9a9f0020     	csel	x0, x1, xzr, eq
    88f8: d65f03c0     	ret
    88fc: d503233f     	paciasp
    8900: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8904: f9000bf3     	str	x19, [sp, #0x10]
    8908: 910003fd     	mov	x29, sp
    890c: 12003c28     	and	w8, w1, #0xffff
    8910: 529fffa9     	mov	w9, #0xfffd             // =65533
    8914: 6b09011f     	cmp	w8, w9
    8918: aa0003f3     	mov	x19, x0
    891c: 540002e0     	b.eq	0x8978 <_ZN13MinkCBContextD2Ev+0x9e8>
    8920: 529fffe9     	mov	w9, #0xffff             // =65535
    8924: 6b09011f     	cmp	w8, w9
    8928: 54000120     	b.eq	0x894c <_ZN13MinkCBContextD2Ev+0x9bc>
    892c: 529fffc9     	mov	w9, #0xfffe             // =65534
    8930: 6b09011f     	cmp	w8, w9
    8934: 54000361     	b.ne	0x89a0 <_ZN13MinkCBContextD2Ev+0xa10>
    8938: 885ffe68     	ldaxr	w8, [x19]
    893c: 11000508     	add	w8, w8, #0x1
    8940: 8809fe68     	stlxr	w9, w8, [x19]
    8944: 35ffffa9     	cbnz	w9, 0x8938 <_ZN13MinkCBContextD2Ev+0x9a8>
    8948: 14000014     	b	0x8998 <_ZN13MinkCBContextD2Ev+0xa08>
    894c: 885ffe68     	ldaxr	w8, [x19]
    8950: 51000509     	sub	w9, w8, #0x1
    8954: 880afe69     	stlxr	w10, w9, [x19]
    8958: 35ffffaa     	cbnz	w10, 0x894c <_ZN13MinkCBContextD2Ev+0x9bc>
    895c: 7100051f     	cmp	w8, #0x1
    8960: 540001c1     	b.ne	0x8998 <_ZN13MinkCBContextD2Ev+0xa08>
    8964: b9400a60     	ldr	w0, [x19, #0x8]
    8968: 940000f2     	bl	0x8d30 <close@plt>
    896c: aa1303e0     	mov	x0, x19
    8970: 94000064     	bl	0x8b00 <free@plt>
    8974: 14000009     	b	0x8998 <_ZN13MinkCBContextD2Ev+0xa08>
    8978: 7100407f     	cmp	w3, #0x10
    897c: 54000121     	b.ne	0x89a0 <_ZN13MinkCBContextD2Ev+0xa10>
    8980: a9402040     	ldp	x0, x8, [x2]
    8984: 52800089     	mov	w9, #0x4                // =4
    8988: 91002261     	add	x1, x19, #0x8
    898c: f100111f     	cmp	x8, #0x4
    8990: 9a893102     	csel	x2, x8, x9, lo
    8994: 94000087     	bl	0x8bb0 <memcpy@plt>
    8998: 2a1f03e0     	mov	w0, wzr
    899c: 14000002     	b	0x89a4 <_ZN13MinkCBContextD2Ev+0xa14>
    89a0: 52800020     	mov	w0, #0x1                // =1
    89a4: f9400bf3     	ldr	x19, [sp, #0x10]
    89a8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    89ac: d50323bf     	autiasp
    89b0: d65f03c0     	ret
    89b4: d503233f     	paciasp
    89b8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    89bc: a9014ff4     	stp	x20, x19, [sp, #0x10]
    89c0: 910003fd     	mov	x29, sp
    89c4: 2a0003f3     	mov	w19, w0
    89c8: 52800020     	mov	w0, #0x1                // =1
    89cc: 52800181     	mov	w1, #0xc                // =12
    89d0: 52800034     	mov	w20, #0x1               // =1
    89d4: 9400004f     	bl	0x8b10 <calloc@plt>
    89d8: aa0003e1     	mov	x1, x0
    89dc: b40000c0     	cbz	x0, 0x89f4 <_ZN13MinkCBContextD2Ev+0xa64>
    89e0: 90000000     	adrp	x0, 0x8000 <_ZN13MinkCBContextD2Ev+0x70>
    89e4: 912a2000     	add	x0, x0, #0xa88
    89e8: b9000034     	str	w20, [x1]
    89ec: b9000833     	str	w19, [x1, #0x8]
    89f0: 14000007     	b	0x8a0c <_ZN13MinkCBContextD2Ev+0xa7c>
    89f4: d0ffffc2     	adrp	x2, 0x2000
    89f8: 91293442     	add	x2, x2, #0xa4d
    89fc: 528000c0     	mov	w0, #0x6                // =6
    8a00: 9400003c     	bl	0x8af0 <__android_log_print@plt>
    8a04: aa1f03e0     	mov	x0, xzr
    8a08: aa1f03e1     	mov	x1, xzr
    8a0c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8a10: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8a14: d50323bf     	autiasp
    8a18: d65f03c0     	ret
    8a1c: 00000000     	udf	#0x0

0000000000008a20 <TZCom_getRootEnvObject>:
    8a20: d503245f     	bti	c
    8a24: 17ffed8b     	b	0x4050 <.text+0x50>

0000000000008a28 <TZCom_getClientEnvObject>:
    8a28: d503245f     	bti	c
    8a2c: 17ffed90     	b	0x406c <.text+0x6c>

0000000000008a30 <TZCom_getFdObject>:
    8a30: d503245f     	bti	c
    8a34: 17ffee81     	b	0x4438 <.text+0x438>

0000000000008a38 <_ZN13MinkCBContext6workerEPv>:
    8a38: d503245f     	bti	c
    8a3c: 17fffad3     	b	0x7588 <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv+0x5c>

0000000000008a40 <_Z27minkcbserver_signal_handleri>:
    8a40: d503245f     	bti	c
    8a44: 17fffc38     	b	0x7b24 <_ZN13MinkCBContext8shutdownEv+0x13c>

0000000000008a48 <TZCom_getRootEnvObjectWithCB>:
    8a48: d503245f     	bti	c
    8a4c: 17ffed86     	b	0x4064 <.text+0x64>

0000000000008a50 <MinkDescriptor_getRootEnv>:
    8a50: d503245f     	bti	c
    8a54: 17fffd81     	b	0x8058 <_ZN13MinkCBContextD2Ev+0xc8>

0000000000008a58 <_ZNSt3__110shared_ptrI13MinkCBContextE11make_sharedIJRmS4_RiEEES2_DpOT_>:
    8a58: d503245f     	bti	c
    8a5c: 17fffe82     	b	0x8464 <_ZN13MinkCBContextD2Ev+0x4d4>

0000000000008a60 <MinkDescriptor_shutdownCBService>:
    8a60: d503245f     	bti	c
    8a64: 17fffefd     	b	0x8658 <_ZN13MinkCBContextD2Ev+0x6c8>

0000000000008a68 <_Z8CIO_openPKvmP6Object>:
    8a68: d503245f     	bti	c
    8a6c: 17ffff25     	b	0x8700 <_ZN13MinkCBContextD2Ev+0x770>

0000000000008a70 <FdWrapperFromObject>:
    8a70: d503245f     	bti	c
    8a74: 17ffff9c     	b	0x88e4 <_ZN13MinkCBContextD2Ev+0x954>
    8a78: d503245f     	bti	c
    8a7c: 17fff4a8     	b	0x5d1c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x25c>
    8a80: d503245f     	bti	c
    8a84: 17ffff41     	b	0x8788 <_ZN13MinkCBContextD2Ev+0x7f8>
    8a88: d503245f     	bti	c
    8a8c: 17ffff9c     	b	0x88fc <_ZN13MinkCBContextD2Ev+0x96c>

0000000000008a90 <FdWrapper_new>:
    8a90: d503245f     	bti	c
    8a94: 17ffffc8     	b	0x89b4 <_ZN13MinkCBContextD2Ev+0xa24>

Disassembly of section .plt:

0000000000008aa0 <.plt>:
    8aa0: d503245f     	bti	c
    8aa4: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    8aa8: b0000010     	adrp	x16, 0x9000
    8aac: f941b211     	ldr	x17, [x16, #0x360]
    8ab0: 910d8210     	add	x16, x16, #0x360
    8ab4: d61f0220     	br	x17
    8ab8: d503201f     	nop
    8abc: d503201f     	nop

0000000000008ac0 <__cxa_finalize@plt>:
    8ac0: b0000010     	adrp	x16, 0x9000
    8ac4: f941b611     	ldr	x17, [x16, #0x368]
    8ac8: 910da210     	add	x16, x16, #0x368
    8acc: d61f0220     	br	x17

0000000000008ad0 <abort@plt>:
    8ad0: b0000010     	adrp	x16, 0x9000
    8ad4: f941ba11     	ldr	x17, [x16, #0x370]
    8ad8: 910dc210     	add	x16, x16, #0x370
    8adc: d61f0220     	br	x17

0000000000008ae0 <MinkDescriptor_getRootEnv@plt>:
    8ae0: b0000010     	adrp	x16, 0x9000
    8ae4: f941be11     	ldr	x17, [x16, #0x378]
    8ae8: 910de210     	add	x16, x16, #0x378
    8aec: d61f0220     	br	x17

0000000000008af0 <__android_log_print@plt>:
    8af0: b0000010     	adrp	x16, 0x9000
    8af4: f941c211     	ldr	x17, [x16, #0x380]
    8af8: 910e0210     	add	x16, x16, #0x380
    8afc: d61f0220     	br	x17

0000000000008b00 <free@plt>:
    8b00: b0000010     	adrp	x16, 0x9000
    8b04: f941c611     	ldr	x17, [x16, #0x388]
    8b08: 910e2210     	add	x16, x16, #0x388
    8b0c: d61f0220     	br	x17

0000000000008b10 <calloc@plt>:
    8b10: b0000010     	adrp	x16, 0x9000
    8b14: f941ca11     	ldr	x17, [x16, #0x390]
    8b18: 910e4210     	add	x16, x16, #0x390
    8b1c: d61f0220     	br	x17

0000000000008b20 <QCBOREncode_Init@plt>:
    8b20: b0000010     	adrp	x16, 0x9000
    8b24: f941ce11     	ldr	x17, [x16, #0x398]
    8b28: 910e6210     	add	x16, x16, #0x398
    8b2c: d61f0220     	br	x17

0000000000008b30 <QCBOREncode_OpenMap_3@plt>:
    8b30: b0000010     	adrp	x16, 0x9000
    8b34: f941d211     	ldr	x17, [x16, #0x3a0]
    8b38: 910e8210     	add	x16, x16, #0x3a0
    8b3c: d61f0220     	br	x17

0000000000008b40 <getuid@plt>:
    8b40: b0000010     	adrp	x16, 0x9000
    8b44: f941d611     	ldr	x17, [x16, #0x3a8]
    8b48: 910ea210     	add	x16, x16, #0x3a8
    8b4c: d61f0220     	br	x17

0000000000008b50 <QCBOREncode_AddInt64_3@plt>:
    8b50: b0000010     	adrp	x16, 0x9000
    8b54: f941da11     	ldr	x17, [x16, #0x3b0]
    8b58: 910ec210     	add	x16, x16, #0x3b0
    8b5c: d61f0220     	br	x17

0000000000008b60 <_ZNSt3__16chrono12system_clock3nowEv@plt>:
    8b60: b0000010     	adrp	x16, 0x9000
    8b64: f941de11     	ldr	x17, [x16, #0x3b8]
    8b68: 910ee210     	add	x16, x16, #0x3b8
    8b6c: d61f0220     	br	x17

0000000000008b70 <QCBOREncode_CloseArray@plt>:
    8b70: b0000010     	adrp	x16, 0x9000
    8b74: f941e211     	ldr	x17, [x16, #0x3c0]
    8b78: 910f0210     	add	x16, x16, #0x3c0
    8b7c: d61f0220     	br	x17

0000000000008b80 <QCBOREncode_Finish2@plt>:
    8b80: b0000010     	adrp	x16, 0x9000
    8b84: f941e611     	ldr	x17, [x16, #0x3c8]
    8b88: 910f2210     	add	x16, x16, #0x3c8
    8b8c: d61f0220     	br	x17

0000000000008b90 <_Znwm@plt>:
    8b90: b0000010     	adrp	x16, 0x9000
    8b94: f941ea11     	ldr	x17, [x16, #0x3d0]
    8b98: 910f4210     	add	x16, x16, #0x3d0
    8b9c: d61f0220     	br	x17

0000000000008ba0 <_Znam@plt>:
    8ba0: b0000010     	adrp	x16, 0x9000
    8ba4: f941ee11     	ldr	x17, [x16, #0x3d8]
    8ba8: 910f6210     	add	x16, x16, #0x3d8
    8bac: d61f0220     	br	x17

0000000000008bb0 <memcpy@plt>:
    8bb0: b0000010     	adrp	x16, 0x9000
    8bb4: f941f211     	ldr	x17, [x16, #0x3e0]
    8bb8: 910f8210     	add	x16, x16, #0x3e0
    8bbc: d61f0220     	br	x17

0000000000008bc0 <_ZdaPv@plt>:
    8bc0: b0000010     	adrp	x16, 0x9000
    8bc4: f941f611     	ldr	x17, [x16, #0x3e8]
    8bc8: 910fa210     	add	x16, x16, #0x3e8
    8bcc: d61f0220     	br	x17

0000000000008bd0 <_ZdlPv@plt>:
    8bd0: b0000010     	adrp	x16, 0x9000
    8bd4: f941fa11     	ldr	x17, [x16, #0x3f0]
    8bd8: 910fc210     	add	x16, x16, #0x3f0
    8bdc: d61f0220     	br	x17

0000000000008be0 <__cfi_slowpath@plt>:
    8be0: b0000010     	adrp	x16, 0x9000
    8be4: f941fe11     	ldr	x17, [x16, #0x3f8]
    8be8: 910fe210     	add	x16, x16, #0x3f8
    8bec: d61f0220     	br	x17

0000000000008bf0 <__stack_chk_fail@plt>:
    8bf0: b0000010     	adrp	x16, 0x9000
    8bf4: f9420211     	ldr	x17, [x16, #0x400]
    8bf8: 91100210     	add	x16, x16, #0x400
    8bfc: d61f0220     	br	x17

0000000000008c00 <__cxa_atexit@plt>:
    8c00: b0000010     	adrp	x16, 0x9000
    8c04: f9420611     	ldr	x17, [x16, #0x408]
    8c08: 91102210     	add	x16, x16, #0x408
    8c0c: d61f0220     	br	x17

0000000000008c10 <_ZNSt9exceptionD2Ev@plt>:
    8c10: b0000010     	adrp	x16, 0x9000
    8c14: f9420a11     	ldr	x17, [x16, #0x410]
    8c18: 91104210     	add	x16, x16, #0x410
    8c1c: d61f0220     	br	x17

0000000000008c20 <pthread_mutex_lock@plt>:
    8c20: b0000010     	adrp	x16, 0x9000
    8c24: f9420e11     	ldr	x17, [x16, #0x418]
    8c28: 91106210     	add	x16, x16, #0x418
    8c2c: d61f0220     	br	x17

0000000000008c30 <_ZNSt3__16vectorI6ObjectNS_9allocatorIS1_EEE21__push_back_slow_pathIS1_EEvOT_@plt>:
    8c30: b0000010     	adrp	x16, 0x9000
    8c34: f9421211     	ldr	x17, [x16, #0x420]
    8c38: 91108210     	add	x16, x16, #0x420
    8c3c: d61f0220     	br	x17

0000000000008c40 <pthread_mutex_unlock@plt>:
    8c40: b0000010     	adrp	x16, 0x9000
    8c44: f9421611     	ldr	x17, [x16, #0x428]
    8c48: 9110a210     	add	x16, x16, #0x428
    8c4c: d61f0220     	br	x17

0000000000008c50 <_ZNKSt3__120__vector_base_commonILb1EE20__throw_length_errorEv@plt>:
    8c50: b0000010     	adrp	x16, 0x9000
    8c54: f9421a11     	ldr	x17, [x16, #0x430]
    8c58: 9110c210     	add	x16, x16, #0x430
    8c5c: d61f0220     	br	x17

0000000000008c60 <ioctl@plt>:
    8c60: b0000010     	adrp	x16, 0x9000
    8c64: f9421e11     	ldr	x17, [x16, #0x438]
    8c68: 9110e210     	add	x16, x16, #0x438
    8c6c: d61f0220     	br	x17

0000000000008c70 <__errno@plt>:
    8c70: b0000010     	adrp	x16, 0x9000
    8c74: f9422211     	ldr	x17, [x16, #0x440]
    8c78: 91110210     	add	x16, x16, #0x440
    8c7c: d61f0220     	br	x17

0000000000008c80 <_ZNSt3__119__shared_weak_count4lockEv@plt>:
    8c80: b0000010     	adrp	x16, 0x9000
    8c84: f9422611     	ldr	x17, [x16, #0x448]
    8c88: 91112210     	add	x16, x16, #0x448
    8c8c: d61f0220     	br	x17

0000000000008c90 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>:
    8c90: b0000010     	adrp	x16, 0x9000
    8c94: f9422a11     	ldr	x17, [x16, #0x450]
    8c98: 91114210     	add	x16, x16, #0x450
    8c9c: d61f0220     	br	x17

0000000000008ca0 <pthread_mutex_init@plt>:
    8ca0: b0000010     	adrp	x16, 0x9000
    8ca4: f9422e11     	ldr	x17, [x16, #0x458]
    8ca8: 91116210     	add	x16, x16, #0x458
    8cac: d61f0220     	br	x17

0000000000008cb0 <_ZN13MinkCBContext11getLocalObjEiP6Object@plt>:
    8cb0: b0000010     	adrp	x16, 0x9000
    8cb4: f9423211     	ldr	x17, [x16, #0x460]
    8cb8: 91118210     	add	x16, x16, #0x460
    8cbc: d61f0220     	br	x17

0000000000008cc0 <_Unwind_Resume@plt>:
    8cc0: b0000010     	adrp	x16, 0x9000
    8cc4: f9423611     	ldr	x17, [x16, #0x468]
    8cc8: 9111a210     	add	x16, x16, #0x468
    8ccc: d61f0220     	br	x17

0000000000008cd0 <__cxa_allocate_exception@plt>:
    8cd0: b0000010     	adrp	x16, 0x9000
    8cd4: f9423a11     	ldr	x17, [x16, #0x470]
    8cd8: 9111c210     	add	x16, x16, #0x470
    8cdc: d61f0220     	br	x17

0000000000008ce0 <__cxa_throw@plt>:
    8ce0: b0000010     	adrp	x16, 0x9000
    8ce4: f9423e11     	ldr	x17, [x16, #0x478]
    8ce8: 9111e210     	add	x16, x16, #0x478
    8cec: d61f0220     	br	x17

0000000000008cf0 <memset@plt>:
    8cf0: b0000010     	adrp	x16, 0x9000
    8cf4: f9424211     	ldr	x17, [x16, #0x480]
    8cf8: 91120210     	add	x16, x16, #0x480
    8cfc: d61f0220     	br	x17

0000000000008d00 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi@plt>:
    8d00: b0000010     	adrp	x16, 0x9000
    8d04: f9424611     	ldr	x17, [x16, #0x488]
    8d08: 91122210     	add	x16, x16, #0x488
    8d0c: d61f0220     	br	x17

0000000000008d10 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>:
    8d10: b0000010     	adrp	x16, 0x9000
    8d14: f9424a11     	ldr	x17, [x16, #0x490]
    8d18: 91124210     	add	x16, x16, #0x490
    8d1c: d61f0220     	br	x17

0000000000008d20 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9pop_frontEv@plt>:
    8d20: b0000010     	adrp	x16, 0x9000
    8d24: f9424e11     	ldr	x17, [x16, #0x498]
    8d28: 91126210     	add	x16, x16, #0x498
    8d2c: d61f0220     	br	x17

0000000000008d30 <close@plt>:
    8d30: b0000010     	adrp	x16, 0x9000
    8d34: f9425211     	ldr	x17, [x16, #0x4a0]
    8d38: 91128210     	add	x16, x16, #0x4a0
    8d3c: d61f0220     	br	x17

0000000000008d40 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object@plt>:
    8d40: b0000010     	adrp	x16, 0x9000
    8d44: f9425611     	ldr	x17, [x16, #0x4a8]
    8d48: 9112a210     	add	x16, x16, #0x4a8
    8d4c: d61f0220     	br	x17

0000000000008d50 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE9push_backERKS6_@plt>:
    8d50: b0000010     	adrp	x16, 0x9000
    8d54: f9425a11     	ldr	x17, [x16, #0x4b0]
    8d58: 9112c210     	add	x16, x16, #0x4b0
    8d5c: d61f0220     	br	x17

0000000000008d60 <_ZN13MinkCBContext13clearLocalObjEi@plt>:
    8d60: b0000010     	adrp	x16, 0x9000
    8d64: f9425e11     	ldr	x17, [x16, #0x4b8]
    8d68: 9112e210     	add	x16, x16, #0x4b8
    8d6c: d61f0220     	br	x17

0000000000008d70 <_ZNKSt3__121__basic_string_commonILb1EE20__throw_length_errorEv@plt>:
    8d70: b0000010     	adrp	x16, 0x9000
    8d74: f9426211     	ldr	x17, [x16, #0x4c0]
    8d78: 91130210     	add	x16, x16, #0x4c0
    8d7c: d61f0220     	br	x17

0000000000008d80 <_ZNSt3__15dequeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS6_EEE19__add_back_capacityEv@plt>:
    8d80: b0000010     	adrp	x16, 0x9000
    8d84: f9426611     	ldr	x17, [x16, #0x4c8]
    8d88: 91132210     	add	x16, x16, #0x4c8
    8d8c: d61f0220     	br	x17

0000000000008d90 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi@plt>:
    8d90: b0000010     	adrp	x16, 0x9000
    8d94: f9426a11     	ldr	x17, [x16, #0x4d0]
    8d98: 91134210     	add	x16, x16, #0x4d0
    8d9c: d61f0220     	br	x17

0000000000008da0 <vsnprintf@plt>:
    8da0: b0000010     	adrp	x16, 0x9000
    8da4: f9426e11     	ldr	x17, [x16, #0x4d8]
    8da8: 91136210     	add	x16, x16, #0x4d8
    8dac: d61f0220     	br	x17

0000000000008db0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE9push_backEOS7_@plt>:
    8db0: b0000010     	adrp	x16, 0x9000
    8db4: f9427211     	ldr	x17, [x16, #0x4e0]
    8db8: 91138210     	add	x16, x16, #0x4e0
    8dbc: d61f0220     	br	x17

0000000000008dc0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE9push_backEOS7_@plt>:
    8dc0: b0000010     	adrp	x16, 0x9000
    8dc4: f9427611     	ldr	x17, [x16, #0x4e8]
    8dc8: 9113a210     	add	x16, x16, #0x4e8
    8dcc: d61f0220     	br	x17

0000000000008dd0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS4_IS7_EEE10push_frontERKS7_@plt>:
    8dd0: b0000010     	adrp	x16, 0x9000
    8dd4: f9427a11     	ldr	x17, [x16, #0x4f0]
    8dd8: 9113c210     	add	x16, x16, #0x4f0
    8ddc: d61f0220     	br	x17

0000000000008de0 <_ZNSt3__114__split_bufferIPNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_IS7_EEE10push_frontEOS7_@plt>:
    8de0: b0000010     	adrp	x16, 0x9000
    8de4: f9427e11     	ldr	x17, [x16, #0x4f8]
    8de8: 9113e210     	add	x16, x16, #0x4f8
    8dec: d61f0220     	br	x17

0000000000008df0 <memmove@plt>:
    8df0: b0000010     	adrp	x16, 0x9000
    8df4: f9428211     	ldr	x17, [x16, #0x500]
    8df8: 91140210     	add	x16, x16, #0x500
    8dfc: d61f0220     	br	x17

0000000000008e00 <pthread_cond_wait@plt>:
    8e00: b0000010     	adrp	x16, 0x9000
    8e04: f9428611     	ldr	x17, [x16, #0x508]
    8e08: 91142210     	add	x16, x16, #0x508
    8e0c: d61f0220     	br	x17

0000000000008e10 <_ZN13MinkCBContext7worker2EPS_@plt>:
    8e10: b0000010     	adrp	x16, 0x9000
    8e14: f9428a11     	ldr	x17, [x16, #0x510]
    8e18: 91144210     	add	x16, x16, #0x510
    8e1c: d61f0220     	br	x17

0000000000008e20 <pthread_self@plt>:
    8e20: b0000010     	adrp	x16, 0x9000
    8e24: f9428e11     	ldr	x17, [x16, #0x518]
    8e28: 91146210     	add	x16, x16, #0x518
    8e2c: d61f0220     	br	x17

0000000000008e30 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg@plt>:
    8e30: b0000010     	adrp	x16, 0x9000
    8e34: f9429211     	ldr	x17, [x16, #0x520]
    8e38: 91148210     	add	x16, x16, #0x520
    8e3c: d61f0220     	br	x17

0000000000008e40 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg@plt>:
    8e40: b0000010     	adrp	x16, 0x9000
    8e44: f9429611     	ldr	x17, [x16, #0x528]
    8e48: 9114a210     	add	x16, x16, #0x528
    8e4c: d61f0220     	br	x17

0000000000008e50 <pthread_exit@plt>:
    8e50: b0000010     	adrp	x16, 0x9000
    8e54: f9429a11     	ldr	x17, [x16, #0x530]
    8e58: 9114c210     	add	x16, x16, #0x530
    8e5c: d61f0220     	br	x17

0000000000008e60 <pthread_kill@plt>:
    8e60: b0000010     	adrp	x16, 0x9000
    8e64: f9429e11     	ldr	x17, [x16, #0x538]
    8e68: 9114e210     	add	x16, x16, #0x538
    8e6c: d61f0220     	br	x17

0000000000008e70 <pthread_join@plt>:
    8e70: b0000010     	adrp	x16, 0x9000
    8e74: f942a211     	ldr	x17, [x16, #0x540]
    8e78: 91150210     	add	x16, x16, #0x540
    8e7c: d61f0220     	br	x17

0000000000008e80 <sigemptyset@plt>:
    8e80: b0000010     	adrp	x16, 0x9000
    8e84: f942a611     	ldr	x17, [x16, #0x548]
    8e88: 91152210     	add	x16, x16, #0x548
    8e8c: d61f0220     	br	x17

0000000000008e90 <sigaction@plt>:
    8e90: b0000010     	adrp	x16, 0x9000
    8e94: f942aa11     	ldr	x17, [x16, #0x550]
    8e98: 91154210     	add	x16, x16, #0x550
    8e9c: d61f0220     	br	x17

0000000000008ea0 <siginterrupt@plt>:
    8ea0: b0000010     	adrp	x16, 0x9000
    8ea4: f942ae11     	ldr	x17, [x16, #0x558]
    8ea8: 91156210     	add	x16, x16, #0x558
    8eac: d61f0220     	br	x17

0000000000008eb0 <pthread_cond_init@plt>:
    8eb0: b0000010     	adrp	x16, 0x9000
    8eb4: f942b211     	ldr	x17, [x16, #0x560]
    8eb8: 91158210     	add	x16, x16, #0x560
    8ebc: d61f0220     	br	x17

0000000000008ec0 <pthread_attr_init@plt>:
    8ec0: b0000010     	adrp	x16, 0x9000
    8ec4: f942b611     	ldr	x17, [x16, #0x568]
    8ec8: 9115a210     	add	x16, x16, #0x568
    8ecc: d61f0220     	br	x17

0000000000008ed0 <pthread_attr_setdetachstate@plt>:
    8ed0: b0000010     	adrp	x16, 0x9000
    8ed4: f942ba11     	ldr	x17, [x16, #0x570]
    8ed8: 9115c210     	add	x16, x16, #0x570
    8edc: d61f0220     	br	x17

0000000000008ee0 <pthread_create@plt>:
    8ee0: b0000010     	adrp	x16, 0x9000
    8ee4: f942be11     	ldr	x17, [x16, #0x578]
    8ee8: 9115e210     	add	x16, x16, #0x578
    8eec: d61f0220     	br	x17

0000000000008ef0 <_ZNSt3__16vectorIlNS_9allocatorIlEEE21__push_back_slow_pathIRKlEEvOT_@plt>:
    8ef0: b0000010     	adrp	x16, 0x9000
    8ef4: f942c211     	ldr	x17, [x16, #0x580]
    8ef8: 91160210     	add	x16, x16, #0x580
    8efc: d61f0220     	br	x17

0000000000008f00 <pthread_cond_signal@plt>:
    8f00: b0000010     	adrp	x16, 0x9000
    8f04: f942c611     	ldr	x17, [x16, #0x588]
    8f08: 91162210     	add	x16, x16, #0x588
    8f0c: d61f0220     	br	x17

0000000000008f10 <_ZN13MinkCBContext8shutdownEv@plt>:
    8f10: b0000010     	adrp	x16, 0x9000
    8f14: f942ca11     	ldr	x17, [x16, #0x590]
    8f18: 91164210     	add	x16, x16, #0x590
    8f1c: d61f0220     	br	x17

0000000000008f20 <__cxa_begin_catch@plt>:
    8f20: b0000010     	adrp	x16, 0x9000
    8f24: f942ce11     	ldr	x17, [x16, #0x598]
    8f28: 91166210     	add	x16, x16, #0x598
    8f2c: d61f0220     	br	x17

0000000000008f30 <_ZSt9terminatev@plt>:
    8f30: b0000010     	adrp	x16, 0x9000
    8f34: f942d211     	ldr	x17, [x16, #0x5a0]
    8f38: 91168210     	add	x16, x16, #0x5a0
    8f3c: d61f0220     	br	x17

0000000000008f40 <__open_2@plt>:
    8f40: b0000010     	adrp	x16, 0x9000
    8f44: f942d611     	ldr	x17, [x16, #0x5a8]
    8f48: 9116a210     	add	x16, x16, #0x5a8
    8f4c: d61f0220     	br	x17

0000000000008f50 <_ZNSt3__110shared_ptrI13MinkCBContextE11make_sharedIJRmS4_RiEEES2_DpOT_@plt>:
    8f50: b0000010     	adrp	x16, 0x9000
    8f54: f942da11     	ldr	x17, [x16, #0x5b0]
    8f58: 9116c210     	add	x16, x16, #0x5b0
    8f5c: d61f0220     	br	x17

0000000000008f60 <__cxa_end_catch@plt>:
    8f60: b0000010     	adrp	x16, 0x9000
    8f64: f942de11     	ldr	x17, [x16, #0x5b8]
    8f68: 9116e210     	add	x16, x16, #0x5b8
    8f6c: d61f0220     	br	x17

0000000000008f70 <_ZN13MinkCBContextC2Emmi@plt>:
    8f70: b0000010     	adrp	x16, 0x9000
    8f74: f942e211     	ldr	x17, [x16, #0x5c0]
    8f78: 91170210     	add	x16, x16, #0x5c0
    8f7c: d61f0220     	br	x17

0000000000008f80 <_ZNSt3__119__shared_weak_countD2Ev@plt>:
    8f80: b0000010     	adrp	x16, 0x9000
    8f84: f942e611     	ldr	x17, [x16, #0x5c8]
    8f88: 91172210     	add	x16, x16, #0x5c8
    8f8c: d61f0220     	br	x17

0000000000008f90 <_ZN13MinkCBContextD2Ev@plt>:
    8f90: b0000010     	adrp	x16, 0x9000
    8f94: f942ea11     	ldr	x17, [x16, #0x5d0]
    8f98: 91174210     	add	x16, x16, #0x5d0
    8f9c: d61f0220     	br	x17


<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/lib64/libQSEEComAPI.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000004000 <.text>:
    4000: d503245f     	bti	c
    4004: 90000020     	adrp	x0, 0x8000
    4008: 91000000     	add	x0, x0, #0x0
    400c: 14000d51     	b	0x7550 <__cxa_finalize@plt>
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
    404c: 94000d45     	bl	0x7560 <abort@plt>
    4050: d503233f     	paciasp
    4054: d103c3ff     	sub	sp, sp, #0xf0
    4058: a9097bfd     	stp	x29, x30, [sp, #0x90]
    405c: a90a6ffc     	stp	x28, x27, [sp, #0xa0]
    4060: a90b67fa     	stp	x26, x25, [sp, #0xb0]
    4064: a90c5ff8     	stp	x24, x23, [sp, #0xc0]
    4068: a90d57f6     	stp	x22, x21, [sp, #0xd0]
    406c: a90e4ff4     	stp	x20, x19, [sp, #0xe0]
    4070: 910243fd     	add	x29, sp, #0x90
    4074: d53bd056     	mrs	x22, TPIDR_EL0
    4078: f94016c8     	ldr	x8, [x22, #0x28]
    407c: aa0203fb     	mov	x27, x2
    4080: 2a0103fc     	mov	w28, w1
    4084: b0ffffe1     	adrp	x1, 0x1000
    4088: d0ffffe2     	adrp	x2, 0x2000
    408c: aa0303f7     	mov	x23, x3
    4090: aa0003f5     	mov	x21, x0
    4094: 6f00e400     	movi	v0.2d, #0000000000000000
    4098: 91340821     	add	x1, x1, #0xd02
    409c: 910fc442     	add	x2, x2, #0x3f1
    40a0: 52800060     	mov	w0, #0x3                // =3
    40a4: 2a0603e3     	mov	w3, w6
    40a8: 2a0703fa     	mov	w26, w7
    40ac: 2a0603f4     	mov	w20, w6
    40b0: 2a0503f8     	mov	w24, w5
    40b4: aa0403f9     	mov	x25, x4
    40b8: f81f83a8     	stur	x8, [x29, #-0x8]
    40bc: b90083ff     	str	wzr, [sp, #0x80]
    40c0: ad0303e0     	stp	q0, q0, [sp, #0x60]
    40c4: ad0203e0     	stp	q0, q0, [sp, #0x40]
    40c8: 3d800fe0     	str	q0, [sp, #0x30]
    40cc: a901ffff     	stp	xzr, xzr, [sp, #0x18]
    40d0: f90017ff     	str	xzr, [sp, #0x28]
    40d4: b90013ff     	str	wzr, [sp, #0x10]
    40d8: 94000d26     	bl	0x7570 <__android_log_print@plt>
    40dc: f94002a8     	ldr	x8, [x21]
    40e0: b4000328     	cbz	x8, 0x4144 <.text+0x144>
    40e4: b0ffffe1     	adrp	x1, 0x1000
    40e8: d0ffffe2     	adrp	x2, 0x2000
    40ec: 91340821     	add	x1, x1, #0xd02
    40f0: 9117d042     	add	x2, x2, #0x5f4
    40f4: 528000c0     	mov	w0, #0x6                // =6
    40f8: 94000d1e     	bl	0x7570 <__android_log_print@plt>
    40fc: aa1f03f3     	mov	x19, xzr
    4100: 12800018     	mov	w24, #-0x1              // =-1
    4104: aa1303e0     	mov	x0, x19
    4108: 94000d1e     	bl	0x7580 <free@plt>
    410c: f94016c8     	ldr	x8, [x22, #0x28]
    4110: f85f83a9     	ldur	x9, [x29, #-0x8]
    4114: eb09011f     	cmp	x8, x9
    4118: 54001f61     	b.ne	0x4504 <.text+0x504>
    411c: 2a1803e0     	mov	w0, w24
    4120: a94e4ff4     	ldp	x20, x19, [sp, #0xe0]
    4124: a94d57f6     	ldp	x22, x21, [sp, #0xd0]
    4128: a94c5ff8     	ldp	x24, x23, [sp, #0xc0]
    412c: a94b67fa     	ldp	x26, x25, [sp, #0xb0]
    4130: a94a6ffc     	ldp	x28, x27, [sp, #0xa0]
    4134: a9497bfd     	ldp	x29, x30, [sp, #0x90]
    4138: 9103c3ff     	add	sp, sp, #0xf0
    413c: d50323bf     	autiasp
    4140: d65f03c0     	ret
    4144: 52800500     	mov	w0, #0x28               // =40
    4148: 94000d12     	bl	0x7590 <malloc@plt>
    414c: aa0003f3     	mov	x19, x0
    4150: b4000300     	cbz	x0, 0x41b0 <.text+0x1b0>
    4154: d0ffffe0     	adrp	x0, 0x2000
    4158: 6f00e400     	movi	v0.2d, #0000000000000000
    415c: 6f07e7e1     	movi	v1.2d, #0xffffffffffffffff
    4160: 911a5000     	add	x0, x0, #0x694
    4164: 52800041     	mov	w1, #0x2                // =2
    4168: f900127f     	str	xzr, [x19, #0x20]
    416c: ad000260     	stp	q0, q0, [x19]
    4170: fc014261     	stur	d1, [x19, #0x14]
    4174: 94000d0b     	bl	0x75a0 <__open_2@plt>
    4178: b9001260     	str	w0, [x19, #0x10]
    417c: 37f80280     	tbnz	w0, #0x1f, 0x41cc <.text+0x1cc>
    4180: 5292e141     	mov	w1, #0x970a             // =38666
    4184: 910043e2     	add	x2, sp, #0x10
    4188: 72b80081     	movk	w1, #0xc004, lsl #16
    418c: b9000ff8     	str	w24, [sp, #0xc]
    4190: 94000d08     	bl	0x75b0 <ioctl@plt>
    4194: 34000300     	cbz	w0, 0x41f4 <.text+0x1f4>
    4198: b0ffffe1     	adrp	x1, 0x1000
    419c: b0ffffe2     	adrp	x2, 0x1000
    41a0: 2a0003f8     	mov	w24, w0
    41a4: 91340821     	add	x1, x1, #0xd02
    41a8: 91119c42     	add	x2, x2, #0x467
    41ac: 1400003d     	b	0x42a0 <.text+0x2a0>
    41b0: b0ffffe1     	adrp	x1, 0x1000
    41b4: d0ffffe2     	adrp	x2, 0x2000
    41b8: 91340821     	add	x1, x1, #0xd02
    41bc: 91123042     	add	x2, x2, #0x48c
    41c0: 528000c0     	mov	w0, #0x6                // =6
    41c4: 94000ceb     	bl	0x7570 <__android_log_print@plt>
    41c8: 17ffffce     	b	0x4100 <.text+0x100>
    41cc: b0ffffe1     	adrp	x1, 0x1000
    41d0: b0ffffe2     	adrp	x2, 0x1000
    41d4: 91340821     	add	x1, x1, #0xd02
    41d8: 91343442     	add	x2, x2, #0xd0d
    41dc: 528000c0     	mov	w0, #0x6                // =6
    41e0: 94000ce4     	bl	0x7570 <__android_log_print@plt>
    41e4: 12800018     	mov	w24, #-0x1              // =-1
    41e8: b9401260     	ldr	w0, [x19, #0x10]
    41ec: 36f80640     	tbz	w0, #0x1f, 0x42b4 <.text+0x2b4>
    41f0: 17ffffc5     	b	0x4104 <.text+0x104>
    41f4: b94013e8     	ldr	w8, [sp, #0x10]
    41f8: 7100511f     	cmp	w8, #0x14
    41fc: b9001e68     	str	w8, [x19, #0x1c]
    4200: 54000363     	b.lo	0x426c <.text+0x26c>
    4204: 31020294     	adds	w20, w20, #0x80
    4208: 540017a2     	b.hs	0x44fc <.text+0x4fc>
    420c: b9000a74     	str	w20, [x19, #0x8]
    4210: 3400035c     	cbz	w28, 0x4278 <.text+0x278>
    4214: aa1303e0     	mov	x0, x19
    4218: aa1703e1     	mov	x1, x23
    421c: b9000e7f     	str	wzr, [x19, #0xc]
    4220: 94000ce8     	bl	0x75c0 <QSEECom_app_load_query@plt>
    4224: 2a0003f8     	mov	w24, w0
    4228: 3100181f     	cmn	w0, #0x6
    422c: 54000400     	b.eq	0x42ac <.text+0x2ac>
    4230: 3100171f     	cmn	w24, #0x5
    4234: 54000221     	b.ne	0x4278 <.text+0x278>
    4238: 71000b5f     	cmp	w26, #0x2
    423c: 54000880     	b.eq	0x434c <.text+0x34c>
    4240: 7100075f     	cmp	w26, #0x1
    4244: 54000a01     	b.ne	0x4384 <.text+0x384>
    4248: 9100c3e3     	add	x3, sp, #0x30
    424c: aa1b03e0     	mov	x0, x27
    4250: aa1703e1     	mov	x1, x23
    4254: aa1303e2     	mov	x2, x19
    4258: 2a1f03e4     	mov	w4, wzr
    425c: 9400010e     	bl	0x4694 <.text+0x694>
    4260: 2a0003f8     	mov	w24, w0
    4264: 35000b98     	cbnz	w24, 0x43d4 <.text+0x3d4>
    4268: 14000004     	b	0x4278 <.text+0x278>
    426c: b9000a74     	str	w20, [x19, #0x8]
    4270: 3400005c     	cbz	w28, 0x4278 <.text+0x278>
    4274: b9000e7f     	str	wzr, [x19, #0xc]
    4278: 52801002     	mov	w2, #0x80               // =128
    427c: aa1303e0     	mov	x0, x19
    4280: 2a1403e1     	mov	w1, w20
    4284: 940002a7     	bl	0x4d20 <.text+0xd20>
    4288: 340001a0     	cbz	w0, 0x42bc <.text+0x2bc>
    428c: b0ffffe1     	adrp	x1, 0x1000
    4290: b0ffffe2     	adrp	x2, 0x1000
    4294: 2a0003f8     	mov	w24, w0
    4298: 91340821     	add	x1, x1, #0xd02
    429c: 91358842     	add	x2, x2, #0xd62
    42a0: 528000c0     	mov	w0, #0x6                // =6
    42a4: 2a1803e3     	mov	w3, w24
    42a8: 94000cb2     	bl	0x7570 <__android_log_print@plt>
    42ac: b9401260     	ldr	w0, [x19, #0x10]
    42b0: 37fff2a0     	tbnz	w0, #0x1f, 0x4104 <.text+0x104>
    42b4: 94000cc7     	bl	0x75d0 <close@plt>
    42b8: 17ffff93     	b	0x4104 <.text+0x104>
    42bc: f9400260     	ldr	x0, [x19]
    42c0: 2a1403e2     	mov	w2, w20
    42c4: 2a1f03e1     	mov	w1, wzr
    42c8: 94000cc6     	bl	0x75e0 <memset@plt>
    42cc: b9401a68     	ldr	w8, [x19, #0x18]
    42d0: f9400269     	ldr	x9, [x19]
    42d4: b9401260     	ldr	w0, [x19, #0x10]
    42d8: 5292e101     	mov	w1, #0x9708             // =38664
    42dc: 910063e2     	add	x2, sp, #0x18
    42e0: 72b80301     	movk	w1, #0xc018, lsl #16
    42e4: b9002bf4     	str	w20, [sp, #0x28]
    42e8: b9001be8     	str	w8, [sp, #0x18]
    42ec: f90013e9     	str	x9, [sp, #0x20]
    42f0: 94000cb0     	bl	0x75b0 <ioctl@plt>
    42f4: 34000260     	cbz	w0, 0x4340 <.text+0x340>
    42f8: 2a0003f7     	mov	w23, w0
    42fc: 94000cbd     	bl	0x75f0 <__errno@plt>
    4300: b9400004     	ldr	w4, [x0]
    4304: b0ffffe1     	adrp	x1, 0x1000
    4308: d0ffffe2     	adrp	x2, 0x2000
    430c: 91340821     	add	x1, x1, #0xd02
    4310: 9105d842     	add	x2, x2, #0x176
    4314: 528000c0     	mov	w0, #0x6                // =6
    4318: 2a1703e3     	mov	w3, w23
    431c: 94000c95     	bl	0x7570 <__android_log_print@plt>
    4320: aa1303e0     	mov	x0, x19
    4324: 2a1403e1     	mov	w1, w20
    4328: f90002bf     	str	xzr, [x21]
    432c: 94000314     	bl	0x4f7c <.text+0xf7c>
    4330: 2a0003f8     	mov	w24, w0
    4334: b9401260     	ldr	w0, [x19, #0x10]
    4338: 36fffbe0     	tbz	w0, #0x1f, 0x42b4 <.text+0x2b4>
    433c: 17ffff72     	b	0x4104 <.text+0x104>
    4340: 2a1f03f8     	mov	w24, wzr
    4344: f90002b3     	str	x19, [x21]
    4348: 17ffff71     	b	0x410c <.text+0x10c>
    434c: b40002d7     	cbz	x23, 0x43a4 <.text+0x3a4>
    4350: b40002b9     	cbz	x25, 0x43a4 <.text+0x3a4>
    4354: b9400ff8     	ldr	w24, [sp, #0xc]
    4358: 34000318     	cbz	w24, 0x43b8 <.text+0x3b8>
    435c: 39401323     	ldrb	w3, [x25, #0x4]
    4360: 51000468     	sub	w8, w3, #0x1
    4364: 7100091f     	cmp	w8, #0x2
    4368: 54000403     	b.lo	0x43e8 <.text+0x3e8>
    436c: b0ffffe1     	adrp	x1, 0x1000
    4370: d0ffffe2     	adrp	x2, 0x2000
    4374: 91340821     	add	x1, x1, #0xd02
    4378: 91015042     	add	x2, x2, #0x54
    437c: 528000c0     	mov	w0, #0x6                // =6
    4380: 14000007     	b	0x439c <.text+0x39c>
    4384: b0ffffe1     	adrp	x1, 0x1000
    4388: b0ffffe2     	adrp	x2, 0x1000
    438c: 91340821     	add	x1, x1, #0xd02
    4390: 912cbc42     	add	x2, x2, #0xb2f
    4394: 528000c0     	mov	w0, #0x6                // =6
    4398: 2a1a03e3     	mov	w3, w26
    439c: 94000c75     	bl	0x7570 <__android_log_print@plt>
    43a0: 1400000c     	b	0x43d0 <.text+0x3d0>
    43a4: b0ffffe1     	adrp	x1, 0x1000
    43a8: b0ffffe2     	adrp	x2, 0x1000
    43ac: 91340821     	add	x1, x1, #0xd02
    43b0: 911dc042     	add	x2, x2, #0x770
    43b4: 14000005     	b	0x43c8 <.text+0x3c8>
    43b8: b0ffffe1     	adrp	x1, 0x1000
    43bc: b0ffffe2     	adrp	x2, 0x1000
    43c0: 91340821     	add	x1, x1, #0xd02
    43c4: 91124442     	add	x2, x2, #0x491
    43c8: 528000c0     	mov	w0, #0x6                // =6
    43cc: 94000c69     	bl	0x7570 <__android_log_print@plt>
    43d0: 12800018     	mov	w24, #-0x1              // =-1
    43d4: b0ffffe1     	adrp	x1, 0x1000
    43d8: b0ffffe2     	adrp	x2, 0x1000
    43dc: 91340821     	add	x1, x1, #0xd02
    43e0: 9134e042     	add	x2, x2, #0xd38
    43e4: 17ffffaf     	b	0x42a0 <.text+0x2a0>
    43e8: 52800042     	mov	w2, #0x2                // =2
    43ec: aa1303e0     	mov	x0, x19
    43f0: 2a1803e1     	mov	w1, w24
    43f4: b9007fe3     	str	w3, [sp, #0x7c]
    43f8: b9002263     	str	w3, [x19, #0x20]
    43fc: 94000249     	bl	0x4d20 <.text+0xd20>
    4400: 34000120     	cbz	w0, 0x4424 <.text+0x424>
    4404: b0ffffe1     	adrp	x1, 0x1000
    4408: d0ffffe2     	adrp	x2, 0x2000
    440c: 91340821     	add	x1, x1, #0xd02
    4410: 91105842     	add	x2, x2, #0x416
    4414: 528000c0     	mov	w0, #0x6                // =6
    4418: 94000c56     	bl	0x7570 <__android_log_print@plt>
    441c: 12800178     	mov	w24, #-0xc              // =-12
    4420: 17ffffed     	b	0x43d4 <.text+0x3d4>
    4424: f9400260     	ldr	x0, [x19]
    4428: 2a1803e2     	mov	w2, w24
    442c: aa1903e1     	mov	x1, x25
    4430: 94000c74     	bl	0x7600 <memcpy@plt>
    4434: b9401a68     	ldr	w8, [x19, #0x18]
    4438: 290663ff     	stp	wzr, w24, [sp, #0x30]
    443c: 9100c3f8     	add	x24, sp, #0x30
    4440: b27e0700     	orr	x0, x24, #0xc
    4444: 52800802     	mov	w2, #0x40               // =64
    4448: 52800803     	mov	w3, #0x40               // =64
    444c: aa1703e1     	mov	x1, x23
    4450: b9003be8     	str	w8, [sp, #0x38]
    4454: 94000c6f     	bl	0x7610 <__strlcpy_chk@plt>
    4458: 52800801     	mov	w1, #0x40               // =64
    445c: aa1703e0     	mov	x0, x23
    4460: 94000c70     	bl	0x7620 <strnlen@plt>
    4464: f101001f     	cmp	x0, #0x40
    4468: 54000502     	b.hs	0x4508 <.text+0x508>
    446c: b9401268     	ldr	w8, [x19, #0x10]
    4470: 5292e0e1     	mov	w1, #0x9707             // =38663
    4474: 8b000309     	add	x9, x24, x0
    4478: 9100c3e2     	add	x2, sp, #0x30
    447c: 72b80a81     	movk	w1, #0xc054, lsl #16
    4480: 2a0803e0     	mov	w0, w8
    4484: 3900313f     	strb	wzr, [x9, #0xc]
    4488: 94000c4a     	bl	0x75b0 <ioctl@plt>
    448c: 340001c0     	cbz	w0, 0x44c4 <.text+0x4c4>
    4490: 94000c58     	bl	0x75f0 <__errno@plt>
    4494: b9400006     	ldr	w6, [x0]
    4498: b9400fe4     	ldr	w4, [sp, #0xc]
    449c: b0ffffe1     	adrp	x1, 0x1000
    44a0: b0ffffe2     	adrp	x2, 0x1000
    44a4: 91340821     	add	x1, x1, #0xd02
    44a8: 912b9842     	add	x2, x2, #0xae6
    44ac: 528000c0     	mov	w0, #0x6                // =6
    44b0: aa1703e3     	mov	x3, x23
    44b4: 2a1f03e5     	mov	w5, wzr
    44b8: 94000c2e     	bl	0x7570 <__android_log_print@plt>
    44bc: 12800018     	mov	w24, #-0x1              // =-1
    44c0: 1400000a     	b	0x44e8 <.text+0x4e8>
    44c4: b94083e3     	ldr	w3, [sp, #0x80]
    44c8: b0ffffe1     	adrp	x1, 0x1000
    44cc: b0ffffe2     	adrp	x2, 0x1000
    44d0: 91340821     	add	x1, x1, #0xd02
    44d4: 91265042     	add	x2, x2, #0x994
    44d8: 52800060     	mov	w0, #0x3                // =3
    44dc: b9000e63     	str	w3, [x19, #0xc]
    44e0: 94000c24     	bl	0x7570 <__android_log_print@plt>
    44e4: 2a1f03f8     	mov	w24, wzr
    44e8: b9400fe1     	ldr	w1, [sp, #0xc]
    44ec: aa1303e0     	mov	x0, x19
    44f0: 940002a3     	bl	0x4f7c <.text+0xf7c>
    44f4: 35fff6e0     	cbnz	w0, 0x43d0 <.text+0x3d0>
    44f8: 17ffff5b     	b	0x4264 <.text+0x264>
    44fc: 2a1f03e0     	mov	w0, wzr
    4500: 94000c18     	bl	0x7560 <abort@plt>
    4504: 94000c4b     	bl	0x7630 <__stack_chk_fail@plt>
    4508: 52800240     	mov	w0, #0x12               // =18
    450c: 94000c15     	bl	0x7560 <abort@plt>
    4510: d503233f     	paciasp
    4514: d10203ff     	sub	sp, sp, #0x80
    4518: a9057bfd     	stp	x29, x30, [sp, #0x50]
    451c: a90657f6     	stp	x22, x21, [sp, #0x60]
    4520: a9074ff4     	stp	x20, x19, [sp, #0x70]
    4524: 910143fd     	add	x29, sp, #0x50
    4528: d53bd055     	mrs	x21, TPIDR_EL0
    452c: f94016a8     	ldr	x8, [x21, #0x28]
    4530: 6f00e400     	movi	v0.2d, #0000000000000000
    4534: f81f83a8     	stur	x8, [x29, #-0x8]
    4538: f90023ff     	str	xzr, [sp, #0x40]
    453c: ad0103e0     	stp	q0, q0, [sp, #0x20]
    4540: ad0003e0     	stp	q0, q0, [sp]
    4544: b40001c0     	cbz	x0, 0x457c <.text+0x57c>
    4548: aa0103f4     	mov	x20, x1
    454c: b4000181     	cbz	x1, 0x457c <.text+0x57c>
    4550: aa0003f3     	mov	x19, x0
    4554: 52800801     	mov	w1, #0x40               // =64
    4558: aa1403e0     	mov	x0, x20
    455c: 94000c31     	bl	0x7620 <strnlen@plt>
    4560: f101001f     	cmp	x0, #0x40
    4564: 540002e1     	b.ne	0x45c0 <.text+0x5c0>
    4568: b0ffffe1     	adrp	x1, 0x1000
    456c: d0ffffe2     	adrp	x2, 0x2000
    4570: 91340821     	add	x1, x1, #0xd02
    4574: 911b6c42     	add	x2, x2, #0x6db
    4578: 14000005     	b	0x458c <.text+0x58c>
    457c: b0ffffe1     	adrp	x1, 0x1000
    4580: b0ffffe2     	adrp	x2, 0x1000
    4584: 91340821     	add	x1, x1, #0xd02
    4588: 9126bc42     	add	x2, x2, #0x9af
    458c: 528000c0     	mov	w0, #0x6                // =6
    4590: 94000bf8     	bl	0x7570 <__android_log_print@plt>
    4594: 128000a0     	mov	w0, #-0x6               // =-6
    4598: f94016a8     	ldr	x8, [x21, #0x28]
    459c: f85f83a9     	ldur	x9, [x29, #-0x8]
    45a0: eb09011f     	cmp	x8, x9
    45a4: 54000761     	b.ne	0x4690 <.text+0x690>
    45a8: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    45ac: a94657f6     	ldp	x22, x21, [sp, #0x60]
    45b0: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    45b4: 910203ff     	add	sp, sp, #0x80
    45b8: d50323bf     	autiasp
    45bc: d65f03c0     	ret
    45c0: 910003e0     	mov	x0, sp
    45c4: 52800802     	mov	w2, #0x40               // =64
    45c8: 52800803     	mov	w3, #0x40               // =64
    45cc: aa1403e1     	mov	x1, x20
    45d0: 910003f6     	mov	x22, sp
    45d4: 94000c0f     	bl	0x7610 <__strlcpy_chk@plt>
    45d8: 52800801     	mov	w1, #0x40               // =64
    45dc: aa1403e0     	mov	x0, x20
    45e0: 94000c10     	bl	0x7620 <strnlen@plt>
    45e4: f101001f     	cmp	x0, #0x40
    45e8: 54000502     	b.hs	0x4688 <.text+0x688>
    45ec: 38206adf     	strb	wzr, [x22, x0]
    45f0: b9401260     	ldr	w0, [x19, #0x10]
    45f4: 5292e1e1     	mov	w1, #0x970f             // =38671
    45f8: 910003e2     	mov	x2, sp
    45fc: 72b80901     	movk	w1, #0xc048, lsl #16
    4600: 94000bec     	bl	0x75b0 <ioctl@plt>
    4604: 34000220     	cbz	w0, 0x4648 <.text+0x648>
    4608: 2a0003f4     	mov	w20, w0
    460c: 94000bf9     	bl	0x75f0 <__errno@plt>
    4610: b9400004     	ldr	w4, [x0]
    4614: 7100449f     	cmp	w4, #0x11
    4618: 54000281     	b.ne	0x4668 <.text+0x668>
    461c: 294823e3     	ldp	w3, w8, [sp, #0x40]
    4620: b0ffffe1     	adrp	x1, 0x1000
    4624: d0ffffe2     	adrp	x2, 0x2000
    4628: 91340821     	add	x1, x1, #0xd02
    462c: 9112f442     	add	x2, x2, #0x4bd
    4630: 52800060     	mov	w0, #0x3                // =3
    4634: b9000e63     	str	w3, [x19, #0xc]
    4638: b9002268     	str	w8, [x19, #0x20]
    463c: 94000bcd     	bl	0x7570 <__android_log_print@plt>
    4640: 12800060     	mov	w0, #-0x4               // =-4
    4644: 17ffffd5     	b	0x4598 <.text+0x598>
    4648: b0ffffe1     	adrp	x1, 0x1000
    464c: b0ffffe2     	adrp	x2, 0x1000
    4650: 91340821     	add	x1, x1, #0xd02
    4654: 91370c42     	add	x2, x2, #0xdc3
    4658: 52800060     	mov	w0, #0x3                // =3
    465c: 94000bc5     	bl	0x7570 <__android_log_print@plt>
    4660: 12800080     	mov	w0, #-0x5               // =-5
    4664: 17ffffcd     	b	0x4598 <.text+0x598>
    4668: b0ffffe1     	adrp	x1, 0x1000
    466c: b0ffffe2     	adrp	x2, 0x1000
    4670: 91340821     	add	x1, x1, #0xd02
    4674: 910c8042     	add	x2, x2, #0x320
    4678: 528000c0     	mov	w0, #0x6                // =6
    467c: 2a1403e3     	mov	w3, w20
    4680: 94000bbc     	bl	0x7570 <__android_log_print@plt>
    4684: 17ffffc4     	b	0x4594 <.text+0x594>
    4688: 52800240     	mov	w0, #0x12               // =18
    468c: 94000bb5     	bl	0x7560 <abort@plt>
    4690: 94000be8     	bl	0x7630 <__stack_chk_fail@plt>
    4694: d503233f     	paciasp
    4698: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    469c: a9016ffc     	stp	x28, x27, [sp, #0x10]
    46a0: a90267fa     	stp	x26, x25, [sp, #0x20]
    46a4: a9035ff8     	stp	x24, x23, [sp, #0x30]
    46a8: a90457f6     	stp	x22, x21, [sp, #0x40]
    46ac: a9054ff4     	stp	x20, x19, [sp, #0x50]
    46b0: 910003fd     	mov	x29, sp
    46b4: d10803ff     	sub	sp, sp, #0x200
    46b8: d53bd05c     	mrs	x28, TPIDR_EL0
    46bc: f9401788     	ldr	x8, [x28, #0x28]
    46c0: 6f00e400     	movi	v0.2d, #0000000000000000
    46c4: f81f03a8     	stur	x8, [x29, #-0x10]
    46c8: 9100ffe8     	add	x8, sp, #0x3f
    46cc: f80ff11f     	stur	xzr, [x8, #0xff]
    46d0: ad0903e0     	stp	q0, q0, [sp, #0x120]
    46d4: ad0803e0     	stp	q0, q0, [sp, #0x100]
    46d8: ad0703e0     	stp	q0, q0, [sp, #0xe0]
    46dc: ad0603e0     	stp	q0, q0, [sp, #0xc0]
    46e0: 3d802fe0     	str	q0, [sp, #0xb0]
    46e4: b4000800     	cbz	x0, 0x47e4 <.text+0x7e4>
    46e8: aa0103f9     	mov	x25, x1
    46ec: b40007c1     	cbz	x1, 0x47e4 <.text+0x7e4>
    46f0: aa0003fa     	mov	x26, x0
    46f4: 52800800     	mov	w0, #0x40               // =64
    46f8: 2a0403f8     	mov	w24, w4
    46fc: aa0303f7     	mov	x23, x3
    4700: aa0203f5     	mov	x21, x2
    4704: 94000ba3     	bl	0x7590 <malloc@plt>
    4708: b4000780     	cbz	x0, 0x47f8 <.text+0x7f8>
    470c: aa0003f3     	mov	x19, x0
    4710: aa1a03e0     	mov	x0, x26
    4714: 94000bcb     	bl	0x7640 <strlen@plt>
    4718: aa0003f4     	mov	x20, x0
    471c: aa1903e0     	mov	x0, x25
    4720: 94000bc8     	bl	0x7640 <strlen@plt>
    4724: f101429f     	cmp	x20, #0x50
    4728: 54000928     	b.hi	0x484c <.text+0x84c>
    472c: f101001f     	cmp	x0, #0x40
    4730: 540008e8     	b.hi	0x484c <.text+0x84c>
    4734: 8b140008     	add	x8, x0, x20
    4738: f102411f     	cmp	x8, #0x90
    473c: 54000882     	b.hs	0x484c <.text+0x84c>
    4740: d0ffffe3     	adrp	x3, 0x2000
    4744: 9107f463     	add	x3, x3, #0x1fd
    4748: 9102c3e0     	add	x0, sp, #0xb0
    474c: aa1a03e4     	mov	x4, x26
    4750: aa1903e5     	mov	x5, x25
    4754: 94000247     	bl	0x5070 <.text+0x1070>
    4758: b0ffffe1     	adrp	x1, 0x1000
    475c: 913b5c21     	add	x1, x1, #0xed7
    4760: 9102c3e0     	add	x0, sp, #0xb0
    4764: 94000bbb     	bl	0x7650 <fopen@plt>
    4768: b4000860     	cbz	x0, 0x4874 <.text+0x874>
    476c: 90000021     	adrp	x1, 0x8000
    4770: aa0003f4     	mov	x20, x0
    4774: f9411c21     	ldr	x1, [x1, #0x238]
    4778: d2979f20     	mov	x0, #0xbcf9             // =48377
    477c: f2b51f20     	movk	x0, #0xa8f9, lsl #16
    4780: f2c33580     	movk	x0, #0x19ac, lsl #32
    4784: f2ed2b60     	movk	x0, #0x695b, lsl #48
    4788: 94000bb6     	bl	0x7660 <__cfi_slowpath@plt>
    478c: 52800801     	mov	w1, #0x40               // =64
    4790: 52800022     	mov	w2, #0x1                // =1
    4794: aa1303e0     	mov	x0, x19
    4798: aa1403e3     	mov	x3, x20
    479c: 94000bb5     	bl	0x7670 <fread@plt>
    47a0: aa0003f6     	mov	x22, x0
    47a4: 710006df     	cmp	w22, #0x1
    47a8: 54000081     	b.ne	0x47b8 <.text+0x7b8>
    47ac: aa1403e0     	mov	x0, x20
    47b0: 94000bb4     	bl	0x7680 <ferror@plt>
    47b4: 340007a0     	cbz	w0, 0x48a8 <.text+0x8a8>
    47b8: b0ffffe1     	adrp	x1, 0x1000
    47bc: d0ffffe2     	adrp	x2, 0x2000
    47c0: 91340821     	add	x1, x1, #0xd02
    47c4: 9101ec42     	add	x2, x2, #0x7b
    47c8: 9102c3e3     	add	x3, sp, #0xb0
    47cc: 528000c0     	mov	w0, #0x6                // =6
    47d0: 2a1603e4     	mov	w4, w22
    47d4: 94000b67     	bl	0x7570 <__android_log_print@plt>
    47d8: aa1403e0     	mov	x0, x20
    47dc: 94000bad     	bl	0x7690 <fclose@plt>
    47e0: 1400002e     	b	0x4898 <.text+0x898>
    47e4: b0ffffe1     	adrp	x1, 0x1000
    47e8: b0ffffe2     	adrp	x2, 0x1000
    47ec: 91340821     	add	x1, x1, #0xd02
    47f0: 9117a442     	add	x2, x2, #0x5e9
    47f4: 14000005     	b	0x4808 <.text+0x808>
    47f8: b0ffffe1     	adrp	x1, 0x1000
    47fc: d0ffffe2     	adrp	x2, 0x2000
    4800: 91340821     	add	x1, x1, #0xd02
    4804: 91123042     	add	x2, x2, #0x48c
    4808: 528000c0     	mov	w0, #0x6                // =6
    480c: 94000b59     	bl	0x7570 <__android_log_print@plt>
    4810: 12800015     	mov	w21, #-0x1              // =-1
    4814: f9401788     	ldr	x8, [x28, #0x28]
    4818: f85f03a9     	ldur	x9, [x29, #-0x10]
    481c: eb09011f     	cmp	x8, x9
    4820: 540027a1     	b.ne	0x4d14 <.text+0xd14>
    4824: 2a1503e0     	mov	w0, w21
    4828: 910803ff     	add	sp, sp, #0x200
    482c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    4830: a94457f6     	ldp	x22, x21, [sp, #0x40]
    4834: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    4838: a94267fa     	ldp	x26, x25, [sp, #0x20]
    483c: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    4840: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    4844: d50323bf     	autiasp
    4848: d65f03c0     	ret
    484c: b0ffffe1     	adrp	x1, 0x1000
    4850: d0ffffe2     	adrp	x2, 0x2000
    4854: 91340821     	add	x1, x1, #0xd02
    4858: 9109a842     	add	x2, x2, #0x26a
    485c: 528000c0     	mov	w0, #0x6                // =6
    4860: 528012c3     	mov	w3, #0x96               // =150
    4864: 94000b43     	bl	0x7570 <__android_log_print@plt>
    4868: aa1303e0     	mov	x0, x19
    486c: 94000b45     	bl	0x7580 <free@plt>
    4870: 17ffffe8     	b	0x4810 <.text+0x810>
    4874: 94000b5f     	bl	0x75f0 <__errno@plt>
    4878: b9400004     	ldr	w4, [x0]
    487c: b0ffffe1     	adrp	x1, 0x1000
    4880: d0ffffe2     	adrp	x2, 0x2000
    4884: 91340821     	add	x1, x1, #0xd02
    4888: 91195042     	add	x2, x2, #0x654
    488c: 9102c3e3     	add	x3, sp, #0xb0
    4890: 528000c0     	mov	w0, #0x6                // =6
    4894: 94000b37     	bl	0x7570 <__android_log_print@plt>
    4898: 12800015     	mov	w21, #-0x1              // =-1
    489c: aa1303e0     	mov	x0, x19
    48a0: 94000b38     	bl	0x7580 <free@plt>
    48a4: 17ffffdc     	b	0x4814 <.text+0x814>
    48a8: 39401276     	ldrb	w22, [x19, #0x4]
    48ac: 71000adf     	cmp	w22, #0x2
    48b0: 540000a0     	b.eq	0x48c4 <.text+0x8c4>
    48b4: 710006df     	cmp	w22, #0x1
    48b8: 54000361     	b.ne	0x4924 <.text+0x924>
    48bc: 79405a7b     	ldrh	w27, [x19, #0x2c]
    48c0: 14000002     	b	0x48c8 <.text+0x8c8>
    48c4: 7940727b     	ldrh	w27, [x19, #0x38]
    48c8: 529fffe8     	mov	w8, #0xffff             // =65535
    48cc: 6b08037f     	cmp	w27, w8
    48d0: 540003a0     	b.eq	0x4944 <.text+0x944>
    48d4: b0ffffe1     	adrp	x1, 0x1000
    48d8: b0ffffe2     	adrp	x2, 0x1000
    48dc: 11000764     	add	w4, w27, #0x1
    48e0: 91340821     	add	x1, x1, #0xd02
    48e4: 91363042     	add	x2, x2, #0xd8c
    48e8: 52800060     	mov	w0, #0x3                // =3
    48ec: 2a1603e3     	mov	w3, w22
    48f0: b9002fe4     	str	w4, [sp, #0x2c]
    48f4: 94000b1f     	bl	0x7570 <__android_log_print@plt>
    48f8: 7101937f     	cmp	w27, #0x64
    48fc: 54000343     	b.lo	0x4964 <.text+0x964>
    4900: b9402fe3     	ldr	w3, [sp, #0x2c]
    4904: b0ffffe1     	adrp	x1, 0x1000
    4908: d0ffffe2     	adrp	x2, 0x2000
    490c: 91340821     	add	x1, x1, #0xd02
    4910: 911aa042     	add	x2, x2, #0x6a8
    4914: 528000c0     	mov	w0, #0x6                // =6
    4918: 52800c84     	mov	w4, #0x64               // =100
    491c: 94000b15     	bl	0x7570 <__android_log_print@plt>
    4920: 17ffffae     	b	0x47d8 <.text+0x7d8>
    4924: b0ffffe1     	adrp	x1, 0x1000
    4928: d0ffffe2     	adrp	x2, 0x2000
    492c: 91340821     	add	x1, x1, #0xd02
    4930: 91015042     	add	x2, x2, #0x54
    4934: 528000c0     	mov	w0, #0x6                // =6
    4938: 2a1603e3     	mov	w3, w22
    493c: 94000b0d     	bl	0x7570 <__android_log_print@plt>
    4940: 17ffffa6     	b	0x47d8 <.text+0x7d8>
    4944: b0ffffe1     	adrp	x1, 0x1000
    4948: b0ffffe2     	adrp	x2, 0x1000
    494c: 91340821     	add	x1, x1, #0xd02
    4950: 912d4c42     	add	x2, x2, #0xb53
    4954: 9102c3e3     	add	x3, sp, #0xb0
    4958: 528000c0     	mov	w0, #0x6                // =6
    495c: 2a1b03e4     	mov	w4, w27
    4960: 17ffff9d     	b	0x47d4 <.text+0x7d4>
    4964: b9402ffb     	ldr	w27, [sp, #0x2c]
    4968: 5280c800     	mov	w0, #0x640              // =1600
    496c: b9004ef6     	str	w22, [x23, #0x4c]
    4970: b90022b6     	str	w22, [x21, #0x20]
    4974: 94000b07     	bl	0x7590 <malloc@plt>
    4978: b4000ac0     	cbz	x0, 0x4ad0 <.text+0xad0>
    497c: 2a1b03e9     	mov	w9, w27
    4980: aa0003f6     	mov	x22, x0
    4984: aa1f03e8     	mov	x8, xzr
    4988: f90003e9     	str	x9, [sp]
    498c: d37ced2a     	lsl	x10, x9, #4
    4990: 12800009     	mov	w9, #-0x1               // =-1
    4994: b8286ac9     	str	w9, [x22, x8]
    4998: 91004108     	add	x8, x8, #0x10
    499c: eb08015f     	cmp	x10, x8
    49a0: 54ffffa1     	b.ne	0x4994 <.text+0x994>
    49a4: f9000fea     	str	x10, [sp, #0x18]
    49a8: aa1f03fb     	mov	x27, xzr
    49ac: 2a1f03ea     	mov	w10, wzr
    49b0: 6f00e400     	movi	v0.2d, #0000000000000000
    49b4: b90023ff     	str	wzr, [sp, #0x20]
    49b8: f81de3bf     	stur	xzr, [x29, #-0x22]
    49bc: ad3e03a0     	stp	q0, q0, [x29, #-0x40]
    49c0: ad3d03a0     	stp	q0, q0, [x29, #-0x60]
    49c4: ad3c03a0     	stp	q0, q0, [x29, #-0x80]
    49c8: ad3b03a0     	stp	q0, q0, [x29, #-0xa0]
    49cc: 3c9503a0     	stur	q0, [x29, #-0xb0]
    49d0: ad0483e0     	stp	q0, q0, [sp, #0x90]
    49d4: ad0383e0     	stp	q0, q0, [sp, #0x70]
    49d8: ad0283e0     	stp	q0, q0, [sp, #0x50]
    49dc: ad0183e0     	stp	q0, q0, [sp, #0x30]
    49e0: f9000bf6     	str	x22, [sp, #0x10]
    49e4: b9002fea     	str	w10, [sp, #0x2c]
    49e8: b40001bb     	cbz	x27, 0x4a1c <.text+0xa1c>
    49ec: b94023e6     	ldr	w6, [sp, #0x20]
    49f0: 310004d6     	adds	w22, w6, #0x1
    49f4: 540018c2     	b.hs	0x4d0c <.text+0xd0c>
    49f8: d0ffffe3     	adrp	x3, 0x2000
    49fc: d102c3a0     	sub	x0, x29, #0xb0
    4a00: 9100a063     	add	x3, x3, #0x28
    4a04: aa1a03e4     	mov	x4, x26
    4a08: aa1903e5     	mov	x5, x25
    4a0c: 94000199     	bl	0x5070 <.text+0x1070>
    4a10: b90023f6     	str	w22, [sp, #0x20]
    4a14: f9400bf6     	ldr	x22, [sp, #0x10]
    4a18: 14000007     	b	0x4a34 <.text+0xa34>
    4a1c: d0ffffe3     	adrp	x3, 0x2000
    4a20: d102c3a0     	sub	x0, x29, #0xb0
    4a24: 9107f463     	add	x3, x3, #0x1fd
    4a28: aa1a03e4     	mov	x4, x26
    4a2c: aa1903e5     	mov	x5, x25
    4a30: 94000190     	bl	0x5070 <.text+0x1070>
    4a34: d102c3a0     	sub	x0, x29, #0xb0
    4a38: 2a1f03e1     	mov	w1, wzr
    4a3c: 94000ad9     	bl	0x75a0 <__open_2@plt>
    4a40: 37f80600     	tbnz	w0, #0x1f, 0x4b00 <.text+0xb00>
    4a44: 9100c3e1     	add	x1, sp, #0x30
    4a48: b83b6ac0     	str	w0, [x22, x27]
    4a4c: 94000b15     	bl	0x76a0 <fstat@plt>
    4a50: 3100041f     	cmn	w0, #0x1
    4a54: 540012e0     	b.eq	0x4cb0 <.text+0xcb0>
    4a58: f94033e8     	ldr	x8, [sp, #0x60]
    4a5c: b9402fea     	ldr	w10, [sp, #0x2c]
    4a60: 1280000b     	mov	w11, #-0x1              // =-1
    4a64: 8b1b02c9     	add	x9, x22, x27
    4a68: eb0b011f     	cmp	x8, x11
    4a6c: f9000528     	str	x8, [x9, #0x8]
    4a70: 540003ec     	b.gt	0x4aec <.text+0xaec>
    4a74: eb080169     	subs	x9, x11, x8
    4a78: 54001466     	b.vs	0x4d04 <.text+0xd04>
    4a7c: eb2a413f     	cmp	x9, w10, uxtw
    4a80: 5400036b     	b.lt	0x4aec <.text+0xaec>
    4a84: f9400fe9     	ldr	x9, [sp, #0x18]
    4a88: 9100437b     	add	x27, x27, #0x10
    4a8c: 0b08014a     	add	w10, w10, w8
    4a90: eb1b013f     	cmp	x9, x27
    4a94: 54fffa81     	b.ne	0x49e4 <.text+0x9e4>
    4a98: 52800042     	mov	w2, #0x2                // =2
    4a9c: aa1503e0     	mov	x0, x21
    4aa0: 2a0a03e1     	mov	w1, w10
    4aa4: 2a0a03fa     	mov	w26, w10
    4aa8: 9400009e     	bl	0x4d20 <.text+0xd20>
    4aac: 34000640     	cbz	w0, 0x4b74 <.text+0xb74>
    4ab0: b0ffffe1     	adrp	x1, 0x1000
    4ab4: b0ffffe2     	adrp	x2, 0x1000
    4ab8: 91340821     	add	x1, x1, #0xd02
    4abc: 91313042     	add	x2, x2, #0xc4c
    4ac0: 528000c0     	mov	w0, #0x6                // =6
    4ac4: 94000aab     	bl	0x7570 <__android_log_print@plt>
    4ac8: 12800175     	mov	w21, #-0xc              // =-12
    4acc: 1400001b     	b	0x4b38 <.text+0xb38>
    4ad0: b0ffffe1     	adrp	x1, 0x1000
    4ad4: d0ffffe2     	adrp	x2, 0x2000
    4ad8: 91340821     	add	x1, x1, #0xd02
    4adc: 91123042     	add	x2, x2, #0x48c
    4ae0: 528000c0     	mov	w0, #0x6                // =6
    4ae4: 94000aa3     	bl	0x7570 <__android_log_print@plt>
    4ae8: 17ffff3c     	b	0x47d8 <.text+0x7d8>
    4aec: b0ffffe1     	adrp	x1, 0x1000
    4af0: b0ffffe2     	adrp	x2, 0x1000
    4af4: 91340821     	add	x1, x1, #0xd02
    4af8: 9136b442     	add	x2, x2, #0xdad
    4afc: 14000005     	b	0x4b10 <.text+0xb10>
    4b00: b0ffffe1     	adrp	x1, 0x1000
    4b04: b0ffffe2     	adrp	x2, 0x1000
    4b08: 91340821     	add	x1, x1, #0xd02
    4b0c: 9119a842     	add	x2, x2, #0x66a
    4b10: d102c3a3     	sub	x3, x29, #0xb0
    4b14: 528000c0     	mov	w0, #0x6                // =6
    4b18: 94000a96     	bl	0x7570 <__android_log_print@plt>
    4b1c: b0ffffe1     	adrp	x1, 0x1000
    4b20: b0ffffe2     	adrp	x2, 0x1000
    4b24: 91340821     	add	x1, x1, #0xd02
    4b28: 913b6442     	add	x2, x2, #0xed9
    4b2c: 528000c0     	mov	w0, #0x6                // =6
    4b30: 94000a90     	bl	0x7570 <__android_log_print@plt>
    4b34: 12800015     	mov	w21, #-0x1              // =-1
    4b38: f9400ff8     	ldr	x24, [sp, #0x18]
    4b3c: aa1403e0     	mov	x0, x20
    4b40: 94000ad4     	bl	0x7690 <fclose@plt>
    4b44: aa1f03f4     	mov	x20, xzr
    4b48: 14000004     	b	0x4b58 <.text+0xb58>
    4b4c: 91004294     	add	x20, x20, #0x10
    4b50: eb14031f     	cmp	x24, x20
    4b54: 540000a0     	b.eq	0x4b68 <.text+0xb68>
    4b58: b8746ac0     	ldr	w0, [x22, x20]
    4b5c: 37ffff80     	tbnz	w0, #0x1f, 0x4b4c <.text+0xb4c>
    4b60: 94000a9c     	bl	0x75d0 <close@plt>
    4b64: 17fffffa     	b	0x4b4c <.text+0xb4c>
    4b68: aa1603e0     	mov	x0, x22
    4b6c: 94000a85     	bl	0x7580 <free@plt>
    4b70: 17ffff4b     	b	0x489c <.text+0x89c>
    4b74: f94002a1     	ldr	x1, [x21]
    4b78: 910022db     	add	x27, x22, #0x8
    4b7c: b9002ffa     	str	w26, [sp, #0x2c]
    4b80: f90013ff     	str	xzr, [sp, #0x20]
    4b84: f940037a     	ldr	x26, [x27]
    4b88: b85f8360     	ldur	w0, [x27, #-0x8]
    4b8c: 92800003     	mov	x3, #-0x1               // =-1
    4b90: f90007e1     	str	x1, [sp, #0x8]
    4b94: aa1a03e2     	mov	x2, x26
    4b98: 94000ac6     	bl	0x76b0 <__read_chk@plt>
    4b9c: 3100041f     	cmn	w0, #0x1
    4ba0: 54000480     	b.eq	0x4c30 <.text+0xc30>
    4ba4: f94013e9     	ldr	x9, [sp, #0x20]
    4ba8: a94007e8     	ldp	x8, x1, [sp]
    4bac: 9100437b     	add	x27, x27, #0x10
    4bb0: 91000529     	add	x9, x9, #0x1
    4bb4: 8b1a0021     	add	x1, x1, x26
    4bb8: eb09011f     	cmp	x8, x9
    4bbc: f90013e9     	str	x9, [sp, #0x20]
    4bc0: 54fffe21     	b.ne	0x4b84 <.text+0xb84>
    4bc4: f94006c8     	ldr	x8, [x22, #0x8]
    4bc8: b9402fe9     	ldr	w9, [sp, #0x2c]
    4bcc: 910032e0     	add	x0, x23, #0xc
    4bd0: 52800802     	mov	w2, #0x40               // =64
    4bd4: 52800803     	mov	w3, #0x40               // =64
    4bd8: 290026e8     	stp	w8, w9, [x23]
    4bdc: b9401aa8     	ldr	w8, [x21, #0x18]
    4be0: aa1903e1     	mov	x1, x25
    4be4: b9000ae8     	str	w8, [x23, #0x8]
    4be8: 94000a8a     	bl	0x7610 <__strlcpy_chk@plt>
    4bec: 52800801     	mov	w1, #0x40               // =64
    4bf0: aa1903e0     	mov	x0, x25
    4bf4: 94000a8b     	bl	0x7620 <strnlen@plt>
    4bf8: f101001f     	cmp	x0, #0x40
    4bfc: 540008e2     	b.hs	0x4d18 <.text+0xd18>
    4c00: 8b0002e8     	add	x8, x23, x0
    4c04: 3900311f     	strb	wzr, [x8, #0xc]
    4c08: b94012a0     	ldr	w0, [x21, #0x10]
    4c0c: 34000318     	cbz	w24, 0x4c6c <.text+0xc6c>
    4c10: 5292e0e8     	mov	w8, #0x9707             // =38663
    4c14: 72b80a88     	movk	w8, #0xc054, lsl #16
    4c18: 11001901     	add	w1, w8, #0x6
    4c1c: aa1703e2     	mov	x2, x23
    4c20: 94000a64     	bl	0x75b0 <ioctl@plt>
    4c24: 2a0003f8     	mov	w24, w0
    4c28: 350002e0     	cbnz	w0, 0x4c84 <.text+0xc84>
    4c2c: 1400002d     	b	0x4ce0 <.text+0xce0>
    4c30: b0fffff7     	adrp	x23, 0x1000
    4c34: 91340af7     	add	x23, x23, #0xd02
    4c38: b0ffffe2     	adrp	x2, 0x1000
    4c3c: 91238042     	add	x2, x2, #0x8e0
    4c40: 528000c0     	mov	w0, #0x6                // =6
    4c44: aa1703e1     	mov	x1, x23
    4c48: f94013e3     	ldr	x3, [sp, #0x20]
    4c4c: 94000a49     	bl	0x7570 <__android_log_print@plt>
    4c50: b0ffffe2     	adrp	x2, 0x1000
    4c54: 911a0842     	add	x2, x2, #0x682
    4c58: 528000c0     	mov	w0, #0x6                // =6
    4c5c: aa1703e1     	mov	x1, x23
    4c60: 94000a44     	bl	0x7570 <__android_log_print@plt>
    4c64: 12800177     	mov	w23, #-0xc              // =-12
    4c68: 14000020     	b	0x4ce8 <.text+0xce8>
    4c6c: 5292e0e1     	mov	w1, #0x9707             // =38663
    4c70: 72b80a81     	movk	w1, #0xc054, lsl #16
    4c74: aa1703e2     	mov	x2, x23
    4c78: 94000a4e     	bl	0x75b0 <ioctl@plt>
    4c7c: 2a0003f8     	mov	w24, w0
    4c80: 34000200     	cbz	w0, 0x4cc0 <.text+0xcc0>
    4c84: 94000a5b     	bl	0x75f0 <__errno@plt>
    4c88: b9400004     	ldr	w4, [x0]
    4c8c: b0ffffe1     	adrp	x1, 0x1000
    4c90: d0ffffe2     	adrp	x2, 0x2000
    4c94: 91340821     	add	x1, x1, #0xd02
    4c98: 910cb842     	add	x2, x2, #0x32e
    4c9c: 528000c0     	mov	w0, #0x6                // =6
    4ca0: 2a1803e3     	mov	w3, w24
    4ca4: 94000a33     	bl	0x7570 <__android_log_print@plt>
    4ca8: 12800017     	mov	w23, #-0x1              // =-1
    4cac: 1400000e     	b	0x4ce4 <.text+0xce4>
    4cb0: d0ffffe0     	adrp	x0, 0x2000
    4cb4: 9119fc00     	add	x0, x0, #0x67f
    4cb8: 94000a82     	bl	0x76c0 <perror@plt>
    4cbc: 17ffff98     	b	0x4b1c <.text+0xb1c>
    4cc0: b94052e3     	ldr	w3, [x23, #0x50]
    4cc4: b0ffffe1     	adrp	x1, 0x1000
    4cc8: b0ffffe2     	adrp	x2, 0x1000
    4ccc: 91340821     	add	x1, x1, #0xd02
    4cd0: 91265042     	add	x2, x2, #0x994
    4cd4: 52800060     	mov	w0, #0x3                // =3
    4cd8: b9000ea3     	str	w3, [x21, #0xc]
    4cdc: 94000a25     	bl	0x7570 <__android_log_print@plt>
    4ce0: 2a1f03f7     	mov	w23, wzr
    4ce4: f9400bf6     	ldr	x22, [sp, #0x10]
    4ce8: b9402fe1     	ldr	w1, [sp, #0x2c]
    4cec: f9400ff8     	ldr	x24, [sp, #0x18]
    4cf0: aa1503e0     	mov	x0, x21
    4cf4: 940000a2     	bl	0x4f7c <.text+0xf7c>
    4cf8: 7100001f     	cmp	w0, #0x0
    4cfc: 5a9f02f5     	csinv	w21, w23, wzr, eq
    4d00: 17ffff8f     	b	0x4b3c <.text+0xb3c>
    4d04: 528002a0     	mov	w0, #0x15               // =21
    4d08: 94000a16     	bl	0x7560 <abort@plt>
    4d0c: 2a1f03e0     	mov	w0, wzr
    4d10: 94000a14     	bl	0x7560 <abort@plt>
    4d14: 94000a47     	bl	0x7630 <__stack_chk_fail@plt>
    4d18: 52800240     	mov	w0, #0x12               // =18
    4d1c: 94000a11     	bl	0x7560 <abort@plt>
    4d20: d503233f     	paciasp
    4d24: d101c3ff     	sub	sp, sp, #0x70
    4d28: a9017bfd     	stp	x29, x30, [sp, #0x10]
    4d2c: f90013fb     	str	x27, [sp, #0x20]
    4d30: a90367fa     	stp	x26, x25, [sp, #0x30]
    4d34: a9045ff8     	stp	x24, x23, [sp, #0x40]
    4d38: a90557f6     	stp	x22, x21, [sp, #0x50]
    4d3c: a9064ff4     	stp	x20, x19, [sp, #0x60]
    4d40: 910043fd     	add	x29, sp, #0x10
    4d44: d53bd05b     	mrs	x27, TPIDR_EL0
    4d48: f9401768     	ldr	x8, [x27, #0x28]
    4d4c: 313ffc38     	adds	w24, w1, #0xfff
    4d50: f90007e8     	str	x8, [sp, #0x8]
    4d54: f90003ff     	str	xzr, [sp]
    4d58: 540010c2     	b.hs	0x4f70 <.text+0xf70>
    4d5c: 2a0203f5     	mov	w21, w2
    4d60: 2a0103f7     	mov	w23, w1
    4d64: aa0003f4     	mov	x20, x0
    4d68: 94000a5a     	bl	0x76d0 <CreateDmabufHeapBufferAllocator@plt>
    4d6c: b4000880     	cbz	x0, 0x4e7c <.text+0xe7c>
    4d70: b0ffffe8     	adrp	x8, 0x1000
    4d74: b0ffffe9     	adrp	x9, 0x1000
    4d78: 71000abf     	cmp	w21, #0x2
    4d7c: 91243d08     	add	x8, x8, #0x90f
    4d80: 91196929     	add	x9, x9, #0x65a
    4d84: d0ffffea     	adrp	x10, 0x2000
    4d88: d0ffffeb     	adrp	x11, 0x2000
    4d8c: 911a854a     	add	x10, x10, #0x6a1
    4d90: 9100796b     	add	x11, x11, #0x1e
    4d94: 5280100c     	mov	w12, #0x80              // =128
    4d98: 1a9f17e3     	cset	w3, eq
    4d9c: 9a880139     	csel	x25, x9, x8, eq
    4da0: 9a8a0162     	csel	x2, x11, x10, eq
    4da4: 1a8c02a4     	csel	w4, w21, w12, eq
    4da8: aa1903e1     	mov	x1, x25
    4dac: 2a0303e5     	mov	w5, w3
    4db0: aa0003f3     	mov	x19, x0
    4db4: 94000a4b     	bl	0x76e0 <MapDmabufHeapNameToIonHeap@plt>
    4db8: 37f80720     	tbnz	w0, #0x1f, 0x4e9c <.text+0xe9c>
    4dbc: 12144f16     	and	w22, w24, #0xfffff000
    4dc0: 2a1603f8     	mov	w24, w22
    4dc4: aa1303e0     	mov	x0, x19
    4dc8: aa1903e1     	mov	x1, x25
    4dcc: aa1803e2     	mov	x2, x24
    4dd0: 2a1f03e3     	mov	w3, wzr
    4dd4: aa1f03e4     	mov	x4, xzr
    4dd8: 94000a46     	bl	0x76f0 <DmabufHeapAlloc@plt>
    4ddc: 37f80720     	tbnz	w0, #0x1f, 0x4ec0 <.text+0xec0>
    4de0: 2a0003fa     	mov	w26, w0
    4de4: 52800062     	mov	w2, #0x3                // =3
    4de8: 52800023     	mov	w3, #0x1                // =1
    4dec: aa1f03e0     	mov	x0, xzr
    4df0: aa1803e1     	mov	x1, x24
    4df4: 2a1a03e4     	mov	w4, w26
    4df8: aa1f03e5     	mov	x5, xzr
    4dfc: 94000a41     	bl	0x7700 <mmap@plt>
    4e00: b100041f     	cmn	x0, #0x1
    4e04: 54000760     	b.eq	0x4ef0 <.text+0xef0>
    4e08: 528c4001     	mov	w1, #0x6200             // =25088
    4e0c: aa0003f9     	mov	x25, x0
    4e10: 12800008     	mov	w8, #-0x1               // =-1
    4e14: f9000280     	str	x0, [x20]
    4e18: 52800069     	mov	w9, #0x3                // =3
    4e1c: 910003e2     	mov	x2, sp
    4e20: 72a80101     	movk	w1, #0x4008, lsl #16
    4e24: 2a1a03e0     	mov	w0, w26
    4e28: b9000a97     	str	w23, [x20, #0x8]
    4e2c: 2902ea88     	stp	w8, w26, [x20, #0x14]
    4e30: f90003e9     	str	x9, [sp]
    4e34: 940009df     	bl	0x75b0 <ioctl@plt>
    4e38: 2a0003f6     	mov	w22, w0
    4e3c: 340007a0     	cbz	w0, 0x4f30 <.text+0xf30>
    4e40: 940009ec     	bl	0x75f0 <__errno@plt>
    4e44: b9400004     	ldr	w4, [x0]
    4e48: b0ffffe1     	adrp	x1, 0x1000
    4e4c: d0ffffe2     	adrp	x2, 0x2000
    4e50: 91340821     	add	x1, x1, #0xd02
    4e54: 9106fc42     	add	x2, x2, #0x1bf
    4e58: 528000c0     	mov	w0, #0x6                // =6
    4e5c: 2a1603e3     	mov	w3, w22
    4e60: 940009c4     	bl	0x7570 <__android_log_print@plt>
    4e64: b40005d9     	cbz	x25, 0x4f1c <.text+0xf1c>
    4e68: aa1903e0     	mov	x0, x25
    4e6c: aa1803e1     	mov	x1, x24
    4e70: 94000a28     	bl	0x7710 <munmap@plt>
    4e74: f900029f     	str	xzr, [x20]
    4e78: 14000029     	b	0x4f1c <.text+0xf1c>
    4e7c: b0ffffe1     	adrp	x1, 0x1000
    4e80: b0ffffe2     	adrp	x2, 0x1000
    4e84: 91340821     	add	x1, x1, #0xd02
    4e88: 91308442     	add	x2, x2, #0xc21
    4e8c: 528000c0     	mov	w0, #0x6                // =6
    4e90: 940009b8     	bl	0x7570 <__android_log_print@plt>
    4e94: 12800016     	mov	w22, #-0x1              // =-1
    4e98: 14000028     	b	0x4f38 <.text+0xf38>
    4e9c: b0ffffe1     	adrp	x1, 0x1000
    4ea0: d0ffffe2     	adrp	x2, 0x2000
    4ea4: 2a0003f6     	mov	w22, w0
    4ea8: 91340821     	add	x1, x1, #0xd02
    4eac: 910bf842     	add	x2, x2, #0x2fe
    4eb0: 528000c0     	mov	w0, #0x6                // =6
    4eb4: aa1903e3     	mov	x3, x25
    4eb8: 940009ae     	bl	0x7570 <__android_log_print@plt>
    4ebc: 1400001d     	b	0x4f30 <.text+0xf30>
    4ec0: 940009cc     	bl	0x75f0 <__errno@plt>
    4ec4: b9400005     	ldr	w5, [x0]
    4ec8: b0ffffe1     	adrp	x1, 0x1000
    4ecc: b0ffffe2     	adrp	x2, 0x1000
    4ed0: 91340821     	add	x1, x1, #0xd02
    4ed4: 913a5042     	add	x2, x2, #0xe94
    4ed8: 528000c0     	mov	w0, #0x6                // =6
    4edc: 2a1503e3     	mov	w3, w21
    4ee0: 2a1603e4     	mov	w4, w22
    4ee4: 940009a3     	bl	0x7570 <__android_log_print@plt>
    4ee8: 12800016     	mov	w22, #-0x1              // =-1
    4eec: 14000011     	b	0x4f30 <.text+0xf30>
    4ef0: 940009c0     	bl	0x75f0 <__errno@plt>
    4ef4: b9400005     	ldr	w5, [x0]
    4ef8: b0ffffe1     	adrp	x1, 0x1000
    4efc: b0ffffe2     	adrp	x2, 0x1000
    4f00: 91340821     	add	x1, x1, #0xd02
    4f04: 91136842     	add	x2, x2, #0x4da
    4f08: 528000c0     	mov	w0, #0x6                // =6
    4f0c: 2a1503e3     	mov	w3, w21
    4f10: 2a1603e4     	mov	w4, w22
    4f14: 94000997     	bl	0x7570 <__android_log_print@plt>
    4f18: 12800016     	mov	w22, #-0x1              // =-1
    4f1c: b9401a80     	ldr	w0, [x20, #0x18]
    4f20: 37f80080     	tbnz	w0, #0x1f, 0x4f30 <.text+0xf30>
    4f24: 940009ab     	bl	0x75d0 <close@plt>
    4f28: 12800008     	mov	w8, #-0x1               // =-1
    4f2c: b9001a88     	str	w8, [x20, #0x18]
    4f30: aa1303e0     	mov	x0, x19
    4f34: 940009fb     	bl	0x7720 <FreeDmabufHeapBufferAllocator@plt>
    4f38: f9401768     	ldr	x8, [x27, #0x28]
    4f3c: f94007e9     	ldr	x9, [sp, #0x8]
    4f40: eb09011f     	cmp	x8, x9
    4f44: 540001a1     	b.ne	0x4f78 <.text+0xf78>
    4f48: 2a1603e0     	mov	w0, w22
    4f4c: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    4f50: a94557f6     	ldp	x22, x21, [sp, #0x50]
    4f54: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    4f58: a94367fa     	ldp	x26, x25, [sp, #0x30]
    4f5c: f94013fb     	ldr	x27, [sp, #0x20]
    4f60: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    4f64: 9101c3ff     	add	sp, sp, #0x70
    4f68: d50323bf     	autiasp
    4f6c: d65f03c0     	ret
    4f70: 2a1f03e0     	mov	w0, wzr
    4f74: 9400097b     	bl	0x7560 <abort@plt>
    4f78: 940009ae     	bl	0x7630 <__stack_chk_fail@plt>
    4f7c: d503233f     	paciasp
    4f80: d10103ff     	sub	sp, sp, #0x40
    4f84: a9017bfd     	stp	x29, x30, [sp, #0x10]
    4f88: a90257f6     	stp	x22, x21, [sp, #0x20]
    4f8c: a9034ff4     	stp	x20, x19, [sp, #0x30]
    4f90: 910043fd     	add	x29, sp, #0x10
    4f94: d53bd055     	mrs	x21, TPIDR_EL0
    4f98: f94016a8     	ldr	x8, [x21, #0x28]
    4f9c: 313ffc36     	adds	w22, w1, #0xfff
    4fa0: f90007e8     	str	x8, [sp, #0x8]
    4fa4: 54000602     	b.hs	0x5064 <.text+0x1064>
    4fa8: 528000e8     	mov	w8, #0x7                // =7
    4fac: f90003e8     	str	x8, [sp]
    4fb0: aa0003f4     	mov	x20, x0
    4fb4: b9401800     	ldr	w0, [x0, #0x18]
    4fb8: 528c4001     	mov	w1, #0x6200             // =25088
    4fbc: 910003e2     	mov	x2, sp
    4fc0: 72a80101     	movk	w1, #0x4008, lsl #16
    4fc4: 9400097b     	bl	0x75b0 <ioctl@plt>
    4fc8: 2a0003f3     	mov	w19, w0
    4fcc: 34000160     	cbz	w0, 0x4ff8 <.text+0xff8>
    4fd0: 94000988     	bl	0x75f0 <__errno@plt>
    4fd4: b9400004     	ldr	w4, [x0]
    4fd8: b0ffffe1     	adrp	x1, 0x1000
    4fdc: b0ffffe2     	adrp	x2, 0x1000
    4fe0: 91340821     	add	x1, x1, #0xd02
    4fe4: 91126c42     	add	x2, x2, #0x49b
    4fe8: 528000c0     	mov	w0, #0x6                // =6
    4fec: 2a1303e3     	mov	w3, w19
    4ff0: 94000960     	bl	0x7570 <__android_log_print@plt>
    4ff4: 14000011     	b	0x5038 <.text+0x1038>
    4ff8: f9400280     	ldr	x0, [x20]
    4ffc: b40000a0     	cbz	x0, 0x5010 <.text+0x1010>
    5000: 12144ec8     	and	w8, w22, #0xfffff000
    5004: 2a0803e1     	mov	w1, w8
    5008: 940009c2     	bl	0x7710 <munmap@plt>
    500c: f900029f     	str	xzr, [x20]
    5010: b9401a80     	ldr	w0, [x20, #0x18]
    5014: 37f80080     	tbnz	w0, #0x1f, 0x5024 <.text+0x1024>
    5018: 940009c6     	bl	0x7730 <ion_close@plt>
    501c: 12800008     	mov	w8, #-0x1               // =-1
    5020: b9001a88     	str	w8, [x20, #0x18]
    5024: b9401680     	ldr	w0, [x20, #0x14]
    5028: 37f80080     	tbnz	w0, #0x1f, 0x5038 <.text+0x1038>
    502c: 940009c1     	bl	0x7730 <ion_close@plt>
    5030: 12800008     	mov	w8, #-0x1               // =-1
    5034: b9001688     	str	w8, [x20, #0x14]
    5038: f94016a8     	ldr	x8, [x21, #0x28]
    503c: f94007e9     	ldr	x9, [sp, #0x8]
    5040: eb09011f     	cmp	x8, x9
    5044: 54000141     	b.ne	0x506c <.text+0x106c>
    5048: 2a1303e0     	mov	w0, w19
    504c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    5050: a94257f6     	ldp	x22, x21, [sp, #0x20]
    5054: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    5058: 910103ff     	add	sp, sp, #0x40
    505c: d50323bf     	autiasp
    5060: d65f03c0     	ret
    5064: 2a1f03e0     	mov	w0, wzr
    5068: 9400093e     	bl	0x7560 <abort@plt>
    506c: 94000971     	bl	0x7630 <__stack_chk_fail@plt>
    5070: d503233f     	paciasp
    5074: d10443ff     	sub	sp, sp, #0x110
    5078: a90f7bfd     	stp	x29, x30, [sp, #0xf0]
    507c: a9104ffc     	stp	x28, x19, [sp, #0x100]
    5080: 9103c3fd     	add	x29, sp, #0xf0
    5084: a93917a4     	stp	x4, x5, [x29, #-0x70]
    5088: a93a1fa6     	stp	x6, x7, [x29, #-0x60]
    508c: ad0007e0     	stp	q0, q1, [sp]
    5090: ad010fe2     	stp	q2, q3, [sp, #0x20]
    5094: ad0217e4     	stp	q4, q5, [sp, #0x40]
    5098: ad031fe6     	stp	q6, q7, [sp, #0x60]
    509c: d53bd053     	mrs	x19, TPIDR_EL0
    50a0: f9401668     	ldr	x8, [x19, #0x28]
    50a4: d101c3aa     	sub	x10, x29, #0x70
    50a8: 910003eb     	mov	x11, sp
    50ac: 6f00e400     	movi	v0.2d, #0000000000000000
    50b0: f81f83a8     	stur	x8, [x29, #-0x8]
    50b4: 928003e8     	mov	x8, #-0x20              // =-32
    50b8: 910083a9     	add	x9, x29, #0x20
    50bc: f2dff008     	movk	x8, #0xff80, lsl #32
    50c0: 9100814a     	add	x10, x10, #0x20
    50c4: 9102016b     	add	x11, x11, #0x80
    50c8: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    50cc: a93d2ba9     	stp	x9, x10, [x29, #-0x30]
    50d0: a93e23ab     	stp	x11, x8, [x29, #-0x20]
    50d4: ad7e87a0     	ldp	q0, q1, [x29, #-0x30]
    50d8: aa0303e2     	mov	x2, x3
    50dc: d10143a3     	sub	x3, x29, #0x50
    50e0: 528012c1     	mov	w1, #0x96               // =150
    50e4: ad3d87a0     	stp	q0, q1, [x29, #-0x50]
    50e8: 94000996     	bl	0x7740 <vsnprintf@plt>
    50ec: f9401668     	ldr	x8, [x19, #0x28]
    50f0: f85f83a9     	ldur	x9, [x29, #-0x8]
    50f4: eb09011f     	cmp	x8, x9
    50f8: 540000c1     	b.ne	0x5110 <.text+0x1110>
    50fc: a9504ffc     	ldp	x28, x19, [sp, #0x100]
    5100: a94f7bfd     	ldp	x29, x30, [sp, #0xf0]
    5104: 910443ff     	add	sp, sp, #0x110
    5108: d50323bf     	autiasp
    510c: d65f03c0     	ret
    5110: 94000948     	bl	0x7630 <__stack_chk_fail@plt>
    5114: d503245f     	bti	c
    5118: 2a0303e6     	mov	w6, w3
    511c: aa0203e3     	mov	x3, x2
    5120: aa0103e2     	mov	x2, x1
    5124: 52800021     	mov	w1, #0x1                // =1
    5128: 52800027     	mov	w7, #0x1                // =1
    512c: aa1f03e4     	mov	x4, xzr
    5130: 2a1f03e5     	mov	w5, wzr
    5134: 14000987     	b	0x7750 <__QSEECom_get_handle@plt>
    5138: d503245f     	bti	c
    513c: 2a0403e6     	mov	w6, w4
    5140: 2a0303e5     	mov	w5, w3
    5144: aa0203e4     	mov	x4, x2
    5148: aa0103e3     	mov	x3, x1
    514c: 52800021     	mov	w1, #0x1                // =1
    5150: 52800047     	mov	w7, #0x2                // =2
    5154: aa1f03e2     	mov	x2, xzr
    5158: 1400097e     	b	0x7750 <__QSEECom_get_handle@plt>
    515c: d503233f     	paciasp
    5160: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    5164: f9000bf5     	str	x21, [sp, #0x10]
    5168: a9024ff4     	stp	x20, x19, [sp, #0x20]
    516c: 910003fd     	mov	x29, sp
    5170: 2a0103f5     	mov	w21, w1
    5174: 90ffffe1     	adrp	x1, 0x1000
    5178: 90ffffe2     	adrp	x2, 0x1000
    517c: aa0003f3     	mov	x19, x0
    5180: 91340821     	add	x1, x1, #0xd02
    5184: 910dac42     	add	x2, x2, #0x36b
    5188: 52800060     	mov	w0, #0x3                // =3
    518c: 940008f9     	bl	0x7570 <__android_log_print@plt>
    5190: b40001b3     	cbz	x19, 0x51c4 <.text+0x11c4>
    5194: f9400274     	ldr	x20, [x19]
    5198: b4000214     	cbz	x20, 0x51d8 <.text+0x11d8>
    519c: b9401e83     	ldr	w3, [x20, #0x1c]
    51a0: 71004c7f     	cmp	w3, #0x13
    51a4: 54000348     	b.hi	0x520c <.text+0x120c>
    51a8: 90ffffe1     	adrp	x1, 0x1000
    51ac: 90ffffe2     	adrp	x2, 0x1000
    51b0: 91340821     	add	x1, x1, #0xd02
    51b4: 91377442     	add	x2, x2, #0xddd
    51b8: 528000c0     	mov	w0, #0x6                // =6
    51bc: 940008ed     	bl	0x7570 <__android_log_print@plt>
    51c0: 1400000c     	b	0x51f0 <.text+0x11f0>
    51c4: 90ffffe1     	adrp	x1, 0x1000
    51c8: 90ffffe2     	adrp	x2, 0x1000
    51cc: 91340821     	add	x1, x1, #0xd02
    51d0: 9121f442     	add	x2, x2, #0x87d
    51d4: 14000005     	b	0x51e8 <.text+0x11e8>
    51d8: 90ffffe1     	adrp	x1, 0x1000
    51dc: b0ffffe2     	adrp	x2, 0x2000
    51e0: 91340821     	add	x1, x1, #0xd02
    51e4: 9102b442     	add	x2, x2, #0xad
    51e8: 528000c0     	mov	w0, #0x6                // =6
    51ec: 940008e1     	bl	0x7570 <__android_log_print@plt>
    51f0: 12800015     	mov	w21, #-0x1              // =-1
    51f4: 2a1503e0     	mov	w0, w21
    51f8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    51fc: f9400bf5     	ldr	x21, [sp, #0x10]
    5200: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    5204: d50323bf     	autiasp
    5208: d65f03c0     	ret
    520c: 5292e128     	mov	w8, #0x9709             // =38665
    5210: 6b0802bf     	cmp	w21, w8
    5214: 540002e1     	b.ne	0x5270 <.text+0x1270>
    5218: b9400e83     	ldr	w3, [x20, #0xc]
    521c: 90ffffe1     	adrp	x1, 0x1000
    5220: 90ffffe2     	adrp	x2, 0x1000
    5224: 91340821     	add	x1, x1, #0xd02
    5228: 912de842     	add	x2, x2, #0xb7a
    522c: 52800060     	mov	w0, #0x3                // =3
    5230: 940008d0     	bl	0x7570 <__android_log_print@plt>
    5234: b9401280     	ldr	w0, [x20, #0x10]
    5238: 5292e121     	mov	w1, #0x9709             // =38665
    523c: 940008dd     	bl	0x75b0 <ioctl@plt>
    5240: 34000180     	cbz	w0, 0x5270 <.text+0x1270>
    5244: 2a0003f5     	mov	w21, w0
    5248: 940008ea     	bl	0x75f0 <__errno@plt>
    524c: b9400004     	ldr	w4, [x0]
    5250: 90ffffe1     	adrp	x1, 0x1000
    5254: 90ffffe2     	adrp	x2, 0x1000
    5258: 91340821     	add	x1, x1, #0xd02
    525c: 9131a042     	add	x2, x2, #0xc68
    5260: 528000c0     	mov	w0, #0x6                // =6
    5264: 2a1503e3     	mov	w3, w21
    5268: 940008c2     	bl	0x7570 <__android_log_print@plt>
    526c: 17ffffe2     	b	0x51f4 <.text+0x11f4>
    5270: b9400a81     	ldr	w1, [x20, #0x8]
    5274: aa1403e0     	mov	x0, x20
    5278: 97ffff41     	bl	0x4f7c <.text+0xf7c>
    527c: 34000100     	cbz	w0, 0x529c <.text+0x129c>
    5280: 90ffffe1     	adrp	x1, 0x1000
    5284: 90ffffe2     	adrp	x2, 0x1000
    5288: 91340821     	add	x1, x1, #0xd02
    528c: 9122b842     	add	x2, x2, #0x8ae
    5290: 528000c0     	mov	w0, #0x6                // =6
    5294: aa1403e3     	mov	x3, x20
    5298: 940008b6     	bl	0x7570 <__android_log_print@plt>
    529c: b9401280     	ldr	w0, [x20, #0x10]
    52a0: 940008cc     	bl	0x75d0 <close@plt>
    52a4: f9400260     	ldr	x0, [x19]
    52a8: 940008b6     	bl	0x7580 <free@plt>
    52ac: 2a1f03f5     	mov	w21, wzr
    52b0: f900027f     	str	xzr, [x19]
    52b4: 17ffffd0     	b	0x51f4 <.text+0x11f4>
    52b8: d503245f     	bti	c
    52bc: 5292e121     	mov	w1, #0x9709             // =38665
    52c0: 14000928     	b	0x7760 <__QSEECom_dealloc_memory@plt>
    52c4: d503233f     	paciasp
    52c8: d102c3ff     	sub	sp, sp, #0xb0
    52cc: a9077bfd     	stp	x29, x30, [sp, #0x70]
    52d0: a9085ff8     	stp	x24, x23, [sp, #0x80]
    52d4: a90957f6     	stp	x22, x21, [sp, #0x90]
    52d8: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
    52dc: 9101c3fd     	add	x29, sp, #0x70
    52e0: d53bd058     	mrs	x24, TPIDR_EL0
    52e4: f9401708     	ldr	x8, [x24, #0x28]
    52e8: aa0203f5     	mov	x21, x2
    52ec: aa0103f6     	mov	x22, x1
    52f0: 90ffffe1     	adrp	x1, 0x1000
    52f4: b0ffffe2     	adrp	x2, 0x2000
    52f8: aa0003f4     	mov	x20, x0
    52fc: 6f00e400     	movi	v0.2d, #0000000000000000
    5300: 91340821     	add	x1, x1, #0xd02
    5304: 910d9442     	add	x2, x2, #0x365
    5308: 52800060     	mov	w0, #0x3                // =3
    530c: f81f83a8     	stur	x8, [x29, #-0x8]
    5310: b90063ff     	str	wzr, [sp, #0x60]
    5314: ad0203e0     	stp	q0, q0, [sp, #0x40]
    5318: ad0103e0     	stp	q0, q0, [sp, #0x20]
    531c: 3d8007e0     	str	q0, [sp, #0x10]
    5320: b9000bff     	str	wzr, [sp, #0x8]
    5324: 94000893     	bl	0x7570 <__android_log_print@plt>
    5328: f9400288     	ldr	x8, [x20]
    532c: b4000128     	cbz	x8, 0x5350 <.text+0x1350>
    5330: 90ffffe1     	adrp	x1, 0x1000
    5334: b0ffffe2     	adrp	x2, 0x2000
    5338: 91340821     	add	x1, x1, #0xd02
    533c: 9117d042     	add	x2, x2, #0x5f4
    5340: 528000c0     	mov	w0, #0x6                // =6
    5344: 9400088b     	bl	0x7570 <__android_log_print@plt>
    5348: 12800017     	mov	w23, #-0x1              // =-1
    534c: 14000041     	b	0x5450 <.text+0x1450>
    5350: 52800500     	mov	w0, #0x28               // =40
    5354: 9400088f     	bl	0x7590 <malloc@plt>
    5358: b4000300     	cbz	x0, 0x53b8 <.text+0x13b8>
    535c: 6f00e400     	movi	v0.2d, #0000000000000000
    5360: 6f07e7e1     	movi	v1.2d, #0xffffffffffffffff
    5364: aa0003f3     	mov	x19, x0
    5368: f900101f     	str	xzr, [x0, #0x20]
    536c: ad000000     	stp	q0, q0, [x0]
    5370: fc014001     	stur	d1, [x0, #0x14]
    5374: b0ffffe0     	adrp	x0, 0x2000
    5378: 911a5000     	add	x0, x0, #0x694
    537c: 52800041     	mov	w1, #0x2                // =2
    5380: 94000888     	bl	0x75a0 <__open_2@plt>
    5384: b9001260     	str	w0, [x19, #0x10]
    5388: 37f80220     	tbnz	w0, #0x1f, 0x53cc <.text+0x13cc>
    538c: 5292e141     	mov	w1, #0x970a             // =38666
    5390: 910023e2     	add	x2, sp, #0x8
    5394: 72b80081     	movk	w1, #0xc004, lsl #16
    5398: 94000886     	bl	0x75b0 <ioctl@plt>
    539c: 340002c0     	cbz	w0, 0x53f4 <.text+0x13f4>
    53a0: 90ffffe1     	adrp	x1, 0x1000
    53a4: 90ffffe2     	adrp	x2, 0x1000
    53a8: 2a0003f7     	mov	w23, w0
    53ac: 91340821     	add	x1, x1, #0xd02
    53b0: 91119c42     	add	x2, x2, #0x467
    53b4: 1400001f     	b	0x5430 <.text+0x1430>
    53b8: 90ffffe1     	adrp	x1, 0x1000
    53bc: b0ffffe2     	adrp	x2, 0x2000
    53c0: 91340821     	add	x1, x1, #0xd02
    53c4: 91123042     	add	x2, x2, #0x48c
    53c8: 17ffffde     	b	0x5340 <.text+0x1340>
    53cc: 90ffffe1     	adrp	x1, 0x1000
    53d0: 90ffffe2     	adrp	x2, 0x1000
    53d4: 91340821     	add	x1, x1, #0xd02
    53d8: 91343442     	add	x2, x2, #0xd0d
    53dc: 528000c0     	mov	w0, #0x6                // =6
    53e0: 94000864     	bl	0x7570 <__android_log_print@plt>
    53e4: 12800017     	mov	w23, #-0x1              // =-1
    53e8: b9401260     	ldr	w0, [x19, #0x10]
    53ec: 350002c0     	cbnz	w0, 0x5444 <.text+0x1444>
    53f0: 14000016     	b	0x5448 <.text+0x1448>
    53f4: b9400be8     	ldr	w8, [sp, #0x8]
    53f8: 910043e3     	add	x3, sp, #0x10
    53fc: 52800024     	mov	w4, #0x1                // =1
    5400: aa1603e0     	mov	x0, x22
    5404: aa1503e1     	mov	x1, x21
    5408: aa1303e2     	mov	x2, x19
    540c: b9001e68     	str	w8, [x19, #0x1c]
    5410: f900067f     	str	xzr, [x19, #0x8]
    5414: 97fffca0     	bl	0x4694 <.text+0x694>
    5418: 2a0003f7     	mov	w23, w0
    541c: 34000320     	cbz	w0, 0x5480 <.text+0x1480>
    5420: 90ffffe1     	adrp	x1, 0x1000
    5424: 90ffffe2     	adrp	x2, 0x1000
    5428: 91340821     	add	x1, x1, #0xd02
    542c: 9134e042     	add	x2, x2, #0xd38
    5430: 528000c0     	mov	w0, #0x6                // =6
    5434: 2a1703e3     	mov	w3, w23
    5438: 9400084e     	bl	0x7570 <__android_log_print@plt>
    543c: b9401260     	ldr	w0, [x19, #0x10]
    5440: 34000040     	cbz	w0, 0x5448 <.text+0x1448>
    5444: 94000863     	bl	0x75d0 <close@plt>
    5448: aa1303e0     	mov	x0, x19
    544c: 9400084d     	bl	0x7580 <free@plt>
    5450: f9401708     	ldr	x8, [x24, #0x28]
    5454: f85f83a9     	ldur	x9, [x29, #-0x8]
    5458: eb09011f     	cmp	x8, x9
    545c: 54000161     	b.ne	0x5488 <.text+0x1488>
    5460: 2a1703e0     	mov	w0, w23
    5464: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
    5468: a94957f6     	ldp	x22, x21, [sp, #0x90]
    546c: a9485ff8     	ldp	x24, x23, [sp, #0x80]
    5470: a9477bfd     	ldp	x29, x30, [sp, #0x70]
    5474: 9102c3ff     	add	sp, sp, #0xb0
    5478: d50323bf     	autiasp
    547c: d65f03c0     	ret
    5480: f9000293     	str	x19, [x20]
    5484: 17fffff3     	b	0x5450 <.text+0x1450>
    5488: 9400086a     	bl	0x7630 <__stack_chk_fail@plt>
    548c: d503233f     	paciasp
    5490: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    5494: f9000bf5     	str	x21, [sp, #0x10]
    5498: a9024ff4     	stp	x20, x19, [sp, #0x20]
    549c: 910003fd     	mov	x29, sp
    54a0: 90ffffe1     	adrp	x1, 0x1000
    54a4: 90ffffe2     	adrp	x2, 0x1000
    54a8: aa0003f3     	mov	x19, x0
    54ac: 91340821     	add	x1, x1, #0xd02
    54b0: 9117fc42     	add	x2, x2, #0x5ff
    54b4: 52800060     	mov	w0, #0x3                // =3
    54b8: 9400082e     	bl	0x7570 <__android_log_print@plt>
    54bc: b4000453     	cbz	x19, 0x5544 <.text+0x1544>
    54c0: f9400275     	ldr	x21, [x19]
    54c4: b40004b5     	cbz	x21, 0x5558 <.text+0x1558>
    54c8: 90ffffe1     	adrp	x1, 0x1000
    54cc: 90ffffe2     	adrp	x2, 0x1000
    54d0: 91340821     	add	x1, x1, #0xd02
    54d4: 91142c42     	add	x2, x2, #0x50b
    54d8: 52800060     	mov	w0, #0x3                // =3
    54dc: 94000825     	bl	0x7570 <__android_log_print@plt>
    54e0: b94012a0     	ldr	w0, [x21, #0x10]
    54e4: 5292e1c1     	mov	w1, #0x970e             // =38670
    54e8: 94000832     	bl	0x75b0 <ioctl@plt>
    54ec: 2a0003f4     	mov	w20, w0
    54f0: 34000140     	cbz	w0, 0x5518 <.text+0x1518>
    54f4: 9400083f     	bl	0x75f0 <__errno@plt>
    54f8: b9400004     	ldr	w4, [x0]
    54fc: 90ffffe1     	adrp	x1, 0x1000
    5500: 90ffffe2     	adrp	x2, 0x1000
    5504: 91340821     	add	x1, x1, #0xd02
    5508: 910e1042     	add	x2, x2, #0x384
    550c: 528000c0     	mov	w0, #0x6                // =6
    5510: 2a1403e3     	mov	w3, w20
    5514: 94000817     	bl	0x7570 <__android_log_print@plt>
    5518: b9401aa0     	ldr	w0, [x21, #0x18]
    551c: 9400082d     	bl	0x75d0 <close@plt>
    5520: b94016a0     	ldr	w0, [x21, #0x14]
    5524: 9400082b     	bl	0x75d0 <close@plt>
    5528: b94012a0     	ldr	w0, [x21, #0x10]
    552c: 94000829     	bl	0x75d0 <close@plt>
    5530: f9400260     	ldr	x0, [x19]
    5534: b4000040     	cbz	x0, 0x553c <.text+0x153c>
    5538: 94000812     	bl	0x7580 <free@plt>
    553c: f900027f     	str	xzr, [x19]
    5540: 1400000d     	b	0x5574 <.text+0x1574>
    5544: 90ffffe1     	adrp	x1, 0x1000
    5548: 90ffffe2     	adrp	x2, 0x1000
    554c: 91340821     	add	x1, x1, #0xd02
    5550: 91275442     	add	x2, x2, #0x9d5
    5554: 14000005     	b	0x5568 <.text+0x1568>
    5558: 90ffffe1     	adrp	x1, 0x1000
    555c: 90ffffe2     	adrp	x2, 0x1000
    5560: 91340821     	add	x1, x1, #0xd02
    5564: 91329c42     	add	x2, x2, #0xca7
    5568: 528000c0     	mov	w0, #0x6                // =6
    556c: 94000801     	bl	0x7570 <__android_log_print@plt>
    5570: 12800014     	mov	w20, #-0x1              // =-1
    5574: 2a1403e0     	mov	w0, w20
    5578: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    557c: f9400bf5     	ldr	x21, [sp, #0x10]
    5580: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    5584: d50323bf     	autiasp
    5588: d65f03c0     	ret
    558c: d503233f     	paciasp
    5590: d101c3ff     	sub	sp, sp, #0x70
    5594: a9037bfd     	stp	x29, x30, [sp, #0x30]
    5598: a9045ff8     	stp	x24, x23, [sp, #0x40]
    559c: a90557f6     	stp	x22, x21, [sp, #0x50]
    55a0: a9064ff4     	stp	x20, x19, [sp, #0x60]
    55a4: 9100c3fd     	add	x29, sp, #0x30
    55a8: d53bd058     	mrs	x24, TPIDR_EL0
    55ac: f9401708     	ldr	x8, [x24, #0x28]
    55b0: 2a0203f5     	mov	w21, w2
    55b4: 2a0103f6     	mov	w22, w1
    55b8: 90ffffe1     	adrp	x1, 0x1000
    55bc: 90ffffe2     	adrp	x2, 0x1000
    55c0: aa0003f4     	mov	x20, x0
    55c4: 91340821     	add	x1, x1, #0xd02
    55c8: 9114a042     	add	x2, x2, #0x528
    55cc: 52800060     	mov	w0, #0x3                // =3
    55d0: 2a1603e3     	mov	w3, w22
    55d4: 2a1503e4     	mov	w4, w21
    55d8: f81f83a8     	stur	x8, [x29, #-0x8]
    55dc: a9017fff     	stp	xzr, xzr, [sp, #0x10]
    55e0: f90013ff     	str	xzr, [sp, #0x20]
    55e4: b9000bff     	str	wzr, [sp, #0x8]
    55e8: 940007e2     	bl	0x7570 <__android_log_print@plt>
    55ec: f9400288     	ldr	x8, [x20]
    55f0: b4000128     	cbz	x8, 0x5614 <.text+0x1614>
    55f4: 90ffffe1     	adrp	x1, 0x1000
    55f8: 90ffffe2     	adrp	x2, 0x1000
    55fc: 91340821     	add	x1, x1, #0xd02
    5600: 911d2442     	add	x2, x2, #0x749
    5604: 528000c0     	mov	w0, #0x6                // =6
    5608: 940007da     	bl	0x7570 <__android_log_print@plt>
    560c: 12800016     	mov	w22, #-0x1              // =-1
    5610: 14000040     	b	0x5710 <.text+0x1710>
    5614: 52800500     	mov	w0, #0x28               // =40
    5618: 940007de     	bl	0x7590 <malloc@plt>
    561c: b4000380     	cbz	x0, 0x568c <.text+0x168c>
    5620: 6f00e400     	movi	v0.2d, #0000000000000000
    5624: 6f07e7e1     	movi	v1.2d, #0xffffffffffffffff
    5628: aa0003f3     	mov	x19, x0
    562c: f900101f     	str	xzr, [x0, #0x20]
    5630: ad000000     	stp	q0, q0, [x0]
    5634: fc014001     	stur	d1, [x0, #0x14]
    5638: b0ffffe0     	adrp	x0, 0x2000
    563c: 911a5000     	add	x0, x0, #0x694
    5640: 52800041     	mov	w1, #0x2                // =2
    5644: 940007d7     	bl	0x75a0 <__open_2@plt>
    5648: b9001260     	str	w0, [x19, #0x10]
    564c: 37f802a0     	tbnz	w0, #0x1f, 0x56a0 <.text+0x16a0>
    5650: 5292e141     	mov	w1, #0x970a             // =38666
    5654: 910023e2     	add	x2, sp, #0x8
    5658: 72b80081     	movk	w1, #0xc004, lsl #16
    565c: 940007d5     	bl	0x75b0 <ioctl@plt>
    5660: 340002e0     	cbz	w0, 0x56bc <.text+0x16bc>
    5664: 2a0003f7     	mov	w23, w0
    5668: 940007e2     	bl	0x75f0 <__errno@plt>
    566c: b9400004     	ldr	w4, [x0]
    5670: 90ffffe1     	adrp	x1, 0x1000
    5674: 90ffffe2     	adrp	x2, 0x1000
    5678: 91340821     	add	x1, x1, #0xd02
    567c: 910f3042     	add	x2, x2, #0x3cc
    5680: 528000c0     	mov	w0, #0x6                // =6
    5684: 2a1703e3     	mov	w3, w23
    5688: 1400001b     	b	0x56f4 <.text+0x16f4>
    568c: 90ffffe1     	adrp	x1, 0x1000
    5690: b0ffffe2     	adrp	x2, 0x2000
    5694: 91340821     	add	x1, x1, #0xd02
    5698: 91123042     	add	x2, x2, #0x48c
    569c: 17ffffda     	b	0x5604 <.text+0x1604>
    56a0: 90ffffe1     	adrp	x1, 0x1000
    56a4: 90ffffe2     	adrp	x2, 0x1000
    56a8: 91340821     	add	x1, x1, #0xd02
    56ac: 91187442     	add	x2, x2, #0x61d
    56b0: 528000c0     	mov	w0, #0x6                // =6
    56b4: 940007af     	bl	0x7570 <__android_log_print@plt>
    56b8: 14000010     	b	0x56f8 <.text+0x16f8>
    56bc: b9400be8     	ldr	w8, [sp, #0x8]
    56c0: 52801002     	mov	w2, #0x80               // =128
    56c4: aa1303e0     	mov	x0, x19
    56c8: 2a1503e1     	mov	w1, w21
    56cc: b9001e68     	str	w8, [x19, #0x1c]
    56d0: 97fffd94     	bl	0x4d20 <.text+0xd20>
    56d4: 34000360     	cbz	w0, 0x5740 <.text+0x1740>
    56d8: 90ffffe1     	adrp	x1, 0x1000
    56dc: 90ffffe2     	adrp	x2, 0x1000
    56e0: 2a0003e4     	mov	w4, w0
    56e4: 91340821     	add	x1, x1, #0xd02
    56e8: 91155c42     	add	x2, x2, #0x557
    56ec: 528000c0     	mov	w0, #0x6                // =6
    56f0: 2a1603e3     	mov	w3, w22
    56f4: 9400079f     	bl	0x7570 <__android_log_print@plt>
    56f8: 12800016     	mov	w22, #-0x1              // =-1
    56fc: b9401260     	ldr	w0, [x19, #0x10]
    5700: 34000040     	cbz	w0, 0x5708 <.text+0x1708>
    5704: 940007b3     	bl	0x75d0 <close@plt>
    5708: aa1303e0     	mov	x0, x19
    570c: 9400079d     	bl	0x7580 <free@plt>
    5710: f9401708     	ldr	x8, [x24, #0x28]
    5714: f85f83a9     	ldur	x9, [x29, #-0x8]
    5718: eb09011f     	cmp	x8, x9
    571c: 54000701     	b.ne	0x57fc <.text+0x17fc>
    5720: 2a1603e0     	mov	w0, w22
    5724: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    5728: a94557f6     	ldp	x22, x21, [sp, #0x50]
    572c: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    5730: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    5734: 9101c3ff     	add	sp, sp, #0x70
    5738: d50323bf     	autiasp
    573c: d65f03c0     	ret
    5740: b9401a68     	ldr	w8, [x19, #0x18]
    5744: f9400260     	ldr	x0, [x19]
    5748: 2a1503e2     	mov	w2, w21
    574c: 2a1f03e1     	mov	w1, wzr
    5750: b90023f5     	str	w21, [sp, #0x20]
    5754: 290223f6     	stp	w22, w8, [sp, #0x10]
    5758: f9000fe0     	str	x0, [sp, #0x18]
    575c: f9000293     	str	x19, [x20]
    5760: 29015a75     	stp	w21, w22, [x19, #0x8]
    5764: 9400079f     	bl	0x75e0 <memset@plt>
    5768: b9401260     	ldr	w0, [x19, #0x10]
    576c: 5292e021     	mov	w1, #0x9701             // =38657
    5770: 910043e2     	add	x2, sp, #0x10
    5774: 72b80301     	movk	w1, #0xc018, lsl #16
    5778: 9400078e     	bl	0x75b0 <ioctl@plt>
    577c: 340002c0     	cbz	w0, 0x57d4 <.text+0x17d4>
    5780: 90ffffe1     	adrp	x1, 0x1000
    5784: b0ffffe2     	adrp	x2, 0x2000
    5788: 2a0003e4     	mov	w4, w0
    578c: 91340821     	add	x1, x1, #0xd02
    5790: 91038c42     	add	x2, x2, #0xe3
    5794: 528000c0     	mov	w0, #0x6                // =6
    5798: 2a1603e3     	mov	w3, w22
    579c: 94000775     	bl	0x7570 <__android_log_print@plt>
    57a0: 94000794     	bl	0x75f0 <__errno@plt>
    57a4: b9400008     	ldr	w8, [x0]
    57a8: 7100411f     	cmp	w8, #0x10
    57ac: 54000181     	b.ne	0x57dc <.text+0x17dc>
    57b0: 90ffffe1     	adrp	x1, 0x1000
    57b4: 90ffffe2     	adrp	x2, 0x1000
    57b8: 91340821     	add	x1, x1, #0xd02
    57bc: 911aec42     	add	x2, x2, #0x6bb
    57c0: 528000c0     	mov	w0, #0x6                // =6
    57c4: 2a1603e3     	mov	w3, w22
    57c8: 9400076a     	bl	0x7570 <__android_log_print@plt>
    57cc: 12800036     	mov	w22, #-0x2              // =-2
    57d0: 14000004     	b	0x57e0 <.text+0x17e0>
    57d4: 2a1f03f6     	mov	w22, wzr
    57d8: 17ffffce     	b	0x5710 <.text+0x1710>
    57dc: 12800016     	mov	w22, #-0x1              // =-1
    57e0: aa1303e0     	mov	x0, x19
    57e4: 2a1503e1     	mov	w1, w21
    57e8: 97fffde5     	bl	0x4f7c <.text+0xf7c>
    57ec: f900029f     	str	xzr, [x20]
    57f0: b9401260     	ldr	w0, [x19, #0x10]
    57f4: 35fff880     	cbnz	w0, 0x5704 <.text+0x1704>
    57f8: 17ffffc4     	b	0x5708 <.text+0x1708>
    57fc: 9400078d     	bl	0x7630 <__stack_chk_fail@plt>
    5800: d503233f     	paciasp
    5804: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    5808: a9014ff4     	stp	x20, x19, [sp, #0x10]
    580c: 910003fd     	mov	x29, sp
    5810: b4000340     	cbz	x0, 0x5878 <.text+0x1878>
    5814: b9401008     	ldr	w8, [x0, #0x10]
    5818: aa0003f3     	mov	x19, x0
    581c: 34000388     	cbz	w8, 0x588c <.text+0x188c>
    5820: b9400e63     	ldr	w3, [x19, #0xc]
    5824: 90ffffe1     	adrp	x1, 0x1000
    5828: 90ffffe2     	adrp	x2, 0x1000
    582c: 91340821     	add	x1, x1, #0xd02
    5830: 91338442     	add	x2, x2, #0xce1
    5834: 52800060     	mov	w0, #0x3                // =3
    5838: 9400074e     	bl	0x7570 <__android_log_print@plt>
    583c: b9401260     	ldr	w0, [x19, #0x10]
    5840: 5292e041     	mov	w1, #0x9702             // =38658
    5844: 9400075b     	bl	0x75b0 <ioctl@plt>
    5848: 34000320     	cbz	w0, 0x58ac <.text+0x18ac>
    584c: 2a0003f4     	mov	w20, w0
    5850: 94000768     	bl	0x75f0 <__errno@plt>
    5854: b9400004     	ldr	w4, [x0]
    5858: 90ffffe1     	adrp	x1, 0x1000
    585c: b0ffffe2     	adrp	x2, 0x2000
    5860: 91340821     	add	x1, x1, #0xd02
    5864: 9113a042     	add	x2, x2, #0x4e8
    5868: 528000c0     	mov	w0, #0x6                // =6
    586c: 2a1403e3     	mov	w3, w20
    5870: 94000740     	bl	0x7570 <__android_log_print@plt>
    5874: 14000017     	b	0x58d0 <.text+0x18d0>
    5878: 90ffffe1     	adrp	x1, 0x1000
    587c: b0ffffe2     	adrp	x2, 0x2000
    5880: 91340821     	add	x1, x1, #0xd02
    5884: 910e0042     	add	x2, x2, #0x380
    5888: 14000005     	b	0x589c <.text+0x189c>
    588c: 90ffffe1     	adrp	x1, 0x1000
    5890: 90ffffe2     	adrp	x2, 0x1000
    5894: 91340821     	add	x1, x1, #0xd02
    5898: 91382842     	add	x2, x2, #0xe0a
    589c: 528000c0     	mov	w0, #0x6                // =6
    58a0: 94000734     	bl	0x7570 <__android_log_print@plt>
    58a4: 12800014     	mov	w20, #-0x1              // =-1
    58a8: 1400000a     	b	0x58d0 <.text+0x18d0>
    58ac: b9400a61     	ldr	w1, [x19, #0x8]
    58b0: aa1303e0     	mov	x0, x19
    58b4: 97fffdb2     	bl	0x4f7c <.text+0xf7c>
    58b8: b9401268     	ldr	w8, [x19, #0x10]
    58bc: 2a0003f4     	mov	w20, w0
    58c0: 2a0803e0     	mov	w0, w8
    58c4: 94000743     	bl	0x75d0 <close@plt>
    58c8: aa1303e0     	mov	x0, x19
    58cc: 9400072d     	bl	0x7580 <free@plt>
    58d0: 2a1403e0     	mov	w0, w20
    58d4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    58d8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    58dc: d50323bf     	autiasp
    58e0: d65f03c0     	ret
    58e4: d503233f     	paciasp
    58e8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    58ec: 910003fd     	mov	x29, sp
    58f0: b40002e0     	cbz	x0, 0x594c <.text+0x194c>
    58f4: 2a0403e6     	mov	w6, w4
    58f8: aa0303e5     	mov	x5, x3
    58fc: 2a0203e4     	mov	w4, w2
    5900: aa0103e3     	mov	x3, x1
    5904: 34000166     	cbz	w6, 0x5930 <.text+0x1930>
    5908: 34000144     	cbz	w4, 0x5930 <.text+0x1930>
    590c: b4000123     	cbz	x3, 0x5930 <.text+0x1930>
    5910: b4000105     	cbz	x5, 0x5930 <.text+0x1930>
    5914: b9400808     	ldr	w8, [x0, #0x8]
    5918: 6b04011f     	cmp	w8, w4
    591c: 540000a3     	b.lo	0x5930 <.text+0x1930>
    5920: 6b06011f     	cmp	w8, w6
    5924: 54000063     	b.lo	0x5930 <.text+0x1930>
    5928: 2a1f03e0     	mov	w0, wzr
    592c: 1400000f     	b	0x5968 <.text+0x1968>
    5930: 90ffffe1     	adrp	x1, 0x1000
    5934: 90ffffe2     	adrp	x2, 0x1000
    5938: 91340821     	add	x1, x1, #0xd02
    593c: 91282842     	add	x2, x2, #0xa0a
    5940: 528000c0     	mov	w0, #0x6                // =6
    5944: 9400070b     	bl	0x7570 <__android_log_print@plt>
    5948: 14000007     	b	0x5964 <.text+0x1964>
    594c: 90ffffe1     	adrp	x1, 0x1000
    5950: 90ffffe2     	adrp	x2, 0x1000
    5954: 91340821     	add	x1, x1, #0xd02
    5958: 911a8442     	add	x2, x2, #0x6a1
    595c: 528000c0     	mov	w0, #0x6                // =6
    5960: 94000704     	bl	0x7570 <__android_log_print@plt>
    5964: 12800000     	mov	w0, #-0x1               // =-1
    5968: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    596c: d50323bf     	autiasp
    5970: d65f03c0     	ret
    5974: d503233f     	paciasp
    5978: d101c3ff     	sub	sp, sp, #0x70
    597c: a9037bfd     	stp	x29, x30, [sp, #0x30]
    5980: f90023f7     	str	x23, [sp, #0x40]
    5984: a90557f6     	stp	x22, x21, [sp, #0x50]
    5988: a9064ff4     	stp	x20, x19, [sp, #0x60]
    598c: 9100c3fd     	add	x29, sp, #0x30
    5990: d53bd057     	mrs	x23, TPIDR_EL0
    5994: f94016e8     	ldr	x8, [x23, #0x28]
    5998: 6f00e400     	movi	v0.2d, #0000000000000000
    599c: f81f83a8     	stur	x8, [x29, #-0x8]
    59a0: ad0003e0     	stp	q0, q0, [sp]
    59a4: b4000480     	cbz	x0, 0x5a34 <.text+0x1a34>
    59a8: 2a0403f3     	mov	w19, w4
    59ac: aa0303f4     	mov	x20, x3
    59b0: 2a0203f6     	mov	w22, w2
    59b4: aa0103e3     	mov	x3, x1
    59b8: 34000284     	cbz	w4, 0x5a08 <.text+0x1a08>
    59bc: 34000276     	cbz	w22, 0x5a08 <.text+0x1a08>
    59c0: b4000243     	cbz	x3, 0x5a08 <.text+0x1a08>
    59c4: b4000234     	cbz	x20, 0x5a08 <.text+0x1a08>
    59c8: b9400808     	ldr	w8, [x0, #0x8]
    59cc: aa0003f5     	mov	x21, x0
    59d0: 6b16011f     	cmp	w8, w22
    59d4: 540001a3     	b.lo	0x5a08 <.text+0x1a08>
    59d8: 6b13011f     	cmp	w8, w19
    59dc: 54000163     	b.lo	0x5a08 <.text+0x1a08>
    59e0: b9000bf6     	str	w22, [sp, #0x8]
    59e4: b9001bf3     	str	w19, [sp, #0x18]
    59e8: f94002a0     	ldr	x0, [x21]
    59ec: eb03001f     	cmp	x0, x3
    59f0: 54000328     	b.hi	0x5a54 <.text+0x1a54>
    59f4: 8b080008     	add	x8, x0, x8
    59f8: eb03011f     	cmp	x8, x3
    59fc: 540002c9     	b.ls	0x5a54 <.text+0x1a54>
    5a00: f90003e3     	str	x3, [sp]
    5a04: 14000021     	b	0x5a88 <.text+0x1a88>
    5a08: 90ffffe1     	adrp	x1, 0x1000
    5a0c: 90ffffe2     	adrp	x2, 0x1000
    5a10: 91340821     	add	x1, x1, #0xd02
    5a14: 91282842     	add	x2, x2, #0xa0a
    5a18: 528000c0     	mov	w0, #0x6                // =6
    5a1c: 2a1603e4     	mov	w4, w22
    5a20: aa1403e5     	mov	x5, x20
    5a24: 2a1303e6     	mov	w6, w19
    5a28: 940006d2     	bl	0x7570 <__android_log_print@plt>
    5a2c: 12800000     	mov	w0, #-0x1               // =-1
    5a30: 1400005d     	b	0x5ba4 <.text+0x1ba4>
    5a34: 90ffffe1     	adrp	x1, 0x1000
    5a38: 90ffffe2     	adrp	x2, 0x1000
    5a3c: 91340821     	add	x1, x1, #0xd02
    5a40: 911a8442     	add	x2, x2, #0x6a1
    5a44: 528000c0     	mov	w0, #0x6                // =6
    5a48: 940006ca     	bl	0x7570 <__android_log_print@plt>
    5a4c: 12800000     	mov	w0, #-0x1               // =-1
    5a50: 14000055     	b	0x5ba4 <.text+0x1ba4>
    5a54: 2a1603e2     	mov	w2, w22
    5a58: aa0303e1     	mov	x1, x3
    5a5c: f90003e0     	str	x0, [sp]
    5a60: 940006e8     	bl	0x7600 <memcpy@plt>
    5a64: 720016df     	tst	w22, #0x3f
    5a68: 54000100     	b.eq	0x5a88 <.text+0x1a88>
    5a6c: b9401ea8     	ldr	w8, [x21, #0x1c]
    5a70: 7100511f     	cmp	w8, #0x14
    5a74: 540000a1     	b.ne	0x5a88 <.text+0x1a88>
    5a78: 3100fec8     	adds	w8, w22, #0x3f
    5a7c: 54000aa2     	b.hs	0x5bd0 <.text+0x1bd0>
    5a80: 121a6516     	and	w22, w8, #0xffffffc0
    5a84: b9000bf6     	str	w22, [sp, #0x8]
    5a88: f94002a8     	ldr	x8, [x21]
    5a8c: eb14011f     	cmp	x8, x20
    5a90: 540000c8     	b.hi	0x5aa8 <.text+0x1aa8>
    5a94: b9400aa9     	ldr	w9, [x21, #0x8]
    5a98: 8b090109     	add	x9, x8, x9
    5a9c: eb14013f     	cmp	x9, x20
    5aa0: aa1403e9     	mov	x9, x20
    5aa4: 54000168     	b.hi	0x5ad0 <.text+0x1ad0>
    5aa8: 7200167f     	tst	w19, #0x3f
    5aac: 54000100     	b.eq	0x5acc <.text+0x1acc>
    5ab0: b9401ea9     	ldr	w9, [x21, #0x1c]
    5ab4: 7100513f     	cmp	w9, #0x14
    5ab8: 540000a1     	b.ne	0x5acc <.text+0x1acc>
    5abc: 3100fe69     	adds	w9, w19, #0x3f
    5ac0: 54000882     	b.hs	0x5bd0 <.text+0x1bd0>
    5ac4: 121a6529     	and	w9, w9, #0xffffffc0
    5ac8: b9001be9     	str	w9, [sp, #0x18]
    5acc: 8b364109     	add	x9, x8, w22, uxtw
    5ad0: f9000be9     	str	x9, [sp, #0x10]
    5ad4: b94012a0     	ldr	w0, [x21, #0x10]
    5ad8: 5292e061     	mov	w1, #0x9703             // =38659
    5adc: 910003e2     	mov	x2, sp
    5ae0: 72b80401     	movk	w1, #0xc020, lsl #16
    5ae4: 940006b3     	bl	0x75b0 <ioctl@plt>
    5ae8: 34000220     	cbz	w0, 0x5b2c <.text+0x1b2c>
    5aec: 2a0003f6     	mov	w22, w0
    5af0: 940006c0     	bl	0x75f0 <__errno@plt>
    5af4: b9400004     	ldr	w4, [x0]
    5af8: 90ffffe1     	adrp	x1, 0x1000
    5afc: 90ffffe2     	adrp	x2, 0x1000
    5b00: aa0003f3     	mov	x19, x0
    5b04: 91340821     	add	x1, x1, #0xd02
    5b08: 910ff442     	add	x2, x2, #0x3fd
    5b0c: 528000c0     	mov	w0, #0x6                // =6
    5b10: 2a1603e3     	mov	w3, w22
    5b14: 94000697     	bl	0x7570 <__android_log_print@plt>
    5b18: b9400268     	ldr	w8, [x19]
    5b1c: 6b0803e0     	negs	w0, w8
    5b20: 54000427     	b.vc	0x5ba4 <.text+0x1ba4>
    5b24: 528001a0     	mov	w0, #0xd                // =13
    5b28: 9400068e     	bl	0x7560 <abort@plt>
    5b2c: f94002a9     	ldr	x9, [x21]
    5b30: b9400aa8     	ldr	w8, [x21, #0x8]
    5b34: eb14013f     	cmp	x9, x20
    5b38: 54000088     	b.hi	0x5b48 <.text+0x1b48>
    5b3c: 8b080129     	add	x9, x9, x8
    5b40: eb14013f     	cmp	x9, x20
    5b44: 540002e8     	b.hi	0x5ba0 <.text+0x1ba0>
    5b48: b9400be9     	ldr	w9, [sp, #0x8]
    5b4c: 6b090104     	subs	w4, w8, w9
    5b50: 54000443     	b.lo	0x5bd8 <.text+0x1bd8>
    5b54: 6b13009f     	cmp	w4, w19
    5b58: 54000142     	b.hs	0x5b80 <.text+0x1b80>
    5b5c: 90ffffe1     	adrp	x1, 0x1000
    5b60: 90ffffe2     	adrp	x2, 0x1000
    5b64: 91340821     	add	x1, x1, #0xd02
    5b68: 912e7442     	add	x2, x2, #0xb9d
    5b6c: 528000c0     	mov	w0, #0x6                // =6
    5b70: 2a1303e3     	mov	w3, w19
    5b74: 9400067f     	bl	0x7570 <__android_log_print@plt>
    5b78: 12800000     	mov	w0, #-0x1               // =-1
    5b7c: 1400000a     	b	0x5ba4 <.text+0x1ba4>
    5b80: f9400be1     	ldr	x1, [sp, #0x10]
    5b84: 2a1303e2     	mov	w2, w19
    5b88: aa1403e0     	mov	x0, x20
    5b8c: 9400069d     	bl	0x7600 <memcpy@plt>
    5b90: f94002a0     	ldr	x0, [x21]
    5b94: b9400aa2     	ldr	w2, [x21, #0x8]
    5b98: 2a1f03e1     	mov	w1, wzr
    5b9c: 94000691     	bl	0x75e0 <memset@plt>
    5ba0: 2a1f03e0     	mov	w0, wzr
    5ba4: f94016e8     	ldr	x8, [x23, #0x28]
    5ba8: f85f83a9     	ldur	x9, [x29, #-0x8]
    5bac: eb09011f     	cmp	x8, x9
    5bb0: 54000181     	b.ne	0x5be0 <.text+0x1be0>
    5bb4: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    5bb8: a94557f6     	ldp	x22, x21, [sp, #0x50]
    5bbc: f94023f7     	ldr	x23, [sp, #0x40]
    5bc0: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    5bc4: 9101c3ff     	add	sp, sp, #0x70
    5bc8: d50323bf     	autiasp
    5bcc: d65f03c0     	ret
    5bd0: 2a1f03e0     	mov	w0, wzr
    5bd4: 94000663     	bl	0x7560 <abort@plt>
    5bd8: 528002a0     	mov	w0, #0x15               // =21
    5bdc: 94000661     	bl	0x7560 <abort@plt>
    5be0: 94000694     	bl	0x7630 <__stack_chk_fail@plt>
    5be4: d503233f     	paciasp
    5be8: d10283ff     	sub	sp, sp, #0xa0
    5bec: a9057bfd     	stp	x29, x30, [sp, #0x50]
    5bf0: f90033f9     	str	x25, [sp, #0x60]
    5bf4: a9075ff8     	stp	x24, x23, [sp, #0x70]
    5bf8: a90857f6     	stp	x22, x21, [sp, #0x80]
    5bfc: a9094ff4     	stp	x20, x19, [sp, #0x90]
    5c00: 910143fd     	add	x29, sp, #0x50
    5c04: d53bd059     	mrs	x25, TPIDR_EL0
    5c08: f9401728     	ldr	x8, [x25, #0x28]
    5c0c: 6f00e400     	movi	v0.2d, #0000000000000000
    5c10: f81f83a8     	stur	x8, [x29, #-0x8]
    5c14: ad0103e0     	stp	q0, q0, [sp, #0x20]
    5c18: ad0003e0     	stp	q0, q0, [sp]
    5c1c: b40004c0     	cbz	x0, 0x5cb4 <.text+0x1cb4>
    5c20: 2a0403f3     	mov	w19, w4
    5c24: aa0303f4     	mov	x20, x3
    5c28: 2a0203f8     	mov	w24, w2
    5c2c: aa0103e3     	mov	x3, x1
    5c30: 340002e4     	cbz	w4, 0x5c8c <.text+0x1c8c>
    5c34: 340002d8     	cbz	w24, 0x5c8c <.text+0x1c8c>
    5c38: b40002a3     	cbz	x3, 0x5c8c <.text+0x1c8c>
    5c3c: b4000294     	cbz	x20, 0x5c8c <.text+0x1c8c>
    5c40: b9400808     	ldr	w8, [x0, #0x8]
    5c44: aa0003f5     	mov	x21, x0
    5c48: 6b18011f     	cmp	w8, w24
    5c4c: 54000203     	b.lo	0x5c8c <.text+0x1c8c>
    5c50: 6b13011f     	cmp	w8, w19
    5c54: 540001c3     	b.lo	0x5c8c <.text+0x1c8c>
    5c58: aa0503f7     	mov	x23, x5
    5c5c: b4000525     	cbz	x5, 0x5d00 <.text+0x1d00>
    5c60: b9000bf8     	str	w24, [sp, #0x8]
    5c64: b9001bf3     	str	w19, [sp, #0x18]
    5c68: f94002a0     	ldr	x0, [x21]
    5c6c: 2a0603f6     	mov	w22, w6
    5c70: eb03001f     	cmp	x0, x3
    5c74: 54000508     	b.hi	0x5d14 <.text+0x1d14>
    5c78: 8b080008     	add	x8, x0, x8
    5c7c: eb03011f     	cmp	x8, x3
    5c80: 540004a9     	b.ls	0x5d14 <.text+0x1d14>
    5c84: f90003e3     	str	x3, [sp]
    5c88: 14000030     	b	0x5d48 <.text+0x1d48>
    5c8c: 90ffffe1     	adrp	x1, 0x1000
    5c90: 90ffffe2     	adrp	x2, 0x1000
    5c94: 91340821     	add	x1, x1, #0xd02
    5c98: 91282842     	add	x2, x2, #0xa0a
    5c9c: 528000c0     	mov	w0, #0x6                // =6
    5ca0: 2a1803e4     	mov	w4, w24
    5ca4: aa1403e5     	mov	x5, x20
    5ca8: 2a1303e6     	mov	w6, w19
    5cac: 94000631     	bl	0x7570 <__android_log_print@plt>
    5cb0: 14000007     	b	0x5ccc <.text+0x1ccc>
    5cb4: 90ffffe1     	adrp	x1, 0x1000
    5cb8: 90ffffe2     	adrp	x2, 0x1000
    5cbc: 91340821     	add	x1, x1, #0xd02
    5cc0: 911a8442     	add	x2, x2, #0x6a1
    5cc4: 528000c0     	mov	w0, #0x6                // =6
    5cc8: 9400062a     	bl	0x7570 <__android_log_print@plt>
    5ccc: 12800000     	mov	w0, #-0x1               // =-1
    5cd0: f9401728     	ldr	x8, [x25, #0x28]
    5cd4: f85f83a9     	ldur	x9, [x29, #-0x8]
    5cd8: eb09011f     	cmp	x8, x9
    5cdc: 54000f41     	b.ne	0x5ec4 <.text+0x1ec4>
    5ce0: a9494ff4     	ldp	x20, x19, [sp, #0x90]
    5ce4: a94857f6     	ldp	x22, x21, [sp, #0x80]
    5ce8: a9475ff8     	ldp	x24, x23, [sp, #0x70]
    5cec: f94033f9     	ldr	x25, [sp, #0x60]
    5cf0: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    5cf4: 910283ff     	add	sp, sp, #0xa0
    5cf8: d50323bf     	autiasp
    5cfc: d65f03c0     	ret
    5d00: 90ffffe1     	adrp	x1, 0x1000
    5d04: b0ffffe2     	adrp	x2, 0x2000
    5d08: 91340821     	add	x1, x1, #0xd02
    5d0c: 9111e442     	add	x2, x2, #0x479
    5d10: 17ffffed     	b	0x5cc4 <.text+0x1cc4>
    5d14: 2a1803e2     	mov	w2, w24
    5d18: aa0303e1     	mov	x1, x3
    5d1c: f90003e0     	str	x0, [sp]
    5d20: 94000638     	bl	0x7600 <memcpy@plt>
    5d24: 7200171f     	tst	w24, #0x3f
    5d28: 54000100     	b.eq	0x5d48 <.text+0x1d48>
    5d2c: b9401ea8     	ldr	w8, [x21, #0x1c]
    5d30: 7100511f     	cmp	w8, #0x14
    5d34: 540000a1     	b.ne	0x5d48 <.text+0x1d48>
    5d38: 3100ff08     	adds	w8, w24, #0x3f
    5d3c: 54000bc2     	b.hs	0x5eb4 <.text+0x1eb4>
    5d40: 121a6518     	and	w24, w8, #0xffffffc0
    5d44: b9000bf8     	str	w24, [sp, #0x8]
    5d48: f94002a8     	ldr	x8, [x21]
    5d4c: eb14011f     	cmp	x8, x20
    5d50: 540000c8     	b.hi	0x5d68 <.text+0x1d68>
    5d54: b9400aa9     	ldr	w9, [x21, #0x8]
    5d58: 8b090109     	add	x9, x8, x9
    5d5c: eb14013f     	cmp	x9, x20
    5d60: aa1403e9     	mov	x9, x20
    5d64: 54000168     	b.hi	0x5d90 <.text+0x1d90>
    5d68: 7200167f     	tst	w19, #0x3f
    5d6c: 54000100     	b.eq	0x5d8c <.text+0x1d8c>
    5d70: b9401ea9     	ldr	w9, [x21, #0x1c]
    5d74: 7100513f     	cmp	w9, #0x14
    5d78: 540000a1     	b.ne	0x5d8c <.text+0x1d8c>
    5d7c: 3100fe69     	adds	w9, w19, #0x3f
    5d80: 540009a2     	b.hs	0x5eb4 <.text+0x1eb4>
    5d84: 121a6529     	and	w9, w9, #0xffffffc0
    5d88: b9001be9     	str	w9, [sp, #0x18]
    5d8c: 8b384109     	add	x9, x8, w24, uxtw
    5d90: f9000be9     	str	x9, [sp, #0x10]
    5d94: 3dc002e0     	ldr	q0, [x23]
    5d98: 5292e088     	mov	w8, #0x9704             // =38660
    5d9c: 72b80808     	movk	w8, #0xc040, lsl #16
    5da0: 3c81c3e0     	stur	q0, [sp, #0x1c]
    5da4: 3dc006e0     	ldr	q0, [x23, #0x10]
    5da8: 3c82c3e0     	stur	q0, [sp, #0x2c]
    5dac: b94012a0     	ldr	w0, [x21, #0x10]
    5db0: 360001d6     	tbz	w22, #0x0, 0x5de8 <.text+0x1de8>
    5db4: 11007d01     	add	w1, w8, #0x1f
    5db8: 910003e2     	mov	x2, sp
    5dbc: 940005fd     	bl	0x75b0 <ioctl@plt>
    5dc0: 340003e0     	cbz	w0, 0x5e3c <.text+0x1e3c>
    5dc4: 2a0003f6     	mov	w22, w0
    5dc8: 9400060a     	bl	0x75f0 <__errno@plt>
    5dcc: b9400004     	ldr	w4, [x0]
    5dd0: 90ffffe1     	adrp	x1, 0x1000
    5dd4: b0ffffe2     	adrp	x2, 0x2000
    5dd8: aa0003f3     	mov	x19, x0
    5ddc: 91340821     	add	x1, x1, #0xd02
    5de0: 9110c442     	add	x2, x2, #0x431
    5de4: 1400000e     	b	0x5e1c <.text+0x1e1c>
    5de8: 5292e081     	mov	w1, #0x9704             // =38660
    5dec: 910003e2     	mov	x2, sp
    5df0: 72b80801     	movk	w1, #0xc040, lsl #16
    5df4: 940005ef     	bl	0x75b0 <ioctl@plt>
    5df8: 34000220     	cbz	w0, 0x5e3c <.text+0x1e3c>
    5dfc: 2a0003f6     	mov	w22, w0
    5e00: 940005fc     	bl	0x75f0 <__errno@plt>
    5e04: b9400004     	ldr	w4, [x0]
    5e08: 90ffffe1     	adrp	x1, 0x1000
    5e0c: b0ffffe2     	adrp	x2, 0x2000
    5e10: aa0003f3     	mov	x19, x0
    5e14: 91340821     	add	x1, x1, #0xd02
    5e18: 910eb042     	add	x2, x2, #0x3ac
    5e1c: 528000c0     	mov	w0, #0x6                // =6
    5e20: 2a1603e3     	mov	w3, w22
    5e24: 940005d3     	bl	0x7570 <__android_log_print@plt>
    5e28: b9400268     	ldr	w8, [x19]
    5e2c: 6b0803e0     	negs	w0, w8
    5e30: 54fff507     	b.vc	0x5cd0 <.text+0x1cd0>
    5e34: 528001a0     	mov	w0, #0xd                // =13
    5e38: 940005ca     	bl	0x7560 <abort@plt>
    5e3c: f94002a9     	ldr	x9, [x21]
    5e40: b9400aa8     	ldr	w8, [x21, #0x8]
    5e44: eb14013f     	cmp	x9, x20
    5e48: 54000088     	b.hi	0x5e58 <.text+0x1e58>
    5e4c: 8b080129     	add	x9, x9, x8
    5e50: eb14013f     	cmp	x9, x20
    5e54: 540002c8     	b.hi	0x5eac <.text+0x1eac>
    5e58: b9400be9     	ldr	w9, [sp, #0x8]
    5e5c: 6b090104     	subs	w4, w8, w9
    5e60: 540002e3     	b.lo	0x5ebc <.text+0x1ebc>
    5e64: 6b13009f     	cmp	w4, w19
    5e68: 54000122     	b.hs	0x5e8c <.text+0x1e8c>
    5e6c: 90ffffe1     	adrp	x1, 0x1000
    5e70: 90ffffe2     	adrp	x2, 0x1000
    5e74: 91340821     	add	x1, x1, #0xd02
    5e78: 912e7442     	add	x2, x2, #0xb9d
    5e7c: 528000c0     	mov	w0, #0x6                // =6
    5e80: 2a1303e3     	mov	w3, w19
    5e84: 940005bb     	bl	0x7570 <__android_log_print@plt>
    5e88: 17ffff91     	b	0x5ccc <.text+0x1ccc>
    5e8c: f9400be1     	ldr	x1, [sp, #0x10]
    5e90: 2a1303e2     	mov	w2, w19
    5e94: aa1403e0     	mov	x0, x20
    5e98: 940005da     	bl	0x7600 <memcpy@plt>
    5e9c: f94002a0     	ldr	x0, [x21]
    5ea0: b9400aa2     	ldr	w2, [x21, #0x8]
    5ea4: 2a1f03e1     	mov	w1, wzr
    5ea8: 940005ce     	bl	0x75e0 <memset@plt>
    5eac: 2a1f03e0     	mov	w0, wzr
    5eb0: 17ffff88     	b	0x5cd0 <.text+0x1cd0>
    5eb4: 2a1f03e0     	mov	w0, wzr
    5eb8: 940005aa     	bl	0x7560 <abort@plt>
    5ebc: 528002a0     	mov	w0, #0x15               // =21
    5ec0: 940005a8     	bl	0x7560 <abort@plt>
    5ec4: 940005db     	bl	0x7630 <__stack_chk_fail@plt>
    5ec8: d503245f     	bti	c
    5ecc: 2a1f03e6     	mov	w6, wzr
    5ed0: 14000628     	b	0x7770 <__QSEECom_send_modified_cmd@plt>
    5ed4: d503245f     	bti	c
    5ed8: 52800026     	mov	w6, #0x1                // =1
    5edc: 14000625     	b	0x7770 <__QSEECom_send_modified_cmd@plt>
    5ee0: d503233f     	paciasp
    5ee4: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    5ee8: a90157f6     	stp	x22, x21, [sp, #0x10]
    5eec: a9024ff4     	stp	x20, x19, [sp, #0x20]
    5ef0: 910003fd     	mov	x29, sp
    5ef4: b4000300     	cbz	x0, 0x5f54 <.text+0x1f54>
    5ef8: 2a0203f4     	mov	w20, w2
    5efc: aa0103f5     	mov	x21, x1
    5f00: b40003a1     	cbz	x1, 0x5f74 <.text+0x1f74>
    5f04: 34000394     	cbz	w20, 0x5f74 <.text+0x1f74>
    5f08: aa0003f6     	mov	x22, x0
    5f0c: b9401000     	ldr	w0, [x0, #0x10]
    5f10: 5292e0a1     	mov	w1, #0x9705             // =38661
    5f14: 940005a7     	bl	0x75b0 <ioctl@plt>
    5f18: 34000420     	cbz	w0, 0x5f9c <.text+0x1f9c>
    5f1c: 2a0003f3     	mov	w19, w0
    5f20: 940005b4     	bl	0x75f0 <__errno@plt>
    5f24: b9400004     	ldr	w4, [x0]
    5f28: 90ffffe1     	adrp	x1, 0x1000
    5f2c: 91340821     	add	x1, x1, #0xd02
    5f30: 7100109f     	cmp	w4, #0x4
    5f34: 540005e1     	b.ne	0x5ff0 <.text+0x1ff0>
    5f38: b0ffffe2     	adrp	x2, 0x2000
    5f3c: 910a6c42     	add	x2, x2, #0x29b
    5f40: 528000c0     	mov	w0, #0x6                // =6
    5f44: 2a1303e3     	mov	w3, w19
    5f48: 9400058a     	bl	0x7570 <__android_log_print@plt>
    5f4c: 12803ff3     	mov	w19, #-0x200            // =-512
    5f50: 14000036     	b	0x6028 <.text+0x2028>
    5f54: 90ffffe1     	adrp	x1, 0x1000
    5f58: 90ffffe2     	adrp	x2, 0x1000
    5f5c: 91340821     	add	x1, x1, #0xd02
    5f60: 911a8442     	add	x2, x2, #0x6a1
    5f64: 528000c0     	mov	w0, #0x6                // =6
    5f68: 94000582     	bl	0x7570 <__android_log_print@plt>
    5f6c: 12800013     	mov	w19, #-0x1              // =-1
    5f70: 1400002e     	b	0x6028 <.text+0x2028>
    5f74: 90ffffe1     	adrp	x1, 0x1000
    5f78: 90ffffe2     	adrp	x2, 0x1000
    5f7c: 91340821     	add	x1, x1, #0xd02
    5f80: 91247042     	add	x2, x2, #0x91c
    5f84: 528000c0     	mov	w0, #0x6                // =6
    5f88: aa1503e3     	mov	x3, x21
    5f8c: 2a1403e4     	mov	w4, w20
    5f90: 94000578     	bl	0x7570 <__android_log_print@plt>
    5f94: 12800013     	mov	w19, #-0x1              // =-1
    5f98: 14000024     	b	0x6028 <.text+0x2028>
    5f9c: b9401ec8     	ldr	w8, [x22, #0x1c]
    5fa0: 7100511f     	cmp	w8, #0x14
    5fa4: 54000401     	b.ne	0x6024 <.text+0x2024>
    5fa8: f94002c1     	ldr	x1, [x22]
    5fac: b9400ac4     	ldr	w4, [x22, #0x8]
    5fb0: eb15003f     	cmp	x1, x21
    5fb4: 54000088     	b.hi	0x5fc4 <.text+0x1fc4>
    5fb8: 8b040028     	add	x8, x1, x4
    5fbc: eb15011f     	cmp	x8, x21
    5fc0: 54000328     	b.hi	0x6024 <.text+0x2024>
    5fc4: 6b14009f     	cmp	w4, w20
    5fc8: 54000202     	b.hs	0x6008 <.text+0x2008>
    5fcc: 90ffffe1     	adrp	x1, 0x1000
    5fd0: 90ffffe2     	adrp	x2, 0x1000
    5fd4: 91340821     	add	x1, x1, #0xd02
    5fd8: 9138bc42     	add	x2, x2, #0xe2f
    5fdc: 528000c0     	mov	w0, #0x6                // =6
    5fe0: 2a1403e3     	mov	w3, w20
    5fe4: 94000563     	bl	0x7570 <__android_log_print@plt>
    5fe8: 12800013     	mov	w19, #-0x1              // =-1
    5fec: 1400000f     	b	0x6028 <.text+0x2028>
    5ff0: 90ffffe2     	adrp	x2, 0x1000
    5ff4: 91255442     	add	x2, x2, #0x955
    5ff8: 528000c0     	mov	w0, #0x6                // =6
    5ffc: 2a1303e3     	mov	w3, w19
    6000: 9400055c     	bl	0x7570 <__android_log_print@plt>
    6004: 14000009     	b	0x6028 <.text+0x2028>
    6008: 2a1403e2     	mov	w2, w20
    600c: aa1503e0     	mov	x0, x21
    6010: 9400057c     	bl	0x7600 <memcpy@plt>
    6014: f94002c0     	ldr	x0, [x22]
    6018: b9400ac2     	ldr	w2, [x22, #0x8]
    601c: 2a1f03e1     	mov	w1, wzr
    6020: 94000570     	bl	0x75e0 <memset@plt>
    6024: 2a1f03f3     	mov	w19, wzr
    6028: 2a1303e0     	mov	w0, w19
    602c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    6030: a94157f6     	ldp	x22, x21, [sp, #0x10]
    6034: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    6038: d50323bf     	autiasp
    603c: d65f03c0     	ret
    6040: d503233f     	paciasp
    6044: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    6048: f9000bf3     	str	x19, [sp, #0x10]
    604c: 910003fd     	mov	x29, sp
    6050: b4000220     	cbz	x0, 0x6094 <.text+0x2094>
    6054: 2a0203e4     	mov	w4, w2
    6058: aa0103e3     	mov	x3, x1
    605c: b40000c1     	cbz	x1, 0x6074 <.text+0x2074>
    6060: 340000a4     	cbz	w4, 0x6074 <.text+0x2074>
    6064: b9400808     	ldr	w8, [x0, #0x8]
    6068: aa0003f3     	mov	x19, x0
    606c: 6b04011f     	cmp	w8, w4
    6070: 54000222     	b.hs	0x60b4 <.text+0x20b4>
    6074: f0ffffc1     	adrp	x1, 0x1000
    6078: 90ffffe2     	adrp	x2, 0x2000
    607c: 91340821     	add	x1, x1, #0xd02
    6080: 91186442     	add	x2, x2, #0x619
    6084: 528000c0     	mov	w0, #0x6                // =6
    6088: 9400053a     	bl	0x7570 <__android_log_print@plt>
    608c: 12800013     	mov	w19, #-0x1              // =-1
    6090: 14000025     	b	0x6124 <.text+0x2124>
    6094: f0ffffc1     	adrp	x1, 0x1000
    6098: f0ffffc2     	adrp	x2, 0x1000
    609c: 91340821     	add	x1, x1, #0xd02
    60a0: 911a8442     	add	x2, x2, #0x6a1
    60a4: 528000c0     	mov	w0, #0x6                // =6
    60a8: 94000532     	bl	0x7570 <__android_log_print@plt>
    60ac: 12800013     	mov	w19, #-0x1              // =-1
    60b0: 1400001d     	b	0x6124 <.text+0x2124>
    60b4: f9400260     	ldr	x0, [x19]
    60b8: eb03001f     	cmp	x0, x3
    60bc: 54000088     	b.hi	0x60cc <.text+0x20cc>
    60c0: 8b080008     	add	x8, x0, x8
    60c4: eb03011f     	cmp	x8, x3
    60c8: 54000088     	b.hi	0x60d8 <.text+0x20d8>
    60cc: 2a0403e2     	mov	w2, w4
    60d0: aa0303e1     	mov	x1, x3
    60d4: 9400054b     	bl	0x7600 <memcpy@plt>
    60d8: b9401e68     	ldr	w8, [x19, #0x1c]
    60dc: 71004d1f     	cmp	w8, #0x13
    60e0: 54000061     	b.ne	0x60ec <.text+0x20ec>
    60e4: f9400268     	ldr	x8, [x19]
    60e8: b900011f     	str	wzr, [x8]
    60ec: b9401260     	ldr	w0, [x19, #0x10]
    60f0: 5292e0c1     	mov	w1, #0x9706             // =38662
    60f4: 9400052f     	bl	0x75b0 <ioctl@plt>
    60f8: 2a0003f3     	mov	w19, w0
    60fc: 34000140     	cbz	w0, 0x6124 <.text+0x2124>
    6100: 9400053c     	bl	0x75f0 <__errno@plt>
    6104: b9400004     	ldr	w4, [x0]
    6108: f0ffffc1     	adrp	x1, 0x1000
    610c: f0ffffc2     	adrp	x2, 0x1000
    6110: 91340821     	add	x1, x1, #0xd02
    6114: 911b8c42     	add	x2, x2, #0x6e3
    6118: 528000c0     	mov	w0, #0x6                // =6
    611c: 2a1303e3     	mov	w3, w19
    6120: 94000514     	bl	0x7570 <__android_log_print@plt>
    6124: 2a1303e0     	mov	w0, w19
    6128: f9400bf3     	ldr	x19, [sp, #0x10]
    612c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    6130: d50323bf     	autiasp
    6134: d65f03c0     	ret
    6138: d503233f     	paciasp
    613c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    6140: f9000bf3     	str	x19, [sp, #0x10]
    6144: 910003fd     	mov	x29, sp
    6148: b4000240     	cbz	x0, 0x6190 <.text+0x2190>
    614c: b9401000     	ldr	w0, [x0, #0x10]
    6150: 7200003f     	tst	w1, #0x1
    6154: 5292e168     	mov	w8, #0x970b             // =38667
    6158: 1a881501     	cinc	w1, w8, eq
    615c: 94000515     	bl	0x75b0 <ioctl@plt>
    6160: 2a0003f3     	mov	w19, w0
    6164: 34000240     	cbz	w0, 0x61ac <.text+0x21ac>
    6168: 94000522     	bl	0x75f0 <__errno@plt>
    616c: b9400004     	ldr	w4, [x0]
    6170: f0ffffc1     	adrp	x1, 0x1000
    6174: f0ffffc2     	adrp	x2, 0x1000
    6178: 91340821     	add	x1, x1, #0xd02
    617c: 913c1c42     	add	x2, x2, #0xf07
    6180: 528000c0     	mov	w0, #0x6                // =6
    6184: 2a1303e3     	mov	w3, w19
    6188: 940004fa     	bl	0x7570 <__android_log_print@plt>
    618c: 14000008     	b	0x61ac <.text+0x21ac>
    6190: f0ffffc1     	adrp	x1, 0x1000
    6194: f0ffffc2     	adrp	x2, 0x1000
    6198: 91340821     	add	x1, x1, #0xd02
    619c: 911a8442     	add	x2, x2, #0x6a1
    61a0: 528000c0     	mov	w0, #0x6                // =6
    61a4: 940004f3     	bl	0x7570 <__android_log_print@plt>
    61a8: 12800013     	mov	w19, #-0x1              // =-1
    61ac: 2a1303e0     	mov	w0, w19
    61b0: f9400bf3     	ldr	x19, [sp, #0x10]
    61b4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    61b8: d50323bf     	autiasp
    61bc: d65f03c0     	ret
    61c0: d503233f     	paciasp
    61c4: d101c3ff     	sub	sp, sp, #0x70
    61c8: a9037bfd     	stp	x29, x30, [sp, #0x30]
    61cc: f90023f7     	str	x23, [sp, #0x40]
    61d0: a90557f6     	stp	x22, x21, [sp, #0x50]
    61d4: a9064ff4     	stp	x20, x19, [sp, #0x60]
    61d8: 9100c3fd     	add	x29, sp, #0x30
    61dc: d53bd057     	mrs	x23, TPIDR_EL0
    61e0: f94016e8     	ldr	x8, [x23, #0x28]
    61e4: 6f00e400     	movi	v0.2d, #0000000000000000
    61e8: f81f83a8     	stur	x8, [x29, #-0x8]
    61ec: ad0003e0     	stp	q0, q0, [sp]
    61f0: f90013ff     	str	xzr, [sp, #0x20]
    61f4: b90003e5     	str	w5, [sp]
    61f8: b90013e2     	str	w2, [sp, #0x10]
    61fc: b90023e4     	str	w4, [sp, #0x20]
    6200: b40004e0     	cbz	x0, 0x629c <.text+0x229c>
    6204: aa0003f5     	mov	x21, x0
    6208: f9400000     	ldr	x0, [x0]
    620c: 2a0203f6     	mov	w22, w2
    6210: 2a0203e2     	mov	w2, w2
    6214: 2a0403f4     	mov	w20, w4
    6218: aa0303f3     	mov	x19, x3
    621c: f90007e0     	str	x0, [sp, #0x8]
    6220: 940004f8     	bl	0x7600 <memcpy@plt>
    6224: 720016df     	tst	w22, #0x3f
    6228: 54000100     	b.eq	0x6248 <.text+0x2248>
    622c: b9401ea8     	ldr	w8, [x21, #0x1c]
    6230: 7100511f     	cmp	w8, #0x14
    6234: 540000a1     	b.ne	0x6248 <.text+0x2248>
    6238: 3100fec8     	adds	w8, w22, #0x3f
    623c: 54000ae2     	b.hs	0x6398 <.text+0x2398>
    6240: 121a6516     	and	w22, w8, #0xffffffc0
    6244: b90013f6     	str	w22, [sp, #0x10]
    6248: 7200169f     	tst	w20, #0x3f
    624c: 54000100     	b.eq	0x626c <.text+0x226c>
    6250: b9401ea8     	ldr	w8, [x21, #0x1c]
    6254: 7100511f     	cmp	w8, #0x14
    6258: 540000a1     	b.ne	0x626c <.text+0x226c>
    625c: 3100fe88     	adds	w8, w20, #0x3f
    6260: 540009c2     	b.hs	0x6398 <.text+0x2398>
    6264: 121a6508     	and	w8, w8, #0xffffffc0
    6268: b90023e8     	str	w8, [sp, #0x20]
    626c: b9400aa4     	ldr	w4, [x21, #0x8]
    6270: 6b0402df     	cmp	w22, w4
    6274: 54000249     	b.ls	0x62bc <.text+0x22bc>
    6278: f0ffffc1     	adrp	x1, 0x1000
    627c: f0ffffc2     	adrp	x2, 0x1000
    6280: 91340821     	add	x1, x1, #0xd02
    6284: 9110d442     	add	x2, x2, #0x435
    6288: 528000c0     	mov	w0, #0x6                // =6
    628c: 2a1603e3     	mov	w3, w22
    6290: 940004b8     	bl	0x7570 <__android_log_print@plt>
    6294: 2a1f03f6     	mov	w22, wzr
    6298: 14000034     	b	0x6368 <.text+0x2368>
    629c: f0ffffc1     	adrp	x1, 0x1000
    62a0: 90ffffe2     	adrp	x2, 0x2000
    62a4: 91340821     	add	x1, x1, #0xd02
    62a8: 9114b042     	add	x2, x2, #0x52c
    62ac: 528000c0     	mov	w0, #0x6                // =6
    62b0: 940004b0     	bl	0x7570 <__android_log_print@plt>
    62b4: 12800016     	mov	w22, #-0x1              // =-1
    62b8: 1400002c     	b	0x6368 <.text+0x2368>
    62bc: f94002a8     	ldr	x8, [x21]
    62c0: 5292e201     	mov	w1, #0x9710             // =38672
    62c4: 910003e2     	mov	x2, sp
    62c8: 72b80501     	movk	w1, #0xc028, lsl #16
    62cc: 8b364108     	add	x8, x8, w22, uxtw
    62d0: f9000fe8     	str	x8, [sp, #0x18]
    62d4: b94012a0     	ldr	w0, [x21, #0x10]
    62d8: 940004b6     	bl	0x75b0 <ioctl@plt>
    62dc: 2a0003f6     	mov	w22, w0
    62e0: b4000313     	cbz	x19, 0x6340 <.text+0x2340>
    62e4: b94013e8     	ldr	w8, [sp, #0x10]
    62e8: b94023e3     	ldr	w3, [sp, #0x20]
    62ec: 2b08007f     	cmn	w3, w8
    62f0: 54000063     	b.lo	0x62fc <.text+0x22fc>
    62f4: b9400aa9     	ldr	w9, [x21, #0x8]
    62f8: 14000006     	b	0x6310 <.text+0x2310>
    62fc: 2b03010a     	adds	w10, w8, w3
    6300: 540004c2     	b.hs	0x6398 <.text+0x2398>
    6304: b9400aa9     	ldr	w9, [x21, #0x8]
    6308: 6b09015f     	cmp	w10, w9
    630c: 54000129     	b.ls	0x6330 <.text+0x2330>
    6310: 6b080124     	subs	w4, w9, w8
    6314: 54000463     	b.lo	0x63a0 <.text+0x23a0>
    6318: f0ffffc1     	adrp	x1, 0x1000
    631c: f0ffffc2     	adrp	x2, 0x1000
    6320: 91340821     	add	x1, x1, #0xd02
    6324: 913d6442     	add	x2, x2, #0xf59
    6328: 528000c0     	mov	w0, #0x6                // =6
    632c: 1400000e     	b	0x6364 <.text+0x2364>
    6330: f9400fe1     	ldr	x1, [sp, #0x18]
    6334: 2a1403e2     	mov	w2, w20
    6338: aa1303e0     	mov	x0, x19
    633c: 940004b1     	bl	0x7600 <memcpy@plt>
    6340: 34000156     	cbz	w22, 0x6368 <.text+0x2368>
    6344: 940004ab     	bl	0x75f0 <__errno@plt>
    6348: b9400004     	ldr	w4, [x0]
    634c: f0ffffc1     	adrp	x1, 0x1000
    6350: 90ffffe2     	adrp	x2, 0x2000
    6354: 91340821     	add	x1, x1, #0xd02
    6358: 911bf442     	add	x2, x2, #0x6fd
    635c: 528000c0     	mov	w0, #0x6                // =6
    6360: 2a1603e3     	mov	w3, w22
    6364: 94000483     	bl	0x7570 <__android_log_print@plt>
    6368: f94016e8     	ldr	x8, [x23, #0x28]
    636c: f85f83a9     	ldur	x9, [x29, #-0x8]
    6370: eb09011f     	cmp	x8, x9
    6374: 540001a1     	b.ne	0x63a8 <.text+0x23a8>
    6378: 2a1603e0     	mov	w0, w22
    637c: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    6380: a94557f6     	ldp	x22, x21, [sp, #0x50]
    6384: f94023f7     	ldr	x23, [sp, #0x40]
    6388: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    638c: 9101c3ff     	add	sp, sp, #0x70
    6390: d50323bf     	autiasp
    6394: d65f03c0     	ret
    6398: 2a1f03e0     	mov	w0, wzr
    639c: 94000471     	bl	0x7560 <abort@plt>
    63a0: 528002a0     	mov	w0, #0x15               // =21
    63a4: 9400046f     	bl	0x7560 <abort@plt>
    63a8: 940004a2     	bl	0x7630 <__stack_chk_fail@plt>
    63ac: d503233f     	paciasp
    63b0: d10183ff     	sub	sp, sp, #0x60
    63b4: a9027bfd     	stp	x29, x30, [sp, #0x20]
    63b8: a9035ff8     	stp	x24, x23, [sp, #0x30]
    63bc: a90457f6     	stp	x22, x21, [sp, #0x40]
    63c0: a9054ff4     	stp	x20, x19, [sp, #0x50]
    63c4: 910083fd     	add	x29, sp, #0x20
    63c8: d53bd058     	mrs	x24, TPIDR_EL0
    63cc: f9401708     	ldr	x8, [x24, #0x28]
    63d0: 2a0403f3     	mov	w19, w4
    63d4: 2a0303f5     	mov	w21, w3
    63d8: aa0203f4     	mov	x20, x2
    63dc: 2a0103f7     	mov	w23, w1
    63e0: aa0003f6     	mov	x22, x0
    63e4: 710c009f     	cmp	w4, #0x300
    63e8: f81f83a8     	stur	x8, [x29, #-0x8]
    63ec: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    63f0: 5400014c     	b.gt	0x6418 <.text+0x2418>
    63f4: 7104227f     	cmp	w19, #0x108
    63f8: 5400020d     	b.le	0x6438 <.text+0x2438>
    63fc: 71080a7f     	cmp	w19, #0x202
    6400: 5400050c     	b.gt	0x64a0 <.text+0x24a0>
    6404: 7104267f     	cmp	w19, #0x109
    6408: 54000640     	b.eq	0x64d0 <.text+0x24d0>
    640c: 7104427f     	cmp	w19, #0x110
    6410: 54000500     	b.eq	0x64b0 <.text+0x24b0>
    6414: 1400001b     	b	0x6480 <.text+0x2480>
    6418: 71100e7f     	cmp	w19, #0x403
    641c: 5400026c     	b.gt	0x6468 <.text+0x2468>
    6420: 510c0668     	sub	w8, w19, #0x301
    6424: 7100091f     	cmp	w8, #0x2
    6428: 54000443     	b.lo	0x64b0 <.text+0x24b0>
    642c: 71100e7f     	cmp	w19, #0x403
    6430: 54000500     	b.eq	0x64d0 <.text+0x24d0>
    6434: 14000013     	b	0x6480 <.text+0x2480>
    6438: 71003e7f     	cmp	w19, #0xf
    643c: 540004a0     	b.eq	0x64d0 <.text+0x24d0>
    6440: 7100427f     	cmp	w19, #0x10
    6444: 540007a0     	b.eq	0x6538 <.text+0x2538>
    6448: 71006e7f     	cmp	w19, #0x1b
    644c: 540001a1     	b.ne	0x6480 <.text+0x2480>
    6450: b4000f74     	cbz	x20, 0x663c <.text+0x263c>
    6454: 34000f55     	cbz	w21, 0x663c <.text+0x263c>
    6458: 910033f6     	add	x22, sp, #0xc
    645c: 52800097     	mov	w23, #0x4               // =4
    6460: 2a1503e6     	mov	w6, w21
    6464: 1400003a     	b	0x654c <.text+0x254c>
    6468: 71140a7f     	cmp	w19, #0x502
    646c: 54000220     	b.eq	0x64b0 <.text+0x24b0>
    6470: 7114067f     	cmp	w19, #0x501
    6474: 540002e0     	b.eq	0x64d0 <.text+0x24d0>
    6478: 7110127f     	cmp	w19, #0x404
    647c: 540001a0     	b.eq	0x64b0 <.text+0x24b0>
    6480: f0ffffc1     	adrp	x1, 0x1000
    6484: 90ffffe2     	adrp	x2, 0x2000
    6488: 91340821     	add	x1, x1, #0xd02
    648c: 91151042     	add	x2, x2, #0x544
    6490: 528000c0     	mov	w0, #0x6                // =6
    6494: 2a1303e3     	mov	w3, w19
    6498: 94000436     	bl	0x7570 <__android_log_print@plt>
    649c: 1400003b     	b	0x6588 <.text+0x2588>
    64a0: 71080e7f     	cmp	w19, #0x203
    64a4: 54000160     	b.eq	0x64d0 <.text+0x24d0>
    64a8: 7108127f     	cmp	w19, #0x204
    64ac: 54fffea1     	b.ne	0x6480 <.text+0x2480>
    64b0: b40001d6     	cbz	x22, 0x64e8 <.text+0x24e8>
    64b4: 340001b7     	cbz	w23, 0x64e8 <.text+0x24e8>
    64b8: b4000194     	cbz	x20, 0x64e8 <.text+0x24e8>
    64bc: 34000175     	cbz	w21, 0x64e8 <.text+0x24e8>
    64c0: 2b1502e6     	adds	w6, w23, w21
    64c4: 54000443     	b.lo	0x654c <.text+0x254c>
    64c8: 2a1f03e0     	mov	w0, wzr
    64cc: 94000425     	bl	0x7560 <abort@plt>
    64d0: b4000236     	cbz	x22, 0x6514 <.text+0x2514>
    64d4: 34000217     	cbz	w23, 0x6514 <.text+0x2514>
    64d8: 910023f4     	add	x20, sp, #0x8
    64dc: 52800095     	mov	w21, #0x4               // =4
    64e0: 2a1703e6     	mov	w6, w23
    64e4: 1400001a     	b	0x654c <.text+0x254c>
    64e8: f0ffffc1     	adrp	x1, 0x1000
    64ec: f0ffffc2     	adrp	x2, 0x1000
    64f0: 91340821     	add	x1, x1, #0xd02
    64f4: 911e2842     	add	x2, x2, #0x78a
    64f8: 528000c0     	mov	w0, #0x6                // =6
    64fc: aa1603e3     	mov	x3, x22
    6500: aa1403e4     	mov	x4, x20
    6504: 2a1703e5     	mov	w5, w23
    6508: 2a1503e6     	mov	w6, w21
    650c: 94000419     	bl	0x7570 <__android_log_print@plt>
    6510: 1400001e     	b	0x6588 <.text+0x2588>
    6514: f0ffffc1     	adrp	x1, 0x1000
    6518: f0ffffc2     	adrp	x2, 0x1000
    651c: 91340821     	add	x1, x1, #0xd02
    6520: 91395442     	add	x2, x2, #0xe55
    6524: 528000c0     	mov	w0, #0x6                // =6
    6528: aa1603e3     	mov	x3, x22
    652c: 2a1703e4     	mov	w4, w23
    6530: 94000410     	bl	0x7570 <__android_log_print@plt>
    6534: 14000015     	b	0x6588 <.text+0x2588>
    6538: 910033f6     	add	x22, sp, #0xc
    653c: 910023f4     	add	x20, sp, #0x8
    6540: 52800097     	mov	w23, #0x4               // =4
    6544: 52800095     	mov	w21, #0x4               // =4
    6548: 52800086     	mov	w6, #0x4                // =4
    654c: 910043e0     	add	x0, sp, #0x10
    6550: 52800027     	mov	w7, #0x1                // =1
    6554: 2a1f03e1     	mov	w1, wzr
    6558: aa1f03e2     	mov	x2, xzr
    655c: aa1f03e3     	mov	x3, xzr
    6560: aa1f03e4     	mov	x4, xzr
    6564: 2a1f03e5     	mov	w5, wzr
    6568: 9400047a     	bl	0x7750 <__QSEECom_get_handle@plt>
    656c: 34000380     	cbz	w0, 0x65dc <.text+0x25dc>
    6570: f0ffffc1     	adrp	x1, 0x1000
    6574: 90ffffe2     	adrp	x2, 0x2000
    6578: 91340821     	add	x1, x1, #0xd02
    657c: 910b5842     	add	x2, x2, #0x2d6
    6580: 528000c0     	mov	w0, #0x6                // =6
    6584: 940003fb     	bl	0x7570 <__android_log_print@plt>
    6588: 12800013     	mov	w19, #-0x1              // =-1
    658c: f9400be0     	ldr	x0, [sp, #0x10]
    6590: b40000e0     	cbz	x0, 0x65ac <.text+0x25ac>
    6594: b9401008     	ldr	w8, [x0, #0x10]
    6598: 34000088     	cbz	w8, 0x65a8 <.text+0x25a8>
    659c: 2a0803e0     	mov	w0, w8
    65a0: 9400040c     	bl	0x75d0 <close@plt>
    65a4: f9400be0     	ldr	x0, [sp, #0x10]
    65a8: 940003f6     	bl	0x7580 <free@plt>
    65ac: f9401708     	ldr	x8, [x24, #0x28]
    65b0: f85f83a9     	ldur	x9, [x29, #-0x8]
    65b4: eb09011f     	cmp	x8, x9
    65b8: 54000521     	b.ne	0x665c <.text+0x265c>
    65bc: 2a1303e0     	mov	w0, w19
    65c0: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    65c4: a94457f6     	ldp	x22, x21, [sp, #0x40]
    65c8: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    65cc: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    65d0: 910183ff     	add	sp, sp, #0x60
    65d4: d50323bf     	autiasp
    65d8: d65f03c0     	ret
    65dc: f9400be0     	ldr	x0, [sp, #0x10]
    65e0: aa1603e1     	mov	x1, x22
    65e4: 2a1703e2     	mov	w2, w23
    65e8: aa1403e3     	mov	x3, x20
    65ec: 2a1503e4     	mov	w4, w21
    65f0: 2a1303e5     	mov	w5, w19
    65f4: 94000463     	bl	0x7780 <__QSEECom_issue_send_service_cmd@plt>
    65f8: f0ffffc8     	adrp	x8, 0x1000
    65fc: f0ffffc9     	adrp	x9, 0x1000
    6600: 91299d08     	add	x8, x8, #0xa67
    6604: 911ca129     	add	x9, x9, #0x728
    6608: 7100001f     	cmp	w0, #0x0
    660c: f0ffffc1     	adrp	x1, 0x1000
    6610: 2a0003f3     	mov	w19, w0
    6614: 9a880122     	csel	x2, x9, x8, eq
    6618: 91340821     	add	x1, x1, #0xd02
    661c: 52800060     	mov	w0, #0x3                // =3
    6620: 940003d4     	bl	0x7570 <__android_log_print@plt>
    6624: 910043e0     	add	x0, sp, #0x10
    6628: 2a1f03e1     	mov	w1, wzr
    662c: 9400044d     	bl	0x7760 <__QSEECom_dealloc_memory@plt>
    6630: f9400be0     	ldr	x0, [sp, #0x10]
    6634: b5fffb00     	cbnz	x0, 0x6594 <.text+0x2594>
    6638: 17ffffdd     	b	0x65ac <.text+0x25ac>
    663c: f0ffffc1     	adrp	x1, 0x1000
    6640: f0ffffc2     	adrp	x2, 0x1000
    6644: 91340821     	add	x1, x1, #0xd02
    6648: 913e2842     	add	x2, x2, #0xf8a
    664c: 528000c0     	mov	w0, #0x6                // =6
    6650: aa1403e3     	mov	x3, x20
    6654: 2a1503e4     	mov	w4, w21
    6658: 17ffffb6     	b	0x6530 <.text+0x2530>
    665c: 940003f5     	bl	0x7630 <__stack_chk_fail@plt>
    6660: d503233f     	paciasp
    6664: d101c3ff     	sub	sp, sp, #0x70
    6668: a9037bfd     	stp	x29, x30, [sp, #0x30]
    666c: f90023f7     	str	x23, [sp, #0x40]
    6670: a90557f6     	stp	x22, x21, [sp, #0x50]
    6674: a9064ff4     	stp	x20, x19, [sp, #0x60]
    6678: 9100c3fd     	add	x29, sp, #0x30
    667c: d53bd057     	mrs	x23, TPIDR_EL0
    6680: f94016e8     	ldr	x8, [x23, #0x28]
    6684: 51000409     	sub	w9, w0, #0x1
    6688: 2a0003f3     	mov	w19, w0
    668c: 6f00e400     	movi	v0.2d, #0000000000000000
    6690: 7100113f     	cmp	w9, #0x4
    6694: f81f83a8     	stur	x8, [x29, #-0x8]
    6698: ad0003e0     	stp	q0, q0, [sp]
    669c: 54000143     	b.lo	0x66c4 <.text+0x26c4>
    66a0: f0ffffc1     	adrp	x1, 0x1000
    66a4: f0ffffc2     	adrp	x2, 0x1000
    66a8: 91340821     	add	x1, x1, #0xd02
    66ac: 9118f042     	add	x2, x2, #0x63c
    66b0: 528000c0     	mov	w0, #0x6                // =6
    66b4: 2a1303e3     	mov	w3, w19
    66b8: 940003ae     	bl	0x7570 <__android_log_print@plt>
    66bc: 128000d3     	mov	w19, #-0x7              // =-7
    66c0: 1400003a     	b	0x67a8 <.text+0x27a8>
    66c4: 90ffffe0     	adrp	x0, 0x2000
    66c8: aa0103f5     	mov	x21, x1
    66cc: 911a5000     	add	x0, x0, #0x694
    66d0: 52800041     	mov	w1, #0x2                // =2
    66d4: 940003b3     	bl	0x75a0 <__open_2@plt>
    66d8: 37f800c0     	tbnz	w0, #0x1f, 0x66f0 <.text+0x26f0>
    66dc: 2a0003f4     	mov	w20, w0
    66e0: b4000195     	cbz	x21, 0x6710 <.text+0x2710>
    66e4: ad4002a1     	ldp	q1, q0, [x21]
    66e8: ad0003e1     	stp	q1, q0, [sp]
    66ec: 1400000b     	b	0x6718 <.text+0x2718>
    66f0: f0ffffc1     	adrp	x1, 0x1000
    66f4: f0ffffc2     	adrp	x2, 0x1000
    66f8: 91340821     	add	x1, x1, #0xd02
    66fc: 91343442     	add	x2, x2, #0xd0d
    6700: 528000c0     	mov	w0, #0x6                // =6
    6704: 9400039b     	bl	0x7570 <__android_log_print@plt>
    6708: 128000d3     	mov	w19, #-0x7              // =-7
    670c: 14000027     	b	0x67a8 <.text+0x27a8>
    6710: 6f00e400     	movi	v0.2d, #0000000000000000
    6714: ad0003e0     	stp	q0, q0, [sp]
    6718: 5292e221     	mov	w1, #0x9711             // =38673
    671c: 910003e2     	mov	x2, sp
    6720: 72b80481     	movk	w1, #0xc024, lsl #16
    6724: 2a1403e0     	mov	w0, w20
    6728: b90023f3     	str	w19, [sp, #0x20]
    672c: 940003a1     	bl	0x75b0 <ioctl@plt>
    6730: 34000260     	cbz	w0, 0x677c <.text+0x277c>
    6734: 2a0003f5     	mov	w21, w0
    6738: 940003ae     	bl	0x75f0 <__errno@plt>
    673c: b9400005     	ldr	w5, [x0]
    6740: f0ffffc1     	adrp	x1, 0x1000
    6744: f0ffffc2     	adrp	x2, 0x1000
    6748: aa0003f6     	mov	x22, x0
    674c: 91340821     	add	x1, x1, #0xd02
    6750: 911fa442     	add	x2, x2, #0x7e9
    6754: 528000c0     	mov	w0, #0x6                // =6
    6758: 2a1303e3     	mov	w3, w19
    675c: 2a1503e4     	mov	w4, w21
    6760: 94000384     	bl	0x7570 <__android_log_print@plt>
    6764: b94002c8     	ldr	w8, [x22]
    6768: 128000c9     	mov	w9, #-0x7               // =-7
    676c: 7100891f     	cmp	w8, #0x22
    6770: 12800128     	mov	w8, #-0xa               // =-10
    6774: 1a890113     	csel	w19, w8, w9, eq
    6778: 1400000a     	b	0x67a0 <.text+0x27a0>
    677c: f0ffffc1     	adrp	x1, 0x1000
    6780: 90ffffe2     	adrp	x2, 0x2000
    6784: 91340821     	add	x1, x1, #0xd02
    6788: 91081c42     	add	x2, x2, #0x207
    678c: 528000c0     	mov	w0, #0x6                // =6
    6790: 2a1303e3     	mov	w3, w19
    6794: 2a1f03e4     	mov	w4, wzr
    6798: 94000376     	bl	0x7570 <__android_log_print@plt>
    679c: 2a1f03f3     	mov	w19, wzr
    67a0: 2a1403e0     	mov	w0, w20
    67a4: 9400038b     	bl	0x75d0 <close@plt>
    67a8: f94016e8     	ldr	x8, [x23, #0x28]
    67ac: f85f83a9     	ldur	x9, [x29, #-0x8]
    67b0: eb09011f     	cmp	x8, x9
    67b4: 54000121     	b.ne	0x67d8 <.text+0x27d8>
    67b8: 2a1303e0     	mov	w0, w19
    67bc: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    67c0: a94557f6     	ldp	x22, x21, [sp, #0x50]
    67c4: f94023f7     	ldr	x23, [sp, #0x40]
    67c8: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    67cc: 9101c3ff     	add	sp, sp, #0x70
    67d0: d50323bf     	autiasp
    67d4: d65f03c0     	ret
    67d8: 94000396     	bl	0x7630 <__stack_chk_fail@plt>
    67dc: d503233f     	paciasp
    67e0: d10103ff     	sub	sp, sp, #0x40
    67e4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    67e8: a90257f6     	stp	x22, x21, [sp, #0x20]
    67ec: a9034ff4     	stp	x20, x19, [sp, #0x30]
    67f0: 910043fd     	add	x29, sp, #0x10
    67f4: d53bd056     	mrs	x22, TPIDR_EL0
    67f8: f94016c8     	ldr	x8, [x22, #0x28]
    67fc: 51000409     	sub	w9, w0, #0x1
    6800: 2a0003f3     	mov	w19, w0
    6804: 7100113f     	cmp	w9, #0x4
    6808: f90007e8     	str	x8, [sp, #0x8]
    680c: 54000123     	b.lo	0x6830 <.text+0x2830>
    6810: f0ffffc1     	adrp	x1, 0x1000
    6814: f0ffffc2     	adrp	x2, 0x1000
    6818: 91340821     	add	x1, x1, #0xd02
    681c: 9118f042     	add	x2, x2, #0x63c
    6820: 528000c0     	mov	w0, #0x6                // =6
    6824: 2a1303e3     	mov	w3, w19
    6828: 94000352     	bl	0x7570 <__android_log_print@plt>
    682c: 14000017     	b	0x6888 <.text+0x2888>
    6830: 90ffffe0     	adrp	x0, 0x2000
    6834: 2a0103f4     	mov	w20, w1
    6838: 911a5000     	add	x0, x0, #0x694
    683c: 52800041     	mov	w1, #0x2                // =2
    6840: 94000358     	bl	0x75a0 <__open_2@plt>
    6844: 37f80160     	tbnz	w0, #0x1f, 0x6870 <.text+0x2870>
    6848: 5292e241     	mov	w1, #0x9712             // =38674
    684c: 910003e2     	mov	x2, sp
    6850: 72b80101     	movk	w1, #0xc008, lsl #16
    6854: 2a0003f5     	mov	w21, w0
    6858: 290053f3     	stp	w19, w20, [sp]
    685c: 94000355     	bl	0x75b0 <ioctl@plt>
    6860: 2a0003f3     	mov	w19, w0
    6864: 2a1503e0     	mov	w0, w21
    6868: 9400035a     	bl	0x75d0 <close@plt>
    686c: 14000008     	b	0x688c <.text+0x288c>
    6870: f0ffffc1     	adrp	x1, 0x1000
    6874: f0ffffc2     	adrp	x2, 0x1000
    6878: 91340821     	add	x1, x1, #0xd02
    687c: 91343442     	add	x2, x2, #0xd0d
    6880: 528000c0     	mov	w0, #0x6                // =6
    6884: 9400033b     	bl	0x7570 <__android_log_print@plt>
    6888: 12800013     	mov	w19, #-0x1              // =-1
    688c: f94016c8     	ldr	x8, [x22, #0x28]
    6890: f94007e9     	ldr	x9, [sp, #0x8]
    6894: eb09011f     	cmp	x8, x9
    6898: 54000101     	b.ne	0x68b8 <.text+0x28b8>
    689c: 2a1303e0     	mov	w0, w19
    68a0: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    68a4: a94257f6     	ldp	x22, x21, [sp, #0x20]
    68a8: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    68ac: 910103ff     	add	sp, sp, #0x40
    68b0: d50323bf     	autiasp
    68b4: d65f03c0     	ret
    68b8: 9400035e     	bl	0x7630 <__stack_chk_fail@plt>
    68bc: d503233f     	paciasp
    68c0: d10103ff     	sub	sp, sp, #0x40
    68c4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    68c8: a90257f6     	stp	x22, x21, [sp, #0x20]
    68cc: a9034ff4     	stp	x20, x19, [sp, #0x30]
    68d0: 910043fd     	add	x29, sp, #0x10
    68d4: d53bd056     	mrs	x22, TPIDR_EL0
    68d8: f94016c8     	ldr	x8, [x22, #0x28]
    68dc: 51000409     	sub	w9, w0, #0x1
    68e0: 2a0003f3     	mov	w19, w0
    68e4: 7100113f     	cmp	w9, #0x4
    68e8: f90007e8     	str	x8, [sp, #0x8]
    68ec: 54000123     	b.lo	0x6910 <.text+0x2910>
    68f0: f0ffffc1     	adrp	x1, 0x1000
    68f4: f0ffffc2     	adrp	x2, 0x1000
    68f8: 91340821     	add	x1, x1, #0xd02
    68fc: 9118f042     	add	x2, x2, #0x63c
    6900: 528000c0     	mov	w0, #0x6                // =6
    6904: 2a1303e3     	mov	w3, w19
    6908: 9400031a     	bl	0x7570 <__android_log_print@plt>
    690c: 14000021     	b	0x6990 <.text+0x2990>
    6910: 90ffffe0     	adrp	x0, 0x2000
    6914: 911a5000     	add	x0, x0, #0x694
    6918: 52800041     	mov	w1, #0x2                // =2
    691c: 94000321     	bl	0x75a0 <__open_2@plt>
    6920: 37f802c0     	tbnz	w0, #0x1f, 0x6978 <.text+0x2978>
    6924: 5292e241     	mov	w1, #0x9712             // =38674
    6928: 52800028     	mov	w8, #0x1                // =1
    692c: 910003e2     	mov	x2, sp
    6930: 72b80101     	movk	w1, #0xc008, lsl #16
    6934: 2a0003f5     	mov	w21, w0
    6938: 290023f3     	stp	w19, w8, [sp]
    693c: 9400031d     	bl	0x75b0 <ioctl@plt>
    6940: 2a0003f4     	mov	w20, w0
    6944: 2a1503e0     	mov	w0, w21
    6948: 94000322     	bl	0x75d0 <close@plt>
    694c: 35000254     	cbnz	w20, 0x6994 <.text+0x2994>
    6950: f0ffffc1     	adrp	x1, 0x1000
    6954: 90ffffe2     	adrp	x2, 0x2000
    6958: 91340821     	add	x1, x1, #0xd02
    695c: 91048c42     	add	x2, x2, #0x123
    6960: 528000c0     	mov	w0, #0x6                // =6
    6964: 2a1303e3     	mov	w3, w19
    6968: 2a1f03e4     	mov	w4, wzr
    696c: 94000301     	bl	0x7570 <__android_log_print@plt>
    6970: 2a1f03e0     	mov	w0, wzr
    6974: 14000013     	b	0x69c0 <.text+0x29c0>
    6978: f0ffffc1     	adrp	x1, 0x1000
    697c: f0ffffc2     	adrp	x2, 0x1000
    6980: 91340821     	add	x1, x1, #0xd02
    6984: 91343442     	add	x2, x2, #0xd0d
    6988: 528000c0     	mov	w0, #0x6                // =6
    698c: 940002f9     	bl	0x7570 <__android_log_print@plt>
    6990: 12800014     	mov	w20, #-0x1              // =-1
    6994: 94000317     	bl	0x75f0 <__errno@plt>
    6998: b9400005     	ldr	w5, [x0]
    699c: f0ffffc1     	adrp	x1, 0x1000
    69a0: 90ffffe2     	adrp	x2, 0x2000
    69a4: 91340821     	add	x1, x1, #0xd02
    69a8: 91158442     	add	x2, x2, #0x561
    69ac: 528000c0     	mov	w0, #0x6                // =6
    69b0: 2a1303e3     	mov	w3, w19
    69b4: 2a1403e4     	mov	w4, w20
    69b8: 940002ee     	bl	0x7570 <__android_log_print@plt>
    69bc: 128000e0     	mov	w0, #-0x8               // =-8
    69c0: f94016c8     	ldr	x8, [x22, #0x28]
    69c4: f94007e9     	ldr	x9, [sp, #0x8]
    69c8: eb09011f     	cmp	x8, x9
    69cc: 540000e1     	b.ne	0x69e8 <.text+0x29e8>
    69d0: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    69d4: a94257f6     	ldp	x22, x21, [sp, #0x20]
    69d8: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    69dc: 910103ff     	add	sp, sp, #0x40
    69e0: d50323bf     	autiasp
    69e4: d65f03c0     	ret
    69e8: 94000312     	bl	0x7630 <__stack_chk_fail@plt>
    69ec: d503233f     	paciasp
    69f0: d10103ff     	sub	sp, sp, #0x40
    69f4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    69f8: a90257f6     	stp	x22, x21, [sp, #0x20]
    69fc: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6a00: 910043fd     	add	x29, sp, #0x10
    6a04: d53bd056     	mrs	x22, TPIDR_EL0
    6a08: f94016c8     	ldr	x8, [x22, #0x28]
    6a0c: 51000409     	sub	w9, w0, #0x1
    6a10: 2a0003f3     	mov	w19, w0
    6a14: 7100113f     	cmp	w9, #0x4
    6a18: f90007e8     	str	x8, [sp, #0x8]
    6a1c: 54000123     	b.lo	0x6a40 <.text+0x2a40>
    6a20: f0ffffc1     	adrp	x1, 0x1000
    6a24: f0ffffc2     	adrp	x2, 0x1000
    6a28: 91340821     	add	x1, x1, #0xd02
    6a2c: 9118f042     	add	x2, x2, #0x63c
    6a30: 528000c0     	mov	w0, #0x6                // =6
    6a34: 2a1303e3     	mov	w3, w19
    6a38: 940002ce     	bl	0x7570 <__android_log_print@plt>
    6a3c: 14000020     	b	0x6abc <.text+0x2abc>
    6a40: 90ffffe0     	adrp	x0, 0x2000
    6a44: 911a5000     	add	x0, x0, #0x694
    6a48: 52800041     	mov	w1, #0x2                // =2
    6a4c: 940002d5     	bl	0x75a0 <__open_2@plt>
    6a50: 37f802a0     	tbnz	w0, #0x1f, 0x6aa4 <.text+0x2aa4>
    6a54: 5292e241     	mov	w1, #0x9712             // =38674
    6a58: 910003e2     	mov	x2, sp
    6a5c: 72b80101     	movk	w1, #0xc008, lsl #16
    6a60: 2a0003f5     	mov	w21, w0
    6a64: 29007ff3     	stp	w19, wzr, [sp]
    6a68: 940002d2     	bl	0x75b0 <ioctl@plt>
    6a6c: 2a0003f4     	mov	w20, w0
    6a70: 2a1503e0     	mov	w0, w21
    6a74: 940002d7     	bl	0x75d0 <close@plt>
    6a78: 35000254     	cbnz	w20, 0x6ac0 <.text+0x2ac0>
    6a7c: f0ffffc1     	adrp	x1, 0x1000
    6a80: 90ffffe2     	adrp	x2, 0x2000
    6a84: 91340821     	add	x1, x1, #0xd02
    6a88: 91048c42     	add	x2, x2, #0x123
    6a8c: 528000c0     	mov	w0, #0x6                // =6
    6a90: 2a1303e3     	mov	w3, w19
    6a94: 2a1f03e4     	mov	w4, wzr
    6a98: 940002b6     	bl	0x7570 <__android_log_print@plt>
    6a9c: 2a1f03e0     	mov	w0, wzr
    6aa0: 14000013     	b	0x6aec <.text+0x2aec>
    6aa4: f0ffffc1     	adrp	x1, 0x1000
    6aa8: f0ffffc2     	adrp	x2, 0x1000
    6aac: 91340821     	add	x1, x1, #0xd02
    6ab0: 91343442     	add	x2, x2, #0xd0d
    6ab4: 528000c0     	mov	w0, #0x6                // =6
    6ab8: 940002ae     	bl	0x7570 <__android_log_print@plt>
    6abc: 12800014     	mov	w20, #-0x1              // =-1
    6ac0: 940002cc     	bl	0x75f0 <__errno@plt>
    6ac4: b9400005     	ldr	w5, [x0]
    6ac8: f0ffffc1     	adrp	x1, 0x1000
    6acc: 90ffffe2     	adrp	x2, 0x2000
    6ad0: 91340821     	add	x1, x1, #0xd02
    6ad4: 91158442     	add	x2, x2, #0x561
    6ad8: 528000c0     	mov	w0, #0x6                // =6
    6adc: 2a1303e3     	mov	w3, w19
    6ae0: 2a1403e4     	mov	w4, w20
    6ae4: 940002a3     	bl	0x7570 <__android_log_print@plt>
    6ae8: 12800140     	mov	w0, #-0xb               // =-11
    6aec: f94016c8     	ldr	x8, [x22, #0x28]
    6af0: f94007e9     	ldr	x9, [sp, #0x8]
    6af4: eb09011f     	cmp	x8, x9
    6af8: 540000e1     	b.ne	0x6b14 <.text+0x2b14>
    6afc: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6b00: a94257f6     	ldp	x22, x21, [sp, #0x20]
    6b04: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6b08: 910103ff     	add	sp, sp, #0x40
    6b0c: d50323bf     	autiasp
    6b10: d65f03c0     	ret
    6b14: 940002c7     	bl	0x7630 <__stack_chk_fail@plt>
    6b18: d503233f     	paciasp
    6b1c: d10243ff     	sub	sp, sp, #0x90
    6b20: a9057bfd     	stp	x29, x30, [sp, #0x50]
    6b24: f90033f7     	str	x23, [sp, #0x60]
    6b28: a90757f6     	stp	x22, x21, [sp, #0x70]
    6b2c: a9084ff4     	stp	x20, x19, [sp, #0x80]
    6b30: 910143fd     	add	x29, sp, #0x50
    6b34: d53bd057     	mrs	x23, TPIDR_EL0
    6b38: f94016e8     	ldr	x8, [x23, #0x28]
    6b3c: 51000409     	sub	w9, w0, #0x1
    6b40: 2a0003f3     	mov	w19, w0
    6b44: 6f00e400     	movi	v0.2d, #0000000000000000
    6b48: 7100113f     	cmp	w9, #0x4
    6b4c: f81f83a8     	stur	x8, [x29, #-0x8]
    6b50: ad0103e0     	stp	q0, q0, [sp, #0x20]
    6b54: ad0003e0     	stp	q0, q0, [sp]
    6b58: 54000143     	b.lo	0x6b80 <.text+0x2b80>
    6b5c: f0ffffc1     	adrp	x1, 0x1000
    6b60: f0ffffc2     	adrp	x2, 0x1000
    6b64: 91340821     	add	x1, x1, #0xd02
    6b68: 9118f042     	add	x2, x2, #0x63c
    6b6c: 528000c0     	mov	w0, #0x6                // =6
    6b70: 2a1303e3     	mov	w3, w19
    6b74: 9400027f     	bl	0x7570 <__android_log_print@plt>
    6b78: 12800113     	mov	w19, #-0x9              // =-9
    6b7c: 14000042     	b	0x6c84 <.text+0x2c84>
    6b80: 90ffffe0     	adrp	x0, 0x2000
    6b84: aa0103f6     	mov	x22, x1
    6b88: 911a5000     	add	x0, x0, #0x694
    6b8c: 52800041     	mov	w1, #0x2                // =2
    6b90: aa0203f5     	mov	x21, x2
    6b94: 94000283     	bl	0x75a0 <__open_2@plt>
    6b98: 37f800e0     	tbnz	w0, #0x1f, 0x6bb4 <.text+0x2bb4>
    6b9c: 2a0003f4     	mov	w20, w0
    6ba0: b90043f3     	str	w19, [sp, #0x40]
    6ba4: b4000196     	cbz	x22, 0x6bd4 <.text+0x2bd4>
    6ba8: ad4002c1     	ldp	q1, q0, [x22]
    6bac: ad0003e1     	stp	q1, q0, [sp]
    6bb0: 1400000b     	b	0x6bdc <.text+0x2bdc>
    6bb4: f0ffffc1     	adrp	x1, 0x1000
    6bb8: f0ffffc2     	adrp	x2, 0x1000
    6bbc: 91340821     	add	x1, x1, #0xd02
    6bc0: 91343442     	add	x2, x2, #0xd0d
    6bc4: 528000c0     	mov	w0, #0x6                // =6
    6bc8: 9400026a     	bl	0x7570 <__android_log_print@plt>
    6bcc: 12800113     	mov	w19, #-0x9              // =-9
    6bd0: 1400002d     	b	0x6c84 <.text+0x2c84>
    6bd4: 6f00e400     	movi	v0.2d, #0000000000000000
    6bd8: ad0003e0     	stp	q0, q0, [sp]
    6bdc: 910003e8     	mov	x8, sp
    6be0: 91008108     	add	x8, x8, #0x20
    6be4: b4000095     	cbz	x21, 0x6bf4 <.text+0x2bf4>
    6be8: ad4002a1     	ldp	q1, q0, [x21]
    6bec: ad000101     	stp	q1, q0, [x8]
    6bf0: 14000003     	b	0x6bfc <.text+0x2bfc>
    6bf4: 6f00e400     	movi	v0.2d, #0000000000000000
    6bf8: ad000100     	stp	q0, q0, [x8]
    6bfc: 5292e301     	mov	w1, #0x9718             // =38680
    6c00: 910003e2     	mov	x2, sp
    6c04: 72b80881     	movk	w1, #0xc044, lsl #16
    6c08: 2a1403e0     	mov	w0, w20
    6c0c: 94000269     	bl	0x75b0 <ioctl@plt>
    6c10: 34000240     	cbz	w0, 0x6c58 <.text+0x2c58>
    6c14: 2a0003f5     	mov	w21, w0
    6c18: 94000276     	bl	0x75f0 <__errno@plt>
    6c1c: b9400005     	ldr	w5, [x0]
    6c20: f0ffffc1     	adrp	x1, 0x1000
    6c24: f0ffffc2     	adrp	x2, 0x1000
    6c28: aa0003f6     	mov	x22, x0
    6c2c: 91340821     	add	x1, x1, #0xd02
    6c30: 912a2042     	add	x2, x2, #0xa88
    6c34: 528000c0     	mov	w0, #0x6                // =6
    6c38: 2a1303e3     	mov	w3, w19
    6c3c: 2a1503e4     	mov	w4, w21
    6c40: 9400024c     	bl	0x7570 <__android_log_print@plt>
    6c44: b94002c8     	ldr	w8, [x22]
    6c48: 7100891f     	cmp	w8, #0x22
    6c4c: 12800128     	mov	w8, #-0xa               // =-10
    6c50: 1a880513     	cinc	w19, w8, ne
    6c54: 1400000a     	b	0x6c7c <.text+0x2c7c>
    6c58: f0ffffc1     	adrp	x1, 0x1000
    6c5c: f0ffffc2     	adrp	x2, 0x1000
    6c60: 91340821     	add	x1, x1, #0xd02
    6c64: 913f2442     	add	x2, x2, #0xfc9
    6c68: 528000c0     	mov	w0, #0x6                // =6
    6c6c: 2a1303e3     	mov	w3, w19
    6c70: 2a1f03e4     	mov	w4, wzr
    6c74: 9400023f     	bl	0x7570 <__android_log_print@plt>
    6c78: 2a1f03f3     	mov	w19, wzr
    6c7c: 2a1403e0     	mov	w0, w20
    6c80: 94000254     	bl	0x75d0 <close@plt>
    6c84: f94016e8     	ldr	x8, [x23, #0x28]
    6c88: f85f83a9     	ldur	x9, [x29, #-0x8]
    6c8c: eb09011f     	cmp	x8, x9
    6c90: 54000121     	b.ne	0x6cb4 <.text+0x2cb4>
    6c94: 2a1303e0     	mov	w0, w19
    6c98: a9484ff4     	ldp	x20, x19, [sp, #0x80]
    6c9c: a94757f6     	ldp	x22, x21, [sp, #0x70]
    6ca0: f94033f7     	ldr	x23, [sp, #0x60]
    6ca4: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    6ca8: 910243ff     	add	sp, sp, #0x90
    6cac: d50323bf     	autiasp
    6cb0: d65f03c0     	ret
    6cb4: 9400025f     	bl	0x7630 <__stack_chk_fail@plt>
    6cb8: d503233f     	paciasp
    6cbc: d10203ff     	sub	sp, sp, #0x80
    6cc0: a9047bfd     	stp	x29, x30, [sp, #0x40]
    6cc4: f9002bf7     	str	x23, [sp, #0x50]
    6cc8: a90657f6     	stp	x22, x21, [sp, #0x60]
    6ccc: a9074ff4     	stp	x20, x19, [sp, #0x70]
    6cd0: 910103fd     	add	x29, sp, #0x40
    6cd4: d53bd057     	mrs	x23, TPIDR_EL0
    6cd8: f94016e8     	ldr	x8, [x23, #0x28]
    6cdc: 6f00e400     	movi	v0.2d, #0000000000000000
    6ce0: f81f83a8     	stur	x8, [x29, #-0x8]
    6ce4: ad0083e0     	stp	q0, q0, [sp, #0x10]
    6ce8: 3d8003e0     	str	q0, [sp]
    6cec: b4000560     	cbz	x0, 0x6d98 <.text+0x2d98>
    6cf0: aa0303f4     	mov	x20, x3
    6cf4: b40005c3     	cbz	x3, 0x6dac <.text+0x2dac>
    6cf8: 2a0403f3     	mov	w19, w4
    6cfc: 2a0203e4     	mov	w4, w2
    6d00: aa0103e3     	mov	x3, x1
    6d04: b4000641     	cbz	x1, 0x6dcc <.text+0x2dcc>
    6d08: 34000624     	cbz	w4, 0x6dcc <.text+0x2dcc>
    6d0c: b9000be4     	str	w4, [sp, #0x8]
    6d10: f9400016     	ldr	x22, [x0]
    6d14: aa0003f5     	mov	x21, x0
    6d18: eb0302df     	cmp	x22, x3
    6d1c: 540000a8     	b.hi	0x6d30 <.text+0x2d30>
    6d20: b9400aa8     	ldr	w8, [x21, #0x8]
    6d24: 8b0802c8     	add	x8, x22, x8
    6d28: eb03011f     	cmp	x8, x3
    6d2c: 540000c8     	b.hi	0x6d44 <.text+0x2d44>
    6d30: 2a0403e2     	mov	w2, w4
    6d34: aa1603e0     	mov	x0, x22
    6d38: aa0303e1     	mov	x1, x3
    6d3c: 94000231     	bl	0x7600 <memcpy@plt>
    6d40: aa1603e3     	mov	x3, x22
    6d44: f90003e3     	str	x3, [sp]
    6d48: 3dc00280     	ldr	q0, [x20]
    6d4c: 3c80c3e0     	stur	q0, [sp, #0xc]
    6d50: 3dc00680     	ldr	q0, [x20, #0x10]
    6d54: 3c81c3e0     	stur	q0, [sp, #0x1c]
    6d58: b94012a0     	ldr	w0, [x21, #0x10]
    6d5c: 36000493     	tbz	w19, #0x0, 0x6dec <.text+0x2dec>
    6d60: 5292e2a8     	mov	w8, #0x9715             // =38677
    6d64: 72b80608     	movk	w8, #0xc030, lsl #16
    6d68: 11003d01     	add	w1, w8, #0xf
    6d6c: 910003e2     	mov	x2, sp
    6d70: 94000210     	bl	0x75b0 <ioctl@plt>
    6d74: 2a0003f3     	mov	w19, w0
    6d78: 34000580     	cbz	w0, 0x6e28 <.text+0x2e28>
    6d7c: 9400021d     	bl	0x75f0 <__errno@plt>
    6d80: b9400004     	ldr	w4, [x0]
    6d84: f0ffffc1     	adrp	x1, 0x1000
    6d88: f0ffffc2     	adrp	x2, 0x1000
    6d8c: 91340821     	add	x1, x1, #0xd02
    6d90: 91210c42     	add	x2, x2, #0x843
    6d94: 14000022     	b	0x6e1c <.text+0x2e1c>
    6d98: f0ffffc1     	adrp	x1, 0x1000
    6d9c: 90ffffe2     	adrp	x2, 0x2000
    6da0: 91340821     	add	x1, x1, #0xd02
    6da4: 91095c42     	add	x2, x2, #0x257
    6da8: 14000005     	b	0x6dbc <.text+0x2dbc>
    6dac: f0ffffc1     	adrp	x1, 0x1000
    6db0: 90ffffe2     	adrp	x2, 0x2000
    6db4: 91340821     	add	x1, x1, #0xd02
    6db8: 9111e442     	add	x2, x2, #0x479
    6dbc: 528000c0     	mov	w0, #0x6                // =6
    6dc0: 940001ec     	bl	0x7570 <__android_log_print@plt>
    6dc4: 12800013     	mov	w19, #-0x1              // =-1
    6dc8: 14000018     	b	0x6e28 <.text+0x2e28>
    6dcc: f0ffffc1     	adrp	x1, 0x1000
    6dd0: f0ffffc2     	adrp	x2, 0x1000
    6dd4: 91340821     	add	x1, x1, #0xd02
    6dd8: 912fa442     	add	x2, x2, #0xbe9
    6ddc: 528000c0     	mov	w0, #0x6                // =6
    6de0: 940001e4     	bl	0x7570 <__android_log_print@plt>
    6de4: 12800013     	mov	w19, #-0x1              // =-1
    6de8: 14000010     	b	0x6e28 <.text+0x2e28>
    6dec: 5292e2a1     	mov	w1, #0x9715             // =38677
    6df0: 910003e2     	mov	x2, sp
    6df4: 72b80601     	movk	w1, #0xc030, lsl #16
    6df8: 940001ee     	bl	0x75b0 <ioctl@plt>
    6dfc: 2a0003f3     	mov	w19, w0
    6e00: 34000140     	cbz	w0, 0x6e28 <.text+0x2e28>
    6e04: 940001fb     	bl	0x75f0 <__errno@plt>
    6e08: b9400004     	ldr	w4, [x0]
    6e0c: f0ffffc1     	adrp	x1, 0x1000
    6e10: 90ffffe2     	adrp	x2, 0x2000
    6e14: 91340821     	add	x1, x1, #0xd02
    6e18: 9116f442     	add	x2, x2, #0x5bd
    6e1c: 528000c0     	mov	w0, #0x6                // =6
    6e20: 2a1303e3     	mov	w3, w19
    6e24: 940001d3     	bl	0x7570 <__android_log_print@plt>
    6e28: f94016e8     	ldr	x8, [x23, #0x28]
    6e2c: f85f83a9     	ldur	x9, [x29, #-0x8]
    6e30: eb09011f     	cmp	x8, x9
    6e34: 54000121     	b.ne	0x6e58 <.text+0x2e58>
    6e38: 2a1303e0     	mov	w0, w19
    6e3c: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    6e40: a94657f6     	ldp	x22, x21, [sp, #0x60]
    6e44: f9402bf7     	ldr	x23, [sp, #0x50]
    6e48: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    6e4c: 910203ff     	add	sp, sp, #0x80
    6e50: d50323bf     	autiasp
    6e54: d65f03c0     	ret
    6e58: 940001f6     	bl	0x7630 <__stack_chk_fail@plt>
    6e5c: d503245f     	bti	c
    6e60: 2a1f03e4     	mov	w4, wzr
    6e64: 1400024b     	b	0x7790 <__QSEECom_send_modified_resp@plt>
    6e68: d503245f     	bti	c
    6e6c: 52800024     	mov	w4, #0x1                // =1
    6e70: 14000248     	b	0x7790 <__QSEECom_send_modified_resp@plt>
    6e74: d503233f     	paciasp
    6e78: d10103ff     	sub	sp, sp, #0x40
    6e7c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6e80: f90013f5     	str	x21, [sp, #0x20]
    6e84: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6e88: 910043fd     	add	x29, sp, #0x10
    6e8c: d53bd055     	mrs	x21, TPIDR_EL0
    6e90: f94016a8     	ldr	x8, [x21, #0x28]
    6e94: f90007e8     	str	x8, [sp, #0x8]
    6e98: b90007e1     	str	w1, [sp, #0x4]
    6e9c: b4000280     	cbz	x0, 0x6eec <.text+0x2eec>
    6ea0: b9401000     	ldr	w0, [x0, #0x10]
    6ea4: 5292e2e1     	mov	w1, #0x9717             // =38679
    6ea8: 910013e2     	add	x2, sp, #0x4
    6eac: 72b80081     	movk	w1, #0xc004, lsl #16
    6eb0: 940001c0     	bl	0x75b0 <ioctl@plt>
    6eb4: 2a0003f3     	mov	w19, w0
    6eb8: 34000280     	cbz	w0, 0x6f08 <.text+0x2f08>
    6ebc: b94007f4     	ldr	w20, [sp, #0x4]
    6ec0: 940001cc     	bl	0x75f0 <__errno@plt>
    6ec4: b9400005     	ldr	w5, [x0]
    6ec8: f0ffffc1     	adrp	x1, 0x1000
    6ecc: f0ffffc2     	adrp	x2, 0x1000
    6ed0: 91340821     	add	x1, x1, #0xd02
    6ed4: 91164842     	add	x2, x2, #0x592
    6ed8: 528000c0     	mov	w0, #0x6                // =6
    6edc: 2a1403e3     	mov	w3, w20
    6ee0: 2a1303e4     	mov	w4, w19
    6ee4: 940001a3     	bl	0x7570 <__android_log_print@plt>
    6ee8: 14000008     	b	0x6f08 <.text+0x2f08>
    6eec: f0ffffc1     	adrp	x1, 0x1000
    6ef0: 90ffffe2     	adrp	x2, 0x2000
    6ef4: 91340821     	add	x1, x1, #0xd02
    6ef8: 9114b042     	add	x2, x2, #0x52c
    6efc: 528000c0     	mov	w0, #0x6                // =6
    6f00: 9400019c     	bl	0x7570 <__android_log_print@plt>
    6f04: 12800013     	mov	w19, #-0x1              // =-1
    6f08: f94016a8     	ldr	x8, [x21, #0x28]
    6f0c: f94007e9     	ldr	x9, [sp, #0x8]
    6f10: eb09011f     	cmp	x8, x9
    6f14: 54000101     	b.ne	0x6f34 <.text+0x2f34>
    6f18: 2a1303e0     	mov	w0, w19
    6f1c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6f20: f94013f5     	ldr	x21, [sp, #0x20]
    6f24: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6f28: 910103ff     	add	sp, sp, #0x40
    6f2c: d50323bf     	autiasp
    6f30: d65f03c0     	ret
    6f34: 940001bf     	bl	0x7630 <__stack_chk_fail@plt>
    6f38: d503233f     	paciasp
    6f3c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    6f40: 910003fd     	mov	x29, sp
    6f44: b4000180     	cbz	x0, 0x6f74 <.text+0x2f74>
    6f48: b4000161     	cbz	x1, 0x6f74 <.text+0x2f74>
    6f4c: b9402003     	ldr	w3, [x0, #0x20]
    6f50: 7100087f     	cmp	w3, #0x2
    6f54: 540001e0     	b.eq	0x6f90 <.text+0x2f90>
    6f58: 7100047f     	cmp	w3, #0x1
    6f5c: 54000261     	b.ne	0x6fa8 <.text+0x2fa8>
    6f60: 52900008     	mov	w8, #0x8000             // =32768
    6f64: 2a1f03e0     	mov	w0, wzr
    6f68: 3900003f     	strb	wzr, [x1]
    6f6c: b9000428     	str	w8, [x1, #0x4]
    6f70: 14000015     	b	0x6fc4 <.text+0x2fc4>
    6f74: f0ffffc1     	adrp	x1, 0x1000
    6f78: 90ffffe2     	adrp	x2, 0x2000
    6f7c: 91340821     	add	x1, x1, #0xd02
    6f80: 9100d042     	add	x2, x2, #0x34
    6f84: 528000c0     	mov	w0, #0x6                // =6
    6f88: 9400017a     	bl	0x7570 <__android_log_print@plt>
    6f8c: 1400000d     	b	0x6fc0 <.text+0x2fc0>
    6f90: 52800028     	mov	w8, #0x1                // =1
    6f94: 52980009     	mov	w9, #0xc000             // =49152
    6f98: 2a1f03e0     	mov	w0, wzr
    6f9c: 39000028     	strb	w8, [x1]
    6fa0: b9000429     	str	w9, [x1, #0x4]
    6fa4: 14000008     	b	0x6fc4 <.text+0x2fc4>
    6fa8: f0ffffc1     	adrp	x1, 0x1000
    6fac: f0ffffc2     	adrp	x2, 0x1000
    6fb0: 91340821     	add	x1, x1, #0xd02
    6fb4: 912f3042     	add	x2, x2, #0xbcc
    6fb8: 528000c0     	mov	w0, #0x6                // =6
    6fbc: 9400016d     	bl	0x7570 <__android_log_print@plt>
    6fc0: 12800000     	mov	w0, #-0x1               // =-1
    6fc4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    6fc8: d50323bf     	autiasp
    6fcc: d65f03c0     	ret
		...

0000000000007000 <__cfi_check>:
    7000: d503245f     	bti	c
    7004: d29bf588     	mov	x8, #0xdfac             // =57260
    7008: f2ae5248     	movk	x8, #0x7292, lsl #16
    700c: f2d3c5c8     	movk	x8, #0x9e2e, lsl #32
    7010: f2e29348     	movk	x8, #0x149a, lsl #48
    7014: eb08001f     	cmp	x0, x8
    7018: 5400044c     	b.gt	0x70a0 <__cfi_check+0xa0>
    701c: d293caa8     	mov	x8, #0x9e55             // =40533
    7020: f2b10508     	movk	x8, #0x8828, lsl #16
    7024: f2d6df68     	movk	x8, #0xb6fb, lsl #32
    7028: f2faeee8     	movk	x8, #0xd777, lsl #48
    702c: eb08001f     	cmp	x0, x8
    7030: 540007ac     	b.gt	0x7124 <__cfi_check+0x124>
    7034: d283cf68     	mov	x8, #0x1e7b             // =7803
    7038: f2b57a68     	movk	x8, #0xabd3, lsl #16
    703c: f2d241c8     	movk	x8, #0x920e, lsl #32
    7040: f2f7f748     	movk	x8, #0xbfba, lsl #48
    7044: eb08001f     	cmp	x0, x8
    7048: 54000dac     	b.gt	0x71fc <__cfi_check+0x1fc>
    704c: d28732e8     	mov	x8, #0x3997             // =14743
    7050: f2a500a8     	movk	x8, #0x2805, lsl #16
    7054: f2d35e08     	movk	x8, #0x9af0, lsl #32
    7058: f2f313a8     	movk	x8, #0x989d, lsl #48
    705c: eb08001f     	cmp	x0, x8
    7060: 54001760     	b.eq	0x734c <__cfi_check+0x34c>
    7064: d28fcb88     	mov	x8, #0x7e5c             // =32348
    7068: f2b97dc8     	movk	x8, #0xcbee, lsl #16
    706c: f2d252a8     	movk	x8, #0x9295, lsl #32
    7070: f2f468e8     	movk	x8, #0xa347, lsl #48
    7074: eb08001f     	cmp	x0, x8
    7078: 54001700     	b.eq	0x7358 <__cfi_check+0x358>
    707c: d2893c28     	mov	x8, #0x49e1             // =18913
    7080: f2a1ee08     	movk	x8, #0xf70, lsl #16
    7084: f2d02ca8     	movk	x8, #0x8165, lsl #32
    7088: f2f46ce8     	movk	x8, #0xa367, lsl #48
    708c: eb08001f     	cmp	x0, x8
    7090: 54001be1     	b.ne	0x740c <__cfi_check+0x40c>
    7094: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7098: 91114108     	add	x8, x8, #0x450
    709c: 140000e5     	b	0x7430 <__cfi_check+0x430>
    70a0: d2810b68     	mov	x8, #0x85b              // =2139
    70a4: f2a18c88     	movk	x8, #0xc64, lsl #16
    70a8: f2c34a28     	movk	x8, #0x1a51, lsl #32
    70ac: f2ea9d08     	movk	x8, #0x54e8, lsl #48
    70b0: eb08001f     	cmp	x0, x8
    70b4: 540006ec     	b.gt	0x7190 <__cfi_check+0x190>
    70b8: d2848708     	mov	x8, #0x2438             // =9272
    70bc: f2a20c88     	movk	x8, #0x1064, lsl #16
    70c0: f2ca4e48     	movk	x8, #0x5272, lsl #32
    70c4: f2e7c508     	movk	x8, #0x3e28, lsl #48
    70c8: eb08001f     	cmp	x0, x8
    70cc: 54000c2c     	b.gt	0x7250 <__cfi_check+0x250>
    70d0: d29bf5a8     	mov	x8, #0xdfad             // =57261
    70d4: f2ae5248     	movk	x8, #0x7292, lsl #16
    70d8: f2d3c5c8     	movk	x8, #0x9e2e, lsl #32
    70dc: f2e29348     	movk	x8, #0x149a, lsl #48
    70e0: eb08001f     	cmp	x0, x8
    70e4: 54001400     	b.eq	0x7364 <__cfi_check+0x364>
    70e8: d29e9048     	mov	x8, #0xf482             // =62594
    70ec: f2a13948     	movk	x8, #0x9ca, lsl #16
    70f0: f2d22ea8     	movk	x8, #0x9175, lsl #32
    70f4: f2e2eec8     	movk	x8, #0x1776, lsl #48
    70f8: eb08001f     	cmp	x0, x8
    70fc: 540013a0     	b.eq	0x7370 <__cfi_check+0x370>
    7100: d2958ea8     	mov	x8, #0xac75             // =44149
    7104: f2b0c2c8     	movk	x8, #0x8616, lsl #16
    7108: f2cafdc8     	movk	x8, #0x57ee, lsl #32
    710c: f2e680c8     	movk	x8, #0x3406, lsl #48
    7110: eb08001f     	cmp	x0, x8
    7114: 540017c1     	b.ne	0x740c <__cfi_check+0x40c>
    7118: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    711c: 91140108     	add	x8, x8, #0x500
    7120: 140000c4     	b	0x7430 <__cfi_check+0x430>
    7124: d284d328     	mov	x8, #0x2699             // =9881
    7128: f2aeea88     	movk	x8, #0x7754, lsl #16
    712c: f2c55368     	movk	x8, #0x2a9b, lsl #32
    7130: f2fce5e8     	movk	x8, #0xe72f, lsl #48
    7134: eb08001f     	cmp	x0, x8
    7138: 54000b6c     	b.gt	0x72a4 <__cfi_check+0x2a4>
    713c: d293cac8     	mov	x8, #0x9e56             // =40534
    7140: f2b10508     	movk	x8, #0x8828, lsl #16
    7144: f2d6df68     	movk	x8, #0xb6fb, lsl #32
    7148: f2faeee8     	movk	x8, #0xd777, lsl #48
    714c: eb08001f     	cmp	x0, x8
    7150: 54001160     	b.eq	0x737c <__cfi_check+0x37c>
    7154: d293b568     	mov	x8, #0x9dab             // =40363
    7158: f2b23dc8     	movk	x8, #0x91ee, lsl #16
    715c: f2c8eaa8     	movk	x8, #0x4755, lsl #32
    7160: f2fb3ee8     	movk	x8, #0xd9f7, lsl #48
    7164: eb08001f     	cmp	x0, x8
    7168: 54001100     	b.eq	0x7388 <__cfi_check+0x388>
    716c: d29ac308     	mov	x8, #0xd618             // =54808
    7170: f2b15428     	movk	x8, #0x8aa1, lsl #16
    7174: f2c79dc8     	movk	x8, #0x3cee, lsl #32
    7178: f2fbd328     	movk	x8, #0xde99, lsl #48
    717c: eb08001f     	cmp	x0, x8
    7180: 54001461     	b.ne	0x740c <__cfi_check+0x40c>
    7184: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7188: 91138108     	add	x8, x8, #0x4e0
    718c: 140000a9     	b	0x7430 <__cfi_check+0x430>
    7190: d29a9188     	mov	x8, #0xd48c             // =54412
    7194: f2af61c8     	movk	x8, #0x7b0e, lsl #16
    7198: f2c9eaa8     	movk	x8, #0x4f55, lsl #32
    719c: f2ee06e8     	movk	x8, #0x7037, lsl #48
    71a0: eb08001f     	cmp	x0, x8
    71a4: 54000aac     	b.gt	0x72f8 <__cfi_check+0x2f8>
    71a8: d2810b88     	mov	x8, #0x85c              // =2140
    71ac: f2a18c88     	movk	x8, #0xc64, lsl #16
    71b0: f2c34a28     	movk	x8, #0x1a51, lsl #32
    71b4: f2ea9d08     	movk	x8, #0x54e8, lsl #48
    71b8: eb08001f     	cmp	x0, x8
    71bc: 54000ec0     	b.eq	0x7394 <__cfi_check+0x394>
    71c0: d29d3ac8     	mov	x8, #0xe9d6             // =59862
    71c4: f2becd68     	movk	x8, #0xf66b, lsl #16
    71c8: f2dbfc68     	movk	x8, #0xdfe3, lsl #32
    71cc: f2ec0648     	movk	x8, #0x6032, lsl #48
    71d0: eb08001f     	cmp	x0, x8
    71d4: 54000e60     	b.eq	0x73a0 <__cfi_check+0x3a0>
    71d8: d2820a08     	mov	x8, #0x1050             // =4176
    71dc: f2a49768     	movk	x8, #0x24bb, lsl #16
    71e0: f2df6808     	movk	x8, #0xfb40, lsl #32
    71e4: f2ecb6a8     	movk	x8, #0x65b5, lsl #48
    71e8: eb08001f     	cmp	x0, x8
    71ec: 54001101     	b.ne	0x740c <__cfi_check+0x40c>
    71f0: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    71f4: 9111a108     	add	x8, x8, #0x468
    71f8: 1400008e     	b	0x7430 <__cfi_check+0x430>
    71fc: d283cf88     	mov	x8, #0x1e7c             // =7804
    7200: f2b57a68     	movk	x8, #0xabd3, lsl #16
    7204: f2d241c8     	movk	x8, #0x920e, lsl #32
    7208: f2f7f748     	movk	x8, #0xbfba, lsl #48
    720c: eb08001f     	cmp	x0, x8
    7210: 54000ce0     	b.eq	0x73ac <__cfi_check+0x3ac>
    7214: d29fc248     	mov	x8, #0xfe12             // =65042
    7218: f2b94148     	movk	x8, #0xca0a, lsl #16
    721c: f2c901c8     	movk	x8, #0x480e, lsl #32
    7220: f2f91d68     	movk	x8, #0xc8eb, lsl #48
    7224: eb08001f     	cmp	x0, x8
    7228: 54000c80     	b.eq	0x73b8 <__cfi_check+0x3b8>
    722c: d29a04a8     	mov	x8, #0xd025             // =53285
    7230: f2a0f9e8     	movk	x8, #0x7cf, lsl #16
    7234: f2d21488     	movk	x8, #0x90a4, lsl #32
    7238: f2f99fa8     	movk	x8, #0xccfd, lsl #48
    723c: eb08001f     	cmp	x0, x8
    7240: 54000e61     	b.ne	0x740c <__cfi_check+0x40c>
    7244: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7248: 9113c108     	add	x8, x8, #0x4f0
    724c: 1400006c     	b	0x73fc <__cfi_check+0x3fc>
    7250: d2848728     	mov	x8, #0x2439             // =9273
    7254: f2a20c88     	movk	x8, #0x1064, lsl #16
    7258: f2ca4e48     	movk	x8, #0x5272, lsl #32
    725c: f2e7c508     	movk	x8, #0x3e28, lsl #48
    7260: eb08001f     	cmp	x0, x8
    7264: 54000b00     	b.eq	0x73c4 <__cfi_check+0x3c4>
    7268: d2983c08     	mov	x8, #0xc1e0             // =49632
    726c: f2a575a8     	movk	x8, #0x2bad, lsl #16
    7270: f2ddeb88     	movk	x8, #0xef5c, lsl #32
    7274: f2e7d308     	movk	x8, #0x3e98, lsl #48
    7278: eb08001f     	cmp	x0, x8
    727c: 54000aa0     	b.eq	0x73d0 <__cfi_check+0x3d0>
    7280: d28519e8     	mov	x8, #0x28cf             // =10447
    7284: f2b92988     	movk	x8, #0xc94c, lsl #16
    7288: f2d420c8     	movk	x8, #0xa106, lsl #32
    728c: f2e8b0e8     	movk	x8, #0x4587, lsl #48
    7290: eb08001f     	cmp	x0, x8
    7294: 54000bc1     	b.ne	0x740c <__cfi_check+0x40c>
    7298: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    729c: 91112108     	add	x8, x8, #0x448
    72a0: 14000064     	b	0x7430 <__cfi_check+0x430>
    72a4: d284d348     	mov	x8, #0x269a             // =9882
    72a8: f2aeea88     	movk	x8, #0x7754, lsl #16
    72ac: f2c55368     	movk	x8, #0x2a9b, lsl #32
    72b0: f2fce5e8     	movk	x8, #0xe72f, lsl #48
    72b4: eb08001f     	cmp	x0, x8
    72b8: 54000920     	b.eq	0x73dc <__cfi_check+0x3dc>
    72bc: d2840688     	mov	x8, #0x2034             // =8244
    72c0: f2bcb588     	movk	x8, #0xe5ac, lsl #16
    72c4: f2d63008     	movk	x8, #0xb180, lsl #32
    72c8: f2e1fc48     	movk	x8, #0xfe2, lsl #48
    72cc: eb08001f     	cmp	x0, x8
    72d0: 540008c0     	b.eq	0x73e8 <__cfi_check+0x3e8>
    72d4: d29d2d28     	mov	x8, #0xe969             // =59753
    72d8: f2b4a6a8     	movk	x8, #0xa535, lsl #16
    72dc: f2dc2648     	movk	x8, #0xe132, lsl #32
    72e0: f2e255a8     	movk	x8, #0x12ad, lsl #48
    72e4: eb08001f     	cmp	x0, x8
    72e8: 54000921     	b.ne	0x740c <__cfi_check+0x40c>
    72ec: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    72f0: 9111c108     	add	x8, x8, #0x470
    72f4: 14000042     	b	0x73fc <__cfi_check+0x3fc>
    72f8: d29a91a8     	mov	x8, #0xd48d             // =54413
    72fc: f2af61c8     	movk	x8, #0x7b0e, lsl #16
    7300: f2c9eaa8     	movk	x8, #0x4f55, lsl #32
    7304: f2ee06e8     	movk	x8, #0x7037, lsl #48
    7308: eb08001f     	cmp	x0, x8
    730c: 54000740     	b.eq	0x73f4 <__cfi_check+0x3f4>
    7310: d29ec228     	mov	x8, #0xf611             // =62993
    7314: f2bd8948     	movk	x8, #0xec4a, lsl #16
    7318: f2cc7ce8     	movk	x8, #0x63e7, lsl #32
    731c: f2ee95c8     	movk	x8, #0x74ae, lsl #48
    7320: eb08001f     	cmp	x0, x8
    7324: 54000820     	b.eq	0x7428 <__cfi_check+0x428>
    7328: d28c7a28     	mov	x8, #0x63d1             // =25553
    732c: f2b49768     	movk	x8, #0xa4bb, lsl #16
    7330: f2c59a88     	movk	x8, #0x2cd4, lsl #32
    7334: f2efd748     	movk	x8, #0x7eba, lsl #48
    7338: eb08001f     	cmp	x0, x8
    733c: 54000681     	b.ne	0x740c <__cfi_check+0x40c>
    7340: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7344: 91136108     	add	x8, x8, #0x4d8
    7348: 1400003a     	b	0x7430 <__cfi_check+0x430>
    734c: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7350: 91134108     	add	x8, x8, #0x4d0
    7354: 14000037     	b	0x7430 <__cfi_check+0x430>
    7358: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    735c: 91124108     	add	x8, x8, #0x490
    7360: 14000027     	b	0x73fc <__cfi_check+0x3fc>
    7364: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7368: 91120108     	add	x8, x8, #0x480
    736c: 14000031     	b	0x7430 <__cfi_check+0x430>
    7370: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7374: 91128108     	add	x8, x8, #0x4a0
    7378: 1400002e     	b	0x7430 <__cfi_check+0x430>
    737c: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7380: 9113a108     	add	x8, x8, #0x4e8
    7384: 1400002b     	b	0x7430 <__cfi_check+0x430>
    7388: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    738c: 91110108     	add	x8, x8, #0x440
    7390: 14000028     	b	0x7430 <__cfi_check+0x430>
    7394: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    7398: 9112e108     	add	x8, x8, #0x4b8
    739c: 14000018     	b	0x73fc <__cfi_check+0x3fc>
    73a0: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    73a4: 9114a108     	add	x8, x8, #0x528
    73a8: 14000022     	b	0x7430 <__cfi_check+0x430>
    73ac: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    73b0: 91122108     	add	x8, x8, #0x488
    73b4: 1400001f     	b	0x7430 <__cfi_check+0x430>
    73b8: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    73bc: 91132108     	add	x8, x8, #0x4c8
    73c0: 1400001c     	b	0x7430 <__cfi_check+0x430>
    73c4: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    73c8: 91142108     	add	x8, x8, #0x508
    73cc: 14000019     	b	0x7430 <__cfi_check+0x430>
    73d0: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    73d4: 91118108     	add	x8, x8, #0x460
    73d8: 14000016     	b	0x7430 <__cfi_check+0x430>
    73dc: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    73e0: 91148108     	add	x8, x8, #0x520
    73e4: 14000013     	b	0x7430 <__cfi_check+0x430>
    73e8: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    73ec: 91144108     	add	x8, x8, #0x510
    73f0: 14000003     	b	0x73fc <__cfi_check+0x3fc>
    73f4: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    73f8: 9112a108     	add	x8, x8, #0x4a8
    73fc: cb080028     	sub	x8, x1, x8
    7400: 93c80d08     	ror	x8, x8, #0x3
    7404: f100091f     	cmp	x8, #0x2
    7408: 54000183     	b.lo	0x7438 <__cfi_check+0x438>
    740c: d503233f     	paciasp
    7410: f81f0ffe     	str	x30, [sp, #-0x10]!
    7414: aa0203e0     	mov	x0, x2
    7418: 97fff302     	bl	0x4020 <.text+0x20>
    741c: f84107fe     	ldr	x30, [sp], #0x10
    7420: d50323bf     	autiasp
    7424: 14000005     	b	0x7438 <__cfi_check+0x438>
    7428: 90000008     	adrp	x8, 0x7000 <__cfi_check>
    742c: 91116108     	add	x8, x8, #0x458
    7430: eb08003f     	cmp	x1, x8
    7434: 54fffec1     	b.ne	0x740c <__cfi_check+0x40c>
    7438: d65f03c0     	ret
    743c: 00000000     	udf	#0x0

0000000000007440 <__QSEECom_get_handle>:
    7440: d503245f     	bti	c
    7444: 17fff303     	b	0x4050 <.text+0x50>

0000000000007448 <QSEECom_app_load_query>:
    7448: d503245f     	bti	c
    744c: 17fff431     	b	0x4510 <.text+0x510>

0000000000007450 <QSEECom_start_app>:
    7450: d503245f     	bti	c
    7454: 17fff730     	b	0x5114 <.text+0x1114>

0000000000007458 <QSEECom_start_app_V2>:
    7458: d503245f     	bti	c
    745c: 17fff737     	b	0x5138 <.text+0x1138>

0000000000007460 <__QSEECom_dealloc_memory>:
    7460: d503245f     	bti	c
    7464: 17fff73e     	b	0x515c <.text+0x115c>

0000000000007468 <QSEECom_load_external_elf>:
    7468: d503245f     	bti	c
    746c: 17fff796     	b	0x52c4 <.text+0x12c4>

0000000000007470 <QSEECom_shutdown_app>:
    7470: d503245f     	bti	c
    7474: 17fff791     	b	0x52b8 <.text+0x12b8>

0000000000007478 <QSEECom_unload_external_elf>:
    7478: d503245f     	bti	c
    747c: 17fff804     	b	0x548c <.text+0x148c>

0000000000007480 <QSEECom_register_listener>:
    7480: d503245f     	bti	c
    7484: 17fff842     	b	0x558c <.text+0x158c>

0000000000007488 <QSEECom_unregister_listener>:
    7488: d503245f     	bti	c
    748c: 17fff8dd     	b	0x5800 <.text+0x1800>

0000000000007490 <__QSEECom_validate_send_cmd_inputs>:
    7490: d503245f     	bti	c
    7494: 17fff914     	b	0x58e4 <.text+0x18e4>

0000000000007498 <QSEECom_send_cmd>:
    7498: d503245f     	bti	c
    749c: 17fff936     	b	0x5974 <.text+0x1974>

00000000000074a0 <__QSEECom_send_modified_cmd>:
    74a0: d503245f     	bti	c
    74a4: 17fff9d0     	b	0x5be4 <.text+0x1be4>

00000000000074a8 <QSEECom_send_modified_cmd>:
    74a8: d503245f     	bti	c
    74ac: 17fffa87     	b	0x5ec8 <.text+0x1ec8>

00000000000074b0 <QSEECom_send_modified_cmd_64>:
    74b0: d503245f     	bti	c
    74b4: 17fffa88     	b	0x5ed4 <.text+0x1ed4>

00000000000074b8 <QSEECom_receive_req>:
    74b8: d503245f     	bti	c
    74bc: 17fffa89     	b	0x5ee0 <.text+0x1ee0>

00000000000074c0 <QSEECom_send_resp>:
    74c0: d503245f     	bti	c
    74c4: 17fffadf     	b	0x6040 <.text+0x2040>

00000000000074c8 <QSEECom_set_bandwidth>:
    74c8: d503245f     	bti	c
    74cc: 17fffb1b     	b	0x6138 <.text+0x2138>

00000000000074d0 <__QSEECom_issue_send_service_cmd>:
    74d0: d503245f     	bti	c
    74d4: 17fffb3b     	b	0x61c0 <.text+0x21c0>

00000000000074d8 <QSEECom_send_service_cmd>:
    74d8: d503245f     	bti	c
    74dc: 17fffbb4     	b	0x63ac <.text+0x23ac>

00000000000074e0 <QSEECom_create_key>:
    74e0: d503245f     	bti	c
    74e4: 17fffc5f     	b	0x6660 <.text+0x2660>

00000000000074e8 <__QSEECom_wipe_clear_key>:
    74e8: d503245f     	bti	c
    74ec: 17fffcbc     	b	0x67dc <.text+0x27dc>

00000000000074f0 <QSEECom_wipe_key>:
    74f0: d503245f     	bti	c
    74f4: 17fffcf2     	b	0x68bc <.text+0x28bc>

00000000000074f8 <QSEECom_clear_key>:
    74f8: d503245f     	bti	c
    74fc: 17fffd3c     	b	0x69ec <.text+0x29ec>

0000000000007500 <QSEECom_update_key_user_info>:
    7500: d503245f     	bti	c
    7504: 17fffd85     	b	0x6b18 <.text+0x2b18>

0000000000007508 <__QSEECom_send_modified_resp>:
    7508: d503245f     	bti	c
    750c: 17fffdeb     	b	0x6cb8 <.text+0x2cb8>

0000000000007510 <QSEECom_send_modified_resp>:
    7510: d503245f     	bti	c
    7514: 17fffe52     	b	0x6e5c <.text+0x2e5c>

0000000000007518 <QSEECom_send_modified_resp_64>:
    7518: d503245f     	bti	c
    751c: 17fffe53     	b	0x6e68 <.text+0x2e68>

0000000000007520 <QSEECom_scale_bus_bandwidth>:
    7520: d503245f     	bti	c
    7524: 17fffe54     	b	0x6e74 <.text+0x2e74>

0000000000007528 <QSEECom_get_app_info>:
    7528: d503245f     	bti	c
    752c: 17fffe83     	b	0x6f38 <.text+0x2f38>

Disassembly of section .plt:

0000000000007530 <.plt>:
    7530: d503245f     	bti	c
    7534: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    7538: b0000010     	adrp	x16, 0x8000
    753c: f9412a11     	ldr	x17, [x16, #0x250]
    7540: 91094210     	add	x16, x16, #0x250
    7544: d61f0220     	br	x17
    7548: d503201f     	nop
    754c: d503201f     	nop

0000000000007550 <__cxa_finalize@plt>:
    7550: b0000010     	adrp	x16, 0x8000
    7554: f9412e11     	ldr	x17, [x16, #0x258]
    7558: 91096210     	add	x16, x16, #0x258
    755c: d61f0220     	br	x17

0000000000007560 <abort@plt>:
    7560: b0000010     	adrp	x16, 0x8000
    7564: f9413211     	ldr	x17, [x16, #0x260]
    7568: 91098210     	add	x16, x16, #0x260
    756c: d61f0220     	br	x17

0000000000007570 <__android_log_print@plt>:
    7570: b0000010     	adrp	x16, 0x8000
    7574: f9413611     	ldr	x17, [x16, #0x268]
    7578: 9109a210     	add	x16, x16, #0x268
    757c: d61f0220     	br	x17

0000000000007580 <free@plt>:
    7580: b0000010     	adrp	x16, 0x8000
    7584: f9413a11     	ldr	x17, [x16, #0x270]
    7588: 9109c210     	add	x16, x16, #0x270
    758c: d61f0220     	br	x17

0000000000007590 <malloc@plt>:
    7590: b0000010     	adrp	x16, 0x8000
    7594: f9413e11     	ldr	x17, [x16, #0x278]
    7598: 9109e210     	add	x16, x16, #0x278
    759c: d61f0220     	br	x17

00000000000075a0 <__open_2@plt>:
    75a0: b0000010     	adrp	x16, 0x8000
    75a4: f9414211     	ldr	x17, [x16, #0x280]
    75a8: 910a0210     	add	x16, x16, #0x280
    75ac: d61f0220     	br	x17

00000000000075b0 <ioctl@plt>:
    75b0: b0000010     	adrp	x16, 0x8000
    75b4: f9414611     	ldr	x17, [x16, #0x288]
    75b8: 910a2210     	add	x16, x16, #0x288
    75bc: d61f0220     	br	x17

00000000000075c0 <QSEECom_app_load_query@plt>:
    75c0: b0000010     	adrp	x16, 0x8000
    75c4: f9414a11     	ldr	x17, [x16, #0x290]
    75c8: 910a4210     	add	x16, x16, #0x290
    75cc: d61f0220     	br	x17

00000000000075d0 <close@plt>:
    75d0: b0000010     	adrp	x16, 0x8000
    75d4: f9414e11     	ldr	x17, [x16, #0x298]
    75d8: 910a6210     	add	x16, x16, #0x298
    75dc: d61f0220     	br	x17

00000000000075e0 <memset@plt>:
    75e0: b0000010     	adrp	x16, 0x8000
    75e4: f9415211     	ldr	x17, [x16, #0x2a0]
    75e8: 910a8210     	add	x16, x16, #0x2a0
    75ec: d61f0220     	br	x17

00000000000075f0 <__errno@plt>:
    75f0: b0000010     	adrp	x16, 0x8000
    75f4: f9415611     	ldr	x17, [x16, #0x2a8]
    75f8: 910aa210     	add	x16, x16, #0x2a8
    75fc: d61f0220     	br	x17

0000000000007600 <memcpy@plt>:
    7600: b0000010     	adrp	x16, 0x8000
    7604: f9415a11     	ldr	x17, [x16, #0x2b0]
    7608: 910ac210     	add	x16, x16, #0x2b0
    760c: d61f0220     	br	x17

0000000000007610 <__strlcpy_chk@plt>:
    7610: b0000010     	adrp	x16, 0x8000
    7614: f9415e11     	ldr	x17, [x16, #0x2b8]
    7618: 910ae210     	add	x16, x16, #0x2b8
    761c: d61f0220     	br	x17

0000000000007620 <strnlen@plt>:
    7620: b0000010     	adrp	x16, 0x8000
    7624: f9416211     	ldr	x17, [x16, #0x2c0]
    7628: 910b0210     	add	x16, x16, #0x2c0
    762c: d61f0220     	br	x17

0000000000007630 <__stack_chk_fail@plt>:
    7630: b0000010     	adrp	x16, 0x8000
    7634: f9416611     	ldr	x17, [x16, #0x2c8]
    7638: 910b2210     	add	x16, x16, #0x2c8
    763c: d61f0220     	br	x17

0000000000007640 <strlen@plt>:
    7640: b0000010     	adrp	x16, 0x8000
    7644: f9416a11     	ldr	x17, [x16, #0x2d0]
    7648: 910b4210     	add	x16, x16, #0x2d0
    764c: d61f0220     	br	x17

0000000000007650 <fopen@plt>:
    7650: b0000010     	adrp	x16, 0x8000
    7654: f9416e11     	ldr	x17, [x16, #0x2d8]
    7658: 910b6210     	add	x16, x16, #0x2d8
    765c: d61f0220     	br	x17

0000000000007660 <__cfi_slowpath@plt>:
    7660: b0000010     	adrp	x16, 0x8000
    7664: f9417211     	ldr	x17, [x16, #0x2e0]
    7668: 910b8210     	add	x16, x16, #0x2e0
    766c: d61f0220     	br	x17

0000000000007670 <fread@plt>:
    7670: b0000010     	adrp	x16, 0x8000
    7674: f9417611     	ldr	x17, [x16, #0x2e8]
    7678: 910ba210     	add	x16, x16, #0x2e8
    767c: d61f0220     	br	x17

0000000000007680 <ferror@plt>:
    7680: b0000010     	adrp	x16, 0x8000
    7684: f9417a11     	ldr	x17, [x16, #0x2f0]
    7688: 910bc210     	add	x16, x16, #0x2f0
    768c: d61f0220     	br	x17

0000000000007690 <fclose@plt>:
    7690: b0000010     	adrp	x16, 0x8000
    7694: f9417e11     	ldr	x17, [x16, #0x2f8]
    7698: 910be210     	add	x16, x16, #0x2f8
    769c: d61f0220     	br	x17

00000000000076a0 <fstat@plt>:
    76a0: b0000010     	adrp	x16, 0x8000
    76a4: f9418211     	ldr	x17, [x16, #0x300]
    76a8: 910c0210     	add	x16, x16, #0x300
    76ac: d61f0220     	br	x17

00000000000076b0 <__read_chk@plt>:
    76b0: b0000010     	adrp	x16, 0x8000
    76b4: f9418611     	ldr	x17, [x16, #0x308]
    76b8: 910c2210     	add	x16, x16, #0x308
    76bc: d61f0220     	br	x17

00000000000076c0 <perror@plt>:
    76c0: b0000010     	adrp	x16, 0x8000
    76c4: f9418a11     	ldr	x17, [x16, #0x310]
    76c8: 910c4210     	add	x16, x16, #0x310
    76cc: d61f0220     	br	x17

00000000000076d0 <CreateDmabufHeapBufferAllocator@plt>:
    76d0: b0000010     	adrp	x16, 0x8000
    76d4: f9418e11     	ldr	x17, [x16, #0x318]
    76d8: 910c6210     	add	x16, x16, #0x318
    76dc: d61f0220     	br	x17

00000000000076e0 <MapDmabufHeapNameToIonHeap@plt>:
    76e0: b0000010     	adrp	x16, 0x8000
    76e4: f9419211     	ldr	x17, [x16, #0x320]
    76e8: 910c8210     	add	x16, x16, #0x320
    76ec: d61f0220     	br	x17

00000000000076f0 <DmabufHeapAlloc@plt>:
    76f0: b0000010     	adrp	x16, 0x8000
    76f4: f9419611     	ldr	x17, [x16, #0x328]
    76f8: 910ca210     	add	x16, x16, #0x328
    76fc: d61f0220     	br	x17

0000000000007700 <mmap@plt>:
    7700: b0000010     	adrp	x16, 0x8000
    7704: f9419a11     	ldr	x17, [x16, #0x330]
    7708: 910cc210     	add	x16, x16, #0x330
    770c: d61f0220     	br	x17

0000000000007710 <munmap@plt>:
    7710: b0000010     	adrp	x16, 0x8000
    7714: f9419e11     	ldr	x17, [x16, #0x338]
    7718: 910ce210     	add	x16, x16, #0x338
    771c: d61f0220     	br	x17

0000000000007720 <FreeDmabufHeapBufferAllocator@plt>:
    7720: b0000010     	adrp	x16, 0x8000
    7724: f941a211     	ldr	x17, [x16, #0x340]
    7728: 910d0210     	add	x16, x16, #0x340
    772c: d61f0220     	br	x17

0000000000007730 <ion_close@plt>:
    7730: b0000010     	adrp	x16, 0x8000
    7734: f941a611     	ldr	x17, [x16, #0x348]
    7738: 910d2210     	add	x16, x16, #0x348
    773c: d61f0220     	br	x17

0000000000007740 <vsnprintf@plt>:
    7740: b0000010     	adrp	x16, 0x8000
    7744: f941aa11     	ldr	x17, [x16, #0x350]
    7748: 910d4210     	add	x16, x16, #0x350
    774c: d61f0220     	br	x17

0000000000007750 <__QSEECom_get_handle@plt>:
    7750: b0000010     	adrp	x16, 0x8000
    7754: f941ae11     	ldr	x17, [x16, #0x358]
    7758: 910d6210     	add	x16, x16, #0x358
    775c: d61f0220     	br	x17

0000000000007760 <__QSEECom_dealloc_memory@plt>:
    7760: b0000010     	adrp	x16, 0x8000
    7764: f941b211     	ldr	x17, [x16, #0x360]
    7768: 910d8210     	add	x16, x16, #0x360
    776c: d61f0220     	br	x17

0000000000007770 <__QSEECom_send_modified_cmd@plt>:
    7770: b0000010     	adrp	x16, 0x8000
    7774: f941b611     	ldr	x17, [x16, #0x368]
    7778: 910da210     	add	x16, x16, #0x368
    777c: d61f0220     	br	x17

0000000000007780 <__QSEECom_issue_send_service_cmd@plt>:
    7780: b0000010     	adrp	x16, 0x8000
    7784: f941ba11     	ldr	x17, [x16, #0x370]
    7788: 910dc210     	add	x16, x16, #0x370
    778c: d61f0220     	br	x17

0000000000007790 <__QSEECom_send_modified_resp@plt>:
    7790: b0000010     	adrp	x16, 0x8000
    7794: f941be11     	ldr	x17, [x16, #0x378]
    7798: 910de210     	add	x16, x16, #0x378
    779c: d61f0220     	br	x17

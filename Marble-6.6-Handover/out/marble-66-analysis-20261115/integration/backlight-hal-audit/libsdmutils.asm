
/mnt/marble-vendor-candidate/lib64/libsdmutils.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000006000 <.text>:
    6000: d503245f     	bti	c
    6004: d0000020     	adrp	x0, 0xc000
    6008: 91000000     	add	x0, x0, #0x0
    600c: 14001619     	b	0xb870 <__cxa_finalize@plt>
    6010: d503245f     	bti	c
    6014: d65f03c0     	ret
    6018: d503245f     	bti	c
    601c: 17fffffd     	b	0x6010 <.text+0x10>
    6020: d503233f     	paciasp
    6024: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    6028: f9000bf5     	str	x21, [sp, #0x10]
    602c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    6030: 910003fd     	mov	x29, sp
    6034: f0000035     	adrp	x21, 0xd000
    6038: 9113a2b5     	add	x21, x21, #0x4e8
    603c: b0ffffe1     	adrp	x1, 0x3000
    6040: 912d6821     	add	x1, x1, #0xb5a
    6044: aa1503e0     	mov	x0, x21
    6048: 940000db     	bl	0x63b4 <.text+0x3b4>
    604c: d0000034     	adrp	x20, 0xc000
    6050: f9415294     	ldr	x20, [x20, #0x2a0]
    6054: d0000033     	adrp	x19, 0xc000
    6058: 91000273     	add	x19, x19, #0x0
    605c: aa1503e1     	mov	x1, x21
    6060: aa1403e0     	mov	x0, x20
    6064: aa1303e2     	mov	x2, x19
    6068: 94001606     	bl	0xb880 <__cxa_atexit@plt>
    606c: f0000035     	adrp	x21, 0xd000
    6070: 911402b5     	add	x21, x21, #0x500
    6074: b0ffffe1     	adrp	x1, 0x3000
    6078: 913dac21     	add	x1, x1, #0xf6b
    607c: aa1503e0     	mov	x0, x21
    6080: 940000cd     	bl	0x63b4 <.text+0x3b4>
    6084: aa1403e0     	mov	x0, x20
    6088: aa1503e1     	mov	x1, x21
    608c: aa1303e2     	mov	x2, x19
    6090: 940015fc     	bl	0xb880 <__cxa_atexit@plt>
    6094: f0000035     	adrp	x21, 0xd000
    6098: 911462b5     	add	x21, x21, #0x518
    609c: b0ffffe1     	adrp	x1, 0x3000
    60a0: 9121a421     	add	x1, x1, #0x869
    60a4: aa1503e0     	mov	x0, x21
    60a8: 940000c3     	bl	0x63b4 <.text+0x3b4>
    60ac: aa1403e0     	mov	x0, x20
    60b0: aa1503e1     	mov	x1, x21
    60b4: aa1303e2     	mov	x2, x19
    60b8: 940015f2     	bl	0xb880 <__cxa_atexit@plt>
    60bc: f0000035     	adrp	x21, 0xd000
    60c0: 9114c2b5     	add	x21, x21, #0x530
    60c4: b0ffffe1     	adrp	x1, 0x3000
    60c8: 912b0c21     	add	x1, x1, #0xac3
    60cc: aa1503e0     	mov	x0, x21
    60d0: 940000b9     	bl	0x63b4 <.text+0x3b4>
    60d4: aa1403e0     	mov	x0, x20
    60d8: aa1503e1     	mov	x1, x21
    60dc: aa1303e2     	mov	x2, x19
    60e0: 940015e8     	bl	0xb880 <__cxa_atexit@plt>
    60e4: f0000035     	adrp	x21, 0xd000
    60e8: 911522b5     	add	x21, x21, #0x548
    60ec: b0ffffe1     	adrp	x1, 0x3000
    60f0: 912b6021     	add	x1, x1, #0xad8
    60f4: aa1503e0     	mov	x0, x21
    60f8: 940000af     	bl	0x63b4 <.text+0x3b4>
    60fc: aa1403e0     	mov	x0, x20
    6100: aa1503e1     	mov	x1, x21
    6104: aa1303e2     	mov	x2, x19
    6108: 940015de     	bl	0xb880 <__cxa_atexit@plt>
    610c: f0000035     	adrp	x21, 0xd000
    6110: 911582b5     	add	x21, x21, #0x560
    6114: b0ffffe1     	adrp	x1, 0x3000
    6118: 912ea021     	add	x1, x1, #0xba8
    611c: aa1503e0     	mov	x0, x21
    6120: 940000a5     	bl	0x63b4 <.text+0x3b4>
    6124: aa1403e0     	mov	x0, x20
    6128: aa1503e1     	mov	x1, x21
    612c: aa1303e2     	mov	x2, x19
    6130: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    6134: f9400bf5     	ldr	x21, [sp, #0x10]
    6138: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    613c: d50323bf     	autiasp
    6140: 140015d0     	b	0xb880 <__cxa_atexit@plt>
    6144: d503233f     	paciasp
    6148: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    614c: f9000bf5     	str	x21, [sp, #0x10]
    6150: a9024ff4     	stp	x20, x19, [sp, #0x20]
    6154: 910003fd     	mov	x29, sp
    6158: f0000035     	adrp	x21, 0xd000
    615c: 9115e2b5     	add	x21, x21, #0x578
    6160: b0ffffe1     	adrp	x1, 0x3000
    6164: 912d6821     	add	x1, x1, #0xb5a
    6168: aa1503e0     	mov	x0, x21
    616c: 94000092     	bl	0x63b4 <.text+0x3b4>
    6170: d0000034     	adrp	x20, 0xc000
    6174: f9415294     	ldr	x20, [x20, #0x2a0]
    6178: d0000033     	adrp	x19, 0xc000
    617c: 91000273     	add	x19, x19, #0x0
    6180: aa1503e1     	mov	x1, x21
    6184: aa1403e0     	mov	x0, x20
    6188: aa1303e2     	mov	x2, x19
    618c: 940015bd     	bl	0xb880 <__cxa_atexit@plt>
    6190: f0000035     	adrp	x21, 0xd000
    6194: 911642b5     	add	x21, x21, #0x590
    6198: b0ffffe1     	adrp	x1, 0x3000
    619c: 913dac21     	add	x1, x1, #0xf6b
    61a0: aa1503e0     	mov	x0, x21
    61a4: 94000084     	bl	0x63b4 <.text+0x3b4>
    61a8: aa1403e0     	mov	x0, x20
    61ac: aa1503e1     	mov	x1, x21
    61b0: aa1303e2     	mov	x2, x19
    61b4: 940015b3     	bl	0xb880 <__cxa_atexit@plt>
    61b8: f0000035     	adrp	x21, 0xd000
    61bc: 9116a2b5     	add	x21, x21, #0x5a8
    61c0: b0ffffe1     	adrp	x1, 0x3000
    61c4: 9121a421     	add	x1, x1, #0x869
    61c8: aa1503e0     	mov	x0, x21
    61cc: 9400007a     	bl	0x63b4 <.text+0x3b4>
    61d0: aa1403e0     	mov	x0, x20
    61d4: aa1503e1     	mov	x1, x21
    61d8: aa1303e2     	mov	x2, x19
    61dc: 940015a9     	bl	0xb880 <__cxa_atexit@plt>
    61e0: f0000035     	adrp	x21, 0xd000
    61e4: 911702b5     	add	x21, x21, #0x5c0
    61e8: b0ffffe1     	adrp	x1, 0x3000
    61ec: 912b0c21     	add	x1, x1, #0xac3
    61f0: aa1503e0     	mov	x0, x21
    61f4: 94000070     	bl	0x63b4 <.text+0x3b4>
    61f8: aa1403e0     	mov	x0, x20
    61fc: aa1503e1     	mov	x1, x21
    6200: aa1303e2     	mov	x2, x19
    6204: 9400159f     	bl	0xb880 <__cxa_atexit@plt>
    6208: f0000035     	adrp	x21, 0xd000
    620c: 911762b5     	add	x21, x21, #0x5d8
    6210: b0ffffe1     	adrp	x1, 0x3000
    6214: 912b6021     	add	x1, x1, #0xad8
    6218: aa1503e0     	mov	x0, x21
    621c: 94000066     	bl	0x63b4 <.text+0x3b4>
    6220: aa1403e0     	mov	x0, x20
    6224: aa1503e1     	mov	x1, x21
    6228: aa1303e2     	mov	x2, x19
    622c: 94001595     	bl	0xb880 <__cxa_atexit@plt>
    6230: f0000035     	adrp	x21, 0xd000
    6234: 9117c2b5     	add	x21, x21, #0x5f0
    6238: b0ffffe1     	adrp	x1, 0x3000
    623c: 912ea021     	add	x1, x1, #0xba8
    6240: aa1503e0     	mov	x0, x21
    6244: 9400005c     	bl	0x63b4 <.text+0x3b4>
    6248: aa1403e0     	mov	x0, x20
    624c: aa1503e1     	mov	x1, x21
    6250: aa1303e2     	mov	x2, x19
    6254: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    6258: f9400bf5     	ldr	x21, [sp, #0x10]
    625c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    6260: d50323bf     	autiasp
    6264: 14001587     	b	0xb880 <__cxa_atexit@plt>
    6268: d503245f     	bti	c
    626c: d0000021     	adrp	x1, 0xc000
    6270: f9415421     	ldr	x1, [x1, #0x2a8]
    6274: f0000000     	adrp	x0, 0x9000 <__cfi_check+0x1000>
    6278: d0000022     	adrp	x2, 0xc000
    627c: 9133d000     	add	x0, x0, #0xcf4
    6280: 91000042     	add	x2, x2, #0x0
    6284: a9007c3f     	stp	xzr, xzr, [x1]
    6288: f900083f     	str	xzr, [x1, #0x10]
    628c: 1400157d     	b	0xb880 <__cxa_atexit@plt>
    6290: d503233f     	paciasp
    6294: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    6298: f9000bf5     	str	x21, [sp, #0x10]
    629c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    62a0: 910003fd     	mov	x29, sp
    62a4: f0000035     	adrp	x21, 0xd000
    62a8: 9118a2b5     	add	x21, x21, #0x628
    62ac: b0ffffe1     	adrp	x1, 0x3000
    62b0: 912d6821     	add	x1, x1, #0xb5a
    62b4: aa1503e0     	mov	x0, x21
    62b8: 9400003f     	bl	0x63b4 <.text+0x3b4>
    62bc: d0000034     	adrp	x20, 0xc000
    62c0: f9415294     	ldr	x20, [x20, #0x2a0]
    62c4: d0000033     	adrp	x19, 0xc000
    62c8: 91000273     	add	x19, x19, #0x0
    62cc: aa1503e1     	mov	x1, x21
    62d0: aa1403e0     	mov	x0, x20
    62d4: aa1303e2     	mov	x2, x19
    62d8: 9400156a     	bl	0xb880 <__cxa_atexit@plt>
    62dc: f0000035     	adrp	x21, 0xd000
    62e0: 911902b5     	add	x21, x21, #0x640
    62e4: b0ffffe1     	adrp	x1, 0x3000
    62e8: 913dac21     	add	x1, x1, #0xf6b
    62ec: aa1503e0     	mov	x0, x21
    62f0: 94000031     	bl	0x63b4 <.text+0x3b4>
    62f4: aa1403e0     	mov	x0, x20
    62f8: aa1503e1     	mov	x1, x21
    62fc: aa1303e2     	mov	x2, x19
    6300: 94001560     	bl	0xb880 <__cxa_atexit@plt>
    6304: f0000035     	adrp	x21, 0xd000
    6308: 911962b5     	add	x21, x21, #0x658
    630c: b0ffffe1     	adrp	x1, 0x3000
    6310: 9121a421     	add	x1, x1, #0x869
    6314: aa1503e0     	mov	x0, x21
    6318: 94000027     	bl	0x63b4 <.text+0x3b4>
    631c: aa1403e0     	mov	x0, x20
    6320: aa1503e1     	mov	x1, x21
    6324: aa1303e2     	mov	x2, x19
    6328: 94001556     	bl	0xb880 <__cxa_atexit@plt>
    632c: f0000035     	adrp	x21, 0xd000
    6330: 9119c2b5     	add	x21, x21, #0x670
    6334: b0ffffe1     	adrp	x1, 0x3000
    6338: 912b0c21     	add	x1, x1, #0xac3
    633c: aa1503e0     	mov	x0, x21
    6340: 9400001d     	bl	0x63b4 <.text+0x3b4>
    6344: aa1403e0     	mov	x0, x20
    6348: aa1503e1     	mov	x1, x21
    634c: aa1303e2     	mov	x2, x19
    6350: 9400154c     	bl	0xb880 <__cxa_atexit@plt>
    6354: f0000035     	adrp	x21, 0xd000
    6358: 911a22b5     	add	x21, x21, #0x688
    635c: b0ffffe1     	adrp	x1, 0x3000
    6360: 912b6021     	add	x1, x1, #0xad8
    6364: aa1503e0     	mov	x0, x21
    6368: 94000013     	bl	0x63b4 <.text+0x3b4>
    636c: aa1403e0     	mov	x0, x20
    6370: aa1503e1     	mov	x1, x21
    6374: aa1303e2     	mov	x2, x19
    6378: 94001542     	bl	0xb880 <__cxa_atexit@plt>
    637c: f0000035     	adrp	x21, 0xd000
    6380: 911a82b5     	add	x21, x21, #0x6a0
    6384: b0ffffe1     	adrp	x1, 0x3000
    6388: 912ea021     	add	x1, x1, #0xba8
    638c: aa1503e0     	mov	x0, x21
    6390: 94000009     	bl	0x63b4 <.text+0x3b4>
    6394: aa1403e0     	mov	x0, x20
    6398: aa1503e1     	mov	x1, x21
    639c: aa1303e2     	mov	x2, x19
    63a0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    63a4: f9400bf5     	ldr	x21, [sp, #0x10]
    63a8: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    63ac: d50323bf     	autiasp
    63b0: 14001534     	b	0xb880 <__cxa_atexit@plt>
    63b4: d503233f     	paciasp
    63b8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    63bc: a90157f6     	stp	x22, x21, [sp, #0x10]
    63c0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    63c4: 910003fd     	mov	x29, sp
    63c8: aa0003f3     	mov	x19, x0
    63cc: a9007c1f     	stp	xzr, xzr, [x0]
    63d0: f900081f     	str	xzr, [x0, #0x10]
    63d4: aa0103e0     	mov	x0, x1
    63d8: aa0103f4     	mov	x20, x1
    63dc: 9400152d     	bl	0xb890 <strlen@plt>
    63e0: b100401f     	cmn	x0, #0x10
    63e4: 540003a2     	b.hs	0x6458 <.text+0x458>
    63e8: aa0003f5     	mov	x21, x0
    63ec: f1005c1f     	cmp	x0, #0x17
    63f0: 540000a2     	b.hs	0x6404 <.text+0x404>
    63f4: 531f7aa8     	lsl	w8, w21, #1
    63f8: 38001668     	strb	w8, [x19], #0x1
    63fc: b50001b5     	cbnz	x21, 0x6430 <.text+0x430>
    6400: 14000010     	b	0x6440 <.text+0x440>
    6404: 910042a8     	add	x8, x21, #0x10
    6408: 927ced08     	and	x8, x8, #0xfffffffffffffff0
    640c: f1000508     	subs	x8, x8, #0x1
    6410: 54000283     	b.lo	0x6460 <.text+0x460>
    6414: 91000516     	add	x22, x8, #0x1
    6418: aa1603e0     	mov	x0, x22
    641c: 94001521     	bl	0xb8a0 <_Znwm@plt>
    6420: b24002c8     	orr	x8, x22, #0x1
    6424: a9008275     	stp	x21, x0, [x19, #0x8]
    6428: f9000268     	str	x8, [x19]
    642c: aa0003f3     	mov	x19, x0
    6430: aa1303e0     	mov	x0, x19
    6434: aa1403e1     	mov	x1, x20
    6438: aa1503e2     	mov	x2, x21
    643c: 9400151d     	bl	0xb8b0 <memcpy@plt>
    6440: 38356a7f     	strb	wzr, [x19, x21]
    6444: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    6448: a94157f6     	ldp	x22, x21, [sp, #0x10]
    644c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    6450: d50323bf     	autiasp
    6454: d65f03c0     	ret
    6458: aa1303e0     	mov	x0, x19
    645c: 94001519     	bl	0xb8c0 <_ZNKSt3__121__basic_string_commonILb1EE20__throw_length_errorEv@plt>
    6460: 528002a0     	mov	w0, #0x15               // =21
    6464: 9400151b     	bl	0xb8d0 <abort@plt>
    6468: d503233f     	paciasp
    646c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    6470: 910003fd     	mov	x29, sp
    6474: b40000e0     	cbz	x0, 0x6490 <.text+0x490>
    6478: 39400008     	ldrb	w8, [x0]
    647c: 7100151f     	cmp	w8, #0x5
    6480: 54000083     	b.lo	0x6490 <.text+0x490>
    6484: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    6488: d50323bf     	autiasp
    648c: d65f03c0     	ret
    6490: 52800040     	mov	w0, #0x2                // =2
    6494: 9400150f     	bl	0xb8d0 <abort@plt>
    6498: d503233f     	paciasp
    649c: d10103ff     	sub	sp, sp, #0x40
    64a0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    64a4: f90013f5     	str	x21, [sp, #0x20]
    64a8: a9034ff4     	stp	x20, x19, [sp, #0x30]
    64ac: 910043fd     	add	x29, sp, #0x10
    64b0: d53bd055     	mrs	x21, TPIDR_EL0
    64b4: f94016a8     	ldr	x8, [x21, #0x28]
    64b8: d286e3a0     	mov	x0, #0x371d             // =14109
    64bc: f2ac3560     	movk	x0, #0x61ab, lsl #16
    64c0: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    64c4: f90007e8     	str	x8, [sp, #0x8]
    64c8: d0000028     	adrp	x8, 0xc000
    64cc: f9415908     	ldr	x8, [x8, #0x2b0]
    64d0: b90007ff     	str	wzr, [sp, #0x4]
    64d4: f2e12cc0     	movk	x0, #0x966, lsl #48
    64d8: f9400113     	ldr	x19, [x8]
    64dc: f9400274     	ldr	x20, [x19]
    64e0: aa1403e1     	mov	x1, x20
    64e4: 940014ff     	bl	0xb8e0 <__cfi_slowpath@plt>
    64e8: f9401e88     	ldr	x8, [x20, #0x38]
    64ec: b0ffffe1     	adrp	x1, 0x3000
    64f0: 91288421     	add	x1, x1, #0xa21
    64f4: 910013e2     	add	x2, sp, #0x4
    64f8: aa1303e0     	mov	x0, x19
    64fc: d63f0100     	blr	x8
    6500: b94007e0     	ldr	w0, [sp, #0x4]
    6504: f94016a8     	ldr	x8, [x21, #0x28]
    6508: f94007e9     	ldr	x9, [sp, #0x8]
    650c: eb09011f     	cmp	x8, x9
    6510: 540000e1     	b.ne	0x652c <.text+0x52c>
    6514: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6518: f94013f5     	ldr	x21, [sp, #0x20]
    651c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6520: 910103ff     	add	sp, sp, #0x40
    6524: d50323bf     	autiasp
    6528: d65f03c0     	ret
    652c: 940014f1     	bl	0xb8f0 <__stack_chk_fail@plt>
    6530: d503233f     	paciasp
    6534: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    6538: f9000bf5     	str	x21, [sp, #0x10]
    653c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    6540: 910003fd     	mov	x29, sp
    6544: d0000028     	adrp	x8, 0xc000
    6548: f9415908     	ldr	x8, [x8, #0x2b0]
    654c: aa0003f5     	mov	x21, x0
    6550: d286e3a0     	mov	x0, #0x371d             // =14109
    6554: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6558: f9400113     	ldr	x19, [x8]
    655c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6560: f2e12cc0     	movk	x0, #0x966, lsl #48
    6564: f9400274     	ldr	x20, [x19]
    6568: aa1403e1     	mov	x1, x20
    656c: 940014dd     	bl	0xb8e0 <__cfi_slowpath@plt>
    6570: f9402288     	ldr	x8, [x20, #0x40]
    6574: b0ffffe1     	adrp	x1, 0x3000
    6578: 9124c021     	add	x1, x1, #0x930
    657c: aa1303e0     	mov	x0, x19
    6580: aa1503e2     	mov	x2, x21
    6584: d63f0100     	blr	x8
    6588: 394002a8     	ldrb	w8, [x21]
    658c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    6590: f9400bf5     	ldr	x21, [sp, #0x10]
    6594: 7100011f     	cmp	w8, #0x0
    6598: 1a9f07e0     	cset	w0, ne
    659c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    65a0: d50323bf     	autiasp
    65a4: d65f03c0     	ret
    65a8: d503233f     	paciasp
    65ac: d10143ff     	sub	sp, sp, #0x50
    65b0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    65b4: a9025ff8     	stp	x24, x23, [sp, #0x20]
    65b8: a90357f6     	stp	x22, x21, [sp, #0x30]
    65bc: a9044ff4     	stp	x20, x19, [sp, #0x40]
    65c0: 910043fd     	add	x29, sp, #0x10
    65c4: d53bd057     	mrs	x23, TPIDR_EL0
    65c8: f94016e8     	ldr	x8, [x23, #0x28]
    65cc: d0000038     	adrp	x24, 0xc000
    65d0: 528008c9     	mov	w9, #0x46               // =70
    65d4: aa0003f6     	mov	x22, x0
    65d8: f90007e8     	str	x8, [sp, #0x8]
    65dc: f9415b18     	ldr	x24, [x24, #0x2b0]
    65e0: 52804108     	mov	w8, #0x208              // =520
    65e4: 290027e8     	stp	w8, w9, [sp]
    65e8: d286e3a0     	mov	x0, #0x371d             // =14109
    65ec: f9400314     	ldr	x20, [x24]
    65f0: f2ac3560     	movk	x0, #0x61ab, lsl #16
    65f4: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    65f8: aa0103f3     	mov	x19, x1
    65fc: f9400295     	ldr	x21, [x20]
    6600: f2e12cc0     	movk	x0, #0x966, lsl #48
    6604: aa1503e1     	mov	x1, x21
    6608: 940014b6     	bl	0xb8e0 <__cfi_slowpath@plt>
    660c: f9401ea8     	ldr	x8, [x21, #0x38]
    6610: b0ffffe1     	adrp	x1, 0x3000
    6614: 913b9021     	add	x1, x1, #0xee4
    6618: 910013e2     	add	x2, sp, #0x4
    661c: aa1403e0     	mov	x0, x20
    6620: d63f0100     	blr	x8
    6624: f9400314     	ldr	x20, [x24]
    6628: d286e3a0     	mov	x0, #0x371d             // =14109
    662c: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6630: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6634: f9400295     	ldr	x21, [x20]
    6638: f2e12cc0     	movk	x0, #0x966, lsl #48
    663c: aa1503e1     	mov	x1, x21
    6640: 940014a8     	bl	0xb8e0 <__cfi_slowpath@plt>
    6644: f9401ea8     	ldr	x8, [x21, #0x38]
    6648: b0ffffe1     	adrp	x1, 0x3000
    664c: 9121d421     	add	x1, x1, #0x875
    6650: 910003e2     	mov	x2, sp
    6654: aa1403e0     	mov	x0, x20
    6658: d63f0100     	blr	x8
    665c: b94007e8     	ldr	w8, [sp, #0x4]
    6660: b90002c8     	str	w8, [x22]
    6664: b94003e8     	ldr	w8, [sp]
    6668: b9000268     	str	w8, [x19]
    666c: f94016e8     	ldr	x8, [x23, #0x28]
    6670: f94007e9     	ldr	x9, [sp, #0x8]
    6674: eb09011f     	cmp	x8, x9
    6678: 54000101     	b.ne	0x6698 <.text+0x698>
    667c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    6680: a94357f6     	ldp	x22, x21, [sp, #0x30]
    6684: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    6688: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    668c: 910143ff     	add	sp, sp, #0x50
    6690: d50323bf     	autiasp
    6694: d65f03c0     	ret
    6698: 94001496     	bl	0xb8f0 <__stack_chk_fail@plt>
    669c: d503233f     	paciasp
    66a0: d10103ff     	sub	sp, sp, #0x40
    66a4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    66a8: f90013f5     	str	x21, [sp, #0x20]
    66ac: a9034ff4     	stp	x20, x19, [sp, #0x30]
    66b0: 910043fd     	add	x29, sp, #0x10
    66b4: d53bd055     	mrs	x21, TPIDR_EL0
    66b8: f94016a8     	ldr	x8, [x21, #0x28]
    66bc: d286e3a0     	mov	x0, #0x371d             // =14109
    66c0: f2ac3560     	movk	x0, #0x61ab, lsl #16
    66c4: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    66c8: f90007e8     	str	x8, [sp, #0x8]
    66cc: d0000028     	adrp	x8, 0xc000
    66d0: f9415908     	ldr	x8, [x8, #0x2b0]
    66d4: b90007ff     	str	wzr, [sp, #0x4]
    66d8: f2e12cc0     	movk	x0, #0x966, lsl #48
    66dc: f9400113     	ldr	x19, [x8]
    66e0: f9400274     	ldr	x20, [x19]
    66e4: aa1403e1     	mov	x1, x20
    66e8: 9400147e     	bl	0xb8e0 <__cfi_slowpath@plt>
    66ec: f9401e88     	ldr	x8, [x20, #0x38]
    66f0: b0ffffe1     	adrp	x1, 0x3000
    66f4: 9136d021     	add	x1, x1, #0xdb4
    66f8: 910013e2     	add	x2, sp, #0x4
    66fc: aa1303e0     	mov	x0, x19
    6700: d63f0100     	blr	x8
    6704: b94007e8     	ldr	w8, [sp, #0x4]
    6708: f94016a9     	ldr	x9, [x21, #0x28]
    670c: f94007ea     	ldr	x10, [sp, #0x8]
    6710: 7100051f     	cmp	w8, #0x1
    6714: 1a9f17e0     	cset	w0, eq
    6718: eb0a013f     	cmp	x9, x10
    671c: 540000e1     	b.ne	0x6738 <.text+0x738>
    6720: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6724: f94013f5     	ldr	x21, [sp, #0x20]
    6728: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    672c: 910103ff     	add	sp, sp, #0x40
    6730: d50323bf     	autiasp
    6734: d65f03c0     	ret
    6738: 9400146e     	bl	0xb8f0 <__stack_chk_fail@plt>
    673c: d503233f     	paciasp
    6740: d10103ff     	sub	sp, sp, #0x40
    6744: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6748: f90013f5     	str	x21, [sp, #0x20]
    674c: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6750: 910043fd     	add	x29, sp, #0x10
    6754: d53bd055     	mrs	x21, TPIDR_EL0
    6758: f94016a8     	ldr	x8, [x21, #0x28]
    675c: d286e3a0     	mov	x0, #0x371d             // =14109
    6760: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6764: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6768: f90007e8     	str	x8, [sp, #0x8]
    676c: d0000028     	adrp	x8, 0xc000
    6770: f9415908     	ldr	x8, [x8, #0x2b0]
    6774: b90007ff     	str	wzr, [sp, #0x4]
    6778: f2e12cc0     	movk	x0, #0x966, lsl #48
    677c: f9400113     	ldr	x19, [x8]
    6780: f9400274     	ldr	x20, [x19]
    6784: aa1403e1     	mov	x1, x20
    6788: 94001456     	bl	0xb8e0 <__cfi_slowpath@plt>
    678c: f9401e88     	ldr	x8, [x20, #0x38]
    6790: b0ffffe1     	adrp	x1, 0x3000
    6794: 912edc21     	add	x1, x1, #0xbb7
    6798: 910013e2     	add	x2, sp, #0x4
    679c: aa1303e0     	mov	x0, x19
    67a0: d63f0100     	blr	x8
    67a4: b94007e8     	ldr	w8, [sp, #0x4]
    67a8: f94016a9     	ldr	x9, [x21, #0x28]
    67ac: f94007ea     	ldr	x10, [sp, #0x8]
    67b0: 7100051f     	cmp	w8, #0x1
    67b4: 1a9f17e0     	cset	w0, eq
    67b8: eb0a013f     	cmp	x9, x10
    67bc: 540000e1     	b.ne	0x67d8 <.text+0x7d8>
    67c0: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    67c4: f94013f5     	ldr	x21, [sp, #0x20]
    67c8: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    67cc: 910103ff     	add	sp, sp, #0x40
    67d0: d50323bf     	autiasp
    67d4: d65f03c0     	ret
    67d8: 94001446     	bl	0xb8f0 <__stack_chk_fail@plt>
    67dc: d503233f     	paciasp
    67e0: d10103ff     	sub	sp, sp, #0x40
    67e4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    67e8: f90013f5     	str	x21, [sp, #0x20]
    67ec: a9034ff4     	stp	x20, x19, [sp, #0x30]
    67f0: 910043fd     	add	x29, sp, #0x10
    67f4: d53bd055     	mrs	x21, TPIDR_EL0
    67f8: f94016a8     	ldr	x8, [x21, #0x28]
    67fc: d286e3a0     	mov	x0, #0x371d             // =14109
    6800: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6804: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6808: f90007e8     	str	x8, [sp, #0x8]
    680c: d0000028     	adrp	x8, 0xc000
    6810: f9415908     	ldr	x8, [x8, #0x2b0]
    6814: b90007ff     	str	wzr, [sp, #0x4]
    6818: f2e12cc0     	movk	x0, #0x966, lsl #48
    681c: f9400113     	ldr	x19, [x8]
    6820: f9400274     	ldr	x20, [x19]
    6824: aa1403e1     	mov	x1, x20
    6828: 9400142e     	bl	0xb8e0 <__cfi_slowpath@plt>
    682c: f9401e88     	ldr	x8, [x20, #0x38]
    6830: b0ffffe1     	adrp	x1, 0x3000
    6834: 913de021     	add	x1, x1, #0xf78
    6838: 910013e2     	add	x2, sp, #0x4
    683c: aa1303e0     	mov	x0, x19
    6840: d63f0100     	blr	x8
    6844: b94007e8     	ldr	w8, [sp, #0x4]
    6848: f94016a9     	ldr	x9, [x21, #0x28]
    684c: f94007ea     	ldr	x10, [sp, #0x8]
    6850: 7100051f     	cmp	w8, #0x1
    6854: 1a9f17e0     	cset	w0, eq
    6858: eb0a013f     	cmp	x9, x10
    685c: 540000e1     	b.ne	0x6878 <.text+0x878>
    6860: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6864: f94013f5     	ldr	x21, [sp, #0x20]
    6868: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    686c: 910103ff     	add	sp, sp, #0x40
    6870: d50323bf     	autiasp
    6874: d65f03c0     	ret
    6878: 9400141e     	bl	0xb8f0 <__stack_chk_fail@plt>
    687c: d503233f     	paciasp
    6880: d10103ff     	sub	sp, sp, #0x40
    6884: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6888: f90013f5     	str	x21, [sp, #0x20]
    688c: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6890: 910043fd     	add	x29, sp, #0x10
    6894: d53bd055     	mrs	x21, TPIDR_EL0
    6898: f94016a8     	ldr	x8, [x21, #0x28]
    689c: 12800009     	mov	w9, #-0x1               // =-1
    68a0: 7100081f     	cmp	w0, #0x2
    68a4: f90007e8     	str	x8, [sp, #0x8]
    68a8: b90007e9     	str	w9, [sp, #0x4]
    68ac: 54000400     	b.eq	0x692c <.text+0x92c>
    68b0: 7100041f     	cmp	w0, #0x1
    68b4: 54000200     	b.eq	0x68f4 <.text+0x8f4>
    68b8: 350005a0     	cbnz	w0, 0x696c <.text+0x96c>
    68bc: d0000028     	adrp	x8, 0xc000
    68c0: f9415908     	ldr	x8, [x8, #0x2b0]
    68c4: d286e3a0     	mov	x0, #0x371d             // =14109
    68c8: f2ac3560     	movk	x0, #0x61ab, lsl #16
    68cc: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    68d0: f9400113     	ldr	x19, [x8]
    68d4: f2e12cc0     	movk	x0, #0x966, lsl #48
    68d8: f9400274     	ldr	x20, [x19]
    68dc: aa1403e1     	mov	x1, x20
    68e0: 94001400     	bl	0xb8e0 <__cfi_slowpath@plt>
    68e4: f9401e88     	ldr	x8, [x20, #0x38]
    68e8: b0ffffe1     	adrp	x1, 0x3000
    68ec: 913bf421     	add	x1, x1, #0xefd
    68f0: 1400001c     	b	0x6960 <.text+0x960>
    68f4: d0000028     	adrp	x8, 0xc000
    68f8: f9415908     	ldr	x8, [x8, #0x2b0]
    68fc: d286e3a0     	mov	x0, #0x371d             // =14109
    6900: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6904: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6908: f9400113     	ldr	x19, [x8]
    690c: f2e12cc0     	movk	x0, #0x966, lsl #48
    6910: f9400274     	ldr	x20, [x19]
    6914: aa1403e1     	mov	x1, x20
    6918: 940013f2     	bl	0xb8e0 <__cfi_slowpath@plt>
    691c: f9401e88     	ldr	x8, [x20, #0x38]
    6920: b0ffffe1     	adrp	x1, 0x3000
    6924: 91381021     	add	x1, x1, #0xe04
    6928: 1400000e     	b	0x6960 <.text+0x960>
    692c: d0000028     	adrp	x8, 0xc000
    6930: f9415908     	ldr	x8, [x8, #0x2b0]
    6934: d286e3a0     	mov	x0, #0x371d             // =14109
    6938: f2ac3560     	movk	x0, #0x61ab, lsl #16
    693c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6940: f9400113     	ldr	x19, [x8]
    6944: f2e12cc0     	movk	x0, #0x966, lsl #48
    6948: f9400274     	ldr	x20, [x19]
    694c: aa1403e1     	mov	x1, x20
    6950: 940013e4     	bl	0xb8e0 <__cfi_slowpath@plt>
    6954: f9401e88     	ldr	x8, [x20, #0x38]
    6958: b0ffffe1     	adrp	x1, 0x3000
    695c: 91225c21     	add	x1, x1, #0x897
    6960: 910013e2     	add	x2, sp, #0x4
    6964: aa1303e0     	mov	x0, x19
    6968: d63f0100     	blr	x8
    696c: b94007e0     	ldr	w0, [sp, #0x4]
    6970: f94016a8     	ldr	x8, [x21, #0x28]
    6974: f94007e9     	ldr	x9, [sp, #0x8]
    6978: eb09011f     	cmp	x8, x9
    697c: 540000e1     	b.ne	0x6998 <.text+0x998>
    6980: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6984: f94013f5     	ldr	x21, [sp, #0x20]
    6988: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    698c: 910103ff     	add	sp, sp, #0x40
    6990: d50323bf     	autiasp
    6994: d65f03c0     	ret
    6998: 940013d6     	bl	0xb8f0 <__stack_chk_fail@plt>
    699c: d503233f     	paciasp
    69a0: d10103ff     	sub	sp, sp, #0x40
    69a4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    69a8: f90013f5     	str	x21, [sp, #0x20]
    69ac: a9034ff4     	stp	x20, x19, [sp, #0x30]
    69b0: 910043fd     	add	x29, sp, #0x10
    69b4: d53bd055     	mrs	x21, TPIDR_EL0
    69b8: f94016a8     	ldr	x8, [x21, #0x28]
    69bc: d286e3a0     	mov	x0, #0x371d             // =14109
    69c0: f2ac3560     	movk	x0, #0x61ab, lsl #16
    69c4: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    69c8: f90007e8     	str	x8, [sp, #0x8]
    69cc: d0000028     	adrp	x8, 0xc000
    69d0: f9415908     	ldr	x8, [x8, #0x2b0]
    69d4: b90007ff     	str	wzr, [sp, #0x4]
    69d8: f2e12cc0     	movk	x0, #0x966, lsl #48
    69dc: f9400113     	ldr	x19, [x8]
    69e0: f9400274     	ldr	x20, [x19]
    69e4: aa1403e1     	mov	x1, x20
    69e8: 940013be     	bl	0xb8e0 <__cfi_slowpath@plt>
    69ec: f9401e88     	ldr	x8, [x20, #0x38]
    69f0: b0ffffe1     	adrp	x1, 0x3000
    69f4: 91305821     	add	x1, x1, #0xc16
    69f8: 910013e2     	add	x2, sp, #0x4
    69fc: aa1303e0     	mov	x0, x19
    6a00: d63f0100     	blr	x8
    6a04: b94007e0     	ldr	w0, [sp, #0x4]
    6a08: f94016a8     	ldr	x8, [x21, #0x28]
    6a0c: f94007e9     	ldr	x9, [sp, #0x8]
    6a10: eb09011f     	cmp	x8, x9
    6a14: 540000e1     	b.ne	0x6a30 <.text+0xa30>
    6a18: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6a1c: f94013f5     	ldr	x21, [sp, #0x20]
    6a20: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6a24: 910103ff     	add	sp, sp, #0x40
    6a28: d50323bf     	autiasp
    6a2c: d65f03c0     	ret
    6a30: 940013b0     	bl	0xb8f0 <__stack_chk_fail@plt>
    6a34: d503233f     	paciasp
    6a38: d10103ff     	sub	sp, sp, #0x40
    6a3c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6a40: f90013f5     	str	x21, [sp, #0x20]
    6a44: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6a48: 910043fd     	add	x29, sp, #0x10
    6a4c: d53bd055     	mrs	x21, TPIDR_EL0
    6a50: f94016a8     	ldr	x8, [x21, #0x28]
    6a54: d286e3a0     	mov	x0, #0x371d             // =14109
    6a58: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6a5c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6a60: f90007e8     	str	x8, [sp, #0x8]
    6a64: d0000028     	adrp	x8, 0xc000
    6a68: f9415908     	ldr	x8, [x8, #0x2b0]
    6a6c: b90007ff     	str	wzr, [sp, #0x4]
    6a70: f2e12cc0     	movk	x0, #0x966, lsl #48
    6a74: f9400113     	ldr	x19, [x8]
    6a78: f9400274     	ldr	x20, [x19]
    6a7c: aa1403e1     	mov	x1, x20
    6a80: 94001398     	bl	0xb8e0 <__cfi_slowpath@plt>
    6a84: f9401e88     	ldr	x8, [x20, #0x38]
    6a88: b0ffffe1     	adrp	x1, 0x3000
    6a8c: 9139c821     	add	x1, x1, #0xe72
    6a90: 910013e2     	add	x2, sp, #0x4
    6a94: aa1303e0     	mov	x0, x19
    6a98: d63f0100     	blr	x8
    6a9c: b94007e8     	ldr	w8, [sp, #0x4]
    6aa0: f94016a9     	ldr	x9, [x21, #0x28]
    6aa4: f94007ea     	ldr	x10, [sp, #0x8]
    6aa8: 7100051f     	cmp	w8, #0x1
    6aac: 1a9f17e0     	cset	w0, eq
    6ab0: eb0a013f     	cmp	x9, x10
    6ab4: 540000e1     	b.ne	0x6ad0 <.text+0xad0>
    6ab8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6abc: f94013f5     	ldr	x21, [sp, #0x20]
    6ac0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6ac4: 910103ff     	add	sp, sp, #0x40
    6ac8: d50323bf     	autiasp
    6acc: d65f03c0     	ret
    6ad0: 94001388     	bl	0xb8f0 <__stack_chk_fail@plt>
    6ad4: d503233f     	paciasp
    6ad8: d10103ff     	sub	sp, sp, #0x40
    6adc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6ae0: f90013f5     	str	x21, [sp, #0x20]
    6ae4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6ae8: 910043fd     	add	x29, sp, #0x10
    6aec: d53bd055     	mrs	x21, TPIDR_EL0
    6af0: f94016a8     	ldr	x8, [x21, #0x28]
    6af4: d286e3a0     	mov	x0, #0x371d             // =14109
    6af8: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6afc: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6b00: f90007e8     	str	x8, [sp, #0x8]
    6b04: d0000028     	adrp	x8, 0xc000
    6b08: f9415908     	ldr	x8, [x8, #0x2b0]
    6b0c: b90007ff     	str	wzr, [sp, #0x4]
    6b10: f2e12cc0     	movk	x0, #0x966, lsl #48
    6b14: f9400113     	ldr	x19, [x8]
    6b18: f9400274     	ldr	x20, [x19]
    6b1c: aa1403e1     	mov	x1, x20
    6b20: 94001370     	bl	0xb8e0 <__cfi_slowpath@plt>
    6b24: f9401e88     	ldr	x8, [x20, #0x38]
    6b28: b0ffffe1     	adrp	x1, 0x3000
    6b2c: 9135bc21     	add	x1, x1, #0xd6f
    6b30: 910013e2     	add	x2, sp, #0x4
    6b34: aa1303e0     	mov	x0, x19
    6b38: d63f0100     	blr	x8
    6b3c: b94007e8     	ldr	w8, [sp, #0x4]
    6b40: f94016a9     	ldr	x9, [x21, #0x28]
    6b44: f94007ea     	ldr	x10, [sp, #0x8]
    6b48: 7100051f     	cmp	w8, #0x1
    6b4c: 1a9f17e0     	cset	w0, eq
    6b50: eb0a013f     	cmp	x9, x10
    6b54: 540000e1     	b.ne	0x6b70 <.text+0xb70>
    6b58: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6b5c: f94013f5     	ldr	x21, [sp, #0x20]
    6b60: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6b64: 910103ff     	add	sp, sp, #0x40
    6b68: d50323bf     	autiasp
    6b6c: d65f03c0     	ret
    6b70: 94001360     	bl	0xb8f0 <__stack_chk_fail@plt>
    6b74: d503233f     	paciasp
    6b78: d10103ff     	sub	sp, sp, #0x40
    6b7c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6b80: f90013f5     	str	x21, [sp, #0x20]
    6b84: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6b88: 910043fd     	add	x29, sp, #0x10
    6b8c: d53bd055     	mrs	x21, TPIDR_EL0
    6b90: f94016a8     	ldr	x8, [x21, #0x28]
    6b94: d286e3a0     	mov	x0, #0x371d             // =14109
    6b98: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6b9c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6ba0: f90007e8     	str	x8, [sp, #0x8]
    6ba4: d0000028     	adrp	x8, 0xc000
    6ba8: f9415908     	ldr	x8, [x8, #0x2b0]
    6bac: b90007ff     	str	wzr, [sp, #0x4]
    6bb0: f2e12cc0     	movk	x0, #0x966, lsl #48
    6bb4: f9400113     	ldr	x19, [x8]
    6bb8: f9400274     	ldr	x20, [x19]
    6bbc: aa1403e1     	mov	x1, x20
    6bc0: 94001348     	bl	0xb8e0 <__cfi_slowpath@plt>
    6bc4: f9401e88     	ldr	x8, [x20, #0x38]
    6bc8: b0ffffe1     	adrp	x1, 0x3000
    6bcc: 912f6021     	add	x1, x1, #0xbd8
    6bd0: 910013e2     	add	x2, sp, #0x4
    6bd4: aa1303e0     	mov	x0, x19
    6bd8: d63f0100     	blr	x8
    6bdc: b94007e8     	ldr	w8, [sp, #0x4]
    6be0: f94016a9     	ldr	x9, [x21, #0x28]
    6be4: f94007ea     	ldr	x10, [sp, #0x8]
    6be8: 7100051f     	cmp	w8, #0x1
    6bec: 1a9f17e0     	cset	w0, eq
    6bf0: eb0a013f     	cmp	x9, x10
    6bf4: 540000e1     	b.ne	0x6c10 <.text+0xc10>
    6bf8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6bfc: f94013f5     	ldr	x21, [sp, #0x20]
    6c00: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6c04: 910103ff     	add	sp, sp, #0x40
    6c08: d50323bf     	autiasp
    6c0c: d65f03c0     	ret
    6c10: 94001338     	bl	0xb8f0 <__stack_chk_fail@plt>
    6c14: d503233f     	paciasp
    6c18: d10103ff     	sub	sp, sp, #0x40
    6c1c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6c20: f90013f5     	str	x21, [sp, #0x20]
    6c24: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6c28: 910043fd     	add	x29, sp, #0x10
    6c2c: d53bd055     	mrs	x21, TPIDR_EL0
    6c30: f94016a8     	ldr	x8, [x21, #0x28]
    6c34: d286e3a0     	mov	x0, #0x371d             // =14109
    6c38: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6c3c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6c40: f90007e8     	str	x8, [sp, #0x8]
    6c44: d0000028     	adrp	x8, 0xc000
    6c48: f9415908     	ldr	x8, [x8, #0x2b0]
    6c4c: b90007ff     	str	wzr, [sp, #0x4]
    6c50: f2e12cc0     	movk	x0, #0x966, lsl #48
    6c54: f9400113     	ldr	x19, [x8]
    6c58: f9400274     	ldr	x20, [x19]
    6c5c: aa1403e1     	mov	x1, x20
    6c60: 94001320     	bl	0xb8e0 <__cfi_slowpath@plt>
    6c64: f9401e88     	ldr	x8, [x20, #0x38]
    6c68: b0ffffe1     	adrp	x1, 0x3000
    6c6c: 911e9821     	add	x1, x1, #0x7a6
    6c70: 910013e2     	add	x2, sp, #0x4
    6c74: aa1303e0     	mov	x0, x19
    6c78: d63f0100     	blr	x8
    6c7c: b94007e8     	ldr	w8, [sp, #0x4]
    6c80: f94016a9     	ldr	x9, [x21, #0x28]
    6c84: f94007ea     	ldr	x10, [sp, #0x8]
    6c88: 7100051f     	cmp	w8, #0x1
    6c8c: 1a9f17e0     	cset	w0, eq
    6c90: eb0a013f     	cmp	x9, x10
    6c94: 540000e1     	b.ne	0x6cb0 <.text+0xcb0>
    6c98: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6c9c: f94013f5     	ldr	x21, [sp, #0x20]
    6ca0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6ca4: 910103ff     	add	sp, sp, #0x40
    6ca8: d50323bf     	autiasp
    6cac: d65f03c0     	ret
    6cb0: 94001310     	bl	0xb8f0 <__stack_chk_fail@plt>
    6cb4: d503233f     	paciasp
    6cb8: d10103ff     	sub	sp, sp, #0x40
    6cbc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6cc0: f90013f5     	str	x21, [sp, #0x20]
    6cc4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6cc8: 910043fd     	add	x29, sp, #0x10
    6ccc: d53bd055     	mrs	x21, TPIDR_EL0
    6cd0: f94016a8     	ldr	x8, [x21, #0x28]
    6cd4: d286e3a0     	mov	x0, #0x371d             // =14109
    6cd8: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6cdc: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6ce0: f90007e8     	str	x8, [sp, #0x8]
    6ce4: d0000028     	adrp	x8, 0xc000
    6ce8: f9415908     	ldr	x8, [x8, #0x2b0]
    6cec: b90007ff     	str	wzr, [sp, #0x4]
    6cf0: f2e12cc0     	movk	x0, #0x966, lsl #48
    6cf4: f9400113     	ldr	x19, [x8]
    6cf8: f9400274     	ldr	x20, [x19]
    6cfc: aa1403e1     	mov	x1, x20
    6d00: 940012f8     	bl	0xb8e0 <__cfi_slowpath@plt>
    6d04: f9401e88     	ldr	x8, [x20, #0x38]
    6d08: b0ffffe1     	adrp	x1, 0x3000
    6d0c: 91253021     	add	x1, x1, #0x94c
    6d10: 910013e2     	add	x2, sp, #0x4
    6d14: aa1303e0     	mov	x0, x19
    6d18: d63f0100     	blr	x8
    6d1c: b94007e8     	ldr	w8, [sp, #0x4]
    6d20: f94016a9     	ldr	x9, [x21, #0x28]
    6d24: f94007ea     	ldr	x10, [sp, #0x8]
    6d28: 7100011f     	cmp	w8, #0x0
    6d2c: 1a9f17e0     	cset	w0, eq
    6d30: eb0a013f     	cmp	x9, x10
    6d34: 540000e1     	b.ne	0x6d50 <.text+0xd50>
    6d38: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6d3c: f94013f5     	ldr	x21, [sp, #0x20]
    6d40: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6d44: 910103ff     	add	sp, sp, #0x40
    6d48: d50323bf     	autiasp
    6d4c: d65f03c0     	ret
    6d50: 940012e8     	bl	0xb8f0 <__stack_chk_fail@plt>
    6d54: d503233f     	paciasp
    6d58: d10103ff     	sub	sp, sp, #0x40
    6d5c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6d60: f90013f5     	str	x21, [sp, #0x20]
    6d64: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6d68: 910043fd     	add	x29, sp, #0x10
    6d6c: d53bd055     	mrs	x21, TPIDR_EL0
    6d70: f94016a8     	ldr	x8, [x21, #0x28]
    6d74: d286e3a0     	mov	x0, #0x371d             // =14109
    6d78: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6d7c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6d80: f90007e8     	str	x8, [sp, #0x8]
    6d84: d0000028     	adrp	x8, 0xc000
    6d88: f9415908     	ldr	x8, [x8, #0x2b0]
    6d8c: b90007ff     	str	wzr, [sp, #0x4]
    6d90: f2e12cc0     	movk	x0, #0x966, lsl #48
    6d94: f9400113     	ldr	x19, [x8]
    6d98: f9400274     	ldr	x20, [x19]
    6d9c: aa1403e1     	mov	x1, x20
    6da0: 940012d0     	bl	0xb8e0 <__cfi_slowpath@plt>
    6da4: f9401e88     	ldr	x8, [x20, #0x38]
    6da8: b0ffffe1     	adrp	x1, 0x3000
    6dac: 912c8421     	add	x1, x1, #0xb21
    6db0: 910013e2     	add	x2, sp, #0x4
    6db4: aa1303e0     	mov	x0, x19
    6db8: d63f0100     	blr	x8
    6dbc: b94007e8     	ldr	w8, [sp, #0x4]
    6dc0: f94016a9     	ldr	x9, [x21, #0x28]
    6dc4: f94007ea     	ldr	x10, [sp, #0x8]
    6dc8: 7100051f     	cmp	w8, #0x1
    6dcc: 1a9f17e0     	cset	w0, eq
    6dd0: eb0a013f     	cmp	x9, x10
    6dd4: 540000e1     	b.ne	0x6df0 <.text+0xdf0>
    6dd8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6ddc: f94013f5     	ldr	x21, [sp, #0x20]
    6de0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6de4: 910103ff     	add	sp, sp, #0x40
    6de8: d50323bf     	autiasp
    6dec: d65f03c0     	ret
    6df0: 940012c0     	bl	0xb8f0 <__stack_chk_fail@plt>
    6df4: d503233f     	paciasp
    6df8: d10103ff     	sub	sp, sp, #0x40
    6dfc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6e00: f90013f5     	str	x21, [sp, #0x20]
    6e04: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6e08: 910043fd     	add	x29, sp, #0x10
    6e0c: d53bd055     	mrs	x21, TPIDR_EL0
    6e10: f94016a8     	ldr	x8, [x21, #0x28]
    6e14: d286e3a0     	mov	x0, #0x371d             // =14109
    6e18: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6e1c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6e20: f90007e8     	str	x8, [sp, #0x8]
    6e24: d0000028     	adrp	x8, 0xc000
    6e28: f9415908     	ldr	x8, [x8, #0x2b0]
    6e2c: b90007ff     	str	wzr, [sp, #0x4]
    6e30: f2e12cc0     	movk	x0, #0x966, lsl #48
    6e34: f9400113     	ldr	x19, [x8]
    6e38: f9400274     	ldr	x20, [x19]
    6e3c: aa1403e1     	mov	x1, x20
    6e40: 940012a8     	bl	0xb8e0 <__cfi_slowpath@plt>
    6e44: f9401e88     	ldr	x8, [x20, #0x38]
    6e48: b0ffffe1     	adrp	x1, 0x3000
    6e4c: 913c8421     	add	x1, x1, #0xf21
    6e50: 910013e2     	add	x2, sp, #0x4
    6e54: aa1303e0     	mov	x0, x19
    6e58: d63f0100     	blr	x8
    6e5c: b94007e8     	ldr	w8, [sp, #0x4]
    6e60: f94016a9     	ldr	x9, [x21, #0x28]
    6e64: f94007ea     	ldr	x10, [sp, #0x8]
    6e68: 7100051f     	cmp	w8, #0x1
    6e6c: 1a9f17e0     	cset	w0, eq
    6e70: eb0a013f     	cmp	x9, x10
    6e74: 540000e1     	b.ne	0x6e90 <.text+0xe90>
    6e78: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6e7c: f94013f5     	ldr	x21, [sp, #0x20]
    6e80: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6e84: 910103ff     	add	sp, sp, #0x40
    6e88: d50323bf     	autiasp
    6e8c: d65f03c0     	ret
    6e90: 94001298     	bl	0xb8f0 <__stack_chk_fail@plt>
    6e94: d503233f     	paciasp
    6e98: d10103ff     	sub	sp, sp, #0x40
    6e9c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6ea0: f90013f5     	str	x21, [sp, #0x20]
    6ea4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6ea8: 910043fd     	add	x29, sp, #0x10
    6eac: d53bd055     	mrs	x21, TPIDR_EL0
    6eb0: f94016a8     	ldr	x8, [x21, #0x28]
    6eb4: d286e3a0     	mov	x0, #0x371d             // =14109
    6eb8: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6ebc: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6ec0: f90007e8     	str	x8, [sp, #0x8]
    6ec4: d0000028     	adrp	x8, 0xc000
    6ec8: f9415908     	ldr	x8, [x8, #0x2b0]
    6ecc: b90007ff     	str	wzr, [sp, #0x4]
    6ed0: f2e12cc0     	movk	x0, #0x966, lsl #48
    6ed4: f9400113     	ldr	x19, [x8]
    6ed8: f9400274     	ldr	x20, [x19]
    6edc: aa1403e1     	mov	x1, x20
    6ee0: 94001280     	bl	0xb8e0 <__cfi_slowpath@plt>
    6ee4: f9401e88     	ldr	x8, [x20, #0x38]
    6ee8: b0ffffe1     	adrp	x1, 0x3000
    6eec: 913a4821     	add	x1, x1, #0xe92
    6ef0: 910013e2     	add	x2, sp, #0x4
    6ef4: aa1303e0     	mov	x0, x19
    6ef8: d63f0100     	blr	x8
    6efc: b94007e8     	ldr	w8, [sp, #0x4]
    6f00: f94016a9     	ldr	x9, [x21, #0x28]
    6f04: f94007ea     	ldr	x10, [sp, #0x8]
    6f08: 7100051f     	cmp	w8, #0x1
    6f0c: 1a9f17e0     	cset	w0, eq
    6f10: eb0a013f     	cmp	x9, x10
    6f14: 540000e1     	b.ne	0x6f30 <.text+0xf30>
    6f18: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6f1c: f94013f5     	ldr	x21, [sp, #0x20]
    6f20: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6f24: 910103ff     	add	sp, sp, #0x40
    6f28: d50323bf     	autiasp
    6f2c: d65f03c0     	ret
    6f30: 94001270     	bl	0xb8f0 <__stack_chk_fail@plt>
    6f34: d503233f     	paciasp
    6f38: d10103ff     	sub	sp, sp, #0x40
    6f3c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6f40: f90013f5     	str	x21, [sp, #0x20]
    6f44: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6f48: 910043fd     	add	x29, sp, #0x10
    6f4c: d53bd055     	mrs	x21, TPIDR_EL0
    6f50: f94016a8     	ldr	x8, [x21, #0x28]
    6f54: d286e3a0     	mov	x0, #0x371d             // =14109
    6f58: f2ac3560     	movk	x0, #0x61ab, lsl #16
    6f5c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    6f60: f90007e8     	str	x8, [sp, #0x8]
    6f64: d0000028     	adrp	x8, 0xc000
    6f68: f9415908     	ldr	x8, [x8, #0x2b0]
    6f6c: b90007ff     	str	wzr, [sp, #0x4]
    6f70: f2e12cc0     	movk	x0, #0x966, lsl #48
    6f74: f9400113     	ldr	x19, [x8]
    6f78: f9400274     	ldr	x20, [x19]
    6f7c: aa1403e1     	mov	x1, x20
    6f80: 94001258     	bl	0xb8e0 <__cfi_slowpath@plt>
    6f84: f9401e88     	ldr	x8, [x20, #0x38]
    6f88: b0ffffe1     	adrp	x1, 0x3000
    6f8c: 91240c21     	add	x1, x1, #0x903
    6f90: 910013e2     	add	x2, sp, #0x4
    6f94: aa1303e0     	mov	x0, x19
    6f98: d63f0100     	blr	x8
    6f9c: b94007e8     	ldr	w8, [sp, #0x4]
    6fa0: f94016a9     	ldr	x9, [x21, #0x28]
    6fa4: f94007ea     	ldr	x10, [sp, #0x8]
    6fa8: 7100051f     	cmp	w8, #0x1
    6fac: 1a9f17e0     	cset	w0, eq
    6fb0: eb0a013f     	cmp	x9, x10
    6fb4: 540000e1     	b.ne	0x6fd0 <.text+0xfd0>
    6fb8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6fbc: f94013f5     	ldr	x21, [sp, #0x20]
    6fc0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6fc4: 910103ff     	add	sp, sp, #0x40
    6fc8: d50323bf     	autiasp
    6fcc: d65f03c0     	ret
    6fd0: 94001248     	bl	0xb8f0 <__stack_chk_fail@plt>
    6fd4: d503233f     	paciasp
    6fd8: d10243ff     	sub	sp, sp, #0x90
    6fdc: a9057bfd     	stp	x29, x30, [sp, #0x50]
    6fe0: a9065ff8     	stp	x24, x23, [sp, #0x60]
    6fe4: a90757f6     	stp	x22, x21, [sp, #0x70]
    6fe8: a9084ff4     	stp	x20, x19, [sp, #0x80]
    6fec: 910143fd     	add	x29, sp, #0x50
    6ff0: d53bd057     	mrs	x23, TPIDR_EL0
    6ff4: f94016e8     	ldr	x8, [x23, #0x28]
    6ff8: d0000038     	adrp	x24, 0xc000
    6ffc: f9415b18     	ldr	x24, [x24, #0x2b0]
    7000: 6f00e400     	movi	v0.2d, #0000000000000000
    7004: f81f83a8     	stur	x8, [x29, #-0x8]
    7008: ad0103e0     	stp	q0, q0, [sp, #0x20]
    700c: f9400315     	ldr	x21, [x24]
    7010: ad0003e0     	stp	q0, q0, [sp]
    7014: aa0003f4     	mov	x20, x0
    7018: d286e3a0     	mov	x0, #0x371d             // =14109
    701c: f94002b6     	ldr	x22, [x21]
    7020: f2ac3560     	movk	x0, #0x61ab, lsl #16
    7024: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    7028: aa0103f3     	mov	x19, x1
    702c: f2e12cc0     	movk	x0, #0x966, lsl #48
    7030: aa1603e1     	mov	x1, x22
    7034: 9400122b     	bl	0xb8e0 <__cfi_slowpath@plt>
    7038: f94022c8     	ldr	x8, [x22, #0x40]
    703c: 90ffffe1     	adrp	x1, 0x3000
    7040: 91338421     	add	x1, x1, #0xce1
    7044: 910003e2     	mov	x2, sp
    7048: aa1503e0     	mov	x0, x21
    704c: d63f0100     	blr	x8
    7050: 340001a0     	cbz	w0, 0x7084 <.text+0x1084>
    7054: 12800bc0     	mov	w0, #-0x5f              // =-95
    7058: f94016e8     	ldr	x8, [x23, #0x28]
    705c: f85f83a9     	ldur	x9, [x29, #-0x8]
    7060: eb09011f     	cmp	x8, x9
    7064: 54000961     	b.ne	0x7190 <.text+0x1190>
    7068: a9484ff4     	ldp	x20, x19, [sp, #0x80]
    706c: a94757f6     	ldp	x22, x21, [sp, #0x70]
    7070: a9465ff8     	ldp	x24, x23, [sp, #0x60]
    7074: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    7078: 910243ff     	add	sp, sp, #0x90
    707c: d50323bf     	autiasp
    7080: d65f03c0     	ret
    7084: 90ffffe1     	adrp	x1, 0x3000
    7088: 912ff421     	add	x1, x1, #0xbfd
    708c: 910003e0     	mov	x0, sp
    7090: aa1403e2     	mov	x2, x20
    7094: aa1303e3     	mov	x3, x19
    7098: 9400121a     	bl	0xb900 <sscanf@plt>
    709c: f9400315     	ldr	x21, [x24]
    70a0: d286e3a0     	mov	x0, #0x371d             // =14109
    70a4: f2ac3560     	movk	x0, #0x61ab, lsl #16
    70a8: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    70ac: f94002b6     	ldr	x22, [x21]
    70b0: f2e12cc0     	movk	x0, #0x966, lsl #48
    70b4: aa1603e1     	mov	x1, x22
    70b8: 9400120a     	bl	0xb8e0 <__cfi_slowpath@plt>
    70bc: f94022c8     	ldr	x8, [x22, #0x40]
    70c0: 90ffffe1     	adrp	x1, 0x3000
    70c4: 9138a421     	add	x1, x1, #0xe29
    70c8: 910003e2     	mov	x2, sp
    70cc: aa1503e0     	mov	x0, x21
    70d0: d63f0100     	blr	x8
    70d4: b94003e8     	ldr	w8, [sp]
    70d8: 528caf49     	mov	w9, #0x657a             // =25978
    70dc: 72ae6ea9     	movk	w9, #0x7375, lsl #16
    70e0: 6b09011f     	cmp	w8, w9
    70e4: 540003a0     	b.eq	0x7158 <.text+0x1158>
    70e8: b94003e8     	ldr	w8, [sp]
    70ec: 528d0e89     	mov	w9, #0x6874             // =26740
    70f0: 72ae4de9     	movk	w9, #0x726f, lsl #16
    70f4: 6b09011f     	cmp	w8, w9
    70f8: 54000300     	b.eq	0x7158 <.text+0x1158>
    70fc: b94003e8     	ldr	w8, [sp]
    7100: 528ded89     	mov	w9, #0x6f6c             // =28524
    7104: 72ad2d69     	movk	w9, #0x696b, lsl #16
    7108: 6b09011f     	cmp	w8, w9
    710c: 54000260     	b.eq	0x7158 <.text+0x1158>
    7110: b94003e8     	ldr	w8, [sp]
    7114: 79400be9     	ldrh	w9, [sp, #0x4]
    7118: 528d2c8a     	mov	w10, #0x6964            // =26980
    711c: 72ad2e8a     	movk	w10, #0x6974, lsl #16
    7120: 528cedcb     	mov	w11, #0x676e            // =26478
    7124: 4a0a0108     	eor	w8, w8, w10
    7128: 4a0b0129     	eor	w9, w9, w11
    712c: 2a090108     	orr	w8, w8, w9
    7130: 35fff928     	cbnz	w8, 0x7054 <.text+0x1054>
    7134: b9400288     	ldr	w8, [x20]
    7138: 7110e11f     	cmp	w8, #0x438
    713c: 54000200     	b.eq	0x717c <.text+0x117c>
    7140: 7113111f     	cmp	w8, #0x4c4
    7144: 54fff881     	b.ne	0x7054 <.text+0x1054>
    7148: b9400268     	ldr	w8, [x19]
    714c: 712a611f     	cmp	w8, #0xa98
    7150: 54fff821     	b.ne	0x7054 <.text+0x1054>
    7154: 1400000d     	b	0x7188 <.text+0x1188>
    7158: b9400288     	ldr	w8, [x20]
    715c: 7110e11f     	cmp	w8, #0x438
    7160: 540000e0     	b.eq	0x717c <.text+0x117c>
    7164: 7116811f     	cmp	w8, #0x5a0
    7168: 54fff761     	b.ne	0x7054 <.text+0x1054>
    716c: b9400268     	ldr	w8, [x19]
    7170: 7132011f     	cmp	w8, #0xc80
    7174: 54fff701     	b.ne	0x7054 <.text+0x1054>
    7178: 14000004     	b	0x7188 <.text+0x1188>
    717c: b9400268     	ldr	w8, [x19]
    7180: 7125811f     	cmp	w8, #0x960
    7184: 54fff681     	b.ne	0x7054 <.text+0x1054>
    7188: 2a1f03e0     	mov	w0, wzr
    718c: 17ffffb3     	b	0x7058 <.text+0x1058>
    7190: 940011d8     	bl	0xb8f0 <__stack_chk_fail@plt>
    7194: d503233f     	paciasp
    7198: d10383ff     	sub	sp, sp, #0xe0
    719c: a9097bfd     	stp	x29, x30, [sp, #0x90]
    71a0: a90a67fa     	stp	x26, x25, [sp, #0xa0]
    71a4: a90b5ff8     	stp	x24, x23, [sp, #0xb0]
    71a8: a90c57f6     	stp	x22, x21, [sp, #0xc0]
    71ac: a90d4ff4     	stp	x20, x19, [sp, #0xd0]
    71b0: 910243fd     	add	x29, sp, #0x90
    71b4: d53bd05a     	mrs	x26, TPIDR_EL0
    71b8: f9401748     	ldr	x8, [x26, #0x28]
    71bc: b0000029     	adrp	x9, 0xc000
    71c0: f9415929     	ldr	x9, [x9, #0x2b0]
    71c4: 6f00e400     	movi	v0.2d, #0000000000000000
    71c8: f81f83a8     	stur	x8, [x29, #-0x8]
    71cc: ad0303e0     	stp	q0, q0, [sp, #0x60]
    71d0: f9400137     	ldr	x23, [x9]
    71d4: ad0203e0     	stp	q0, q0, [sp, #0x40]
    71d8: 2a0003f9     	mov	w25, w0
    71dc: d286e3a0     	mov	x0, #0x371d             // =14109
    71e0: f94002f8     	ldr	x24, [x23]
    71e4: f2ac3560     	movk	x0, #0x61ab, lsl #16
    71e8: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    71ec: aa0103f3     	mov	x19, x1
    71f0: f2e12cc0     	movk	x0, #0x966, lsl #48
    71f4: aa1803e1     	mov	x1, x24
    71f8: aa0403f6     	mov	x22, x4
    71fc: aa0303f5     	mov	x21, x3
    7200: aa0203f4     	mov	x20, x2
    7204: 940011b7     	bl	0xb8e0 <__cfi_slowpath@plt>
    7208: f9402308     	ldr	x8, [x24, #0x40]
    720c: 90ffffe9     	adrp	x9, 0x3000
    7210: 90ffffea     	adrp	x10, 0x3000
    7214: 9129bd29     	add	x9, x9, #0xa6f
    7218: 9126bd4a     	add	x10, x10, #0x9af
    721c: 7200033f     	tst	w25, #0x1
    7220: 9a891141     	csel	x1, x10, x9, ne
    7224: 910103e2     	add	x2, sp, #0x40
    7228: aa1703e0     	mov	x0, x23
    722c: d63f0100     	blr	x8
    7230: 34000060     	cbz	w0, 0x723c <.text+0x123c>
    7234: 128002a0     	mov	w0, #-0x16              // =-22
    7238: 14000079     	b	0x741c <.text+0x141c>
    723c: 910083e0     	add	x0, sp, #0x20
    7240: 910103e1     	add	x1, sp, #0x40
    7244: a9027fff     	stp	xzr, xzr, [sp, #0x20]
    7248: f9001bff     	str	xzr, [sp, #0x30]
    724c: 97fffc5a     	bl	0x63b4 <.text+0x3b4>
    7250: 910083e0     	add	x0, sp, #0x20
    7254: aa1f03e1     	mov	x1, xzr
    7258: 940011ae     	bl	0xb910 <_ZNSt3__14stofERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPm@plt>
    725c: 910083e0     	add	x0, sp, #0x20
    7260: 52800581     	mov	w1, #0x2c               // =44
    7264: aa1f03e2     	mov	x2, xzr
    7268: bd000260     	str	s0, [x19]
    726c: 940011ad     	bl	0xb920 <_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE4findEcm@plt>
    7270: b1000402     	adds	x2, x0, #0x1
    7274: 54000f82     	b.hs	0x7464 <.text+0x1464>
    7278: 910023e0     	add	x0, sp, #0x8
    727c: 910083e1     	add	x1, sp, #0x20
    7280: 910083e4     	add	x4, sp, #0x20
    7284: 92800003     	mov	x3, #-0x1               // =-1
    7288: 940011aa     	bl	0xb930 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_mmRKS4_@plt>
    728c: 394083e8     	ldrb	w8, [sp, #0x20]
    7290: 36000188     	tbz	w8, #0x0, 0x72c0 <.text+0x12c0>
    7294: f9401be8     	ldr	x8, [sp, #0x30]
    7298: 3900011f     	strb	wzr, [x8]
    729c: 394083e8     	ldrb	w8, [sp, #0x20]
    72a0: f90017ff     	str	xzr, [sp, #0x28]
    72a4: 360000e8     	tbz	w8, #0x0, 0x72c0 <.text+0x12c0>
    72a8: f94013e8     	ldr	x8, [sp, #0x20]
    72ac: 927ff908     	and	x8, x8, #0xfffffffffffffffe
    72b0: f100051f     	cmp	x8, #0x1
    72b4: 54000dc3     	b.lo	0x746c <.text+0x146c>
    72b8: f9401be0     	ldr	x0, [sp, #0x30]
    72bc: 940011a1     	bl	0xb940 <_ZdlPv@plt>
    72c0: 3cc083e0     	ldur	q0, [sp, #0x8]
    72c4: f9400fe8     	ldr	x8, [sp, #0x18]
    72c8: 910083e0     	add	x0, sp, #0x20
    72cc: aa1f03e1     	mov	x1, xzr
    72d0: 3d800be0     	str	q0, [sp, #0x20]
    72d4: f9001be8     	str	x8, [sp, #0x30]
    72d8: 9400118e     	bl	0xb910 <_ZNSt3__14stofERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPm@plt>
    72dc: 910083e0     	add	x0, sp, #0x20
    72e0: 52800581     	mov	w1, #0x2c               // =44
    72e4: aa1f03e2     	mov	x2, xzr
    72e8: bd000280     	str	s0, [x20]
    72ec: 9400118d     	bl	0xb920 <_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE4findEcm@plt>
    72f0: b1000402     	adds	x2, x0, #0x1
    72f4: 54000b82     	b.hs	0x7464 <.text+0x1464>
    72f8: 910023e0     	add	x0, sp, #0x8
    72fc: 910083e1     	add	x1, sp, #0x20
    7300: 910083e4     	add	x4, sp, #0x20
    7304: 92800003     	mov	x3, #-0x1               // =-1
    7308: 9400118a     	bl	0xb930 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_mmRKS4_@plt>
    730c: 394083e8     	ldrb	w8, [sp, #0x20]
    7310: 36000188     	tbz	w8, #0x0, 0x7340 <.text+0x1340>
    7314: f9401be8     	ldr	x8, [sp, #0x30]
    7318: 3900011f     	strb	wzr, [x8]
    731c: 394083e8     	ldrb	w8, [sp, #0x20]
    7320: f90017ff     	str	xzr, [sp, #0x28]
    7324: 360000e8     	tbz	w8, #0x0, 0x7340 <.text+0x1340>
    7328: f94013e8     	ldr	x8, [sp, #0x20]
    732c: 927ff908     	and	x8, x8, #0xfffffffffffffffe
    7330: f100051f     	cmp	x8, #0x1
    7334: 540009c3     	b.lo	0x746c <.text+0x146c>
    7338: f9401be0     	ldr	x0, [sp, #0x30]
    733c: 94001181     	bl	0xb940 <_ZdlPv@plt>
    7340: 3cc083e0     	ldur	q0, [sp, #0x8]
    7344: f9400fe8     	ldr	x8, [sp, #0x18]
    7348: 910083e0     	add	x0, sp, #0x20
    734c: aa1f03e1     	mov	x1, xzr
    7350: 3d800be0     	str	q0, [sp, #0x20]
    7354: f9001be8     	str	x8, [sp, #0x30]
    7358: 9400116e     	bl	0xb910 <_ZNSt3__14stofERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPm@plt>
    735c: 910083e0     	add	x0, sp, #0x20
    7360: 52800581     	mov	w1, #0x2c               // =44
    7364: aa1f03e2     	mov	x2, xzr
    7368: bd0002a0     	str	s0, [x21]
    736c: 9400116d     	bl	0xb920 <_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE4findEcm@plt>
    7370: b1000402     	adds	x2, x0, #0x1
    7374: 54000782     	b.hs	0x7464 <.text+0x1464>
    7378: 910023e0     	add	x0, sp, #0x8
    737c: 910083e1     	add	x1, sp, #0x20
    7380: 910083e4     	add	x4, sp, #0x20
    7384: 92800003     	mov	x3, #-0x1               // =-1
    7388: 9400116a     	bl	0xb930 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_mmRKS4_@plt>
    738c: 394083e8     	ldrb	w8, [sp, #0x20]
    7390: 36000188     	tbz	w8, #0x0, 0x73c0 <.text+0x13c0>
    7394: f9401be8     	ldr	x8, [sp, #0x30]
    7398: 3900011f     	strb	wzr, [x8]
    739c: 394083e8     	ldrb	w8, [sp, #0x20]
    73a0: f90017ff     	str	xzr, [sp, #0x28]
    73a4: 360000e8     	tbz	w8, #0x0, 0x73c0 <.text+0x13c0>
    73a8: f94013e8     	ldr	x8, [sp, #0x20]
    73ac: 927ff908     	and	x8, x8, #0xfffffffffffffffe
    73b0: f100051f     	cmp	x8, #0x1
    73b4: 540005c3     	b.lo	0x746c <.text+0x146c>
    73b8: f9401be0     	ldr	x0, [sp, #0x30]
    73bc: 94001161     	bl	0xb940 <_ZdlPv@plt>
    73c0: 3cc083e0     	ldur	q0, [sp, #0x8]
    73c4: f9400fe8     	ldr	x8, [sp, #0x18]
    73c8: 910083e0     	add	x0, sp, #0x20
    73cc: aa1f03e1     	mov	x1, xzr
    73d0: 3d800be0     	str	q0, [sp, #0x20]
    73d4: f9001be8     	str	x8, [sp, #0x30]
    73d8: 9400114e     	bl	0xb910 <_ZNSt3__14stofERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPm@plt>
    73dc: bd0002c0     	str	s0, [x22]
    73e0: bd400261     	ldr	s1, [x19]
    73e4: 1e202028     	fcmp	s1, #0.0
    73e8: 54000084     	b.mi	0x73f8 <.text+0x13f8>
    73ec: bd400281     	ldr	s1, [x20]
    73f0: 1e202028     	fcmp	s1, #0.0
    73f4: 540002c5     	b.pl	0x744c <.text+0x144c>
    73f8: b90002df     	str	wzr, [x22]
    73fc: b90002bf     	str	wzr, [x21]
    7400: b900029f     	str	wzr, [x20]
    7404: b900027f     	str	wzr, [x19]
    7408: 394083e8     	ldrb	w8, [sp, #0x20]
    740c: 36000068     	tbz	w8, #0x0, 0x7418 <.text+0x1418>
    7410: f9401be0     	ldr	x0, [sp, #0x30]
    7414: 9400114b     	bl	0xb940 <_ZdlPv@plt>
    7418: 2a1f03e0     	mov	w0, wzr
    741c: f9401748     	ldr	x8, [x26, #0x28]
    7420: f85f83a9     	ldur	x9, [x29, #-0x8]
    7424: eb09011f     	cmp	x8, x9
    7428: 54000261     	b.ne	0x7474 <.text+0x1474>
    742c: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
    7430: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
    7434: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
    7438: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
    743c: a9497bfd     	ldp	x29, x30, [sp, #0x90]
    7440: 910383ff     	add	sp, sp, #0xe0
    7444: d50323bf     	autiasp
    7448: d65f03c0     	ret
    744c: 1e202008     	fcmp	s0, #0.0
    7450: 54fffd44     	b.mi	0x73f8 <.text+0x13f8>
    7454: bd4002a0     	ldr	s0, [x21]
    7458: 1e202008     	fcmp	s0, #0.0
    745c: 54fffd65     	b.pl	0x7408 <.text+0x1408>
    7460: 17ffffe6     	b	0x73f8 <.text+0x13f8>
    7464: 2a1f03e0     	mov	w0, wzr
    7468: 9400111a     	bl	0xb8d0 <abort@plt>
    746c: 528002a0     	mov	w0, #0x15               // =21
    7470: 94001118     	bl	0xb8d0 <abort@plt>
    7474: 9400111f     	bl	0xb8f0 <__stack_chk_fail@plt>
    7478: d503233f     	paciasp
    747c: d10303ff     	sub	sp, sp, #0xc0
    7480: a9087bfd     	stp	x29, x30, [sp, #0x80]
    7484: f9004bf7     	str	x23, [sp, #0x90]
    7488: a90a57f6     	stp	x22, x21, [sp, #0xa0]
    748c: a90b4ff4     	stp	x20, x19, [sp, #0xb0]
    7490: 910203fd     	add	x29, sp, #0x80
    7494: d53bd057     	mrs	x23, TPIDR_EL0
    7498: f94016e8     	ldr	x8, [x23, #0x28]
    749c: b0000029     	adrp	x9, 0xc000
    74a0: f9415929     	ldr	x9, [x9, #0x2b0]
    74a4: 6f00e400     	movi	v0.2d, #0000000000000000
    74a8: f81f83a8     	stur	x8, [x29, #-0x8]
    74ac: ad0283e0     	stp	q0, q0, [sp, #0x50]
    74b0: f9400135     	ldr	x21, [x9]
    74b4: ad0183e0     	stp	q0, q0, [sp, #0x30]
    74b8: aa0003f4     	mov	x20, x0
    74bc: d286e3a0     	mov	x0, #0x371d             // =14109
    74c0: f94002b6     	ldr	x22, [x21]
    74c4: f2ac3560     	movk	x0, #0x61ab, lsl #16
    74c8: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    74cc: aa0103f3     	mov	x19, x1
    74d0: f2e12cc0     	movk	x0, #0x966, lsl #48
    74d4: aa1603e1     	mov	x1, x22
    74d8: 94001102     	bl	0xb8e0 <__cfi_slowpath@plt>
    74dc: f94022c8     	ldr	x8, [x22, #0x40]
    74e0: 90ffffe1     	adrp	x1, 0x3000
    74e4: 912da421     	add	x1, x1, #0xb69
    74e8: 9100c3e2     	add	x2, sp, #0x30
    74ec: aa1503e0     	mov	x0, x21
    74f0: d63f0100     	blr	x8
    74f4: 34000060     	cbz	w0, 0x7500 <.text+0x1500>
    74f8: 12800bc0     	mov	w0, #-0x5f              // =-95
    74fc: 14000024     	b	0x758c <.text+0x158c>
    7500: 910063e0     	add	x0, sp, #0x18
    7504: 9100c3e1     	add	x1, sp, #0x30
    7508: a901ffff     	stp	xzr, xzr, [sp, #0x18]
    750c: f90017ff     	str	xzr, [sp, #0x28]
    7510: 97fffba9     	bl	0x63b4 <.text+0x3b4>
    7514: 910063e0     	add	x0, sp, #0x18
    7518: 52800142     	mov	w2, #0xa                // =10
    751c: aa1f03e1     	mov	x1, xzr
    7520: 9400110c     	bl	0xb950 <_ZNSt3__14stoiERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPmi@plt>
    7524: b9000280     	str	w0, [x20]
    7528: 910063e0     	add	x0, sp, #0x18
    752c: 52800f01     	mov	w1, #0x78               // =120
    7530: aa1f03e2     	mov	x2, xzr
    7534: 940010fb     	bl	0xb920 <_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE4findEcm@plt>
    7538: b1000402     	adds	x2, x0, #0x1
    753c: 540003e2     	b.hs	0x75b8 <.text+0x15b8>
    7540: 910003e0     	mov	x0, sp
    7544: 910063e1     	add	x1, sp, #0x18
    7548: 910063e4     	add	x4, sp, #0x18
    754c: 92800003     	mov	x3, #-0x1               // =-1
    7550: 940010f8     	bl	0xb930 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_mmRKS4_@plt>
    7554: 910003e0     	mov	x0, sp
    7558: 52800142     	mov	w2, #0xa                // =10
    755c: aa1f03e1     	mov	x1, xzr
    7560: 940010fc     	bl	0xb950 <_ZNSt3__14stoiERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPmi@plt>
    7564: b9000260     	str	w0, [x19]
    7568: 394003e8     	ldrb	w8, [sp]
    756c: 36000068     	tbz	w8, #0x0, 0x7578 <.text+0x1578>
    7570: f9400be0     	ldr	x0, [sp, #0x10]
    7574: 940010f3     	bl	0xb940 <_ZdlPv@plt>
    7578: 394063e8     	ldrb	w8, [sp, #0x18]
    757c: 36000068     	tbz	w8, #0x0, 0x7588 <.text+0x1588>
    7580: f94017e0     	ldr	x0, [sp, #0x28]
    7584: 940010ef     	bl	0xb940 <_ZdlPv@plt>
    7588: 2a1f03e0     	mov	w0, wzr
    758c: f94016e8     	ldr	x8, [x23, #0x28]
    7590: f85f83a9     	ldur	x9, [x29, #-0x8]
    7594: eb09011f     	cmp	x8, x9
    7598: 54000141     	b.ne	0x75c0 <.text+0x15c0>
    759c: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
    75a0: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
    75a4: f9404bf7     	ldr	x23, [sp, #0x90]
    75a8: a9487bfd     	ldp	x29, x30, [sp, #0x80]
    75ac: 910303ff     	add	sp, sp, #0xc0
    75b0: d50323bf     	autiasp
    75b4: d65f03c0     	ret
    75b8: 2a1f03e0     	mov	w0, wzr
    75bc: 940010c5     	bl	0xb8d0 <abort@plt>
    75c0: 940010cc     	bl	0xb8f0 <__stack_chk_fail@plt>
    75c4: d503233f     	paciasp
    75c8: d10103ff     	sub	sp, sp, #0x40
    75cc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    75d0: f90013f5     	str	x21, [sp, #0x20]
    75d4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    75d8: 910043fd     	add	x29, sp, #0x10
    75dc: d53bd055     	mrs	x21, TPIDR_EL0
    75e0: f94016a8     	ldr	x8, [x21, #0x28]
    75e4: d286e3a0     	mov	x0, #0x371d             // =14109
    75e8: f2ac3560     	movk	x0, #0x61ab, lsl #16
    75ec: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    75f0: f90007e8     	str	x8, [sp, #0x8]
    75f4: b0000028     	adrp	x8, 0xc000
    75f8: f9415908     	ldr	x8, [x8, #0x2b0]
    75fc: b90007ff     	str	wzr, [sp, #0x4]
    7600: f2e12cc0     	movk	x0, #0x966, lsl #48
    7604: f9400113     	ldr	x19, [x8]
    7608: f9400274     	ldr	x20, [x19]
    760c: aa1403e1     	mov	x1, x20
    7610: 940010b4     	bl	0xb8e0 <__cfi_slowpath@plt>
    7614: f9401e88     	ldr	x8, [x20, #0x38]
    7618: 90ffffe1     	adrp	x1, 0x3000
    761c: 911f1021     	add	x1, x1, #0x7c4
    7620: 910013e2     	add	x2, sp, #0x4
    7624: aa1303e0     	mov	x0, x19
    7628: d63f0100     	blr	x8
    762c: b94007e8     	ldr	w8, [sp, #0x4]
    7630: f94016a9     	ldr	x9, [x21, #0x28]
    7634: f94007ea     	ldr	x10, [sp, #0x8]
    7638: 5280004b     	mov	w11, #0x2               // =2
    763c: 7100091f     	cmp	w8, #0x2
    7640: 1a8bc100     	csel	w0, w8, w11, gt
    7644: eb0a013f     	cmp	x9, x10
    7648: 540000e1     	b.ne	0x7664 <.text+0x1664>
    764c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    7650: f94013f5     	ldr	x21, [sp, #0x20]
    7654: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    7658: 910103ff     	add	sp, sp, #0x40
    765c: d50323bf     	autiasp
    7660: d65f03c0     	ret
    7664: 940010a3     	bl	0xb8f0 <__stack_chk_fail@plt>
    7668: d503233f     	paciasp
    766c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    7670: a90157f6     	stp	x22, x21, [sp, #0x10]
    7674: a9024ff4     	stp	x20, x19, [sp, #0x20]
    7678: 910003fd     	mov	x29, sp
    767c: b0000028     	adrp	x8, 0xc000
    7680: f9415908     	ldr	x8, [x8, #0x2b0]
    7684: aa0003f6     	mov	x22, x0
    7688: d286e3a0     	mov	x0, #0x371d             // =14109
    768c: f2ac3560     	movk	x0, #0x61ab, lsl #16
    7690: f9400114     	ldr	x20, [x8]
    7694: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    7698: aa0103f3     	mov	x19, x1
    769c: f2e12cc0     	movk	x0, #0x966, lsl #48
    76a0: f9400295     	ldr	x21, [x20]
    76a4: aa1503e1     	mov	x1, x21
    76a8: 9400108e     	bl	0xb8e0 <__cfi_slowpath@plt>
    76ac: f94022a8     	ldr	x8, [x21, #0x40]
    76b0: aa1403e0     	mov	x0, x20
    76b4: aa1603e1     	mov	x1, x22
    76b8: aa1303e2     	mov	x2, x19
    76bc: d63f0100     	blr	x8
    76c0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    76c4: a94157f6     	ldp	x22, x21, [sp, #0x10]
    76c8: 7100001f     	cmp	w0, #0x0
    76cc: 12800bc8     	mov	w8, #-0x5f              // =-95
    76d0: 1a8803e0     	csel	w0, wzr, w8, eq
    76d4: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    76d8: d50323bf     	autiasp
    76dc: d65f03c0     	ret
    76e0: d503233f     	paciasp
    76e4: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    76e8: a90157f6     	stp	x22, x21, [sp, #0x10]
    76ec: a9024ff4     	stp	x20, x19, [sp, #0x20]
    76f0: 910003fd     	mov	x29, sp
    76f4: b0000028     	adrp	x8, 0xc000
    76f8: f9415908     	ldr	x8, [x8, #0x2b0]
    76fc: aa0003f6     	mov	x22, x0
    7700: d286e3a0     	mov	x0, #0x371d             // =14109
    7704: f2ac3560     	movk	x0, #0x61ab, lsl #16
    7708: f9400114     	ldr	x20, [x8]
    770c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    7710: aa0103f3     	mov	x19, x1
    7714: f2e12cc0     	movk	x0, #0x966, lsl #48
    7718: f9400295     	ldr	x21, [x20]
    771c: aa1503e1     	mov	x1, x21
    7720: 94001070     	bl	0xb8e0 <__cfi_slowpath@plt>
    7724: f9401ea8     	ldr	x8, [x21, #0x38]
    7728: aa1403e0     	mov	x0, x20
    772c: aa1603e1     	mov	x1, x22
    7730: aa1303e2     	mov	x2, x19
    7734: d63f0100     	blr	x8
    7738: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    773c: a94157f6     	ldp	x22, x21, [sp, #0x10]
    7740: 7100001f     	cmp	w0, #0x0
    7744: 12800bc8     	mov	w8, #-0x5f              // =-95
    7748: 1a8803e0     	csel	w0, wzr, w8, eq
    774c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    7750: d50323bf     	autiasp
    7754: d65f03c0     	ret
    7758: d503233f     	paciasp
    775c: d10203ff     	sub	sp, sp, #0x80
    7760: a9057bfd     	stp	x29, x30, [sp, #0x50]
    7764: f90033f5     	str	x21, [sp, #0x60]
    7768: a9074ff4     	stp	x20, x19, [sp, #0x70]
    776c: 910143fd     	add	x29, sp, #0x50
    7770: d53bd055     	mrs	x21, TPIDR_EL0
    7774: f94016a8     	ldr	x8, [x21, #0x28]
    7778: b0000029     	adrp	x9, 0xc000
    777c: f9415929     	ldr	x9, [x9, #0x2b0]
    7780: 6f00e400     	movi	v0.2d, #0000000000000000
    7784: f81f83a8     	stur	x8, [x29, #-0x8]
    7788: 52800608     	mov	w8, #0x30               // =48
    778c: f9400133     	ldr	x19, [x9]
    7790: ad0103e0     	stp	q0, q0, [sp, #0x20]
    7794: ad0003e0     	stp	q0, q0, [sp]
    7798: 390003e8     	strb	w8, [sp]
    779c: f9400274     	ldr	x20, [x19]
    77a0: d286e3a0     	mov	x0, #0x371d             // =14109
    77a4: f2ac3560     	movk	x0, #0x61ab, lsl #16
    77a8: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    77ac: f2e12cc0     	movk	x0, #0x966, lsl #48
    77b0: aa1403e1     	mov	x1, x20
    77b4: 9400104b     	bl	0xb8e0 <__cfi_slowpath@plt>
    77b8: f9402288     	ldr	x8, [x20, #0x40]
    77bc: 90ffffe1     	adrp	x1, 0x3000
    77c0: 9130c421     	add	x1, x1, #0xc31
    77c4: 910003e2     	mov	x2, sp
    77c8: aa1303e0     	mov	x0, x19
    77cc: d63f0100     	blr	x8
    77d0: 910003e0     	mov	x0, sp
    77d4: 94001063     	bl	0xb960 <atoi@plt>
    77d8: f94016a8     	ldr	x8, [x21, #0x28]
    77dc: f85f83a9     	ldur	x9, [x29, #-0x8]
    77e0: 7100041f     	cmp	w0, #0x1
    77e4: 1a9f17e0     	cset	w0, eq
    77e8: eb09011f     	cmp	x8, x9
    77ec: 540000e1     	b.ne	0x7808 <.text+0x1808>
    77f0: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    77f4: f94033f5     	ldr	x21, [sp, #0x60]
    77f8: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    77fc: 910203ff     	add	sp, sp, #0x80
    7800: d50323bf     	autiasp
    7804: d65f03c0     	ret
    7808: 9400103a     	bl	0xb8f0 <__stack_chk_fail@plt>
    780c: d503233f     	paciasp
    7810: d10203ff     	sub	sp, sp, #0x80
    7814: a9057bfd     	stp	x29, x30, [sp, #0x50]
    7818: f90033f5     	str	x21, [sp, #0x60]
    781c: a9074ff4     	stp	x20, x19, [sp, #0x70]
    7820: 910143fd     	add	x29, sp, #0x50
    7824: d53bd055     	mrs	x21, TPIDR_EL0
    7828: f94016a8     	ldr	x8, [x21, #0x28]
    782c: b0000029     	adrp	x9, 0xc000
    7830: f9415929     	ldr	x9, [x9, #0x2b0]
    7834: 6f00e400     	movi	v0.2d, #0000000000000000
    7838: f81f83a8     	stur	x8, [x29, #-0x8]
    783c: 52800608     	mov	w8, #0x30               // =48
    7840: f9400133     	ldr	x19, [x9]
    7844: ad0103e0     	stp	q0, q0, [sp, #0x20]
    7848: ad0003e0     	stp	q0, q0, [sp]
    784c: 390003e8     	strb	w8, [sp]
    7850: f9400274     	ldr	x20, [x19]
    7854: d286e3a0     	mov	x0, #0x371d             // =14109
    7858: f2ac3560     	movk	x0, #0x61ab, lsl #16
    785c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    7860: f2e12cc0     	movk	x0, #0x966, lsl #48
    7864: aa1403e1     	mov	x1, x20
    7868: 9400101e     	bl	0xb8e0 <__cfi_slowpath@plt>
    786c: f9402288     	ldr	x8, [x20, #0x40]
    7870: 90ffffe1     	adrp	x1, 0x3000
    7874: 9128e821     	add	x1, x1, #0xa3a
    7878: 910003e2     	mov	x2, sp
    787c: aa1303e0     	mov	x0, x19
    7880: d63f0100     	blr	x8
    7884: 910003e0     	mov	x0, sp
    7888: 94001036     	bl	0xb960 <atoi@plt>
    788c: f94016a8     	ldr	x8, [x21, #0x28]
    7890: f85f83a9     	ldur	x9, [x29, #-0x8]
    7894: 7100041f     	cmp	w0, #0x1
    7898: 1a9f17e0     	cset	w0, eq
    789c: eb09011f     	cmp	x8, x9
    78a0: 540000e1     	b.ne	0x78bc <.text+0x18bc>
    78a4: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    78a8: f94033f5     	ldr	x21, [sp, #0x60]
    78ac: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    78b0: 910203ff     	add	sp, sp, #0x80
    78b4: d50323bf     	autiasp
    78b8: d65f03c0     	ret
    78bc: 9400100d     	bl	0xb8f0 <__stack_chk_fail@plt>
		...

0000000000008000 <__cfi_check>:
    8000: d503245f     	bti	c
    8004: d2941388     	mov	x8, #0xa09c             // =41116
    8008: f2a03128     	movk	x8, #0x189, lsl #16
    800c: f2d15fe8     	movk	x8, #0x8aff, lsl #32
    8010: f2e5ade8     	movk	x8, #0x2d6f, lsl #48
    8014: eb08001f     	cmp	x0, x8
    8018: 5400050c     	b.gt	0x80b8 <__cfi_check+0xb8>
    801c: d28451c8     	mov	x8, #0x228e             // =8846
    8020: f2b3df08     	movk	x8, #0x9ef8, lsl #16
    8024: f2cab708     	movk	x8, #0x55b8, lsl #32
    8028: f2fa3d48     	movk	x8, #0xd1ea, lsl #48
    802c: eb08001f     	cmp	x0, x8
    8030: 5400092c     	b.gt	0x8154 <__cfi_check+0x154>
    8034: d288d108     	mov	x8, #0x4688             // =18056
    8038: f2b83c48     	movk	x8, #0xc1e2, lsl #16
    803c: f2c03668     	movk	x8, #0x1b3, lsl #32
    8040: f2f4efa8     	movk	x8, #0xa77d, lsl #48
    8044: eb08001f     	cmp	x0, x8
    8048: 540010ad     	b.le	0x825c <__cfi_check+0x25c>
    804c: d2981ae8     	mov	x8, #0xc0d7             // =49367
    8050: f2a4fea8     	movk	x8, #0x27f5, lsl #16
    8054: f2d73c88     	movk	x8, #0xb9e4, lsl #32
    8058: f2f891a8     	movk	x8, #0xc48d, lsl #48
    805c: eb08001f     	cmp	x0, x8
    8060: 54001d6d     	b.le	0x840c <__cfi_check+0x40c>
    8064: d28c55e8     	mov	x8, #0x62af             // =25263
    8068: f2b0f808     	movk	x8, #0x87c0, lsl #16
    806c: f2d6ca08     	movk	x8, #0xb650, lsl #32
    8070: f2f9c128     	movk	x8, #0xce09, lsl #48
    8074: eb08001f     	cmp	x0, x8
    8078: 540031ac     	b.gt	0x86ac <__cfi_check+0x6ac>
    807c: d2981b08     	mov	x8, #0xc0d8             // =49368
    8080: f2a4fea8     	movk	x8, #0x27f5, lsl #16
    8084: f2d73c88     	movk	x8, #0xb9e4, lsl #32
    8088: f2f891a8     	movk	x8, #0xc48d, lsl #48
    808c: eb08001f     	cmp	x0, x8
    8090: 54003880     	b.eq	0x87a0 <__cfi_check+0x7a0>
    8094: d28a9368     	mov	x8, #0x549b             // =21659
    8098: f2acd3a8     	movk	x8, #0x669d, lsl #16
    809c: f2c3ca88     	movk	x8, #0x1e54, lsl #32
    80a0: f2f8eda8     	movk	x8, #0xc76d, lsl #48
    80a4: eb08001f     	cmp	x0, x8
    80a8: 54003f01     	b.ne	0x8888 <__cfi_check+0x888>
    80ac: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    80b0: 911d6108     	add	x8, x8, #0x758
    80b4: 14000226     	b	0x894c <__cfi_check+0x94c>
    80b8: d29a7ce8     	mov	x8, #0xd3e7             // =54247
    80bc: f2a317a8     	movk	x8, #0x18bd, lsl #16
    80c0: f2cfda28     	movk	x8, #0x7ed1, lsl #32
    80c4: f2ebe248     	movk	x8, #0x5f12, lsl #48
    80c8: eb08001f     	cmp	x0, x8
    80cc: 5400086c     	b.gt	0x81d8 <__cfi_check+0x1d8>
    80d0: d29ab808     	mov	x8, #0xd5c0             // =54720
    80d4: f2b0bcc8     	movk	x8, #0x85e6, lsl #16
    80d8: f2c3c2c8     	movk	x8, #0x1e16, lsl #32
    80dc: f2e81348     	movk	x8, #0x409a, lsl #48
    80e0: eb08001f     	cmp	x0, x8
    80e4: 54000f2d     	b.le	0x82c8 <__cfi_check+0x2c8>
    80e8: d28635e8     	mov	x8, #0x31af             // =12719
    80ec: f2bba0c8     	movk	x8, #0xdd06, lsl #16
    80f0: f2d6de28     	movk	x8, #0xb6f1, lsl #32
    80f4: f2ea8028     	movk	x8, #0x5401, lsl #48
    80f8: eb08001f     	cmp	x0, x8
    80fc: 54001b2d     	b.le	0x8460 <__cfi_check+0x460>
    8100: d29b3028     	mov	x8, #0xd981             // =55681
    8104: f2aa5ec8     	movk	x8, #0x52f6, lsl #16
    8108: f2d1cfa8     	movk	x8, #0x8e7d, lsl #32
    810c: f2eae608     	movk	x8, #0x5730, lsl #48
    8110: eb08001f     	cmp	x0, x8
    8114: 54002ecc     	b.gt	0x86ec <__cfi_check+0x6ec>
    8118: d2863608     	mov	x8, #0x31b0             // =12720
    811c: f2bba0c8     	movk	x8, #0xdd06, lsl #16
    8120: f2d6de28     	movk	x8, #0xb6f1, lsl #32
    8124: f2ea8028     	movk	x8, #0x5401, lsl #48
    8128: eb08001f     	cmp	x0, x8
    812c: 54002d80     	b.eq	0x86dc <__cfi_check+0x6dc>
    8130: d29deb48     	mov	x8, #0xef5a             // =61274
    8134: f2a715a8     	movk	x8, #0x38ad, lsl #16
    8138: f2dd54e8     	movk	x8, #0xeaa7, lsl #32
    813c: f2eab308     	movk	x8, #0x5598, lsl #48
    8140: eb08001f     	cmp	x0, x8
    8144: 54003a21     	b.ne	0x8888 <__cfi_check+0x888>
    8148: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    814c: 911d0108     	add	x8, x8, #0x740
    8150: 140001ff     	b	0x894c <__cfi_check+0x94c>
    8154: d287e588     	mov	x8, #0x3f2c             // =16172
    8158: f2a77708     	movk	x8, #0x3bb8, lsl #16
    815c: f2c137a8     	movk	x8, #0x9bd, lsl #32
    8160: f2ffe548     	movk	x8, #0xff2a, lsl #48
    8164: eb08001f     	cmp	x0, x8
    8168: 54000e6d     	b.le	0x8334 <__cfi_check+0x334>
    816c: d28b02a8     	mov	x8, #0x5815             // =22549
    8170: f2a2c4c8     	movk	x8, #0x1626, lsl #16
    8174: f2c86aa8     	movk	x8, #0x4355, lsl #32
    8178: f2e1fec8     	movk	x8, #0xff6, lsl #48
    817c: eb08001f     	cmp	x0, x8
    8180: 540019ad     	b.le	0x84b4 <__cfi_check+0x4b4>
    8184: d2943bc8     	mov	x8, #0xa1de             // =41438
    8188: f2b930a8     	movk	x8, #0xc985, lsl #16
    818c: f2d8dd28     	movk	x8, #0xc6e9, lsl #32
    8190: f2e4cb68     	movk	x8, #0x265b, lsl #48
    8194: eb08001f     	cmp	x0, x8
    8198: 54002c8c     	b.gt	0x8728 <__cfi_check+0x728>
    819c: d28b02c8     	mov	x8, #0x5816             // =22550
    81a0: f2a2c4c8     	movk	x8, #0x1626, lsl #16
    81a4: f2c86aa8     	movk	x8, #0x4355, lsl #32
    81a8: f2e1fec8     	movk	x8, #0xff6, lsl #48
    81ac: eb08001f     	cmp	x0, x8
    81b0: 54002fe0     	b.eq	0x87ac <__cfi_check+0x7ac>
    81b4: d28aac08     	mov	x8, #0x5560             // =21856
    81b8: f2b50f48     	movk	x8, #0xa87a, lsl #16
    81bc: f2c38288     	movk	x8, #0x1c14, lsl #32
    81c0: f2e2f1e8     	movk	x8, #0x178f, lsl #48
    81c4: eb08001f     	cmp	x0, x8
    81c8: 54003601     	b.ne	0x8888 <__cfi_check+0x888>
    81cc: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    81d0: 911b2108     	add	x8, x8, #0x6c8
    81d4: 140001b6     	b	0x88ac <__cfi_check+0x8ac>
    81d8: d288f608     	mov	x8, #0x47b0             // =18352
    81dc: f2aae9a8     	movk	x8, #0x574d, lsl #16
    81e0: f2d2cd88     	movk	x8, #0x966c, lsl #32
    81e4: f2ee8368     	movk	x8, #0x741b, lsl #48
    81e8: eb08001f     	cmp	x0, x8
    81ec: 54000dad     	b.le	0x83a0 <__cfi_check+0x3a0>
    81f0: d28c9de8     	mov	x8, #0x64ef             // =25839
    81f4: f2be6f08     	movk	x8, #0xf378, lsl #16
    81f8: f2d0cb48     	movk	x8, #0x865a, lsl #32
    81fc: f2ef38c8     	movk	x8, #0x79c6, lsl #48
    8200: eb08001f     	cmp	x0, x8
    8204: 5400182d     	b.le	0x8508 <__cfi_check+0x508>
    8208: d2979a88     	mov	x8, #0xbcd4             // =48340
    820c: f2af5b08     	movk	x8, #0x7ad8, lsl #16
    8210: f2d41f68     	movk	x8, #0xa0fb, lsl #32
    8214: f2efc088     	movk	x8, #0x7e04, lsl #48
    8218: eb08001f     	cmp	x0, x8
    821c: 54002a4c     	b.gt	0x8764 <__cfi_check+0x764>
    8220: d28c9e08     	mov	x8, #0x64f0             // =25840
    8224: f2be6f08     	movk	x8, #0xf378, lsl #16
    8228: f2d0cb48     	movk	x8, #0x865a, lsl #32
    822c: f2ef38c8     	movk	x8, #0x79c6, lsl #48
    8230: eb08001f     	cmp	x0, x8
    8234: 54002c20     	b.eq	0x87b8 <__cfi_check+0x7b8>
    8238: d299bda8     	mov	x8, #0xcded             // =52717
    823c: f2a77f88     	movk	x8, #0x3bfc, lsl #16
    8240: f2dc1d68     	movk	x8, #0xe0eb, lsl #32
    8244: f2ef42e8     	movk	x8, #0x7a17, lsl #48
    8248: eb08001f     	cmp	x0, x8
    824c: 540031e1     	b.ne	0x8888 <__cfi_check+0x888>
    8250: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8254: 91182108     	add	x8, x8, #0x608
    8258: 140001bd     	b	0x894c <__cfi_check+0x94c>
    825c: d2982068     	mov	x8, #0xc103             // =49411
    8260: f2b03f28     	movk	x8, #0x81f9, lsl #16
    8264: f2d61628     	movk	x8, #0xb0b1, lsl #32
    8268: f2f18a88     	movk	x8, #0x8c54, lsl #48
    826c: eb08001f     	cmp	x0, x8
    8270: 5400176c     	b.gt	0x855c <__cfi_check+0x55c>
    8274: d2957368     	mov	x8, #0xab9b             // =43931
    8278: f2b7cba8     	movk	x8, #0xbe5d, lsl #16
    827c: f2d0abe8     	movk	x8, #0x855f, lsl #32
    8280: f2f0b9a8     	movk	x8, #0x85cd, lsl #48
    8284: eb08001f     	cmp	x0, x8
    8288: 540029e0     	b.eq	0x87c4 <__cfi_check+0x7c4>
    828c: d28463c8     	mov	x8, #0x231e             // =8990
    8290: f2a957a8     	movk	x8, #0x4abd, lsl #16
    8294: f2cd6108     	movk	x8, #0x6b08, lsl #32
    8298: f2f0dfc8     	movk	x8, #0x86fe, lsl #48
    829c: eb08001f     	cmp	x0, x8
    82a0: 54002980     	b.eq	0x87d0 <__cfi_check+0x7d0>
    82a4: d293c748     	mov	x8, #0x9e3a             // =40506
    82a8: f2acba08     	movk	x8, #0x65d0, lsl #16
    82ac: f2d9f348     	movk	x8, #0xcf9a, lsl #32
    82b0: f2f138a8     	movk	x8, #0x89c5, lsl #48
    82b4: eb08001f     	cmp	x0, x8
    82b8: 54002e81     	b.ne	0x8888 <__cfi_check+0x888>
    82bc: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    82c0: 911e2108     	add	x8, x8, #0x788
    82c4: 140001a2     	b	0x894c <__cfi_check+0x94c>
    82c8: d28df608     	mov	x8, #0x6fb0             // =28592
    82cc: f2b315e8     	movk	x8, #0x98af, lsl #16
    82d0: f2dde3e8     	movk	x8, #0xef1f, lsl #32
    82d4: f2e7a048     	movk	x8, #0x3d02, lsl #48
    82d8: eb08001f     	cmp	x0, x8
    82dc: 540016ac     	b.gt	0x85b0 <__cfi_check+0x5b0>
    82e0: d29413a8     	mov	x8, #0xa09d             // =41117
    82e4: f2a03128     	movk	x8, #0x189, lsl #16
    82e8: f2d15fe8     	movk	x8, #0x8aff, lsl #32
    82ec: f2e5ade8     	movk	x8, #0x2d6f, lsl #48
    82f0: eb08001f     	cmp	x0, x8
    82f4: 54002740     	b.eq	0x87dc <__cfi_check+0x7dc>
    82f8: d283a8c8     	mov	x8, #0x1d46             // =7494
    82fc: f2adcfa8     	movk	x8, #0x6e7d, lsl #16
    8300: f2c8be68     	movk	x8, #0x45f3, lsl #32
    8304: f2e5e868     	movk	x8, #0x2f43, lsl #48
    8308: eb08001f     	cmp	x0, x8
    830c: 540026e0     	b.eq	0x87e8 <__cfi_check+0x7e8>
    8310: d293c088     	mov	x8, #0x9e04             // =40452
    8314: f2ac56c8     	movk	x8, #0x62b6, lsl #16
    8318: f2d6df28     	movk	x8, #0xb6f9, lsl #32
    831c: f2e65888     	movk	x8, #0x32c4, lsl #48
    8320: eb08001f     	cmp	x0, x8
    8324: 54002b21     	b.ne	0x8888 <__cfi_check+0x888>
    8328: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    832c: 911ea108     	add	x8, x8, #0x7a8
    8330: 14000187     	b	0x894c <__cfi_check+0x94c>
    8334: d2813628     	mov	x8, #0x9b1              // =2481
    8338: f2b06e48     	movk	x8, #0x8372, lsl #16
    833c: f2d13928     	movk	x8, #0x89c9, lsl #32
    8340: f2fc8788     	movk	x8, #0xe43c, lsl #48
    8344: eb08001f     	cmp	x0, x8
    8348: 540015ec     	b.gt	0x8604 <__cfi_check+0x604>
    834c: d28451e8     	mov	x8, #0x228f             // =8847
    8350: f2b3df08     	movk	x8, #0x9ef8, lsl #16
    8354: f2cab708     	movk	x8, #0x55b8, lsl #32
    8358: f2fa3d48     	movk	x8, #0xd1ea, lsl #48
    835c: eb08001f     	cmp	x0, x8
    8360: 54001be0     	b.eq	0x86dc <__cfi_check+0x6dc>
    8364: d29f48c8     	mov	x8, #0xfa46             // =64070
    8368: f2b55088     	movk	x8, #0xaa84, lsl #16
    836c: f2d6d4a8     	movk	x8, #0xb6a5, lsl #32
    8370: f2fa4408     	movk	x8, #0xd220, lsl #48
    8374: eb08001f     	cmp	x0, x8
    8378: 540023e0     	b.eq	0x87f4 <__cfi_check+0x7f4>
    837c: d2916528     	mov	x8, #0x8b29             // =35625
    8380: f2ba6b68     	movk	x8, #0xd35b, lsl #16
    8384: f2cab628     	movk	x8, #0x55b1, lsl #32
    8388: f2fa6048     	movk	x8, #0xd302, lsl #48
    838c: eb08001f     	cmp	x0, x8
    8390: 540027c1     	b.ne	0x8888 <__cfi_check+0x888>
    8394: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8398: 911f0108     	add	x8, x8, #0x7c0
    839c: 1400016c     	b	0x894c <__cfi_check+0x94c>
    83a0: d28132e8     	mov	x8, #0x997              // =2455
    83a4: f2aa5ea8     	movk	x8, #0x52f5, lsl #16
    83a8: f2c4c168     	movk	x8, #0x260b, lsl #32
    83ac: f2ed46c8     	movk	x8, #0x6a36, lsl #48
    83b0: eb08001f     	cmp	x0, x8
    83b4: 5400152c     	b.gt	0x8658 <__cfi_check+0x658>
    83b8: d29a7d08     	mov	x8, #0xd3e8             // =54248
    83bc: f2a317a8     	movk	x8, #0x18bd, lsl #16
    83c0: f2cfda28     	movk	x8, #0x7ed1, lsl #32
    83c4: f2ebe248     	movk	x8, #0x5f12, lsl #48
    83c8: eb08001f     	cmp	x0, x8
    83cc: 540021a0     	b.eq	0x8800 <__cfi_check+0x800>
    83d0: d28e91a8     	mov	x8, #0x748d             // =29837
    83d4: f2b5ae88     	movk	x8, #0xad74, lsl #16
    83d8: f2db0768     	movk	x8, #0xd83b, lsl #32
    83dc: f2ec6ce8     	movk	x8, #0x6367, lsl #48
    83e0: eb08001f     	cmp	x0, x8
    83e4: 54002140     	b.eq	0x880c <__cfi_check+0x80c>
    83e8: d28ff1c8     	mov	x8, #0x7f8e             // =32654
    83ec: f2a68588     	movk	x8, #0x342c, lsl #16
    83f0: f2c8a4c8     	movk	x8, #0x4526, lsl #32
    83f4: f2ed2d68     	movk	x8, #0x696b, lsl #48
    83f8: eb08001f     	cmp	x0, x8
    83fc: 54002461     	b.ne	0x8888 <__cfi_check+0x888>
    8400: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8404: 911f8108     	add	x8, x8, #0x7e0
    8408: 14000151     	b	0x894c <__cfi_check+0x94c>
    840c: d288d128     	mov	x8, #0x4689             // =18057
    8410: f2b83c48     	movk	x8, #0xc1e2, lsl #16
    8414: f2c03668     	movk	x8, #0x1b3, lsl #32
    8418: f2f4efa8     	movk	x8, #0xa77d, lsl #48
    841c: eb08001f     	cmp	x0, x8
    8420: 54001fc0     	b.eq	0x8818 <__cfi_check+0x818>
    8424: d29c38a8     	mov	x8, #0xe1c5             // =57797
    8428: f2bd7f48     	movk	x8, #0xebfa, lsl #16
    842c: f2de4b68     	movk	x8, #0xf25b, lsl #32
    8430: f2f57f08     	movk	x8, #0xabf8, lsl #48
    8434: eb08001f     	cmp	x0, x8
    8438: 54001f60     	b.eq	0x8824 <__cfi_check+0x824>
    843c: d2912248     	mov	x8, #0x8912             // =35090
    8440: f2be8b88     	movk	x8, #0xf45c, lsl #16
    8444: f2d695e8     	movk	x8, #0xb4af, lsl #32
    8448: f2f5efc8     	movk	x8, #0xaf7e, lsl #48
    844c: eb08001f     	cmp	x0, x8
    8450: 540021c1     	b.ne	0x8888 <__cfi_check+0x888>
    8454: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8458: 911ee108     	add	x8, x8, #0x7b8
    845c: 1400013c     	b	0x894c <__cfi_check+0x94c>
    8460: d29ab828     	mov	x8, #0xd5c1             // =54721
    8464: f2b0bcc8     	movk	x8, #0x85e6, lsl #16
    8468: f2c3c2c8     	movk	x8, #0x1e16, lsl #32
    846c: f2e81348     	movk	x8, #0x409a, lsl #48
    8470: eb08001f     	cmp	x0, x8
    8474: 54001de0     	b.eq	0x8830 <__cfi_check+0x830>
    8478: d2889948     	mov	x8, #0x44ca             // =17610
    847c: f2a52468     	movk	x8, #0x2923, lsl #16
    8480: f2cb5f48     	movk	x8, #0x5afa, lsl #32
    8484: f2e849c8     	movk	x8, #0x424e, lsl #48
    8488: eb08001f     	cmp	x0, x8
    848c: 54001d80     	b.eq	0x883c <__cfi_check+0x83c>
    8490: d29aa728     	mov	x8, #0xd539             // =54585
    8494: f2b2c248     	movk	x8, #0x9612, lsl #16
    8498: f2cce3c8     	movk	x8, #0x671e, lsl #32
    849c: f2e8dfc8     	movk	x8, #0x46fe, lsl #48
    84a0: eb08001f     	cmp	x0, x8
    84a4: 54001f21     	b.ne	0x8888 <__cfi_check+0x888>
    84a8: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    84ac: 911ca108     	add	x8, x8, #0x728
    84b0: 14000127     	b	0x894c <__cfi_check+0x94c>
    84b4: d287e5a8     	mov	x8, #0x3f2d             // =16173
    84b8: f2a77708     	movk	x8, #0x3bb8, lsl #16
    84bc: f2c137a8     	movk	x8, #0x9bd, lsl #32
    84c0: f2ffe548     	movk	x8, #0xff2a, lsl #48
    84c4: eb08001f     	cmp	x0, x8
    84c8: 54001c00     	b.eq	0x8848 <__cfi_check+0x848>
    84cc: d286ee68     	mov	x8, #0x3773             // =14195
    84d0: f2be3a88     	movk	x8, #0xf1d4, lsl #16
    84d4: f2c47508     	movk	x8, #0x23a8, lsl #32
    84d8: f2fff0a8     	movk	x8, #0xff85, lsl #48
    84dc: eb08001f     	cmp	x0, x8
    84e0: 54001c20     	b.eq	0x8864 <__cfi_check+0x864>
    84e4: d28488a8     	mov	x8, #0x2445             // =9285
    84e8: f2a52488     	movk	x8, #0x2924, lsl #16
    84ec: f2d487c8     	movk	x8, #0xa43e, lsl #32
    84f0: f2e05668     	movk	x8, #0x2b3, lsl #48
    84f4: eb08001f     	cmp	x0, x8
    84f8: 54001c81     	b.ne	0x8888 <__cfi_check+0x888>
    84fc: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8500: 9118a108     	add	x8, x8, #0x628
    8504: 140000d3     	b	0x8850 <__cfi_check+0x850>
    8508: d288f628     	mov	x8, #0x47b1             // =18353
    850c: f2aae9a8     	movk	x8, #0x574d, lsl #16
    8510: f2d2cd88     	movk	x8, #0x966c, lsl #32
    8514: f2ee8368     	movk	x8, #0x741b, lsl #48
    8518: eb08001f     	cmp	x0, x8
    851c: 54001aa0     	b.eq	0x8870 <__cfi_check+0x870>
    8520: d2872b08     	mov	x8, #0x3958             // =14680
    8524: f2b6ae28     	movk	x8, #0xb571, lsl #16
    8528: f2d12f28     	movk	x8, #0x8979, lsl #32
    852c: f2eea788     	movk	x8, #0x753c, lsl #48
    8530: eb08001f     	cmp	x0, x8
    8534: 54001b80     	b.eq	0x88a4 <__cfi_check+0x8a4>
    8538: d2815d08     	mov	x8, #0xae8              // =2792
    853c: f2b5b1c8     	movk	x8, #0xad8e, lsl #16
    8540: f2d992c8     	movk	x8, #0xcc96, lsl #32
    8544: f2eef9a8     	movk	x8, #0x77cd, lsl #48
    8548: eb08001f     	cmp	x0, x8
    854c: 540019e1     	b.ne	0x8888 <__cfi_check+0x888>
    8550: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8554: 91180108     	add	x8, x8, #0x600
    8558: 140000fd     	b	0x894c <__cfi_check+0x94c>
    855c: d2982088     	mov	x8, #0xc104             // =49412
    8560: f2b03f28     	movk	x8, #0x81f9, lsl #16
    8564: f2d61628     	movk	x8, #0xb0b1, lsl #32
    8568: f2f18a88     	movk	x8, #0x8c54, lsl #48
    856c: eb08001f     	cmp	x0, x8
    8570: 54001a80     	b.eq	0x88c0 <__cfi_check+0x8c0>
    8574: d29516c8     	mov	x8, #0xa8b6             // =43190
    8578: f2b472c8     	movk	x8, #0xa396, lsl #16
    857c: f2d85ae8     	movk	x8, #0xc2d7, lsl #32
    8580: f2f39e48     	movk	x8, #0x9cf2, lsl #48
    8584: eb08001f     	cmp	x0, x8
    8588: 54001a20     	b.eq	0x88cc <__cfi_check+0x8cc>
    858c: d294ff08     	mov	x8, #0xa7f8             // =43000
    8590: f2b3dc88     	movk	x8, #0x9ee4, lsl #16
    8594: f2c293c8     	movk	x8, #0x149e, lsl #32
    8598: f2f4d688     	movk	x8, #0xa6b4, lsl #48
    859c: eb08001f     	cmp	x0, x8
    85a0: 54001741     	b.ne	0x8888 <__cfi_check+0x888>
    85a4: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    85a8: 91192108     	add	x8, x8, #0x648
    85ac: 140000e8     	b	0x894c <__cfi_check+0x94c>
    85b0: d28df628     	mov	x8, #0x6fb1             // =28593
    85b4: f2b315e8     	movk	x8, #0x98af, lsl #16
    85b8: f2dde3e8     	movk	x8, #0xef1f, lsl #32
    85bc: f2e7a048     	movk	x8, #0x3d02, lsl #48
    85c0: eb08001f     	cmp	x0, x8
    85c4: 540018a0     	b.eq	0x88d8 <__cfi_check+0x8d8>
    85c8: d28f14e8     	mov	x8, #0x78a7             // =30887
    85cc: f2b8d9e8     	movk	x8, #0xc6cf, lsl #16
    85d0: f2d87a88     	movk	x8, #0xc3d4, lsl #32
    85d4: f2e7ac48     	movk	x8, #0x3d62, lsl #48
    85d8: eb08001f     	cmp	x0, x8
    85dc: 54001840     	b.eq	0x88e4 <__cfi_check+0x8e4>
    85e0: d2937468     	mov	x8, #0x9ba3             // =39843
    85e4: f2bacf68     	movk	x8, #0xd67b, lsl #16
    85e8: f2ca8628     	movk	x8, #0x5431, lsl #32
    85ec: f2e7b4a8     	movk	x8, #0x3da5, lsl #48
    85f0: eb08001f     	cmp	x0, x8
    85f4: 540014a1     	b.ne	0x8888 <__cfi_check+0x888>
    85f8: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    85fc: 911c6108     	add	x8, x8, #0x718
    8600: 140000ab     	b	0x88ac <__cfi_check+0x8ac>
    8604: d2813648     	mov	x8, #0x9b2              // =2482
    8608: f2b06e48     	movk	x8, #0x8372, lsl #16
    860c: f2d13928     	movk	x8, #0x89c9, lsl #32
    8610: f2fc8788     	movk	x8, #0xe43c, lsl #48
    8614: eb08001f     	cmp	x0, x8
    8618: 540016c0     	b.eq	0x88f0 <__cfi_check+0x8f0>
    861c: d2844c28     	mov	x8, #0x2261             // =8801
    8620: f2aa1768     	movk	x8, #0x50bb, lsl #16
    8624: f2de2aa8     	movk	x8, #0xf155, lsl #32
    8628: f2fd4368     	movk	x8, #0xea1b, lsl #48
    862c: eb08001f     	cmp	x0, x8
    8630: 54001660     	b.eq	0x88fc <__cfi_check+0x8fc>
    8634: d28591e8     	mov	x8, #0x2c8f             // =11407
    8638: f2a14f68     	movk	x8, #0xa7b, lsl #16
    863c: f2c8fca8     	movk	x8, #0x47e5, lsl #32
    8640: f2fe1188     	movk	x8, #0xf08c, lsl #48
    8644: eb08001f     	cmp	x0, x8
    8648: 54001201     	b.ne	0x8888 <__cfi_check+0x888>
    864c: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8650: 911d2108     	add	x8, x8, #0x748
    8654: 140000be     	b	0x894c <__cfi_check+0x94c>
    8658: d2813308     	mov	x8, #0x998              // =2456
    865c: f2aa5ea8     	movk	x8, #0x52f5, lsl #16
    8660: f2c4c168     	movk	x8, #0x260b, lsl #32
    8664: f2ed46c8     	movk	x8, #0x6a36, lsl #48
    8668: eb08001f     	cmp	x0, x8
    866c: 540014e0     	b.eq	0x8908 <__cfi_check+0x908>
    8670: d29a2148     	mov	x8, #0xd10a             // =53514
    8674: f2b464e8     	movk	x8, #0xa327, lsl #16
    8678: f2d1fb28     	movk	x8, #0x8fd9, lsl #32
    867c: f2ed6f48     	movk	x8, #0x6b7a, lsl #48
    8680: eb08001f     	cmp	x0, x8
    8684: 54001480     	b.eq	0x8914 <__cfi_check+0x914>
    8688: d2816a28     	mov	x8, #0xb51              // =2897
    868c: f2a3a8a8     	movk	x8, #0x1d45, lsl #16
    8690: f2d00d88     	movk	x8, #0x806c, lsl #32
    8694: f2ed93e8     	movk	x8, #0x6c9f, lsl #48
    8698: eb08001f     	cmp	x0, x8
    869c: 54000f61     	b.ne	0x8888 <__cfi_check+0x888>
    86a0: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    86a4: 91210108     	add	x8, x8, #0x840
    86a8: 140000a9     	b	0x894c <__cfi_check+0x94c>
    86ac: d28c5608     	mov	x8, #0x62b0             // =25264
    86b0: f2b0f808     	movk	x8, #0x87c0, lsl #16
    86b4: f2d6ca08     	movk	x8, #0xb650, lsl #32
    86b8: f2f9c128     	movk	x8, #0xce09, lsl #48
    86bc: eb08001f     	cmp	x0, x8
    86c0: 54001300     	b.eq	0x8920 <__cfi_check+0x920>
    86c4: d29fe028     	mov	x8, #0xff01             // =65281
    86c8: f2a2cb28     	movk	x8, #0x1659, lsl #16
    86cc: f2d31168     	movk	x8, #0x988b, lsl #32
    86d0: f2fa0ec8     	movk	x8, #0xd076, lsl #48
    86d4: eb08001f     	cmp	x0, x8
    86d8: 54000d81     	b.ne	0x8888 <__cfi_check+0x888>
    86dc: 90000028     	adrp	x8, 0xc000
    86e0: 91002108     	add	x8, x8, #0x8
    86e4: 91004108     	add	x8, x8, #0x10
    86e8: 14000099     	b	0x894c <__cfi_check+0x94c>
    86ec: d29b3048     	mov	x8, #0xd982             // =55682
    86f0: f2aa5ec8     	movk	x8, #0x52f6, lsl #16
    86f4: f2d1cfa8     	movk	x8, #0x8e7d, lsl #32
    86f8: f2eae608     	movk	x8, #0x5730, lsl #48
    86fc: eb08001f     	cmp	x0, x8
    8700: 54001160     	b.eq	0x892c <__cfi_check+0x92c>
    8704: d28620a8     	mov	x8, #0x3105             // =12549
    8708: f2b4bb88     	movk	x8, #0xa5dc, lsl #16
    870c: f2d18b48     	movk	x8, #0x8c5a, lsl #32
    8710: f2eb6b88     	movk	x8, #0x5b5c, lsl #48
    8714: eb08001f     	cmp	x0, x8
    8718: 54000b81     	b.ne	0x8888 <__cfi_check+0x888>
    871c: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8720: 91212108     	add	x8, x8, #0x848
    8724: 1400008a     	b	0x894c <__cfi_check+0x94c>
    8728: d2943be8     	mov	x8, #0xa1df             // =41439
    872c: f2b930a8     	movk	x8, #0xc985, lsl #16
    8730: f2d8dd28     	movk	x8, #0xc6e9, lsl #32
    8734: f2e4cb68     	movk	x8, #0x265b, lsl #48
    8738: eb08001f     	cmp	x0, x8
    873c: 54000fe0     	b.eq	0x8938 <__cfi_check+0x938>
    8740: d295ea28     	mov	x8, #0xaf51             // =44881
    8744: f2a0a268     	movk	x8, #0x513, lsl #16
    8748: f2d755a8     	movk	x8, #0xbaad, lsl #32
    874c: f2e4d608     	movk	x8, #0x26b0, lsl #48
    8750: eb08001f     	cmp	x0, x8
    8754: 540009a1     	b.ne	0x8888 <__cfi_check+0x888>
    8758: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    875c: 911b8108     	add	x8, x8, #0x6e0
    8760: 1400007b     	b	0x894c <__cfi_check+0x94c>
    8764: d2979aa8     	mov	x8, #0xbcd5             // =48341
    8768: f2af5b08     	movk	x8, #0x7ad8, lsl #16
    876c: f2d41f68     	movk	x8, #0xa0fb, lsl #32
    8770: f2efc088     	movk	x8, #0x7e04, lsl #48
    8774: eb08001f     	cmp	x0, x8
    8778: 54000e60     	b.eq	0x8944 <__cfi_check+0x944>
    877c: d280a028     	mov	x8, #0x501              // =1281
    8780: f2acf6c8     	movk	x8, #0x67b6, lsl #16
    8784: f2de1008     	movk	x8, #0xf080, lsl #32
    8788: f2eff368     	movk	x8, #0x7f9b, lsl #48
    878c: eb08001f     	cmp	x0, x8
    8790: 540007c1     	b.ne	0x8888 <__cfi_check+0x888>
    8794: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8798: 911ec108     	add	x8, x8, #0x7b0
    879c: 1400006c     	b	0x894c <__cfi_check+0x94c>
    87a0: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    87a4: 911d4108     	add	x8, x8, #0x750
    87a8: 14000069     	b	0x894c <__cfi_check+0x94c>
    87ac: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    87b0: 911dc108     	add	x8, x8, #0x770
    87b4: 14000066     	b	0x894c <__cfi_check+0x94c>
    87b8: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    87bc: 9117e108     	add	x8, x8, #0x5f8
    87c0: 14000063     	b	0x894c <__cfi_check+0x94c>
    87c4: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    87c8: 911b0108     	add	x8, x8, #0x6c0
    87cc: 14000060     	b	0x894c <__cfi_check+0x94c>
    87d0: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    87d4: 9120a108     	add	x8, x8, #0x828
    87d8: 1400005d     	b	0x894c <__cfi_check+0x94c>
    87dc: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    87e0: 911e0108     	add	x8, x8, #0x780
    87e4: 1400005a     	b	0x894c <__cfi_check+0x94c>
    87e8: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    87ec: 911c0108     	add	x8, x8, #0x700
    87f0: 14000018     	b	0x8850 <__cfi_check+0x850>
    87f4: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    87f8: 911f2108     	add	x8, x8, #0x7c8
    87fc: 14000054     	b	0x894c <__cfi_check+0x94c>
    8800: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8804: 911e4108     	add	x8, x8, #0x790
    8808: 14000012     	b	0x8850 <__cfi_check+0x850>
    880c: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8810: 91186108     	add	x8, x8, #0x618
    8814: 14000026     	b	0x88ac <__cfi_check+0x8ac>
    8818: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    881c: 911fa108     	add	x8, x8, #0x7e8
    8820: 1400004b     	b	0x894c <__cfi_check+0x94c>
    8824: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8828: 911ba108     	add	x8, x8, #0x6e8
    882c: 14000020     	b	0x88ac <__cfi_check+0x8ac>
    8830: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8834: 91184108     	add	x8, x8, #0x610
    8838: 14000045     	b	0x894c <__cfi_check+0x94c>
    883c: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8840: 911be108     	add	x8, x8, #0x6f8
    8844: 14000042     	b	0x894c <__cfi_check+0x94c>
    8848: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    884c: 911fe108     	add	x8, x8, #0x7f8
    8850: cb080028     	sub	x8, x1, x8
    8854: 93c80d08     	ror	x8, x8, #0x3
    8858: f1000d1f     	cmp	x8, #0x3
    885c: 540007c3     	b.lo	0x8954 <__cfi_check+0x954>
    8860: 1400000a     	b	0x8888 <__cfi_check+0x888>
    8864: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8868: 91190108     	add	x8, x8, #0x640
    886c: 14000038     	b	0x894c <__cfi_check+0x94c>
    8870: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8874: 91194108     	add	x8, x8, #0x650
    8878: cb080028     	sub	x8, x1, x8
    887c: 93c80d08     	ror	x8, x8, #0x3
    8880: f100391f     	cmp	x8, #0xe
    8884: 54000683     	b.lo	0x8954 <__cfi_check+0x954>
    8888: d503233f     	paciasp
    888c: f81f0ffe     	str	x30, [sp, #-0x10]!
    8890: aa0203e0     	mov	x0, x2
    8894: 97fff6f5     	bl	0x6468 <.text+0x468>
    8898: f84107fe     	ldr	x30, [sp], #0x10
    889c: d50323bf     	autiasp
    88a0: d65f03c0     	ret
    88a4: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    88a8: 91206108     	add	x8, x8, #0x818
    88ac: cb080028     	sub	x8, x1, x8
    88b0: 93c80d08     	ror	x8, x8, #0x3
    88b4: f100091f     	cmp	x8, #0x2
    88b8: 540004e3     	b.lo	0x8954 <__cfi_check+0x954>
    88bc: 17fffff3     	b	0x8888 <__cfi_check+0x888>
    88c0: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    88c4: 911de108     	add	x8, x8, #0x778
    88c8: 14000021     	b	0x894c <__cfi_check+0x94c>
    88cc: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    88d0: 911cc108     	add	x8, x8, #0x730
    88d4: 1400001e     	b	0x894c <__cfi_check+0x94c>
    88d8: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    88dc: 911b6108     	add	x8, x8, #0x6d8
    88e0: 1400001b     	b	0x894c <__cfi_check+0x94c>
    88e4: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    88e8: 911f6108     	add	x8, x8, #0x7d8
    88ec: 14000018     	b	0x894c <__cfi_check+0x94c>
    88f0: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    88f4: 911f4108     	add	x8, x8, #0x7d0
    88f8: 14000015     	b	0x894c <__cfi_check+0x94c>
    88fc: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8900: 911ce108     	add	x8, x8, #0x738
    8904: 14000012     	b	0x894c <__cfi_check+0x94c>
    8908: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    890c: 911fc108     	add	x8, x8, #0x7f0
    8910: 1400000f     	b	0x894c <__cfi_check+0x94c>
    8914: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8918: 911da108     	add	x8, x8, #0x768
    891c: 1400000c     	b	0x894c <__cfi_check+0x94c>
    8920: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8924: 91204108     	add	x8, x8, #0x810
    8928: 14000009     	b	0x894c <__cfi_check+0x94c>
    892c: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8930: 911d8108     	add	x8, x8, #0x760
    8934: 14000006     	b	0x894c <__cfi_check+0x94c>
    8938: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    893c: 9120c108     	add	x8, x8, #0x830
    8940: 14000003     	b	0x894c <__cfi_check+0x94c>
    8944: f0000008     	adrp	x8, 0xb000 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x768>
    8948: 9120e108     	add	x8, x8, #0x838
    894c: eb08003f     	cmp	x1, x8
    8950: 54fff9c1     	b.ne	0x8888 <__cfi_check+0x888>
    8954: d65f03c0     	ret
    8958: d503245f     	bti	c
    895c: 2d408800     	ldp	s0, s2, [x0, #0x4]
    8960: bd400c01     	ldr	s1, [x0, #0xc]
    8964: bd400003     	ldr	s3, [x0]
    8968: 1e202020     	fcmp	s1, s0
    896c: 1a9fd7e8     	cset	w8, gt
    8970: 1e232040     	fcmp	s2, s3
    8974: 1a9fd7e9     	cset	w9, gt
    8978: 0a090100     	and	w0, w8, w9
    897c: d65f03c0     	ret
    8980: d503245f     	bti	c
    8984: bd400000     	ldr	s0, [x0]
    8988: bd400021     	ldr	s1, [x1]
    898c: 1e212000     	fcmp	s0, s1
    8990: 540001c1     	b.ne	0x89c8 <__cfi_check+0x9c8>
    8994: bd400400     	ldr	s0, [x0, #0x4]
    8998: bd400421     	ldr	s1, [x1, #0x4]
    899c: 1e212000     	fcmp	s0, s1
    89a0: 54000141     	b.ne	0x89c8 <__cfi_check+0x9c8>
    89a4: bd400800     	ldr	s0, [x0, #0x8]
    89a8: bd400821     	ldr	s1, [x1, #0x8]
    89ac: 1e212000     	fcmp	s0, s1
    89b0: 540000c1     	b.ne	0x89c8 <__cfi_check+0x9c8>
    89b4: bd400c00     	ldr	s0, [x0, #0xc]
    89b8: bd400c21     	ldr	s1, [x1, #0xc]
    89bc: 1e212000     	fcmp	s0, s1
    89c0: 1a9f17e0     	cset	w0, eq
    89c4: d65f03c0     	ret
    89c8: 2a1f03e0     	mov	w0, wzr
    89cc: d65f03c0     	ret
    89d0: d503233f     	paciasp
    89d4: 6dbb2beb     	stp	d11, d10, [sp, #-0x50]!
    89d8: 6d0123e9     	stp	d9, d8, [sp, #0x10]
    89dc: a9027bfd     	stp	x29, x30, [sp, #0x20]
    89e0: f9001bf5     	str	x21, [sp, #0x30]
    89e4: a9044ff4     	stp	x20, x19, [sp, #0x40]
    89e8: 910083fd     	add	x29, sp, #0x20
    89ec: 90000028     	adrp	x8, 0xc000
    89f0: f9415d08     	ldr	x8, [x8, #0x2b8]
    89f4: f9400108     	ldr	x8, [x8]
    89f8: 9ac02508     	lsr	x8, x8, x0
    89fc: 36000488     	tbz	w8, #0x0, 0x8a8c <__cfi_check+0xa8c>
    8a00: 90000028     	adrp	x8, 0xc000
    8a04: 2d400440     	ldp	s0, s1, [x2]
    8a08: f9415908     	ldr	x8, [x8, #0x2b0]
    8a0c: d286e3a0     	mov	x0, #0x371d             // =14109
    8a10: f2ac3560     	movk	x0, #0x61ab, lsl #16
    8a14: 1e22c008     	fcvt	d8, s0
    8a18: f9400114     	ldr	x20, [x8]
    8a1c: 2d410840     	ldp	s0, s2, [x2, #0x8]
    8a20: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    8a24: aa0103f3     	mov	x19, x1
    8a28: f9400295     	ldr	x21, [x20]
    8a2c: f2e12cc0     	movk	x0, #0x966, lsl #48
    8a30: 1e22c029     	fcvt	d9, s1
    8a34: 1e22c00a     	fcvt	d10, s0
    8a38: aa1503e1     	mov	x1, x21
    8a3c: 1e22c04b     	fcvt	d11, s2
    8a40: 94000ba8     	bl	0xb8e0 <__cfi_slowpath@plt>
    8a44: f9400ab0     	ldr	x16, [x21, #0x10]
    8a48: aa1403e0     	mov	x0, x20
    8a4c: aa1303e3     	mov	x3, x19
    8a50: 4ea81d00     	mov	v0.16b, v8.16b
    8a54: 4ea91d21     	mov	v1.16b, v9.16b
    8a58: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    8a5c: f9401bf5     	ldr	x21, [sp, #0x30]
    8a60: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    8a64: 6d4123e9     	ldp	d9, d8, [sp, #0x10]
    8a68: f0ffffc1     	adrp	x1, 0x3000
    8a6c: f0ffffc2     	adrp	x2, 0x3000
    8a70: 911fb821     	add	x1, x1, #0x7ee
    8a74: 9136bc42     	add	x2, x2, #0xdaf
    8a78: 4eaa1d42     	mov	v2.16b, v10.16b
    8a7c: 4eab1d63     	mov	v3.16b, v11.16b
    8a80: 6cc52beb     	ldp	d11, d10, [sp], #0x50
    8a84: d50323bf     	autiasp
    8a88: d61f0200     	br	x16
    8a8c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    8a90: f9401bf5     	ldr	x21, [sp, #0x30]
    8a94: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    8a98: 6d4123e9     	ldp	d9, d8, [sp, #0x10]
    8a9c: 6cc52beb     	ldp	d11, d10, [sp], #0x50
    8aa0: d50323bf     	autiasp
    8aa4: d65f03c0     	ret
    8aa8: d503233f     	paciasp
    8aac: 6dbb2beb     	stp	d11, d10, [sp, #-0x50]!
    8ab0: 6d0123e9     	stp	d9, d8, [sp, #0x10]
    8ab4: a9027bfd     	stp	x29, x30, [sp, #0x20]
    8ab8: f9001bf5     	str	x21, [sp, #0x30]
    8abc: a9044ff4     	stp	x20, x19, [sp, #0x40]
    8ac0: 910083fd     	add	x29, sp, #0x20
    8ac4: 90000028     	adrp	x8, 0xc000
    8ac8: f9415d08     	ldr	x8, [x8, #0x2b8]
    8acc: f9400108     	ldr	x8, [x8]
    8ad0: 9ac02508     	lsr	x8, x8, x0
    8ad4: 36000488     	tbz	w8, #0x0, 0x8b64 <__cfi_check+0xb64>
    8ad8: 90000028     	adrp	x8, 0xc000
    8adc: 2d400440     	ldp	s0, s1, [x2]
    8ae0: f9415908     	ldr	x8, [x8, #0x2b0]
    8ae4: d286e3a0     	mov	x0, #0x371d             // =14109
    8ae8: f2ac3560     	movk	x0, #0x61ab, lsl #16
    8aec: 1e22c008     	fcvt	d8, s0
    8af0: f9400114     	ldr	x20, [x8]
    8af4: 2d410840     	ldp	s0, s2, [x2, #0x8]
    8af8: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    8afc: aa0103f3     	mov	x19, x1
    8b00: f9400295     	ldr	x21, [x20]
    8b04: f2e12cc0     	movk	x0, #0x966, lsl #48
    8b08: 1e22c029     	fcvt	d9, s1
    8b0c: 1e22c00a     	fcvt	d10, s0
    8b10: aa1503e1     	mov	x1, x21
    8b14: 1e22c04b     	fcvt	d11, s2
    8b18: 94000b72     	bl	0xb8e0 <__cfi_slowpath@plt>
    8b1c: f94012b0     	ldr	x16, [x21, #0x20]
    8b20: aa1403e0     	mov	x0, x20
    8b24: aa1303e3     	mov	x3, x19
    8b28: 4ea81d00     	mov	v0.16b, v8.16b
    8b2c: 4ea91d21     	mov	v1.16b, v9.16b
    8b30: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    8b34: f9401bf5     	ldr	x21, [sp, #0x30]
    8b38: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    8b3c: 6d4123e9     	ldp	d9, d8, [sp, #0x10]
    8b40: f0ffffc1     	adrp	x1, 0x3000
    8b44: f0ffffc2     	adrp	x2, 0x3000
    8b48: 911fb821     	add	x1, x1, #0x7ee
    8b4c: 91298442     	add	x2, x2, #0xa61
    8b50: 4eaa1d42     	mov	v2.16b, v10.16b
    8b54: 4eab1d63     	mov	v3.16b, v11.16b
    8b58: 6cc52beb     	ldp	d11, d10, [sp], #0x50
    8b5c: d50323bf     	autiasp
    8b60: d61f0200     	br	x16
    8b64: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    8b68: f9401bf5     	ldr	x21, [sp, #0x30]
    8b6c: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    8b70: 6d4123e9     	ldp	d9, d8, [sp, #0x10]
    8b74: 6cc52beb     	ldp	d11, d10, [sp], #0x50
    8b78: d50323bf     	autiasp
    8b7c: d65f03c0     	ret
    8b80: d503233f     	paciasp
    8b84: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    8b88: 910003fd     	mov	x29, sp
    8b8c: b9400008     	ldr	w8, [x0]
    8b90: 71000508     	subs	w8, w8, #0x1
    8b94: 54000583     	b.lo	0x8c44 <__cfi_check+0xc44>
    8b98: bd400040     	ldr	s0, [x2]
    8b9c: 1e2c1001     	fmov	s1, #0.50000000
    8ba0: 1e212800     	fadd	s0, s0, s1
    8ba4: 1e390009     	fcvtzu	w9, s0
    8ba8: 2b080129     	adds	w9, w9, w8
    8bac: 54000502     	b.hs	0x8c4c <__cfi_check+0xc4c>
    8bb0: 0a280128     	bic	w8, w9, w8
    8bb4: 1e230100     	ucvtf	s0, w8
    8bb8: bd000040     	str	s0, [x2]
    8bbc: b9400008     	ldr	w8, [x0]
    8bc0: 71000508     	subs	w8, w8, #0x1
    8bc4: 54000403     	b.lo	0x8c44 <__cfi_check+0xc44>
    8bc8: bd400841     	ldr	s1, [x2, #0x8]
    8bcc: 1e2c1000     	fmov	s0, #0.50000000
    8bd0: 1e202821     	fadd	s1, s1, s0
    8bd4: 1e390029     	fcvtzu	w9, s1
    8bd8: 0a280128     	bic	w8, w9, w8
    8bdc: 1e230101     	ucvtf	s1, w8
    8be0: bd000841     	str	s1, [x2, #0x8]
    8be4: b9400028     	ldr	w8, [x1]
    8be8: 71000508     	subs	w8, w8, #0x1
    8bec: 540002c3     	b.lo	0x8c44 <__cfi_check+0xc44>
    8bf0: bd400441     	ldr	s1, [x2, #0x4]
    8bf4: 1e202820     	fadd	s0, s1, s0
    8bf8: 1e390009     	fcvtzu	w9, s0
    8bfc: 2b080129     	adds	w9, w9, w8
    8c00: 54000262     	b.hs	0x8c4c <__cfi_check+0xc4c>
    8c04: 0a280128     	bic	w8, w9, w8
    8c08: 1e230100     	ucvtf	s0, w8
    8c0c: bd000440     	str	s0, [x2, #0x4]
    8c10: b9400028     	ldr	w8, [x1]
    8c14: 71000508     	subs	w8, w8, #0x1
    8c18: 54000163     	b.lo	0x8c44 <__cfi_check+0xc44>
    8c1c: bd400c40     	ldr	s0, [x2, #0xc]
    8c20: 1e2c1001     	fmov	s1, #0.50000000
    8c24: 1e212800     	fadd	s0, s0, s1
    8c28: 1e390009     	fcvtzu	w9, s0
    8c2c: 0a280128     	bic	w8, w9, w8
    8c30: 1e230100     	ucvtf	s0, w8
    8c34: bd000c40     	str	s0, [x2, #0xc]
    8c38: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    8c3c: d50323bf     	autiasp
    8c40: d65f03c0     	ret
    8c44: 528002a0     	mov	w0, #0x15               // =21
    8c48: 94000b22     	bl	0xb8d0 <abort@plt>
    8c4c: 2a1f03e0     	mov	w0, wzr
    8c50: 94000b20     	bl	0xb8d0 <abort@plt>
    8c54: d503245f     	bti	c
    8c58: bd400c01     	ldr	s1, [x0, #0xc]
    8c5c: bd400402     	ldr	s2, [x0, #0x4]
    8c60: 1e2703e0     	fmov	s0, wzr
    8c64: 1e222020     	fcmp	s1, s2
    8c68: 5400042d     	b.le	0x8cec <__cfi_check+0xcec>
    8c6c: bd400803     	ldr	s3, [x0, #0x8]
    8c70: bd400004     	ldr	s4, [x0]
    8c74: 1e242060     	fcmp	s3, s4
    8c78: 540003ad     	b.le	0x8cec <__cfi_check+0xcec>
    8c7c: bd400c25     	ldr	s5, [x1, #0xc]
    8c80: bd400426     	ldr	s6, [x1, #0x4]
    8c84: 1e2620a0     	fcmp	s5, s6
    8c88: 5400032d     	b.le	0x8cec <__cfi_check+0xcec>
    8c8c: bd400827     	ldr	s7, [x1, #0x8]
    8c90: bd400030     	ldr	s16, [x1]
    8c94: 1e3020e0     	fcmp	s7, s16
    8c98: 540002ad     	b.le	0x8cec <__cfi_check+0xcec>
    8c9c: 1e302080     	fcmp	s4, s16
    8ca0: 1e244e04     	fcsel	s4, s16, s4, mi
    8ca4: 1e262040     	fcmp	s2, s6
    8ca8: 1e224cc6     	fcsel	s6, s6, s2, mi
    8cac: 1e2320e0     	fcmp	s7, s3
    8cb0: 1e234ce7     	fcsel	s7, s7, s3, mi
    8cb4: 1e2120a0     	fcmp	s5, s1
    8cb8: 1e214ca5     	fcsel	s5, s5, s1, mi
    8cbc: 1e2620a0     	fcmp	s5, s6
    8cc0: 5400016d     	b.le	0x8cec <__cfi_check+0xcec>
    8cc4: 1e2420e0     	fcmp	s7, s4
    8cc8: 1e2703e1     	fmov	s1, wzr
    8ccc: 1e2703e2     	fmov	s2, wzr
    8cd0: 1e2703e3     	fmov	s3, wzr
    8cd4: 540000ad     	b.le	0x8ce8 <__cfi_check+0xce8>
    8cd8: 4ea41c80     	mov	v0.16b, v4.16b
    8cdc: 4ea61cc1     	mov	v1.16b, v6.16b
    8ce0: 4ea71ce2     	mov	v2.16b, v7.16b
    8ce4: 4ea51ca3     	mov	v3.16b, v5.16b
    8ce8: d65f03c0     	ret
    8cec: 1e2703e1     	fmov	s1, wzr
    8cf0: 1e2703e2     	fmov	s2, wzr
    8cf4: 1e2703e3     	fmov	s3, wzr
    8cf8: d65f03c0     	ret
    8cfc: d503245f     	bti	c
    8d00: bd400c04     	ldr	s4, [x0, #0xc]
    8d04: bd400405     	ldr	s5, [x0, #0x4]
    8d08: 1e2703e0     	fmov	s0, wzr
    8d0c: 1e252080     	fcmp	s4, s5
    8d10: 5400022d     	b.le	0x8d54 <__cfi_check+0xd54>
    8d14: bd400806     	ldr	s6, [x0, #0x8]
    8d18: bd400007     	ldr	s7, [x0]
    8d1c: 1e2703e1     	fmov	s1, wzr
    8d20: 1e2703e2     	fmov	s2, wzr
    8d24: 1e2703e3     	fmov	s3, wzr
    8d28: 1e2720c0     	fcmp	s6, s7
    8d2c: 5400012d     	b.le	0x8d50 <__cfi_check+0xd50>
    8d30: bd400020     	ldr	s0, [x1]
    8d34: bd400041     	ldr	s1, [x2]
    8d38: 5e21d802     	scvtf	s2, s0
    8d3c: 5e21d823     	scvtf	s3, s1
    8d40: 1e2228e0     	fadd	s0, s7, s2
    8d44: 1e2328a1     	fadd	s1, s5, s3
    8d48: 1e2228c2     	fadd	s2, s6, s2
    8d4c: 1e232883     	fadd	s3, s4, s3
    8d50: d65f03c0     	ret
    8d54: 1e2703e1     	fmov	s1, wzr
    8d58: 1e2703e2     	fmov	s2, wzr
    8d5c: 1e2703e3     	fmov	s3, wzr
    8d60: d65f03c0     	ret
    8d64: d503245f     	bti	c
    8d68: bd400c00     	ldr	s0, [x0, #0xc]
    8d6c: bd400402     	ldr	s2, [x0, #0x4]
    8d70: 1e222000     	fcmp	s0, s2
    8d74: 5400034d     	b.le	0x8ddc <__cfi_check+0xddc>
    8d78: bd400801     	ldr	s1, [x0, #0x8]
    8d7c: bd400003     	ldr	s3, [x0]
    8d80: 1e232020     	fcmp	s1, s3
    8d84: 540002cd     	b.le	0x8ddc <__cfi_check+0xddc>
    8d88: 2d409824     	ldp	s4, s6, [x1, #0x4]
    8d8c: bd400c25     	ldr	s5, [x1, #0xc]
    8d90: bd400027     	ldr	s7, [x1]
    8d94: 1e2420a0     	fcmp	s5, s4
    8d98: 1a9fd7e8     	cset	w8, gt
    8d9c: 1e2720c0     	fcmp	s6, s7
    8da0: 1a9fd7e9     	cset	w9, gt
    8da4: 1e242040     	fcmp	s2, s4
    8da8: 0a090108     	and	w8, w8, w9
    8dac: 1a9f87e9     	cset	w9, ls
    8db0: 1e252000     	fcmp	s0, s5
    8db4: 0a080128     	and	w8, w9, w8
    8db8: 1a9fb7e9     	cset	w9, ge
    8dbc: 1e272060     	fcmp	s3, s7
    8dc0: 0a080128     	and	w8, w9, w8
    8dc4: 1a9f87e9     	cset	w9, ls
    8dc8: 1e262020     	fcmp	s1, s6
    8dcc: 1a9fb7ea     	cset	w10, ge
    8dd0: 0a080128     	and	w8, w9, w8
    8dd4: 0a080140     	and	w0, w10, w8
    8dd8: d65f03c0     	ret
    8ddc: 2a1f03e0     	mov	w0, wzr
    8de0: d65f03c0     	ret
    8de4: d503245f     	bti	c
    8de8: b40005c2     	cbz	x2, 0x8ea0 <__cfi_check+0xea0>
    8dec: bd400c00     	ldr	s0, [x0, #0xc]
    8df0: bd400401     	ldr	s1, [x0, #0x4]
    8df4: 1e212000     	fcmp	s0, s1
    8df8: 5400054d     	b.le	0x8ea0 <__cfi_check+0xea0>
    8dfc: bd400802     	ldr	s2, [x0, #0x8]
    8e00: bd400000     	ldr	s0, [x0]
    8e04: 1e202040     	fcmp	s2, s0
    8e08: 540004cd     	b.le	0x8ea0 <__cfi_check+0xea0>
    8e0c: bd400821     	ldr	s1, [x1, #0x8]
    8e10: 1e212040     	fcmp	s2, s1
    8e14: 54000461     	b.ne	0x8ea0 <__cfi_check+0xea0>
    8e18: bd400022     	ldr	s2, [x1]
    8e1c: 1e222000     	fcmp	s0, s2
    8e20: 54000401     	b.ne	0x8ea0 <__cfi_check+0xea0>
    8e24: bd400c23     	ldr	s3, [x1, #0xc]
    8e28: bd400424     	ldr	s4, [x1, #0x4]
    8e2c: 1e242060     	fcmp	s3, s4
    8e30: 5400038d     	b.le	0x8ea0 <__cfi_check+0xea0>
    8e34: 1e222020     	fcmp	s1, s2
    8e38: 5400034d     	b.le	0x8ea0 <__cfi_check+0xea0>
    8e3c: bd000040     	str	s0, [x2]
    8e40: bd400800     	ldr	s0, [x0, #0x8]
    8e44: aa0003e8     	mov	x8, x0
    8e48: aa0103e9     	mov	x9, x1
    8e4c: bd000840     	str	s0, [x2, #0x8]
    8e50: bc404d00     	ldr	s0, [x8, #0x4]!
    8e54: bc404d21     	ldr	s1, [x9, #0x4]!
    8e58: 1e212000     	fcmp	s0, s1
    8e5c: 1e214c00     	fcsel	s0, s0, s1, mi
    8e60: 9a884128     	csel	x8, x9, x8, mi
    8e64: bd000440     	str	s0, [x2, #0x4]
    8e68: bd400100     	ldr	s0, [x8]
    8e6c: bd000c40     	str	s0, [x2, #0xc]
    8e70: bd400000     	ldr	s0, [x0]
    8e74: bd001040     	str	s0, [x2, #0x10]
    8e78: bd400800     	ldr	s0, [x0, #0x8]
    8e7c: bd001840     	str	s0, [x2, #0x18]
    8e80: bc40cc00     	ldr	s0, [x0, #0xc]!
    8e84: bc40cc21     	ldr	s1, [x1, #0xc]!
    8e88: 1e212000     	fcmp	s0, s1
    8e8c: 1e214c00     	fcsel	s0, s0, s1, mi
    8e90: bd001440     	str	s0, [x2, #0x14]
    8e94: 9a804028     	csel	x8, x1, x0, mi
    8e98: bd400100     	ldr	s0, [x8]
    8e9c: bd001c40     	str	s0, [x2, #0x1c]
    8ea0: d65f03c0     	ret
    8ea4: d503245f     	bti	c
    8ea8: 2d400400     	ldp	s0, s1, [x0]
    8eac: bd400024     	ldr	s4, [x1]
    8eb0: 2d410c02     	ldp	s2, s3, [x0, #0x8]
    8eb4: 1e242000     	fcmp	s0, s4
    8eb8: 54000181     	b.ne	0x8ee8 <__cfi_check+0xee8>
    8ebc: bd400825     	ldr	s5, [x1, #0x8]
    8ec0: 1e252040     	fcmp	s2, s5
    8ec4: 54000121     	b.ne	0x8ee8 <__cfi_check+0xee8>
    8ec8: bd400424     	ldr	s4, [x1, #0x4]
    8ecc: bd400c25     	ldr	s5, [x1, #0xc]
    8ed0: 1e242020     	fcmp	s1, s4
    8ed4: 54000241     	b.ne	0x8f1c <__cfi_check+0xf1c>
    8ed8: 1e2320a0     	fcmp	s5, s3
    8edc: 54000208     	b.hi	0x8f1c <__cfi_check+0xf1c>
    8ee0: 4ea51ca1     	mov	v1.16b, v5.16b
    8ee4: d65f03c0     	ret
    8ee8: bd400425     	ldr	s5, [x1, #0x4]
    8eec: 1e252020     	fcmp	s1, s5
    8ef0: 54000241     	b.ne	0x8f38 <__cfi_check+0xf38>
    8ef4: bd400c25     	ldr	s5, [x1, #0xc]
    8ef8: 1e252060     	fcmp	s3, s5
    8efc: 540001e1     	b.ne	0x8f38 <__cfi_check+0xf38>
    8f00: bd400825     	ldr	s5, [x1, #0x8]
    8f04: 1e242000     	fcmp	s0, s4
    8f08: 54000121     	b.ne	0x8f2c <__cfi_check+0xf2c>
    8f0c: 1e2220a0     	fcmp	s5, s2
    8f10: 540000e8     	b.hi	0x8f2c <__cfi_check+0xf2c>
    8f14: 4ea51ca0     	mov	v0.16b, v5.16b
    8f18: d65f03c0     	ret
    8f1c: 1e252060     	fcmp	s3, s5
    8f20: 1e210488     	fccmp	s4, s1, #0x8, eq
    8f24: 1e24bc63     	fcsel	s3, s3, s4, lt
    8f28: d65f03c0     	ret
    8f2c: 1e252040     	fcmp	s2, s5
    8f30: 1e200488     	fccmp	s4, s0, #0x8, eq
    8f34: 1e24bc42     	fcsel	s2, s2, s4, lt
    8f38: d65f03c0     	ret
    8f3c: d503245f     	bti	c
    8f40: 2d409825     	ldp	s5, s6, [x1, #0x4]
    8f44: bd400c24     	ldr	s4, [x1, #0xc]
    8f48: bd400027     	ldr	s7, [x1]
    8f4c: bd400c03     	ldr	s3, [x0, #0xc]
    8f50: bd400401     	ldr	s1, [x0, #0x4]
    8f54: 1e252080     	fcmp	s4, s5
    8f58: 1a9fd7e8     	cset	w8, gt
    8f5c: 1e2720c0     	fcmp	s6, s7
    8f60: 1a9fd7e9     	cset	w9, gt
    8f64: 1e212060     	fcmp	s3, s1
    8f68: 0a090108     	and	w8, w8, w9
    8f6c: 540001ed     	b.le	0x8fa8 <__cfi_check+0xfa8>
    8f70: bd400802     	ldr	s2, [x0, #0x8]
    8f74: bd400000     	ldr	s0, [x0]
    8f78: 1e202040     	fcmp	s2, s0
    8f7c: 5400016d     	b.le	0x8fa8 <__cfi_check+0xfa8>
    8f80: 34000128     	cbz	w8, 0x8fa4 <__cfi_check+0xfa4>
    8f84: 1e2020e0     	fcmp	s7, s0
    8f88: 1e204ce0     	fcsel	s0, s7, s0, mi
    8f8c: 1e2120a0     	fcmp	s5, s1
    8f90: 1e214ca1     	fcsel	s1, s5, s1, mi
    8f94: 1e262040     	fcmp	s2, s6
    8f98: 1e224cc2     	fcsel	s2, s6, s2, mi
    8f9c: 1e242060     	fcmp	s3, s4
    8fa0: 1e234c83     	fcsel	s3, s4, s3, mi
    8fa4: d65f03c0     	ret
    8fa8: 1e2703e0     	fmov	s0, wzr
    8fac: 1e2703e1     	fmov	s1, wzr
    8fb0: 1e2703e2     	fmov	s2, wzr
    8fb4: 1e2703e3     	fmov	s3, wzr
    8fb8: 34ffff68     	cbz	w8, 0x8fa4 <__cfi_check+0xfa4>
    8fbc: 4ea71ce0     	mov	v0.16b, v7.16b
    8fc0: 4ea51ca1     	mov	v1.16b, v5.16b
    8fc4: 4ea61cc2     	mov	v2.16b, v6.16b
    8fc8: 4ea41c83     	mov	v3.16b, v4.16b
    8fcc: d65f03c0     	ret
    8fd0: d503233f     	paciasp
    8fd4: d10303ff     	sub	sp, sp, #0xc0
    8fd8: 6d023bef     	stp	d15, d14, [sp, #0x20]
    8fdc: 6d0333ed     	stp	d13, d12, [sp, #0x30]
    8fe0: 6d042beb     	stp	d11, d10, [sp, #0x40]
    8fe4: 6d0523e9     	stp	d9, d8, [sp, #0x50]
    8fe8: a9067bfd     	stp	x29, x30, [sp, #0x60]
    8fec: a9076ffc     	stp	x28, x27, [sp, #0x70]
    8ff0: a90867fa     	stp	x26, x25, [sp, #0x80]
    8ff4: a9095ff8     	stp	x24, x23, [sp, #0x90]
    8ff8: a90a57f6     	stp	x22, x21, [sp, #0xa0]
    8ffc: a90b4ff4     	stp	x20, x19, [sp, #0xb0]
    9000: 910183fd     	add	x29, sp, #0x60
    9004: 71000448     	subs	w8, w2, #0x1
    9008: 540013e3     	b.lo	0x9284 <__cfi_check+0x1284>
    900c: bd400000     	ldr	s0, [x0]
    9010: bd40080c     	ldr	s12, [x0, #0x8]
    9014: 2a0103f5     	mov	w21, w1
    9018: 1e203981     	fsub	s1, s12, s0
    901c: 1e390029     	fcvtzu	w9, s1
    9020: 1ac10929     	udiv	w9, w9, w1
    9024: 2b080129     	adds	w9, w9, w8
    9028: 54001322     	b.hs	0x928c <__cfi_check+0x128c>
    902c: 34000c55     	cbz	w21, 0x91b4 <__cfi_check+0x11b4>
    9030: b9000fe3     	str	w3, [sp, #0xc]
    9034: bd40040d     	ldr	s13, [x0, #0x4]
    9038: bd400c0e     	ldr	s14, [x0, #0xc]
    903c: f9000be4     	str	x4, [sp, #0x10]
    9040: f000001c     	adrp	x28, 0xc000
    9044: f000001b     	adrp	x27, 0xc000
    9048: f9415f9c     	ldr	x28, [x28, #0x2b8]
    904c: f9415b7b     	ldr	x27, [x27, #0x2b0]
    9050: 0a280128     	bic	w8, w9, w8
    9054: d0ffffd6     	adrp	x22, 0x3000
    9058: d0ffffd7     	adrp	x23, 0x3000
    905c: d0ffffd8     	adrp	x24, 0x3000
    9060: 2a1503f4     	mov	w20, w21
    9064: 91002093     	add	x19, x4, #0x8
    9068: 911fbad6     	add	x22, x22, #0x7ee
    906c: 912986f7     	add	x23, x23, #0xa61
    9070: 1e23010f     	ucvtf	s15, w8
    9074: 1e22c1a1     	fcvt	d1, s13
    9078: 1e22c1c9     	fcvt	d9, s14
    907c: 912e2718     	add	x24, x24, #0xb89
    9080: fd000fe1     	str	d1, [sp, #0x18]
    9084: 14000005     	b	0x9098 <__cfi_check+0x1098>
    9088: f1000694     	subs	x20, x20, #0x1
    908c: 91004273     	add	x19, x19, #0x10
    9090: 4ea81d00     	mov	v0.16b, v8.16b
    9094: 540003a0     	b.eq	0x9108 <__cfi_check+0x1108>
    9098: 1e2f2801     	fadd	s1, s0, s15
    909c: 1e2c2020     	fcmp	s1, s12
    90a0: 1e2c4c28     	fcsel	s8, s1, s12, mi
    90a4: 2d3f3660     	stp	s0, s13, [x19, #-0x8]
    90a8: 2d003a68     	stp	s8, s14, [x19]
    90ac: 39400388     	ldrb	w8, [x28]
    90b0: 362ffec8     	tbz	w8, #0x5, 0x9088 <__cfi_check+0x1088>
    90b4: f9400379     	ldr	x25, [x27]
    90b8: d286e3a0     	mov	x0, #0x371d             // =14109
    90bc: f2ac3560     	movk	x0, #0x61ab, lsl #16
    90c0: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    90c4: f940033a     	ldr	x26, [x25]
    90c8: f2e12cc0     	movk	x0, #0x966, lsl #48
    90cc: 1e22c00a     	fcvt	d10, s0
    90d0: 1e22c10b     	fcvt	d11, s8
    90d4: aa1a03e1     	mov	x1, x26
    90d8: 94000a02     	bl	0xb8e0 <__cfi_slowpath@plt>
    90dc: f9401348     	ldr	x8, [x26, #0x20]
    90e0: fd400fe1     	ldr	d1, [sp, #0x18]
    90e4: aa1903e0     	mov	x0, x25
    90e8: aa1603e1     	mov	x1, x22
    90ec: aa1703e2     	mov	x2, x23
    90f0: aa1803e3     	mov	x3, x24
    90f4: 4eaa1d40     	mov	v0.16b, v10.16b
    90f8: 4eab1d62     	mov	v2.16b, v11.16b
    90fc: 4ea91d23     	mov	v3.16b, v9.16b
    9100: d63f0100     	blr	x8
    9104: 17ffffe1     	b	0x9088 <__cfi_check+0x1088>
    9108: f9400bf3     	ldr	x19, [sp, #0x10]
    910c: b9400fe8     	ldr	w8, [sp, #0xc]
    9110: 71000abf     	cmp	w21, #0x2
    9114: 54000503     	b.lo	0x91b4 <__cfi_check+0x11b4>
    9118: 360004e8     	tbz	w8, #0x0, 0x91b4 <__cfi_check+0x11b4>
    911c: bd401a60     	ldr	s0, [x19, #0x18]
    9120: bd401262     	ldr	s2, [x19, #0x10]
    9124: bd400261     	ldr	s1, [x19]
    9128: 1e223800     	fsub	s0, s0, s2
    912c: 1e202820     	fadd	s0, s1, s0
    9130: bd000a60     	str	s0, [x19, #0x8]
    9134: bd001260     	str	s0, [x19, #0x10]
    9138: f9400388     	ldr	x8, [x28]
    913c: 362803a8     	tbz	w8, #0x5, 0x91b0 <__cfi_check+0x11b0>
    9140: f9400374     	ldr	x20, [x27]
    9144: bd400662     	ldr	s2, [x19, #0x4]
    9148: 1e22c028     	fcvt	d8, s1
    914c: bd400e61     	ldr	s1, [x19, #0xc]
    9150: f9400295     	ldr	x21, [x20]
    9154: d286e3a0     	mov	x0, #0x371d             // =14109
    9158: f2ac3560     	movk	x0, #0x61ab, lsl #16
    915c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    9160: f2e12cc0     	movk	x0, #0x966, lsl #48
    9164: aa1503e1     	mov	x1, x21
    9168: 1e22c049     	fcvt	d9, s2
    916c: 1e22c00a     	fcvt	d10, s0
    9170: 1e22c02b     	fcvt	d11, s1
    9174: 940009db     	bl	0xb8e0 <__cfi_slowpath@plt>
    9178: f94012a8     	ldr	x8, [x21, #0x20]
    917c: d0ffffc1     	adrp	x1, 0x3000
    9180: d0ffffc2     	adrp	x2, 0x3000
    9184: d0ffffc3     	adrp	x3, 0x3000
    9188: 911fb821     	add	x1, x1, #0x7ee
    918c: 91298442     	add	x2, x2, #0xa61
    9190: 91340463     	add	x3, x3, #0xd01
    9194: aa1403e0     	mov	x0, x20
    9198: 4ea81d00     	mov	v0.16b, v8.16b
    919c: 4ea91d21     	mov	v1.16b, v9.16b
    91a0: 4eaa1d42     	mov	v2.16b, v10.16b
    91a4: 4eab1d63     	mov	v3.16b, v11.16b
    91a8: d63f0100     	blr	x8
    91ac: f9400388     	ldr	x8, [x28]
    91b0: 372801c8     	tbnz	w8, #0x5, 0x91e8 <__cfi_check+0x11e8>
    91b4: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
    91b8: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
    91bc: a9495ff8     	ldp	x24, x23, [sp, #0x90]
    91c0: a94867fa     	ldp	x26, x25, [sp, #0x80]
    91c4: a9476ffc     	ldp	x28, x27, [sp, #0x70]
    91c8: a9467bfd     	ldp	x29, x30, [sp, #0x60]
    91cc: 6d4523e9     	ldp	d9, d8, [sp, #0x50]
    91d0: 6d442beb     	ldp	d11, d10, [sp, #0x40]
    91d4: 6d4333ed     	ldp	d13, d12, [sp, #0x30]
    91d8: 6d423bef     	ldp	d15, d14, [sp, #0x20]
    91dc: 910303ff     	add	sp, sp, #0xc0
    91e0: d50323bf     	autiasp
    91e4: d65f03c0     	ret
    91e8: f9400374     	ldr	x20, [x27]
    91ec: 2d420660     	ldp	s0, s1, [x19, #0x10]
    91f0: 2d430e62     	ldp	s2, s3, [x19, #0x18]
    91f4: d286e3a0     	mov	x0, #0x371d             // =14109
    91f8: f9400293     	ldr	x19, [x20]
    91fc: f2ac3560     	movk	x0, #0x61ab, lsl #16
    9200: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    9204: f2e12cc0     	movk	x0, #0x966, lsl #48
    9208: aa1303e1     	mov	x1, x19
    920c: 1e22c008     	fcvt	d8, s0
    9210: 1e22c029     	fcvt	d9, s1
    9214: 1e22c04a     	fcvt	d10, s2
    9218: 1e22c06b     	fcvt	d11, s3
    921c: 940009b1     	bl	0xb8e0 <__cfi_slowpath@plt>
    9220: f9401270     	ldr	x16, [x19, #0x20]
    9224: aa1403e0     	mov	x0, x20
    9228: 4ea81d00     	mov	v0.16b, v8.16b
    922c: 4ea91d21     	mov	v1.16b, v9.16b
    9230: 4eaa1d42     	mov	v2.16b, v10.16b
    9234: 4eab1d63     	mov	v3.16b, v11.16b
    9238: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
    923c: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
    9240: a9495ff8     	ldp	x24, x23, [sp, #0x90]
    9244: a94867fa     	ldp	x26, x25, [sp, #0x80]
    9248: a9476ffc     	ldp	x28, x27, [sp, #0x70]
    924c: a9467bfd     	ldp	x29, x30, [sp, #0x60]
    9250: 6d4523e9     	ldp	d9, d8, [sp, #0x50]
    9254: 6d442beb     	ldp	d11, d10, [sp, #0x40]
    9258: 6d4333ed     	ldp	d13, d12, [sp, #0x30]
    925c: 6d423bef     	ldp	d15, d14, [sp, #0x20]
    9260: d0ffffc1     	adrp	x1, 0x3000
    9264: d0ffffc2     	adrp	x2, 0x3000
    9268: d0ffffc3     	adrp	x3, 0x3000
    926c: 911fb821     	add	x1, x1, #0x7ee
    9270: 91298442     	add	x2, x2, #0xa61
    9274: 9138ec63     	add	x3, x3, #0xe3b
    9278: 910303ff     	add	sp, sp, #0xc0
    927c: d50323bf     	autiasp
    9280: d61f0200     	br	x16
    9284: 528002a0     	mov	w0, #0x15               // =21
    9288: 94000992     	bl	0xb8d0 <abort@plt>
    928c: 2a1f03e0     	mov	w0, wzr
    9290: 94000990     	bl	0xb8d0 <abort@plt>
    9294: d503233f     	paciasp
    9298: d10303ff     	sub	sp, sp, #0xc0
    929c: 6d023bef     	stp	d15, d14, [sp, #0x20]
    92a0: 6d0333ed     	stp	d13, d12, [sp, #0x30]
    92a4: 6d042beb     	stp	d11, d10, [sp, #0x40]
    92a8: 6d0523e9     	stp	d9, d8, [sp, #0x50]
    92ac: a9067bfd     	stp	x29, x30, [sp, #0x60]
    92b0: a9076ffc     	stp	x28, x27, [sp, #0x70]
    92b4: a90867fa     	stp	x26, x25, [sp, #0x80]
    92b8: a9095ff8     	stp	x24, x23, [sp, #0x90]
    92bc: a90a57f6     	stp	x22, x21, [sp, #0xa0]
    92c0: a90b4ff4     	stp	x20, x19, [sp, #0xb0]
    92c4: 910183fd     	add	x29, sp, #0x60
    92c8: 71000448     	subs	w8, w2, #0x1
    92cc: 540013e3     	b.lo	0x9548 <__cfi_check+0x1548>
    92d0: bd400400     	ldr	s0, [x0, #0x4]
    92d4: bd400c0c     	ldr	s12, [x0, #0xc]
    92d8: 2a0103f5     	mov	w21, w1
    92dc: 1e203981     	fsub	s1, s12, s0
    92e0: 1e390029     	fcvtzu	w9, s1
    92e4: 1ac10929     	udiv	w9, w9, w1
    92e8: 2b080129     	adds	w9, w9, w8
    92ec: 54001322     	b.hs	0x9550 <__cfi_check+0x1550>
    92f0: 34000c55     	cbz	w21, 0x9478 <__cfi_check+0x1478>
    92f4: b9000fe3     	str	w3, [sp, #0xc]
    92f8: bd40000d     	ldr	s13, [x0]
    92fc: bd40080e     	ldr	s14, [x0, #0x8]
    9300: f9000be4     	str	x4, [sp, #0x10]
    9304: f000001c     	adrp	x28, 0xc000
    9308: f000001b     	adrp	x27, 0xc000
    930c: f9415f9c     	ldr	x28, [x28, #0x2b8]
    9310: f9415b7b     	ldr	x27, [x27, #0x2b0]
    9314: 0a280128     	bic	w8, w9, w8
    9318: d0ffffd6     	adrp	x22, 0x3000
    931c: d0ffffd7     	adrp	x23, 0x3000
    9320: d0ffffd8     	adrp	x24, 0x3000
    9324: 2a1503f4     	mov	w20, w21
    9328: 91002093     	add	x19, x4, #0x8
    932c: 911fbad6     	add	x22, x22, #0x7ee
    9330: 912986f7     	add	x23, x23, #0xa61
    9334: 1e23010f     	ucvtf	s15, w8
    9338: 1e22c1a1     	fcvt	d1, s13
    933c: 1e22c1c9     	fcvt	d9, s14
    9340: 91392b18     	add	x24, x24, #0xe4a
    9344: fd000fe1     	str	d1, [sp, #0x18]
    9348: 14000005     	b	0x935c <__cfi_check+0x135c>
    934c: f1000694     	subs	x20, x20, #0x1
    9350: 91004273     	add	x19, x19, #0x10
    9354: 4ea81d00     	mov	v0.16b, v8.16b
    9358: 540003a0     	b.eq	0x93cc <__cfi_check+0x13cc>
    935c: 1e2f2801     	fadd	s1, s0, s15
    9360: 1e2c2020     	fcmp	s1, s12
    9364: 1e2c4c28     	fcsel	s8, s1, s12, mi
    9368: 2d3f026d     	stp	s13, s0, [x19, #-0x8]
    936c: 2d00226e     	stp	s14, s8, [x19]
    9370: 39400388     	ldrb	w8, [x28]
    9374: 362ffec8     	tbz	w8, #0x5, 0x934c <__cfi_check+0x134c>
    9378: f9400379     	ldr	x25, [x27]
    937c: d286e3a0     	mov	x0, #0x371d             // =14109
    9380: f2ac3560     	movk	x0, #0x61ab, lsl #16
    9384: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    9388: f940033a     	ldr	x26, [x25]
    938c: f2e12cc0     	movk	x0, #0x966, lsl #48
    9390: 1e22c00a     	fcvt	d10, s0
    9394: 1e22c10b     	fcvt	d11, s8
    9398: aa1a03e1     	mov	x1, x26
    939c: 94000951     	bl	0xb8e0 <__cfi_slowpath@plt>
    93a0: f9401348     	ldr	x8, [x26, #0x20]
    93a4: fd400fe0     	ldr	d0, [sp, #0x18]
    93a8: aa1903e0     	mov	x0, x25
    93ac: aa1603e1     	mov	x1, x22
    93b0: aa1703e2     	mov	x2, x23
    93b4: aa1803e3     	mov	x3, x24
    93b8: 4eaa1d41     	mov	v1.16b, v10.16b
    93bc: 4ea91d22     	mov	v2.16b, v9.16b
    93c0: 4eab1d63     	mov	v3.16b, v11.16b
    93c4: d63f0100     	blr	x8
    93c8: 17ffffe1     	b	0x934c <__cfi_check+0x134c>
    93cc: f9400bf3     	ldr	x19, [sp, #0x10]
    93d0: b9400fe8     	ldr	w8, [sp, #0xc]
    93d4: 71000abf     	cmp	w21, #0x2
    93d8: 54000503     	b.lo	0x9478 <__cfi_check+0x1478>
    93dc: 360004e8     	tbz	w8, #0x0, 0x9478 <__cfi_check+0x1478>
    93e0: bd401e61     	ldr	s1, [x19, #0x1c]
    93e4: bd401662     	ldr	s2, [x19, #0x14]
    93e8: bd400660     	ldr	s0, [x19, #0x4]
    93ec: 1e223821     	fsub	s1, s1, s2
    93f0: 1e212801     	fadd	s1, s0, s1
    93f4: bd000e61     	str	s1, [x19, #0xc]
    93f8: bd001661     	str	s1, [x19, #0x14]
    93fc: f9400388     	ldr	x8, [x28]
    9400: 362803a8     	tbz	w8, #0x5, 0x9474 <__cfi_check+0x1474>
    9404: f9400374     	ldr	x20, [x27]
    9408: bd400262     	ldr	s2, [x19]
    940c: bd400a63     	ldr	s3, [x19, #0x8]
    9410: d286e3a0     	mov	x0, #0x371d             // =14109
    9414: f9400295     	ldr	x21, [x20]
    9418: f2ac3560     	movk	x0, #0x61ab, lsl #16
    941c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    9420: f2e12cc0     	movk	x0, #0x966, lsl #48
    9424: aa1503e1     	mov	x1, x21
    9428: 1e22c048     	fcvt	d8, s2
    942c: 1e22c009     	fcvt	d9, s0
    9430: 1e22c06a     	fcvt	d10, s3
    9434: 1e22c02b     	fcvt	d11, s1
    9438: 9400092a     	bl	0xb8e0 <__cfi_slowpath@plt>
    943c: f94012a8     	ldr	x8, [x21, #0x20]
    9440: d0ffffc1     	adrp	x1, 0x3000
    9444: d0ffffc2     	adrp	x2, 0x3000
    9448: d0ffffc3     	adrp	x3, 0x3000
    944c: 911fb821     	add	x1, x1, #0x7ee
    9450: 91298442     	add	x2, x2, #0xa61
    9454: 91315c63     	add	x3, x3, #0xc57
    9458: aa1403e0     	mov	x0, x20
    945c: 4ea81d00     	mov	v0.16b, v8.16b
    9460: 4ea91d21     	mov	v1.16b, v9.16b
    9464: 4eaa1d42     	mov	v2.16b, v10.16b
    9468: 4eab1d63     	mov	v3.16b, v11.16b
    946c: d63f0100     	blr	x8
    9470: f9400388     	ldr	x8, [x28]
    9474: 372801c8     	tbnz	w8, #0x5, 0x94ac <__cfi_check+0x14ac>
    9478: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
    947c: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
    9480: a9495ff8     	ldp	x24, x23, [sp, #0x90]
    9484: a94867fa     	ldp	x26, x25, [sp, #0x80]
    9488: a9476ffc     	ldp	x28, x27, [sp, #0x70]
    948c: a9467bfd     	ldp	x29, x30, [sp, #0x60]
    9490: 6d4523e9     	ldp	d9, d8, [sp, #0x50]
    9494: 6d442beb     	ldp	d11, d10, [sp, #0x40]
    9498: 6d4333ed     	ldp	d13, d12, [sp, #0x30]
    949c: 6d423bef     	ldp	d15, d14, [sp, #0x20]
    94a0: 910303ff     	add	sp, sp, #0xc0
    94a4: d50323bf     	autiasp
    94a8: d65f03c0     	ret
    94ac: f9400374     	ldr	x20, [x27]
    94b0: 2d420660     	ldp	s0, s1, [x19, #0x10]
    94b4: 2d430e62     	ldp	s2, s3, [x19, #0x18]
    94b8: d286e3a0     	mov	x0, #0x371d             // =14109
    94bc: f9400293     	ldr	x19, [x20]
    94c0: f2ac3560     	movk	x0, #0x61ab, lsl #16
    94c4: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    94c8: f2e12cc0     	movk	x0, #0x966, lsl #48
    94cc: aa1303e1     	mov	x1, x19
    94d0: 1e22c008     	fcvt	d8, s0
    94d4: 1e22c029     	fcvt	d9, s1
    94d8: 1e22c04a     	fcvt	d10, s2
    94dc: 1e22c06b     	fcvt	d11, s3
    94e0: 94000900     	bl	0xb8e0 <__cfi_slowpath@plt>
    94e4: f9401270     	ldr	x16, [x19, #0x20]
    94e8: aa1403e0     	mov	x0, x20
    94ec: 4ea81d00     	mov	v0.16b, v8.16b
    94f0: 4ea91d21     	mov	v1.16b, v9.16b
    94f4: 4eaa1d42     	mov	v2.16b, v10.16b
    94f8: 4eab1d63     	mov	v3.16b, v11.16b
    94fc: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
    9500: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
    9504: a9495ff8     	ldp	x24, x23, [sp, #0x90]
    9508: a94867fa     	ldp	x26, x25, [sp, #0x80]
    950c: a9476ffc     	ldp	x28, x27, [sp, #0x70]
    9510: a9467bfd     	ldp	x29, x30, [sp, #0x60]
    9514: 6d4523e9     	ldp	d9, d8, [sp, #0x50]
    9518: 6d442beb     	ldp	d11, d10, [sp, #0x40]
    951c: 6d4333ed     	ldp	d13, d12, [sp, #0x30]
    9520: 6d423bef     	ldp	d15, d14, [sp, #0x20]
    9524: d0ffffc1     	adrp	x1, 0x3000
    9528: d0ffffc2     	adrp	x2, 0x3000
    952c: d0ffffc3     	adrp	x3, 0x3000
    9530: 911fb821     	add	x1, x1, #0x7ee
    9534: 91298442     	add	x2, x2, #0xa61
    9538: 91343c63     	add	x3, x3, #0xd0f
    953c: 910303ff     	add	sp, sp, #0xc0
    9540: d50323bf     	autiasp
    9544: d61f0200     	br	x16
    9548: 528002a0     	mov	w0, #0x15               // =21
    954c: 940008e1     	bl	0xb8d0 <abort@plt>
    9550: 2a1f03e0     	mov	w0, wzr
    9554: 940008df     	bl	0xb8d0 <abort@plt>
    9558: d503233f     	paciasp
    955c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    9560: 910003fd     	mov	x29, sp
    9564: bd400c01     	ldr	s1, [x0, #0xc]
    9568: bd400402     	ldr	s2, [x0, #0x4]
    956c: 1e222020     	fcmp	s1, s2
    9570: 5400094d     	b.le	0x9698 <__cfi_check+0x1698>
    9574: bd400804     	ldr	s4, [x0, #0x8]
    9578: bd400006     	ldr	s6, [x0]
    957c: 1e262080     	fcmp	s4, s6
    9580: 540008cd     	b.le	0x9698 <__cfi_check+0x1698>
    9584: bd400c25     	ldr	s5, [x1, #0xc]
    9588: bd400427     	ldr	s7, [x1, #0x4]
    958c: 1e2720a0     	fcmp	s5, s7
    9590: 5400084d     	b.le	0x9698 <__cfi_check+0x1698>
    9594: bd400831     	ldr	s17, [x1, #0x8]
    9598: bd400030     	ldr	s16, [x1]
    959c: 1e302220     	fcmp	s17, s16
    95a0: 540007cd     	b.le	0x9698 <__cfi_check+0x1698>
    95a4: bd400c40     	ldr	s0, [x2, #0xc]
    95a8: bd400452     	ldr	s18, [x2, #0x4]
    95ac: 1e322000     	fcmp	s0, s18
    95b0: 5400074d     	b.le	0x9698 <__cfi_check+0x1698>
    95b4: bd400843     	ldr	s3, [x2, #0x8]
    95b8: bd400053     	ldr	s19, [x2]
    95bc: 1e332060     	fcmp	s3, s19
    95c0: 540006cd     	b.le	0x9698 <__cfi_check+0x1698>
    95c4: 1e3800c8     	fcvtzs	w8, s6
    95c8: 6b0803e8     	negs	w8, w8
    95cc: 540006c6     	b.vs	0x96a4 <__cfi_check+0x16a4>
    95d0: 1e380049     	fcvtzs	w9, s2
    95d4: 6b0903e9     	negs	w9, w9
    95d8: 54000666     	b.vs	0x96a4 <__cfi_check+0x16a4>
    95dc: 1e220114     	scvtf	s20, w8
    95e0: 1e263884     	fsub	s4, s4, s6
    95e4: 1e223821     	fsub	s1, s1, s2
    95e8: 1e303a22     	fsub	s2, s17, s16
    95ec: 1e2738a5     	fsub	s5, s5, s7
    95f0: 1e342a67     	fadd	s7, s19, s20
    95f4: 1e22c084     	fcvt	d4, s4
    95f8: 1e22c042     	fcvt	d2, s2
    95fc: 1e641842     	fdiv	d2, d2, d4
    9600: 1e22c0e4     	fcvt	d4, s7
    9604: 1e22c206     	fcvt	d6, s16
    9608: 1e640844     	fmul	d4, d2, d4
    960c: 1e662884     	fadd	d4, d4, d6
    9610: 1e654084     	frintm	d4, d4
    9614: 1e624084     	fcvt	s4, d4
    9618: bd000064     	str	s4, [x3]
    961c: bd400424     	ldr	s4, [x1, #0x4]
    9620: 1e220135     	scvtf	s21, w9
    9624: 1e352a50     	fadd	s16, s18, s21
    9628: 1e22c021     	fcvt	d1, s1
    962c: 1e22c0a5     	fcvt	d5, s5
    9630: 1e6118a1     	fdiv	d1, d5, d1
    9634: 1e22c205     	fcvt	d5, s16
    9638: 1e650825     	fmul	d5, d1, d5
    963c: 1e22c084     	fcvt	d4, s4
    9640: 1e6428a4     	fadd	d4, d5, d4
    9644: 1e654084     	frintm	d4, d4
    9648: 1e624084     	fcvt	s4, d4
    964c: bd000464     	str	s4, [x3, #0x4]
    9650: bd400024     	ldr	s4, [x1]
    9654: 1e342863     	fadd	s3, s3, s20
    9658: 1e22c063     	fcvt	d3, s3
    965c: 1e630842     	fmul	d2, d2, d3
    9660: 1e22c083     	fcvt	d3, s4
    9664: 1e632842     	fadd	d2, d2, d3
    9668: 1e654042     	frintm	d2, d2
    966c: 1e624042     	fcvt	s2, d2
    9670: bd000862     	str	s2, [x3, #0x8]
    9674: bd400422     	ldr	s2, [x1, #0x4]
    9678: 1e352800     	fadd	s0, s0, s21
    967c: 1e22c000     	fcvt	d0, s0
    9680: 1e600820     	fmul	d0, d1, d0
    9684: 1e22c042     	fcvt	d2, s2
    9688: 1e622800     	fadd	d0, d0, d2
    968c: 1e654000     	frintm	d0, d0
    9690: 1e624000     	fcvt	s0, d0
    9694: bd000c60     	str	s0, [x3, #0xc]
    9698: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    969c: d50323bf     	autiasp
    96a0: d65f03c0     	ret
    96a4: 528001a0     	mov	w0, #0xd                // =13
    96a8: 9400088a     	bl	0xb8d0 <abort@plt>
    96ac: d503245f     	bti	c
    96b0: bd400c01     	ldr	s1, [x0, #0xc]
    96b4: bd400400     	ldr	s0, [x0, #0x4]
    96b8: 1e202020     	fcmp	s1, s0
    96bc: 5400042d     	b.le	0x9740 <__cfi_check+0x1740>
    96c0: bd400801     	ldr	s1, [x0, #0x8]
    96c4: bd400003     	ldr	s3, [x0]
    96c8: 1e232020     	fcmp	s1, s3
    96cc: 540003ad     	b.le	0x9740 <__cfi_check+0x1740>
    96d0: bd400c21     	ldr	s1, [x1, #0xc]
    96d4: bd400422     	ldr	s2, [x1, #0x4]
    96d8: 1e222020     	fcmp	s1, s2
    96dc: 5400032d     	b.le	0x9740 <__cfi_check+0x1740>
    96e0: bd400824     	ldr	s4, [x1, #0x8]
    96e4: bd400025     	ldr	s5, [x1]
    96e8: 1e252080     	fcmp	s4, s5
    96ec: 540002ad     	b.le	0x9740 <__cfi_check+0x1740>
    96f0: 3dc00026     	ldr	q6, [x1]
    96f4: 3d800066     	str	q6, [x3]
    96f8: 39401048     	ldrb	w8, [x2, #0x4]
    96fc: 34000108     	cbz	w8, 0x971c <__cfi_check+0x171c>
    9700: bd400806     	ldr	s6, [x0, #0x8]
    9704: 1e2338a3     	fsub	s3, s5, s3
    9708: 1e253884     	fsub	s4, s4, s5
    970c: 1e2338c3     	fsub	s3, s6, s3
    9710: bd000863     	str	s3, [x3, #0x8]
    9714: 1e243863     	fsub	s3, s3, s4
    9718: bd000063     	str	s3, [x3]
    971c: 39401448     	ldrb	w8, [x2, #0x5]
    9720: 34000108     	cbz	w8, 0x9740 <__cfi_check+0x1740>
    9724: bd400c03     	ldr	s3, [x0, #0xc]
    9728: 1e203840     	fsub	s0, s2, s0
    972c: 1e223821     	fsub	s1, s1, s2
    9730: 1e203860     	fsub	s0, s3, s0
    9734: bd000c60     	str	s0, [x3, #0xc]
    9738: 1e213800     	fsub	s0, s0, s1
    973c: bd000460     	str	s0, [x3, #0x4]
    9740: d65f03c0     	ret
    9744: d503245f     	bti	c
    9748: 2d410001     	ldp	s1, s0, [x0, #0x8]
    974c: 2d400c02     	ldp	s2, s3, [x0]
    9750: 52800049     	mov	w9, #0x2                // =2
    9754: 1e223824     	fsub	s4, s1, s2
    9758: 1e233805     	fsub	s5, s0, s3
    975c: 1e252080     	fcmp	s4, s5
    9760: 1a9f47e8     	cset	w8, pl
    9764: 1e222020     	fcmp	s1, s2
    9768: 1e23c404     	fccmp	s0, s3, #0x4, gt
    976c: 1a89c100     	csel	w0, w8, w9, gt
    9770: d65f03c0     	ret
    9774: d503233f     	paciasp
    9778: 6dbc2beb     	stp	d11, d10, [sp, #-0x40]!
    977c: 6d0123e9     	stp	d9, d8, [sp, #0x10]
    9780: a9027bfd     	stp	x29, x30, [sp, #0x20]
    9784: a9034ff4     	stp	x20, x19, [sp, #0x30]
    9788: 910083fd     	add	x29, sp, #0x20
    978c: 2d408003     	ldp	s3, s0, [x0, #0x4]
    9790: bd400c02     	ldr	s2, [x0, #0xc]
    9794: bd400001     	ldr	s1, [x0]
    9798: 1e232040     	fcmp	s2, s3
    979c: 540003cd     	b.le	0x9814 <__cfi_check+0x1814>
    97a0: 1e212000     	fcmp	s0, s1
    97a4: 5400038d     	b.le	0x9814 <__cfi_check+0x1814>
    97a8: 2d409023     	ldp	s3, s4, [x1, #0x4]
    97ac: bd400c22     	ldr	s2, [x1, #0xc]
    97b0: bd400025     	ldr	s5, [x1]
    97b4: 1e232040     	fcmp	s2, s3
    97b8: 5400062d     	b.le	0x987c <__cfi_check+0x187c>
    97bc: 1e252080     	fcmp	s4, s5
    97c0: 540005ed     	b.le	0x987c <__cfi_check+0x187c>
    97c4: 1e213800     	fsub	s0, s0, s1
    97c8: bd000060     	str	s0, [x3]
    97cc: bd400c00     	ldr	s0, [x0, #0xc]
    97d0: bd400401     	ldr	s1, [x0, #0x4]
    97d4: 1e213800     	fsub	s0, s0, s1
    97d8: bd000080     	str	s0, [x4]
    97dc: 36000082     	tbz	w2, #0x0, 0x97ec <__cfi_check+0x17ec>
    97e0: bd400061     	ldr	s1, [x3]
    97e4: bd000060     	str	s0, [x3]
    97e8: bd000081     	str	s1, [x4]
    97ec: bd400820     	ldr	s0, [x1, #0x8]
    97f0: bd400021     	ldr	s1, [x1]
    97f4: 2a1f03e0     	mov	w0, wzr
    97f8: 1e213800     	fsub	s0, s0, s1
    97fc: bd0000a0     	str	s0, [x5]
    9800: bd400c20     	ldr	s0, [x1, #0xc]
    9804: bd400421     	ldr	s1, [x1, #0x4]
    9808: 1e213800     	fsub	s0, s0, s1
    980c: bd0000c0     	str	s0, [x6]
    9810: 1400003b     	b	0x98fc <__cfi_check+0x18fc>
    9814: f0000008     	adrp	x8, 0xc000
    9818: f9415d08     	ldr	x8, [x8, #0x2b8]
    981c: 39400108     	ldrb	w8, [x8]
    9820: 360806c8     	tbz	w8, #0x1, 0x98f8 <__cfi_check+0x18f8>
    9824: f0000008     	adrp	x8, 0xc000
    9828: f9415908     	ldr	x8, [x8, #0x2b0]
    982c: d286e3a0     	mov	x0, #0x371d             // =14109
    9830: f2ac3560     	movk	x0, #0x61ab, lsl #16
    9834: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    9838: f9400113     	ldr	x19, [x8]
    983c: f2e12cc0     	movk	x0, #0x966, lsl #48
    9840: 1e22c028     	fcvt	d8, s1
    9844: 1e22c069     	fcvt	d9, s3
    9848: f9400274     	ldr	x20, [x19]
    984c: 1e22c00a     	fcvt	d10, s0
    9850: 1e22c04b     	fcvt	d11, s2
    9854: aa1403e1     	mov	x1, x20
    9858: 94000822     	bl	0xb8e0 <__cfi_slowpath@plt>
    985c: f9401288     	ldr	x8, [x20, #0x20]
    9860: d0ffffc1     	adrp	x1, 0x3000
    9864: d0ffffc2     	adrp	x2, 0x3000
    9868: d0ffffc3     	adrp	x3, 0x3000
    986c: 911fb821     	add	x1, x1, #0x7ee
    9870: 91298442     	add	x2, x2, #0xa61
    9874: 91364c63     	add	x3, x3, #0xd93
    9878: 1400001a     	b	0x98e0 <__cfi_check+0x18e0>
    987c: f0000008     	adrp	x8, 0xc000
    9880: f9415d08     	ldr	x8, [x8, #0x2b8]
    9884: 39400108     	ldrb	w8, [x8]
    9888: 36080388     	tbz	w8, #0x1, 0x98f8 <__cfi_check+0x18f8>
    988c: f0000008     	adrp	x8, 0xc000
    9890: f9415908     	ldr	x8, [x8, #0x2b0]
    9894: d286e3a0     	mov	x0, #0x371d             // =14109
    9898: f2ac3560     	movk	x0, #0x61ab, lsl #16
    989c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    98a0: f9400113     	ldr	x19, [x8]
    98a4: f2e12cc0     	movk	x0, #0x966, lsl #48
    98a8: 1e22c0a8     	fcvt	d8, s5
    98ac: 1e22c069     	fcvt	d9, s3
    98b0: f9400274     	ldr	x20, [x19]
    98b4: 1e22c08a     	fcvt	d10, s4
    98b8: 1e22c04b     	fcvt	d11, s2
    98bc: aa1403e1     	mov	x1, x20
    98c0: 94000808     	bl	0xb8e0 <__cfi_slowpath@plt>
    98c4: f9401288     	ldr	x8, [x20, #0x20]
    98c8: d0ffffc1     	adrp	x1, 0x3000
    98cc: d0ffffc2     	adrp	x2, 0x3000
    98d0: d0ffffc3     	adrp	x3, 0x3000
    98d4: 911fb821     	add	x1, x1, #0x7ee
    98d8: 91298442     	add	x2, x2, #0xa61
    98dc: 912c4063     	add	x3, x3, #0xb10
    98e0: aa1303e0     	mov	x0, x19
    98e4: 4ea81d00     	mov	v0.16b, v8.16b
    98e8: 4ea91d21     	mov	v1.16b, v9.16b
    98ec: 4eaa1d42     	mov	v2.16b, v10.16b
    98f0: 4eab1d63     	mov	v3.16b, v11.16b
    98f4: d63f0100     	blr	x8
    98f8: 52800040     	mov	w0, #0x2                // =2
    98fc: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    9900: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    9904: 6d4123e9     	ldp	d9, d8, [sp, #0x10]
    9908: 6cc42beb     	ldp	d11, d10, [sp], #0x40
    990c: d50323bf     	autiasp
    9910: d65f03c0     	ret
    9914: d503233f     	paciasp
    9918: d10143ff     	sub	sp, sp, #0x50
    991c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    9920: f9001bf5     	str	x21, [sp, #0x30]
    9924: a9044ff4     	stp	x20, x19, [sp, #0x40]
    9928: 910083fd     	add	x29, sp, #0x20
    992c: d53bd055     	mrs	x21, TPIDR_EL0
    9930: f94016a8     	ldr	x8, [x21, #0x28]
    9934: aa0403f3     	mov	x19, x4
    9938: aa0303f4     	mov	x20, x3
    993c: 52a7f009     	mov	w9, #0x3f800000         // =1065353216
    9940: 12000042     	and	w2, w2, #0x1
    9944: d10033a3     	sub	x3, x29, #0xc
    9948: 910043e4     	add	x4, sp, #0x10
    994c: 910033e5     	add	x5, sp, #0xc
    9950: 910023e6     	add	x6, sp, #0x8
    9954: f81f83a8     	stur	x8, [x29, #-0x8]
    9958: b81f43a9     	stur	w9, [x29, #-0xc]
    995c: 2901a7e9     	stp	w9, w9, [sp, #0xc]
    9960: b9000be9     	str	w9, [sp, #0x8]
    9964: 94000803     	bl	0xb970 <_ZN3sdm21GetCropAndDestinationERKNS_9LayerRectES2_bPfS3_S3_S3_@plt>
    9968: 35000120     	cbnz	w0, 0x998c <__cfi_check+0x198c>
    996c: bc5f43a0     	ldur	s0, [x29, #-0xc]
    9970: bd400fe1     	ldr	s1, [sp, #0xc]
    9974: 1e211800     	fdiv	s0, s0, s1
    9978: bd000280     	str	s0, [x20]
    997c: bd4013e0     	ldr	s0, [sp, #0x10]
    9980: bd400be1     	ldr	s1, [sp, #0x8]
    9984: 1e211800     	fdiv	s0, s0, s1
    9988: bd000260     	str	s0, [x19]
    998c: f94016a8     	ldr	x8, [x21, #0x28]
    9990: f85f83a9     	ldur	x9, [x29, #-0x8]
    9994: eb09011f     	cmp	x8, x9
    9998: 540000e1     	b.ne	0x99b4 <__cfi_check+0x19b4>
    999c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    99a0: f9401bf5     	ldr	x21, [sp, #0x30]
    99a4: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    99a8: 910143ff     	add	sp, sp, #0x50
    99ac: d50323bf     	autiasp
    99b0: d65f03c0     	ret
    99b4: 940007cf     	bl	0xb8f0 <__stack_chk_fail@plt>
    99b8: d503245f     	bti	c
    99bc: 2a1f03e0     	mov	w0, wzr
    99c0: d65f03c0     	ret
    99c4: d503233f     	paciasp
    99c8: d10103ff     	sub	sp, sp, #0x40
    99cc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    99d0: a90257f6     	stp	x22, x21, [sp, #0x20]
    99d4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    99d8: 910043fd     	add	x29, sp, #0x10
    99dc: d53bd056     	mrs	x22, TPIDR_EL0
    99e0: f94016c8     	ldr	x8, [x22, #0x28]
    99e4: aa0003f4     	mov	x20, x0
    99e8: aa0103f3     	mov	x19, x1
    99ec: f90007e8     	str	x8, [sp, #0x8]
    99f0: f9400008     	ldr	x8, [x0]
    99f4: f85e8108     	ldur	x8, [x8, #-0x18]
    99f8: 8b080000     	add	x0, x0, x8
    99fc: 910003e8     	mov	x8, sp
    9a00: 940007e0     	bl	0xb980 <_ZNKSt3__18ios_base6getlocEv@plt>
    9a04: f0000001     	adrp	x1, 0xc000
    9a08: f9416021     	ldr	x1, [x1, #0x2c0]
    9a0c: 910003e0     	mov	x0, sp
    9a10: 940007e0     	bl	0xb990 <_ZNKSt3__16locale9use_facetERNS0_2idE@plt>
    9a14: f9400008     	ldr	x8, [x0]
    9a18: 52800141     	mov	w1, #0xa                // =10
    9a1c: f9401d08     	ldr	x8, [x8, #0x38]
    9a20: d63f0100     	blr	x8
    9a24: 2a0003f5     	mov	w21, w0
    9a28: 910003e0     	mov	x0, sp
    9a2c: 940007dd     	bl	0xb9a0 <_ZNSt3__16localeD1Ev@plt>
    9a30: aa1403e0     	mov	x0, x20
    9a34: aa1303e1     	mov	x1, x19
    9a38: 2a1503e2     	mov	w2, w21
    9a3c: 940007dd     	bl	0xb9b0 <_ZNSt3__17getlineIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_@plt>
    9a40: f9400008     	ldr	x8, [x0]
    9a44: 528000ab     	mov	w11, #0x5               // =5
    9a48: f85e8108     	ldur	x8, [x8, #-0x18]
    9a4c: 8b080008     	add	x8, x0, x8
    9a50: b9402108     	ldr	w8, [x8, #0x20]
    9a54: f94016c9     	ldr	x9, [x22, #0x28]
    9a58: f94007ea     	ldr	x10, [sp, #0x8]
    9a5c: 6a0b011f     	tst	w8, w11
    9a60: 1a9f17e0     	cset	w0, eq
    9a64: eb0a013f     	cmp	x9, x10
    9a68: 540000e1     	b.ne	0x9a84 <__cfi_check+0x1a84>
    9a6c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    9a70: a94257f6     	ldp	x22, x21, [sp, #0x20]
    9a74: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    9a78: 910103ff     	add	sp, sp, #0x40
    9a7c: d50323bf     	autiasp
    9a80: d65f03c0     	ret
    9a84: 9400079b     	bl	0xb8f0 <__stack_chk_fail@plt>
    9a88: d503233f     	paciasp
    9a8c: d10183ff     	sub	sp, sp, #0x60
    9a90: a9017bfd     	stp	x29, x30, [sp, #0x10]
    9a94: f90013f9     	str	x25, [sp, #0x20]
    9a98: a9035ff8     	stp	x24, x23, [sp, #0x30]
    9a9c: a90457f6     	stp	x22, x21, [sp, #0x40]
    9aa0: a9054ff4     	stp	x20, x19, [sp, #0x50]
    9aa4: 910043fd     	add	x29, sp, #0x10
    9aa8: d53bd056     	mrs	x22, TPIDR_EL0
    9aac: f94016c8     	ldr	x8, [x22, #0x28]
    9ab0: aa0003f3     	mov	x19, x0
    9ab4: 2a0203f4     	mov	w20, w2
    9ab8: aa0103f5     	mov	x21, x1
    9abc: 910003e0     	mov	x0, sp
    9ac0: 52800022     	mov	w2, #0x1                // =1
    9ac4: aa1303e1     	mov	x1, x19
    9ac8: f90007e8     	str	x8, [sp, #0x8]
    9acc: 390003ff     	strb	wzr, [sp]
    9ad0: 940007bc     	bl	0xb9c0 <_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEE6sentryC1ERS3_b@plt>
    9ad4: 394003e8     	ldrb	w8, [sp]
    9ad8: 340006c8     	cbz	w8, 0x9bb0 <__cfi_check+0x1bb0>
    9adc: 394002a8     	ldrb	w8, [x21]
    9ae0: 37000068     	tbnz	w8, #0x0, 0x9aec <__cfi_check+0x1aec>
    9ae4: 790002bf     	strh	wzr, [x21]
    9ae8: 14000004     	b	0x9af8 <__cfi_check+0x1af8>
    9aec: f9400aa8     	ldr	x8, [x21, #0x10]
    9af0: 3900011f     	strb	wzr, [x8]
    9af4: f90006bf     	str	xzr, [x21, #0x8]
    9af8: aa1f03f7     	mov	x23, xzr
    9afc: 9100a278     	add	x24, x19, #0x28
    9b00: f9400268     	ldr	x8, [x19]
    9b04: f85e8108     	ldur	x8, [x8, #-0x18]
    9b08: f8686b00     	ldr	x0, [x24, x8]
    9b0c: a941a408     	ldp	x8, x9, [x0, #0x18]
    9b10: eb09011f     	cmp	x8, x9
    9b14: 540000a0     	b.eq	0x9b28 <__cfi_check+0x1b28>
    9b18: 91000509     	add	x9, x8, #0x1
    9b1c: f9000c09     	str	x9, [x0, #0x18]
    9b20: 39400101     	ldrb	w1, [x8]
    9b24: 14000007     	b	0x9b40 <__cfi_check+0x1b40>
    9b28: f9400008     	ldr	x8, [x0]
    9b2c: f9402908     	ldr	x8, [x8, #0x50]
    9b30: d63f0100     	blr	x8
    9b34: 2a0003e1     	mov	w1, w0
    9b38: 3100041f     	cmn	w0, #0x1
    9b3c: 54000540     	b.eq	0x9be4 <__cfi_check+0x1be4>
    9b40: b10006f9     	adds	x25, x23, #0x1
    9b44: 54000546     	b.vs	0x9bec <__cfi_check+0x1bec>
    9b48: 12001c28     	and	w8, w1, #0xff
    9b4c: 6b34011f     	cmp	w8, w20, uxtb
    9b50: 540001a0     	b.eq	0x9b84 <__cfi_check+0x1b84>
    9b54: aa1503e0     	mov	x0, x21
    9b58: 9400079e     	bl	0xb9d0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc@plt>
    9b5c: 394002a8     	ldrb	w8, [x21]
    9b60: f94006a9     	ldr	x9, [x21, #0x8]
    9b64: 910006f7     	add	x23, x23, #0x1
    9b68: d341fd0a     	lsr	x10, x8, #1
    9b6c: 7200011f     	tst	w8, #0x1
    9b70: 9a890148     	csel	x8, x10, x9, eq
    9b74: b100451f     	cmn	x8, #0x11
    9b78: 54fffc41     	b.ne	0x9b00 <__cfi_check+0x1b00>
    9b7c: 52800088     	mov	w8, #0x4                // =4
    9b80: 14000002     	b	0x9b88 <__cfi_check+0x1b88>
    9b84: 2a1f03e8     	mov	w8, wzr
    9b88: aa1903f7     	mov	x23, x25
    9b8c: f9400269     	ldr	x9, [x19]
    9b90: 321e010a     	orr	w10, w8, #0x4
    9b94: f10002ff     	cmp	x23, #0x0
    9b98: 1a880148     	csel	w8, w10, w8, eq
    9b9c: f85e8129     	ldur	x9, [x9, #-0x18]
    9ba0: 8b090260     	add	x0, x19, x9
    9ba4: b9402009     	ldr	w9, [x0, #0x20]
    9ba8: 2a080121     	orr	w1, w9, w8
    9bac: 9400078d     	bl	0xb9e0 <_ZNSt3__18ios_base5clearEj@plt>
    9bb0: f94016c8     	ldr	x8, [x22, #0x28]
    9bb4: f94007e9     	ldr	x9, [sp, #0x8]
    9bb8: eb09011f     	cmp	x8, x9
    9bbc: 540001c1     	b.ne	0x9bf4 <__cfi_check+0x1bf4>
    9bc0: aa1303e0     	mov	x0, x19
    9bc4: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    9bc8: a94457f6     	ldp	x22, x21, [sp, #0x40]
    9bcc: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    9bd0: f94013f9     	ldr	x25, [sp, #0x20]
    9bd4: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    9bd8: 910183ff     	add	sp, sp, #0x60
    9bdc: d50323bf     	autiasp
    9be0: d65f03c0     	ret
    9be4: 52800048     	mov	w8, #0x2                // =2
    9be8: 17ffffe9     	b	0x9b8c <__cfi_check+0x1b8c>
    9bec: 2a1f03e0     	mov	w0, wzr
    9bf0: 94000738     	bl	0xb8d0 <abort@plt>
    9bf4: 9400073f     	bl	0xb8f0 <__stack_chk_fail@plt>

0000000000009bf8 <sdm::DynLib::~DynLib()>:
    9bf8: d503233f     	paciasp
    9bfc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9c00: f9000bf3     	str	x19, [sp, #0x10]
    9c04: 910003fd     	mov	x29, sp
    9c08: aa0003f3     	mov	x19, x0
    9c0c: f9400000     	ldr	x0, [x0]
    9c10: b4000060     	cbz	x0, 0x9c1c <sdm::DynLib::~DynLib()+0x24>
    9c14: 94000777     	bl	0xb9f0 <dlclose@plt>
    9c18: f900027f     	str	xzr, [x19]
    9c1c: f9400bf3     	ldr	x19, [sp, #0x10]
    9c20: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9c24: d50323bf     	autiasp
    9c28: d65f03c0     	ret

0000000000009c2c <sdm::DynLib::Close()>:
    9c2c: d503233f     	paciasp
    9c30: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9c34: f9000bf3     	str	x19, [sp, #0x10]
    9c38: 910003fd     	mov	x29, sp
    9c3c: aa0003f3     	mov	x19, x0
    9c40: f9400000     	ldr	x0, [x0]
    9c44: b4000060     	cbz	x0, 0x9c50 <sdm::DynLib::Close()+0x24>
    9c48: 9400076a     	bl	0xb9f0 <dlclose@plt>
    9c4c: f900027f     	str	xzr, [x19]
    9c50: f9400bf3     	ldr	x19, [sp, #0x10]
    9c54: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9c58: d50323bf     	autiasp
    9c5c: d65f03c0     	ret

0000000000009c60 <sdm::DynLib::Open(char const*)>:
    9c60: d503233f     	paciasp
    9c64: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9c68: a9014ff4     	stp	x20, x19, [sp, #0x10]
    9c6c: 910003fd     	mov	x29, sp
    9c70: aa0003f3     	mov	x19, x0
    9c74: f9400000     	ldr	x0, [x0]
    9c78: aa0103f4     	mov	x20, x1
    9c7c: b4000060     	cbz	x0, 0x9c88 <sdm::DynLib::Open(char const*)+0x28>
    9c80: 9400075c     	bl	0xb9f0 <dlclose@plt>
    9c84: f900027f     	str	xzr, [x19]
    9c88: 52800041     	mov	w1, #0x2                // =2
    9c8c: aa1403e0     	mov	x0, x20
    9c90: 9400075c     	bl	0xba00 <dlopen@plt>
    9c94: f9000260     	str	x0, [x19]
    9c98: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    9c9c: f100001f     	cmp	x0, #0x0
    9ca0: 1a9f07e8     	cset	w8, ne
    9ca4: 2a0803e0     	mov	w0, w8
    9ca8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9cac: d50323bf     	autiasp
    9cb0: d65f03c0     	ret

0000000000009cb4 <sdm::DynLib::Sym(char const*, void**)>:
    9cb4: d503233f     	paciasp
    9cb8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9cbc: f9000bf3     	str	x19, [sp, #0x10]
    9cc0: 910003fd     	mov	x29, sp
    9cc4: f9400000     	ldr	x0, [x0]
    9cc8: aa0203f3     	mov	x19, x2
    9ccc: b4000040     	cbz	x0, 0x9cd4 <sdm::DynLib::Sym(char const*, void**)+0x20>
    9cd0: 94000750     	bl	0xba10 <dlsym@plt>
    9cd4: f9000260     	str	x0, [x19]
    9cd8: f9400bf3     	ldr	x19, [sp, #0x10]
    9cdc: f100001f     	cmp	x0, #0x0
    9ce0: 1a9f07e8     	cset	w8, ne
    9ce4: 2a0803e0     	mov	w0, w8
    9ce8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9cec: d50323bf     	autiasp
    9cf0: d65f03c0     	ret
    9cf4: d503233f     	paciasp
    9cf8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    9cfc: f9000bf5     	str	x21, [sp, #0x10]
    9d00: a9024ff4     	stp	x20, x19, [sp, #0x20]
    9d04: 910003fd     	mov	x29, sp
    9d08: f9400014     	ldr	x20, [x0]
    9d0c: b4000374     	cbz	x20, 0x9d78 <sdm::DynLib::Sym(char const*, void**)+0xc4>
    9d10: f9400408     	ldr	x8, [x0, #0x8]
    9d14: aa0003f3     	mov	x19, x0
    9d18: aa1403e0     	mov	x0, x20
    9d1c: eb14011f     	cmp	x8, x20
    9d20: 540000a1     	b.ne	0x9d34 <sdm::DynLib::Sym(char const*, void**)+0x80>
    9d24: 1400000a     	b	0x9d4c <sdm::DynLib::Sym(char const*, void**)+0x98>
    9d28: eb15029f     	cmp	x20, x21
    9d2c: aa1503e8     	mov	x8, x21
    9d30: 540000c0     	b.eq	0x9d48 <sdm::DynLib::Sym(char const*, void**)+0x94>
    9d34: f85f8100     	ldur	x0, [x8, #-0x8]
    9d38: d1004115     	sub	x21, x8, #0x10
    9d3c: b4ffff60     	cbz	x0, 0x9d28 <sdm::DynLib::Sym(char const*, void**)+0x74>
    9d40: 94000738     	bl	0xba20 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    9d44: 17fffff9     	b	0x9d28 <sdm::DynLib::Sym(char const*, void**)+0x74>
    9d48: f9400260     	ldr	x0, [x19]
    9d4c: f9400a68     	ldr	x8, [x19, #0x10]
    9d50: f9000674     	str	x20, [x19, #0x8]
    9d54: cb000108     	sub	x8, x8, x0
    9d58: 9344fd08     	asr	x8, x8, #4
    9d5c: d37cfd08     	lsr	x8, x8, #60
    9d60: b5000168     	cbnz	x8, 0x9d8c <sdm::DynLib::Sym(char const*, void**)+0xd8>
    9d64: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    9d68: f9400bf5     	ldr	x21, [sp, #0x10]
    9d6c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    9d70: d50323bf     	autiasp
    9d74: 140006f3     	b	0xb940 <_ZdlPv@plt>
    9d78: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    9d7c: f9400bf5     	ldr	x21, [sp, #0x10]
    9d80: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    9d84: d50323bf     	autiasp
    9d88: d65f03c0     	ret
    9d8c: 52800180     	mov	w0, #0xc                // =12
    9d90: 940006d0     	bl	0xb8d0 <abort@plt>

0000000000009d94 <sdm::Fence::Fence(int, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&)>:
    9d94: d503245f     	bti	c
    9d98: b8008401     	str	w1, [x0], #0x8
    9d9c: aa0203e1     	mov	x1, x2
    9da0: 14000724     	b	0xba30 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>

0000000000009da4 <sdm::Fence::~Fence()>:
    9da4: d503233f     	paciasp
    9da8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9dac: f9000bf3     	str	x19, [sp, #0x10]
    9db0: 910003fd     	mov	x29, sp
    9db4: aa0003f3     	mov	x19, x0
    9db8: b9400000     	ldr	w0, [x0]
    9dbc: 94000721     	bl	0xba40 <close@plt>
    9dc0: 39402268     	ldrb	w8, [x19, #0x8]
    9dc4: 370000a8     	tbnz	w8, #0x0, 0x9dd8 <sdm::Fence::~Fence()+0x34>
    9dc8: f9400bf3     	ldr	x19, [sp, #0x10]
    9dcc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9dd0: d50323bf     	autiasp
    9dd4: d65f03c0     	ret
    9dd8: f9400e60     	ldr	x0, [x19, #0x18]
    9ddc: f9400bf3     	ldr	x19, [sp, #0x10]
    9de0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9de4: d50323bf     	autiasp
    9de8: 140006d6     	b	0xb940 <_ZdlPv@plt>
    9dec: d503245f     	bti	c
    9df0: f0000008     	adrp	x8, 0xc000
    9df4: f9416508     	ldr	x8, [x8, #0x2c8]
    9df8: f9000100     	str	x0, [x8]
    9dfc: d65f03c0     	ret
    9e00: d503233f     	paciasp
    9e04: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    9e08: a90157f6     	stp	x22, x21, [sp, #0x10]
    9e0c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    9e10: 910003fd     	mov	x29, sp
    9e14: aa0803f3     	mov	x19, x8
    9e18: 37f80240     	tbnz	w0, #0x1f, 0x9e60 <sdm::Fence::~Fence()+0xbc>
    9e1c: 2a0003f5     	mov	w21, w0
    9e20: 52800400     	mov	w0, #0x20               // =32
    9e24: aa0103f4     	mov	x20, x1
    9e28: 9400069e     	bl	0xb8a0 <_Znwm@plt>
    9e2c: aa0003f6     	mov	x22, x0
    9e30: b8008415     	str	w21, [x0], #0x8
    9e34: aa1403e1     	mov	x1, x20
    9e38: 940006fe     	bl	0xba30 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>
    9e3c: 52800400     	mov	w0, #0x20               // =32
    9e40: 94000698     	bl	0xb8a0 <_Znwm@plt>
    9e44: f0000008     	adrp	x8, 0xc000
    9e48: 91002108     	add	x8, x8, #0x8
    9e4c: 91004108     	add	x8, x8, #0x10
    9e50: a901581f     	stp	xzr, x22, [x0, #0x10]
    9e54: a9007c08     	stp	x8, xzr, [x0]
    9e58: a9000276     	stp	x22, x0, [x19]
    9e5c: 14000002     	b	0x9e64 <sdm::Fence::~Fence()+0xc0>
    9e60: a9007e7f     	stp	xzr, xzr, [x19]
    9e64: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    9e68: a94157f6     	ldp	x22, x21, [sp, #0x10]
    9e6c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    9e70: d50323bf     	autiasp
    9e74: d65f03c0     	ret
    9e78: d503233f     	paciasp
    9e7c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9e80: f9000bf3     	str	x19, [sp, #0x10]
    9e84: 910003fd     	mov	x29, sp
    9e88: aa0003f3     	mov	x19, x0
    9e8c: 940006f1     	bl	0xba50 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    9e90: aa1303e0     	mov	x0, x19
    9e94: f9400bf3     	ldr	x19, [sp, #0x10]
    9e98: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9e9c: d50323bf     	autiasp
    9ea0: 140006a8     	b	0xb940 <_ZdlPv@plt>
    9ea4: d503233f     	paciasp
    9ea8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9eac: f9000bf3     	str	x19, [sp, #0x10]
    9eb0: 910003fd     	mov	x29, sp
    9eb4: f9400c13     	ldr	x19, [x0, #0x18]
    9eb8: b4000193     	cbz	x19, 0x9ee8 <sdm::Fence::~Fence()+0x144>
    9ebc: b9400260     	ldr	w0, [x19]
    9ec0: 940006e0     	bl	0xba40 <close@plt>
    9ec4: 39402268     	ldrb	w8, [x19, #0x8]
    9ec8: 36000068     	tbz	w8, #0x0, 0x9ed4 <sdm::Fence::~Fence()+0x130>
    9ecc: f9400e60     	ldr	x0, [x19, #0x18]
    9ed0: 9400069c     	bl	0xb940 <_ZdlPv@plt>
    9ed4: aa1303e0     	mov	x0, x19
    9ed8: f9400bf3     	ldr	x19, [sp, #0x10]
    9edc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9ee0: d50323bf     	autiasp
    9ee4: 14000697     	b	0xb940 <_ZdlPv@plt>
    9ee8: f9400bf3     	ldr	x19, [sp, #0x10]
    9eec: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9ef0: d50323bf     	autiasp
    9ef4: d65f03c0     	ret
    9ef8: d503245f     	bti	c
    9efc: 14000691     	b	0xb940 <_ZdlPv@plt>
    9f00: d503245f     	bti	c
    9f04: f9400008     	ldr	x8, [x0]
    9f08: b4000068     	cbz	x8, 0x9f14 <sdm::Fence::~Fence()+0x170>
    9f0c: b9400100     	ldr	w0, [x8]
    9f10: 140006d4     	b	0xba60 <dup@plt>
    9f14: 12800000     	mov	w0, #-0x1               // =-1
    9f18: d65f03c0     	ret
    9f1c: d503245f     	bti	c
    9f20: f9400008     	ldr	x8, [x0]
    9f24: b4000068     	cbz	x8, 0x9f30 <sdm::Fence::~Fence()+0x18c>
    9f28: b9400100     	ldr	w0, [x8]
    9f2c: d65f03c0     	ret
    9f30: 12800000     	mov	w0, #-0x1               // =-1
    9f34: d65f03c0     	ret
    9f38: d503233f     	paciasp
    9f3c: d10403ff     	sub	sp, sp, #0x100
    9f40: a90c7bfd     	stp	x29, x30, [sp, #0xc0]
    9f44: a90d5ff8     	stp	x24, x23, [sp, #0xd0]
    9f48: a90e57f6     	stp	x22, x21, [sp, #0xe0]
    9f4c: a90f4ff4     	stp	x20, x19, [sp, #0xf0]
    9f50: 910303fd     	add	x29, sp, #0xc0
    9f54: d53bd058     	mrs	x24, TPIDR_EL0
    9f58: f9401709     	ldr	x9, [x24, #0x28]
    9f5c: aa0803f3     	mov	x19, x8
    9f60: f81f83a9     	stur	x9, [x29, #-0x8]
    9f64: f9400009     	ldr	x9, [x0]
    9f68: b4000069     	cbz	x9, 0x9f74 <sdm::Fence::~Fence()+0x1d0>
    9f6c: b9400134     	ldr	w20, [x9]
    9f70: 14000002     	b	0x9f78 <sdm::Fence::~Fence()+0x1d4>
    9f74: 12800014     	mov	w20, #-0x1              // =-1
    9f78: f9400029     	ldr	x9, [x1]
    9f7c: 12800008     	mov	w8, #-0x1               // =-1
    9f80: b4000069     	cbz	x9, 0x9f8c <sdm::Fence::~Fence()+0x1e8>
    9f84: b9400135     	ldr	w21, [x9]
    9f88: 14000002     	b	0x9f90 <sdm::Fence::~Fence()+0x1ec>
    9f8c: 12800015     	mov	w21, #-0x1              // =-1
    9f90: b81f43a8     	stur	w8, [x29, #-0xc]
    9f94: 910063e8     	add	x8, sp, #0x18
    9f98: 2a1403e0     	mov	w0, w20
    9f9c: a93d7fbf     	stp	xzr, xzr, [x29, #-0x30]
    9fa0: f81e03bf     	stur	xzr, [x29, #-0x20]
    9fa4: 940006b3     	bl	0xba70 <_ZNSt3__19to_stringEi@plt>
    9fa8: d0ffffc2     	adrp	x2, 0x3000
    9fac: 912cf042     	add	x2, x2, #0xb3c
    9fb0: 910063e0     	add	x0, sp, #0x18
    9fb4: aa1f03e1     	mov	x1, xzr
    9fb8: 940006b2     	bl	0xba80 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6insertEmPKc@plt>
    9fbc: 3dc00000     	ldr	q0, [x0]
    9fc0: f9400808     	ldr	x8, [x0, #0x10]
    9fc4: d0ffffc1     	adrp	x1, 0x3000
    9fc8: 913adc21     	add	x1, x1, #0xeb7
    9fcc: 3d800fe0     	str	q0, [sp, #0x30]
    9fd0: f90023e8     	str	x8, [sp, #0x40]
    9fd4: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    9fd8: f900001f     	str	xzr, [x0]
    9fdc: 9100c3e0     	add	x0, sp, #0x30
    9fe0: 940006ac     	bl	0xba90 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKc@plt>
    9fe4: 3dc00000     	ldr	q0, [x0]
    9fe8: f9400808     	ldr	x8, [x0, #0x10]
    9fec: 910003f6     	mov	x22, sp
    9ff0: 3d8017e0     	str	q0, [sp, #0x50]
    9ff4: f90033e8     	str	x8, [sp, #0x60]
    9ff8: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    9ffc: f900001f     	str	xzr, [x0]
    a000: 910003e8     	mov	x8, sp
    a004: 2a1503e0     	mov	w0, w21
    a008: 9400069a     	bl	0xba70 <_ZNSt3__19to_stringEi@plt>
    a00c: 394003e8     	ldrb	w8, [sp]
    a010: a940abeb     	ldp	x11, x10, [sp, #0x8]
    a014: b24002c9     	orr	x9, x22, #0x1
    a018: 910143e0     	add	x0, sp, #0x50
    a01c: 7200011f     	tst	w8, #0x1
    a020: d341fd08     	lsr	x8, x8, #1
    a024: 9a8a0121     	csel	x1, x9, x10, eq
    a028: 9a8b0102     	csel	x2, x8, x11, eq
    a02c: 9400069d     	bl	0xbaa0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm@plt>
    a030: 3dc00000     	ldr	q0, [x0]
    a034: f9400808     	ldr	x8, [x0, #0x10]
    a038: b0ffffc1     	adrp	x1, 0x3000
    a03c: 912b5821     	add	x1, x1, #0xad6
    a040: 3c9b03a0     	stur	q0, [x29, #-0x50]
    a044: f81c03a8     	stur	x8, [x29, #-0x40]
    a048: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    a04c: f900001f     	str	xzr, [x0]
    a050: d10143a0     	sub	x0, x29, #0x50
    a054: 9400068f     	bl	0xba90 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKc@plt>
    a058: f9400808     	ldr	x8, [x0, #0x10]
    a05c: 3dc00000     	ldr	q0, [x0]
    a060: f81e03a8     	stur	x8, [x29, #-0x20]
    a064: 3c9d03a0     	stur	q0, [x29, #-0x30]
    a068: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    a06c: f900001f     	str	xzr, [x0]
    a070: 385b03a8     	ldurb	w8, [x29, #-0x50]
    a074: 37000748     	tbnz	w8, #0x0, 0xa15c <sdm::Fence::~Fence()+0x3b8>
    a078: 394003e8     	ldrb	w8, [sp]
    a07c: 37000788     	tbnz	w8, #0x0, 0xa16c <sdm::Fence::~Fence()+0x3c8>
    a080: 394143e8     	ldrb	w8, [sp, #0x50]
    a084: 370007c8     	tbnz	w8, #0x0, 0xa17c <sdm::Fence::~Fence()+0x3d8>
    a088: 3940c3e8     	ldrb	w8, [sp, #0x30]
    a08c: 37000808     	tbnz	w8, #0x0, 0xa18c <sdm::Fence::~Fence()+0x3e8>
    a090: 394063e8     	ldrb	w8, [sp, #0x18]
    a094: 36000068     	tbz	w8, #0x0, 0xa0a0 <sdm::Fence::~Fence()+0x2fc>
    a098: f94017e0     	ldr	x0, [sp, #0x28]
    a09c: 94000629     	bl	0xb940 <_ZdlPv@plt>
    a0a0: d0000008     	adrp	x8, 0xc000
    a0a4: f9416508     	ldr	x8, [x8, #0x2c8]
    a0a8: d28ab600     	mov	x0, #0x55b0             // =21936
    a0ac: f2b38ce0     	movk	x0, #0x9c67, lsl #16
    a0b0: f2d0a840     	movk	x0, #0x8542, lsl #32
    a0b4: f9400116     	ldr	x22, [x8]
    a0b8: f2ffe880     	movk	x0, #0xff44, lsl #48
    a0bc: f94002d7     	ldr	x23, [x22]
    a0c0: aa1703e1     	mov	x1, x23
    a0c4: 94000607     	bl	0xb8e0 <__cfi_slowpath@plt>
    a0c8: f94006e8     	ldr	x8, [x23, #0x8]
    a0cc: d10033a3     	sub	x3, x29, #0xc
    a0d0: aa1603e0     	mov	x0, x22
    a0d4: 2a1403e1     	mov	w1, w20
    a0d8: 2a1503e2     	mov	w2, w21
    a0dc: d63f0100     	blr	x8
    a0e0: b85f43b5     	ldur	w21, [x29, #-0xc]
    a0e4: 37f805f5     	tbnz	w21, #0x1f, 0xa1a0 <sdm::Fence::~Fence()+0x3fc>
    a0e8: 52800400     	mov	w0, #0x20               // =32
    a0ec: 940005ed     	bl	0xb8a0 <_Znwm@plt>
    a0f0: aa0003f4     	mov	x20, x0
    a0f4: b8008415     	str	w21, [x0], #0x8
    a0f8: d100c3a1     	sub	x1, x29, #0x30
    a0fc: 9400064d     	bl	0xba30 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>
    a100: 52800400     	mov	w0, #0x20               // =32
    a104: 940005e7     	bl	0xb8a0 <_Znwm@plt>
    a108: d0000008     	adrp	x8, 0xc000
    a10c: 91002108     	add	x8, x8, #0x8
    a110: 91004108     	add	x8, x8, #0x10
    a114: a901501f     	stp	xzr, x20, [x0, #0x10]
    a118: a9007c08     	stp	x8, xzr, [x0]
    a11c: a9000274     	stp	x20, x0, [x19]
    a120: 385d03a8     	ldurb	w8, [x29, #-0x30]
    a124: 36000068     	tbz	w8, #0x0, 0xa130 <sdm::Fence::~Fence()+0x38c>
    a128: f85e03a0     	ldur	x0, [x29, #-0x20]
    a12c: 94000605     	bl	0xb940 <_ZdlPv@plt>
    a130: f9401708     	ldr	x8, [x24, #0x28]
    a134: f85f83a9     	ldur	x9, [x29, #-0x8]
    a138: eb09011f     	cmp	x8, x9
    a13c: 540003a1     	b.ne	0xa1b0 <sdm::Fence::~Fence()+0x40c>
    a140: a94f4ff4     	ldp	x20, x19, [sp, #0xf0]
    a144: a94e57f6     	ldp	x22, x21, [sp, #0xe0]
    a148: a94d5ff8     	ldp	x24, x23, [sp, #0xd0]
    a14c: a94c7bfd     	ldp	x29, x30, [sp, #0xc0]
    a150: 910403ff     	add	sp, sp, #0x100
    a154: d50323bf     	autiasp
    a158: d65f03c0     	ret
    a15c: f85c03a0     	ldur	x0, [x29, #-0x40]
    a160: 940005f8     	bl	0xb940 <_ZdlPv@plt>
    a164: 394003e8     	ldrb	w8, [sp]
    a168: 3607f8c8     	tbz	w8, #0x0, 0xa080 <sdm::Fence::~Fence()+0x2dc>
    a16c: f9400be0     	ldr	x0, [sp, #0x10]
    a170: 940005f4     	bl	0xb940 <_ZdlPv@plt>
    a174: 394143e8     	ldrb	w8, [sp, #0x50]
    a178: 3607f888     	tbz	w8, #0x0, 0xa088 <sdm::Fence::~Fence()+0x2e4>
    a17c: f94033e0     	ldr	x0, [sp, #0x60]
    a180: 940005f0     	bl	0xb940 <_ZdlPv@plt>
    a184: 3940c3e8     	ldrb	w8, [sp, #0x30]
    a188: 3607f848     	tbz	w8, #0x0, 0xa090 <sdm::Fence::~Fence()+0x2ec>
    a18c: f94023e0     	ldr	x0, [sp, #0x40]
    a190: 940005ec     	bl	0xb940 <_ZdlPv@plt>
    a194: 394063e8     	ldrb	w8, [sp, #0x18]
    a198: 3707f808     	tbnz	w8, #0x0, 0xa098 <sdm::Fence::~Fence()+0x2f4>
    a19c: 17ffffc1     	b	0xa0a0 <sdm::Fence::~Fence()+0x2fc>
    a1a0: a9007e7f     	stp	xzr, xzr, [x19]
    a1a4: 385d03a8     	ldurb	w8, [x29, #-0x30]
    a1a8: 3707fc08     	tbnz	w8, #0x0, 0xa128 <sdm::Fence::~Fence()+0x384>
    a1ac: 17ffffe1     	b	0xa130 <sdm::Fence::~Fence()+0x38c>
    a1b0: 940005d0     	bl	0xb8f0 <__stack_chk_fail@plt>
    a1b4: d503233f     	paciasp
    a1b8: d10203ff     	sub	sp, sp, #0x80
    a1bc: a9027bfd     	stp	x29, x30, [sp, #0x20]
    a1c0: f9001bfb     	str	x27, [sp, #0x30]
    a1c4: a90467fa     	stp	x26, x25, [sp, #0x40]
    a1c8: a9055ff8     	stp	x24, x23, [sp, #0x50]
    a1cc: a90657f6     	stp	x22, x21, [sp, #0x60]
    a1d0: a9074ff4     	stp	x20, x19, [sp, #0x70]
    a1d4: 910083fd     	add	x29, sp, #0x20
    a1d8: d53bd059     	mrs	x25, TPIDR_EL0
    a1dc: aa0803f3     	mov	x19, x8
    a1e0: f9401728     	ldr	x8, [x25, #0x28]
    a1e4: f81f83a8     	stur	x8, [x29, #-0x8]
    a1e8: a9007e7f     	stp	xzr, xzr, [x19]
    a1ec: a9406814     	ldp	x20, x26, [x0]
    a1f0: eb1a029f     	cmp	x20, x26
    a1f4: 54000860     	b.eq	0xa300 <sdm::Fence::~Fence()+0x55c>
    a1f8: d000001b     	adrp	x27, 0xc000
    a1fc: f941677b     	ldr	x27, [x27, #0x2c8]
    a200: 2a0103f5     	mov	w21, w1
    a204: 14000004     	b	0xa214 <sdm::Fence::~Fence()+0x470>
    a208: 91004294     	add	x20, x20, #0x10
    a20c: eb1a029f     	cmp	x20, x26
    a210: 54000780     	b.eq	0xa300 <sdm::Fence::~Fence()+0x55c>
    a214: 36000295     	tbz	w21, #0x0, 0xa264 <sdm::Fence::~Fence()+0x4c0>
    a218: f9400288     	ldr	x8, [x20]
    a21c: b4000068     	cbz	x8, 0xa228 <sdm::Fence::~Fence()+0x484>
    a220: b9400116     	ldr	w22, [x8]
    a224: 14000002     	b	0xa22c <sdm::Fence::~Fence()+0x488>
    a228: 12800016     	mov	w22, #-0x1              // =-1
    a22c: f9400377     	ldr	x23, [x27]
    a230: d28ab600     	mov	x0, #0x55b0             // =21936
    a234: f2b38ce0     	movk	x0, #0x9c67, lsl #16
    a238: f2d0a840     	movk	x0, #0x8542, lsl #32
    a23c: f94002f8     	ldr	x24, [x23]
    a240: f2ffe880     	movk	x0, #0xff44, lsl #48
    a244: aa1803e1     	mov	x1, x24
    a248: 940005a6     	bl	0xb8e0 <__cfi_slowpath@plt>
    a24c: f9400308     	ldr	x8, [x24]
    a250: aa1703e0     	mov	x0, x23
    a254: 2a1603e1     	mov	w1, w22
    a258: 2a1f03e2     	mov	w2, wzr
    a25c: d63f0100     	blr	x8
    a260: 34fffd40     	cbz	w0, 0xa208 <sdm::Fence::~Fence()+0x464>
    a264: 910023e8     	add	x8, sp, #0x8
    a268: aa1403e0     	mov	x0, x20
    a26c: aa1303e1     	mov	x1, x19
    a270: 94000610     	bl	0xbab0 <_ZN3sdm5Fence5MergeERKNSt3__110shared_ptrIS0_EES5_@plt>
    a274: a940a7e8     	ldp	x8, x9, [sp, #0x8]
    a278: f9400676     	ldr	x22, [x19, #0x8]
    a27c: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    a280: a9002668     	stp	x8, x9, [x19]
    a284: b4fffc36     	cbz	x22, 0xa208 <sdm::Fence::~Fence()+0x464>
    a288: 910022c8     	add	x8, x22, #0x8
    a28c: c85ffd09     	ldaxr	x9, [x8]
    a290: d100052a     	sub	x10, x9, #0x1
    a294: c80bfd0a     	stlxr	w11, x10, [x8]
    a298: 35ffffab     	cbnz	w11, 0xa28c <sdm::Fence::~Fence()+0x4e8>
    a29c: b4000089     	cbz	x9, 0xa2ac <sdm::Fence::~Fence()+0x508>
    a2a0: f9400bf6     	ldr	x22, [sp, #0x10]
    a2a4: b5000156     	cbnz	x22, 0xa2cc <sdm::Fence::~Fence()+0x528>
    a2a8: 17ffffd8     	b	0xa208 <sdm::Fence::~Fence()+0x464>
    a2ac: f94002c8     	ldr	x8, [x22]
    a2b0: aa1603e0     	mov	x0, x22
    a2b4: f9400908     	ldr	x8, [x8, #0x10]
    a2b8: d63f0100     	blr	x8
    a2bc: aa1603e0     	mov	x0, x22
    a2c0: 940005d8     	bl	0xba20 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    a2c4: f9400bf6     	ldr	x22, [sp, #0x10]
    a2c8: b4fffa16     	cbz	x22, 0xa208 <sdm::Fence::~Fence()+0x464>
    a2cc: 910022c8     	add	x8, x22, #0x8
    a2d0: c85ffd09     	ldaxr	x9, [x8]
    a2d4: d100052a     	sub	x10, x9, #0x1
    a2d8: c80bfd0a     	stlxr	w11, x10, [x8]
    a2dc: 35ffffab     	cbnz	w11, 0xa2d0 <sdm::Fence::~Fence()+0x52c>
    a2e0: b5fff949     	cbnz	x9, 0xa208 <sdm::Fence::~Fence()+0x464>
    a2e4: f94002c8     	ldr	x8, [x22]
    a2e8: aa1603e0     	mov	x0, x22
    a2ec: f9400908     	ldr	x8, [x8, #0x10]
    a2f0: d63f0100     	blr	x8
    a2f4: aa1603e0     	mov	x0, x22
    a2f8: 940005ca     	bl	0xba20 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    a2fc: 17ffffc3     	b	0xa208 <sdm::Fence::~Fence()+0x464>
    a300: f9401728     	ldr	x8, [x25, #0x28]
    a304: f85f83a9     	ldur	x9, [x29, #-0x8]
    a308: eb09011f     	cmp	x8, x9
    a30c: 54000141     	b.ne	0xa334 <sdm::Fence::~Fence()+0x590>
    a310: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    a314: a94657f6     	ldp	x22, x21, [sp, #0x60]
    a318: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    a31c: a94467fa     	ldp	x26, x25, [sp, #0x40]
    a320: f9401bfb     	ldr	x27, [sp, #0x30]
    a324: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    a328: 910203ff     	add	sp, sp, #0x80
    a32c: d50323bf     	autiasp
    a330: d65f03c0     	ret
    a334: 9400056f     	bl	0xb8f0 <__stack_chk_fail@plt>
    a338: d503233f     	paciasp
    a33c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a340: a90157f6     	stp	x22, x21, [sp, #0x10]
    a344: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a348: 910003fd     	mov	x29, sp
    a34c: d0000009     	adrp	x9, 0xc000
    a350: f9416529     	ldr	x9, [x9, #0x2c8]
    a354: f9400008     	ldr	x8, [x0]
    a358: 2a0103f3     	mov	w19, w1
    a35c: f9400134     	ldr	x20, [x9]
    a360: b4000068     	cbz	x8, 0xa36c <sdm::Fence::~Fence()+0x5c8>
    a364: b9400115     	ldr	w21, [x8]
    a368: 14000002     	b	0xa370 <sdm::Fence::~Fence()+0x5cc>
    a36c: 12800015     	mov	w21, #-0x1              // =-1
    a370: f9400296     	ldr	x22, [x20]
    a374: d28ab600     	mov	x0, #0x55b0             // =21936
    a378: f2b38ce0     	movk	x0, #0x9c67, lsl #16
    a37c: f2d0a840     	movk	x0, #0x8542, lsl #32
    a380: f2ffe880     	movk	x0, #0xff44, lsl #48
    a384: aa1603e1     	mov	x1, x22
    a388: 94000556     	bl	0xb8e0 <__cfi_slowpath@plt>
    a38c: f94002d0     	ldr	x16, [x22]
    a390: aa1403e0     	mov	x0, x20
    a394: 2a1503e1     	mov	w1, w21
    a398: 2a1303e2     	mov	w2, w19
    a39c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a3a0: a94157f6     	ldp	x22, x21, [sp, #0x10]
    a3a4: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a3a8: d50323bf     	autiasp
    a3ac: d61f0200     	br	x16
    a3b0: d503233f     	paciasp
    a3b4: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a3b8: f9000bf5     	str	x21, [sp, #0x10]
    a3bc: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a3c0: 910003fd     	mov	x29, sp
    a3c4: d0000009     	adrp	x9, 0xc000
    a3c8: f9416529     	ldr	x9, [x9, #0x2c8]
    a3cc: f9400008     	ldr	x8, [x0]
    a3d0: f9400133     	ldr	x19, [x9]
    a3d4: b4000068     	cbz	x8, 0xa3e0 <sdm::Fence::~Fence()+0x63c>
    a3d8: b9400114     	ldr	w20, [x8]
    a3dc: 14000002     	b	0xa3e4 <sdm::Fence::~Fence()+0x640>
    a3e0: 12800014     	mov	w20, #-0x1              // =-1
    a3e4: f9400275     	ldr	x21, [x19]
    a3e8: d28ab600     	mov	x0, #0x55b0             // =21936
    a3ec: f2b38ce0     	movk	x0, #0x9c67, lsl #16
    a3f0: f2d0a840     	movk	x0, #0x8542, lsl #32
    a3f4: f2ffe880     	movk	x0, #0xff44, lsl #48
    a3f8: aa1503e1     	mov	x1, x21
    a3fc: 94000539     	bl	0xb8e0 <__cfi_slowpath@plt>
    a400: f94002b0     	ldr	x16, [x21]
    a404: aa1303e0     	mov	x0, x19
    a408: 2a1403e1     	mov	w1, w20
    a40c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a410: f9400bf5     	ldr	x21, [sp, #0x10]
    a414: 52807d02     	mov	w2, #0x3e8              // =1000
    a418: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a41c: d50323bf     	autiasp
    a420: d61f0200     	br	x16
    a424: d503233f     	paciasp
    a428: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a42c: f9000bf5     	str	x21, [sp, #0x10]
    a430: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a434: 910003fd     	mov	x29, sp
    a438: f9400008     	ldr	x8, [x0]
    a43c: b4000288     	cbz	x8, 0xa48c <sdm::Fence::~Fence()+0x6e8>
    a440: d0000009     	adrp	x9, 0xc000
    a444: f9416529     	ldr	x9, [x9, #0x2c8]
    a448: d28ab600     	mov	x0, #0x55b0             // =21936
    a44c: b9400114     	ldr	w20, [x8]
    a450: f2b38ce0     	movk	x0, #0x9c67, lsl #16
    a454: f9400133     	ldr	x19, [x9]
    a458: f2d0a840     	movk	x0, #0x8542, lsl #32
    a45c: f2ffe880     	movk	x0, #0xff44, lsl #48
    a460: f9400275     	ldr	x21, [x19]
    a464: aa1503e1     	mov	x1, x21
    a468: 9400051e     	bl	0xb8e0 <__cfi_slowpath@plt>
    a46c: f94002a8     	ldr	x8, [x21]
    a470: aa1303e0     	mov	x0, x19
    a474: 2a1403e1     	mov	w1, w20
    a478: 2a1f03e2     	mov	w2, wzr
    a47c: d63f0100     	blr	x8
    a480: 3100f81f     	cmn	w0, #0x3e
    a484: 1a9f17e0     	cset	w0, eq
    a488: 14000002     	b	0xa490 <sdm::Fence::~Fence()+0x6ec>
    a48c: 2a1f03e0     	mov	w0, wzr
    a490: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a494: f9400bf5     	ldr	x21, [sp, #0x10]
    a498: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a49c: d50323bf     	autiasp
    a4a0: d65f03c0     	ret
    a4a4: d503245f     	bti	c
    a4a8: f9400009     	ldr	x9, [x0]
    a4ac: b4000069     	cbz	x9, 0xa4b8 <sdm::Fence::~Fence()+0x714>
    a4b0: b9400120     	ldr	w0, [x9]
    a4b4: 1400056f     	b	0xba70 <_ZNSt3__19to_stringEi@plt>
    a4b8: 12800000     	mov	w0, #-0x1               // =-1
    a4bc: 1400056d     	b	0xba70 <_ZNSt3__19to_stringEi@plt>
    a4c0: d503233f     	paciasp
    a4c4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a4c8: f9000bf3     	str	x19, [sp, #0x10]
    a4cc: 910003fd     	mov	x29, sp
    a4d0: b0ffffc1     	adrp	x1, 0x3000
    a4d4: 9120d821     	add	x1, x1, #0x836
    a4d8: 52800502     	mov	w2, #0x28               // =40
    a4dc: aa0003f3     	mov	x19, x0
    a4e0: 94000578     	bl	0xbac0 <_ZNSt3__124__put_character_sequenceIcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m@plt>
    a4e4: aa1303e0     	mov	x0, x19
    a4e8: f9400bf3     	ldr	x19, [sp, #0x10]
    a4ec: b0ffffc1     	adrp	x1, 0x3000
    a4f0: 9125a021     	add	x1, x1, #0x968
    a4f4: 52800522     	mov	w2, #0x29               // =41
    a4f8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a4fc: d50323bf     	autiasp
    a500: 14000570     	b	0xbac0 <_ZNSt3__124__put_character_sequenceIcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m@plt>
    a504: d503233f     	paciasp
    a508: d10243ff     	sub	sp, sp, #0x90
    a50c: a9037bfd     	stp	x29, x30, [sp, #0x30]
    a510: a9046ffc     	stp	x28, x27, [sp, #0x40]
    a514: a90567fa     	stp	x26, x25, [sp, #0x50]
    a518: a9065ff8     	stp	x24, x23, [sp, #0x60]
    a51c: a90757f6     	stp	x22, x21, [sp, #0x70]
    a520: a9084ff4     	stp	x20, x19, [sp, #0x80]
    a524: 9100c3fd     	add	x29, sp, #0x30
    a528: d53bd05b     	mrs	x27, TPIDR_EL0
    a52c: f9401768     	ldr	x8, [x27, #0x28]
    a530: aa0003f3     	mov	x19, x0
    a534: aa0103f8     	mov	x24, x1
    a538: 910003e0     	mov	x0, sp
    a53c: aa1303e1     	mov	x1, x19
    a540: aa0203f7     	mov	x23, x2
    a544: f81f83a8     	stur	x8, [x29, #-0x8]
    a548: a9007fff     	stp	xzr, xzr, [sp]
    a54c: 94000561     	bl	0xbad0 <_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_@plt>
    a550: 394003e8     	ldrb	w8, [sp]
    a554: 34000e68     	cbz	w8, 0xa720 <sdm::Fence::~Fence()+0x97c>
    a558: f9400268     	ldr	x8, [x19]
    a55c: 52801609     	mov	w9, #0xb0               // =176
    a560: 8b17031c     	add	x28, x24, x23
    a564: f85e8108     	ldur	x8, [x8, #-0x18]
    a568: 8b080274     	add	x20, x19, x8
    a56c: b9400a88     	ldr	w8, [x20, #0x8]
    a570: b9409299     	ldr	w25, [x20, #0x90]
    a574: f9401695     	ldr	x21, [x20, #0x28]
    a578: 0a090108     	and	w8, w8, w9
    a57c: 7100811f     	cmp	w8, #0x20
    a580: 9a980396     	csel	x22, x28, x24, eq
    a584: 3100073f     	cmn	w25, #0x1
    a588: 54000060     	b.eq	0xa594 <sdm::Fence::~Fence()+0x7f0>
    a58c: b5000275     	cbnz	x21, 0xa5d8 <sdm::Fence::~Fence()+0x834>
    a590: 1400005d     	b	0xa704 <sdm::Fence::~Fence()+0x960>
    a594: 910043e8     	add	x8, sp, #0x10
    a598: aa1403e0     	mov	x0, x20
    a59c: 940004f9     	bl	0xb980 <_ZNKSt3__18ios_base6getlocEv@plt>
    a5a0: d0000001     	adrp	x1, 0xc000
    a5a4: f9416021     	ldr	x1, [x1, #0x2c0]
    a5a8: 910043e0     	add	x0, sp, #0x10
    a5ac: 940004f9     	bl	0xb990 <_ZNKSt3__16locale9use_facetERNS0_2idE@plt>
    a5b0: f9400008     	ldr	x8, [x0]
    a5b4: 52800401     	mov	w1, #0x20               // =32
    a5b8: f9401d08     	ldr	x8, [x8, #0x38]
    a5bc: d63f0100     	blr	x8
    a5c0: 2a0003f9     	mov	w25, w0
    a5c4: 910043e0     	add	x0, sp, #0x10
    a5c8: 940004f6     	bl	0xb9a0 <_ZNSt3__16localeD1Ev@plt>
    a5cc: 12001f39     	and	w25, w25, #0xff
    a5d0: b9009299     	str	w25, [x20, #0x90]
    a5d4: b4000995     	cbz	x21, 0xa704 <sdm::Fence::~Fence()+0x960>
    a5d8: f9400e88     	ldr	x8, [x20, #0x18]
    a5dc: eb170117     	subs	x23, x8, x23
    a5e0: 5400006d     	b.le	0xa5ec <sdm::Fence::~Fence()+0x848>
    a5e4: 54000067     	b.vc	0xa5f0 <sdm::Fence::~Fence()+0x84c>
    a5e8: 1400005e     	b	0xa760 <sdm::Fence::~Fence()+0x9bc>
    a5ec: aa1f03f7     	mov	x23, xzr
    a5f0: cb1802da     	sub	x26, x22, x24
    a5f4: f100075f     	cmp	x26, #0x1
    a5f8: 5400012b     	b.lt	0xa61c <sdm::Fence::~Fence()+0x878>
    a5fc: f94002a8     	ldr	x8, [x21]
    a600: aa1503e0     	mov	x0, x21
    a604: aa1803e1     	mov	x1, x24
    a608: aa1a03e2     	mov	x2, x26
    a60c: f9403108     	ldr	x8, [x8, #0x60]
    a610: d63f0100     	blr	x8
    a614: eb1a001f     	cmp	x0, x26
    a618: 54000761     	b.ne	0xa704 <sdm::Fence::~Fence()+0x960>
    a61c: f10006ff     	cmp	x23, #0x1
    a620: 5400058b     	b.lt	0xa6d0 <sdm::Fence::~Fence()+0x92c>
    a624: f1005aff     	cmp	x23, #0x16
    a628: a9017fff     	stp	xzr, xzr, [sp, #0x10]
    a62c: f90013ff     	str	xzr, [sp, #0x20]
    a630: 540000c8     	b.hi	0xa648 <sdm::Fence::~Fence()+0x8a4>
    a634: 531f7ae8     	lsl	w8, w23, #1
    a638: 910043e9     	add	x9, sp, #0x10
    a63c: 390043e8     	strb	w8, [sp, #0x10]
    a640: b2400138     	orr	x24, x9, #0x1
    a644: 1400000c     	b	0xa674 <sdm::Fence::~Fence()+0x8d0>
    a648: 910042e8     	add	x8, x23, #0x10
    a64c: 927ced08     	and	x8, x8, #0xfffffffffffffff0
    a650: f1000508     	subs	x8, x8, #0x1
    a654: 54000863     	b.lo	0xa760 <sdm::Fence::~Fence()+0x9bc>
    a658: 9100051a     	add	x26, x8, #0x1
    a65c: aa1a03e0     	mov	x0, x26
    a660: 94000490     	bl	0xb8a0 <_Znwm@plt>
    a664: aa0003f8     	mov	x24, x0
    a668: b2400348     	orr	x8, x26, #0x1
    a66c: a90183f7     	stp	x23, x0, [sp, #0x18]
    a670: f9000be8     	str	x8, [sp, #0x10]
    a674: aa1803e0     	mov	x0, x24
    a678: 2a1903e1     	mov	w1, w25
    a67c: aa1703e2     	mov	x2, x23
    a680: 94000518     	bl	0xbae0 <memset@plt>
    a684: 38376b1f     	strb	wzr, [x24, x23]
    a688: f94002a8     	ldr	x8, [x21]
    a68c: 394043e9     	ldrb	w9, [sp, #0x10]
    a690: f94013ea     	ldr	x10, [sp, #0x20]
    a694: 910043eb     	add	x11, sp, #0x10
    a698: f9403108     	ldr	x8, [x8, #0x60]
    a69c: b240016b     	orr	x11, x11, #0x1
    a6a0: 7200013f     	tst	w9, #0x1
    a6a4: 9a8a0161     	csel	x1, x11, x10, eq
    a6a8: aa1503e0     	mov	x0, x21
    a6ac: aa1703e2     	mov	x2, x23
    a6b0: d63f0100     	blr	x8
    a6b4: 394043e8     	ldrb	w8, [sp, #0x10]
    a6b8: aa0003f8     	mov	x24, x0
    a6bc: 36000068     	tbz	w8, #0x0, 0xa6c8 <sdm::Fence::~Fence()+0x924>
    a6c0: f94013e0     	ldr	x0, [sp, #0x20]
    a6c4: 9400049f     	bl	0xb940 <_ZdlPv@plt>
    a6c8: eb17031f     	cmp	x24, x23
    a6cc: 540001c1     	b.ne	0xa704 <sdm::Fence::~Fence()+0x960>
    a6d0: cb160397     	sub	x23, x28, x22
    a6d4: f10006ff     	cmp	x23, #0x1
    a6d8: 5400012b     	b.lt	0xa6fc <sdm::Fence::~Fence()+0x958>
    a6dc: f94002a8     	ldr	x8, [x21]
    a6e0: aa1503e0     	mov	x0, x21
    a6e4: aa1603e1     	mov	x1, x22
    a6e8: aa1703e2     	mov	x2, x23
    a6ec: f9403108     	ldr	x8, [x8, #0x60]
    a6f0: d63f0100     	blr	x8
    a6f4: eb17001f     	cmp	x0, x23
    a6f8: 54000061     	b.ne	0xa704 <sdm::Fence::~Fence()+0x960>
    a6fc: f9000e9f     	str	xzr, [x20, #0x18]
    a700: 14000008     	b	0xa720 <sdm::Fence::~Fence()+0x97c>
    a704: f9400268     	ldr	x8, [x19]
    a708: 528000a9     	mov	w9, #0x5                // =5
    a70c: f85e8108     	ldur	x8, [x8, #-0x18]
    a710: 8b080260     	add	x0, x19, x8
    a714: b9402008     	ldr	w8, [x0, #0x20]
    a718: 2a090101     	orr	w1, w8, w9
    a71c: 940004b1     	bl	0xb9e0 <_ZNSt3__18ios_base5clearEj@plt>
    a720: 910003e0     	mov	x0, sp
    a724: 940004f3     	bl	0xbaf0 <_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev@plt>
    a728: f9401768     	ldr	x8, [x27, #0x28]
    a72c: f85f83a9     	ldur	x9, [x29, #-0x8]
    a730: eb09011f     	cmp	x8, x9
    a734: 540001a1     	b.ne	0xa768 <sdm::Fence::~Fence()+0x9c4>
    a738: aa1303e0     	mov	x0, x19
    a73c: a9484ff4     	ldp	x20, x19, [sp, #0x80]
    a740: a94757f6     	ldp	x22, x21, [sp, #0x70]
    a744: a9465ff8     	ldp	x24, x23, [sp, #0x60]
    a748: a94567fa     	ldp	x26, x25, [sp, #0x50]
    a74c: a9446ffc     	ldp	x28, x27, [sp, #0x40]
    a750: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    a754: 910243ff     	add	sp, sp, #0x90
    a758: d50323bf     	autiasp
    a75c: d65f03c0     	ret
    a760: 528002a0     	mov	w0, #0x15               // =21
    a764: 9400045b     	bl	0xb8d0 <abort@plt>
    a768: 94000462     	bl	0xb8f0 <__stack_chk_fail@plt>

000000000000a76c <sdm::Fence::ScopedRef::~ScopedRef()>:
    a76c: d503233f     	paciasp
    a770: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a774: f9000bf5     	str	x21, [sp, #0x10]
    a778: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a77c: 910003fd     	mov	x29, sp
    a780: a9405413     	ldp	x19, x21, [x0]
    a784: aa0003f4     	mov	x20, x0
    a788: eb15027f     	cmp	x19, x21
    a78c: 540000c0     	b.eq	0xa7a4 <sdm::Fence::ScopedRef::~ScopedRef()+0x38>
    a790: b8404660     	ldr	w0, [x19], #0x4
    a794: 940004ab     	bl	0xba40 <close@plt>
    a798: eb1302bf     	cmp	x21, x19
    a79c: 54ffffa1     	b.ne	0xa790 <sdm::Fence::ScopedRef::~ScopedRef()+0x24>
    a7a0: f9400293     	ldr	x19, [x20]
    a7a4: b40001b3     	cbz	x19, 0xa7d8 <sdm::Fence::ScopedRef::~ScopedRef()+0x6c>
    a7a8: f9400a88     	ldr	x8, [x20, #0x10]
    a7ac: f9000693     	str	x19, [x20, #0x8]
    a7b0: cb130108     	sub	x8, x8, x19
    a7b4: 9342fd08     	asr	x8, x8, #2
    a7b8: d37efd08     	lsr	x8, x8, #62
    a7bc: b5000188     	cbnz	x8, 0xa7ec <sdm::Fence::ScopedRef::~ScopedRef()+0x80>
    a7c0: aa1303e0     	mov	x0, x19
    a7c4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a7c8: f9400bf5     	ldr	x21, [sp, #0x10]
    a7cc: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a7d0: d50323bf     	autiasp
    a7d4: 1400045b     	b	0xb940 <_ZdlPv@plt>
    a7d8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a7dc: f9400bf5     	ldr	x21, [sp, #0x10]
    a7e0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a7e4: d50323bf     	autiasp
    a7e8: d65f03c0     	ret
    a7ec: 52800180     	mov	w0, #0xc                // =12
    a7f0: 94000438     	bl	0xb8d0 <abort@plt>

000000000000a7f4 <sdm::Fence::ScopedRef::Get(std::__1::shared_ptr<sdm::Fence> const&)>:
    a7f4: d503233f     	paciasp
    a7f8: d100c3ff     	sub	sp, sp, #0x30
    a7fc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    a800: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a804: 910043fd     	add	x29, sp, #0x10
    a808: d53bd054     	mrs	x20, TPIDR_EL0
    a80c: f9401688     	ldr	x8, [x20, #0x28]
    a810: f90007e8     	str	x8, [sp, #0x8]
    a814: b90007ff     	str	wzr, [sp, #0x4]
    a818: f9400028     	ldr	x8, [x1]
    a81c: b40001c8     	cbz	x8, 0xa854 <sdm::Fence::ScopedRef::Get(std::__1::shared_ptr<sdm::Fence> const&)+0x60>
    a820: aa0003f3     	mov	x19, x0
    a824: b9400100     	ldr	w0, [x8]
    a828: 9400048e     	bl	0xba60 <dup@plt>
    a82c: b90007e0     	str	w0, [sp, #0x4]
    a830: 37f801e0     	tbnz	w0, #0x1f, 0xa86c <sdm::Fence::ScopedRef::Get(std::__1::shared_ptr<sdm::Fence> const&)+0x78>
    a834: a940a668     	ldp	x8, x9, [x19, #0x8]
    a838: eb09011f     	cmp	x8, x9
    a83c: 54000120     	b.eq	0xa860 <sdm::Fence::ScopedRef::Get(std::__1::shared_ptr<sdm::Fence> const&)+0x6c>
    a840: b9000100     	str	w0, [x8]
    a844: f9400668     	ldr	x8, [x19, #0x8]
    a848: 91001108     	add	x8, x8, #0x4
    a84c: f9000668     	str	x8, [x19, #0x8]
    a850: 14000007     	b	0xa86c <sdm::Fence::ScopedRef::Get(std::__1::shared_ptr<sdm::Fence> const&)+0x78>
    a854: 12800008     	mov	w8, #-0x1               // =-1
    a858: b90007e8     	str	w8, [sp, #0x4]
    a85c: 14000004     	b	0xa86c <sdm::Fence::ScopedRef::Get(std::__1::shared_ptr<sdm::Fence> const&)+0x78>
    a860: 910013e1     	add	x1, sp, #0x4
    a864: aa1303e0     	mov	x0, x19
    a868: 940004a6     	bl	0xbb00 <_ZNSt3__16vectorIiNS_9allocatorIiEEE21__push_back_slow_pathIRKiEEvOT_@plt>
    a86c: b94007e0     	ldr	w0, [sp, #0x4]
    a870: f9401688     	ldr	x8, [x20, #0x28]
    a874: f94007e9     	ldr	x9, [sp, #0x8]
    a878: eb09011f     	cmp	x8, x9
    a87c: 540000c1     	b.ne	0xa894 <sdm::Fence::ScopedRef::Get(std::__1::shared_ptr<sdm::Fence> const&)+0xa0>
    a880: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a884: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    a888: 9100c3ff     	add	sp, sp, #0x30
    a88c: d50323bf     	autiasp
    a890: d65f03c0     	ret
    a894: 94000417     	bl	0xb8f0 <__stack_chk_fail@plt>

000000000000a898 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)>:
    a898: d503233f     	paciasp
    a89c: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    a8a0: a90167fa     	stp	x26, x25, [sp, #0x10]
    a8a4: a9025ff8     	stp	x24, x23, [sp, #0x20]
    a8a8: a90357f6     	stp	x22, x21, [sp, #0x30]
    a8ac: a9044ff4     	stp	x20, x19, [sp, #0x40]
    a8b0: 910003fd     	mov	x29, sp
    a8b4: a9402013     	ldp	x19, x8, [x0]
    a8b8: cb13011a     	sub	x26, x8, x19
    a8bc: 9342ff59     	asr	x25, x26, #2
    a8c0: b1000728     	adds	x8, x25, #0x1
    a8c4: 54000762     	b.hs	0xa9b0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x118>
    a8c8: aa0003f4     	mov	x20, x0
    a8cc: d37efd09     	lsr	x9, x8, #62
    a8d0: b5000749     	cbnz	x9, 0xa9b8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x120>
    a8d4: f9400a97     	ldr	x23, [x20, #0x10]
    a8d8: b27fefea     	mov	x10, #0x1ffffffffffffffe // =2305843009213693950
    a8dc: aa0103f5     	mov	x21, x1
    a8e0: cb1302e9     	sub	x9, x23, x19
    a8e4: eb89095f     	cmp	x10, x9, asr #2
    a8e8: 54000062     	b.hs	0xa8f4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x5c>
    a8ec: 92f80018     	mov	x24, #0x3fffffffffffffff // =4611686018427387903
    a8f0: 14000005     	b	0xa904 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x6c>
    a8f4: 9341fd29     	asr	x9, x9, #1
    a8f8: eb08013f     	cmp	x9, x8
    a8fc: 9a893118     	csel	x24, x8, x9, lo
    a900: b4000518     	cbz	x24, 0xa9a0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x108>
    a904: d37ef700     	lsl	x0, x24, #2
    a908: 940003e6     	bl	0xb8a0 <_Znwm@plt>
    a90c: aa0003f6     	mov	x22, x0
    a910: b94002a8     	ldr	w8, [x21]
    a914: 8b190ad5     	add	x21, x22, x25, lsl #2
    a918: f100075f     	cmp	x26, #0x1
    a91c: b80046a8     	str	w8, [x21], #0x4
    a920: 5400012b     	b.lt	0xa944 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xac>
    a924: eb59fbff     	cmp	xzr, x25, lsr #62
    a928: 54000401     	b.ne	0xa9a8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x110>
    a92c: d37ef722     	lsl	x2, x25, #2
    a930: aa1603e0     	mov	x0, x22
    a934: aa1303e1     	mov	x1, x19
    a938: 940003de     	bl	0xb8b0 <memcpy@plt>
    a93c: f9400293     	ldr	x19, [x20]
    a940: f9400a97     	ldr	x23, [x20, #0x10]
    a944: 8b180ac8     	add	x8, x22, x24, lsl #2
    a948: a9005696     	stp	x22, x21, [x20]
    a94c: f9000a88     	str	x8, [x20, #0x10]
    a950: b40001b3     	cbz	x19, 0xa984 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xec>
    a954: cb1302e8     	sub	x8, x23, x19
    a958: 9342fd08     	asr	x8, x8, #2
    a95c: d37efd08     	lsr	x8, x8, #62
    a960: b5000248     	cbnz	x8, 0xa9a8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x110>
    a964: aa1303e0     	mov	x0, x19
    a968: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    a96c: a94357f6     	ldp	x22, x21, [sp, #0x30]
    a970: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    a974: a94167fa     	ldp	x26, x25, [sp, #0x10]
    a978: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    a97c: d50323bf     	autiasp
    a980: 140003f0     	b	0xb940 <_ZdlPv@plt>
    a984: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    a988: a94357f6     	ldp	x22, x21, [sp, #0x30]
    a98c: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    a990: a94167fa     	ldp	x26, x25, [sp, #0x10]
    a994: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    a998: d50323bf     	autiasp
    a99c: d65f03c0     	ret
    a9a0: aa1f03f6     	mov	x22, xzr
    a9a4: 17ffffdb     	b	0xa910 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x78>
    a9a8: 52800180     	mov	w0, #0xc                // =12
    a9ac: 940003c9     	bl	0xb8d0 <abort@plt>
    a9b0: 2a1f03e0     	mov	w0, wzr
    a9b4: 940003c7     	bl	0xb8d0 <abort@plt>
    a9b8: aa1403e0     	mov	x0, x20
    a9bc: 94000455     	bl	0xbb10 <_ZNKSt3__120__vector_base_commonILb1EE20__throw_length_errorEv@plt>
    a9c0: d503245f     	bti	c
    a9c4: 2a0003e8     	mov	w8, w0
    a9c8: 7100601f     	cmp	w0, #0x18
    a9cc: 52800020     	mov	w0, #0x1                // =1
    a9d0: 540000c8     	b.hi	0xa9e8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x150>
    a9d4: 528e000a     	mov	w10, #0x7000            // =28672
    a9d8: 1ac82009     	lsl	w9, w0, w8
    a9dc: 72a0300a     	movk	w10, #0x180, lsl #16
    a9e0: 6a0a013f     	tst	w9, w10
    a9e4: 54000121     	b.ne	0xaa08 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x170>
    a9e8: 51081d08     	sub	w8, w8, #0x207
    a9ec: 7100111f     	cmp	w8, #0x4
    a9f0: 540000e8     	b.hi	0xaa0c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x174>
    a9f4: 52800029     	mov	w9, #0x1                // =1
    a9f8: 1ac82128     	lsl	w8, w9, w8
    a9fc: 52800329     	mov	w9, #0x19               // =25
    aa00: 6a09011f     	tst	w8, w9
    aa04: 54000040     	b.eq	0xaa0c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x174>
    aa08: d65f03c0     	ret
    aa0c: 2a1f03e0     	mov	w0, wzr
    aa10: d65f03c0     	ret
    aa14: d503245f     	bti	c
    aa18: 51003c09     	sub	w9, w0, #0xf
    aa1c: 2a0003e8     	mov	w8, w0
    aa20: 7100293f     	cmp	w9, #0xa
    aa24: 52800020     	mov	w0, #0x1                // =1
    aa28: 54000042     	b.hs	0xaa30 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x198>
    aa2c: d65f03c0     	ret
    aa30: 51082508     	sub	w8, w8, #0x209
    aa34: 7100111f     	cmp	w8, #0x4
    aa38: 54ffffa3     	b.lo	0xaa2c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x194>
    aa3c: 2a1f03e0     	mov	w0, wzr
    aa40: d65f03c0     	ret
    aa44: d503245f     	bti	c
    aa48: b9400008     	ldr	w8, [x0]
    aa4c: 7100691f     	cmp	w8, #0x1a
    aa50: 1a9f27e0     	cset	w0, lo
    aa54: d65f03c0     	ret
    aa58: d503245f     	bti	c
    aa5c: b9400008     	ldr	w8, [x0]
    aa60: 7107fd1f     	cmp	w8, #0x1ff
    aa64: 5400020c     	b.gt	0xaaa4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x20c>
    aa68: 7104091f     	cmp	w8, #0x102
    aa6c: 54001928     	b.hi	0xad90 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x4f8>
    aa70: b0ffffc9     	adrp	x9, 0x3000
    aa74: 2a0803e8     	mov	w8, w8
    aa78: 91164129     	add	x9, x9, #0x590
    aa7c: 100000ca     	adr	x10, 0xaa94 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x1fc>
    aa80: 3868692b     	ldrb	w11, [x9, x8]
    aa84: 8b0b094a     	add	x10, x10, x11, lsl #2
    aa88: b0ffffc0     	adrp	x0, 0x3000
    aa8c: 91369400     	add	x0, x0, #0xda5
    aa90: d61f0140     	br	x10
    aa94: d503249f     	bti	j
    aa98: b0ffffc0     	adrp	x0, 0x3000
    aa9c: 91335c00     	add	x0, x0, #0xcd7
    aaa0: d65f03c0     	ret
    aaa4: 51080109     	sub	w9, w8, #0x200
    aaa8: 71003d3f     	cmp	w9, #0xf
    aaac: 54000168     	b.hi	0xaad8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x240>
    aab0: b0ffffc8     	adrp	x8, 0x3000
    aab4: 911a4d08     	add	x8, x8, #0x693
    aab8: 1000008a     	adr	x10, 0xaac8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x230>
    aabc: 3869690b     	ldrb	w11, [x8, x9]
    aac0: 8b0b094a     	add	x10, x10, x11, lsl #2
    aac4: d61f0140     	br	x10
    aac8: d503249f     	bti	j
    aacc: b0ffffc0     	adrp	x0, 0x3000
    aad0: 913fe000     	add	x0, x0, #0xff8
    aad4: d65f03c0     	ret
    aad8: 710c011f     	cmp	w8, #0x300
    aadc: 54001540     	b.eq	0xad84 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x4ec>
    aae0: 710c051f     	cmp	w8, #0x301
    aae4: 54001561     	b.ne	0xad90 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x4f8>
    aae8: b0ffffc0     	adrp	x0, 0x3000
    aaec: 913b3000     	add	x0, x0, #0xecc
    aaf0: d65f03c0     	ret
    aaf4: d503249f     	bti	j
    aaf8: b0ffffc0     	adrp	x0, 0x3000
    aafc: 91299400     	add	x0, x0, #0xa65
    ab00: d65f03c0     	ret
    ab04: d503249f     	bti	j
    ab08: b0ffffc0     	adrp	x0, 0x3000
    ab0c: 91249800     	add	x0, x0, #0x926
    ab10: d65f03c0     	ret
    ab14: d503249f     	bti	j
    ab18: b0ffffc0     	adrp	x0, 0x3000
    ab1c: 91277c00     	add	x0, x0, #0x9df
    ab20: d65f03c0     	ret
    ab24: d503249f     	bti	j
    ab28: b0ffffc0     	adrp	x0, 0x3000
    ab2c: 91238400     	add	x0, x0, #0x8e1
    ab30: d65f03c0     	ret
    ab34: d503249f     	bti	j
    ab38: b0ffffc0     	adrp	x0, 0x3000
    ab3c: 91217c00     	add	x0, x0, #0x85f
    ab40: d65f03c0     	ret
    ab44: d503249f     	bti	j
    ab48: b0ffffc0     	adrp	x0, 0x3000
    ab4c: 9137e800     	add	x0, x0, #0xdfa
    ab50: d65f03c0     	ret
    ab54: d503249f     	bti	j
    ab58: b0ffffc0     	adrp	x0, 0x3000
    ab5c: 913e6800     	add	x0, x0, #0xf9a
    ab60: d65f03c0     	ret
    ab64: d503249f     	bti	j
    ab68: b0ffffc0     	adrp	x0, 0x3000
    ab6c: 913d0400     	add	x0, x0, #0xf41
    ab70: d65f03c0     	ret
    ab74: d503249f     	bti	j
    ab78: b0ffffc0     	adrp	x0, 0x3000
    ab7c: 91303800     	add	x0, x0, #0xc0e
    ab80: d65f03c0     	ret
    ab84: d503249f     	bti	j
    ab88: b0ffffc0     	adrp	x0, 0x3000
    ab8c: 913b7000     	add	x0, x0, #0xedc
    ab90: d65f03c0     	ret
    ab94: d503249f     	bti	j
    ab98: b0ffffc0     	adrp	x0, 0x3000
    ab9c: 91332000     	add	x0, x0, #0xcc8
    aba0: d65f03c0     	ret
    aba4: d503249f     	bti	j
    aba8: b0ffffc0     	adrp	x0, 0x3000
    abac: 9132e400     	add	x0, x0, #0xcb9
    abb0: d65f03c0     	ret
    abb4: d503249f     	bti	j
    abb8: b0ffffc0     	adrp	x0, 0x3000
    abbc: 91399400     	add	x0, x0, #0xe65
    abc0: d65f03c0     	ret
    abc4: d503249f     	bti	j
    abc8: b0ffffc0     	adrp	x0, 0x3000
    abcc: 9134b000     	add	x0, x0, #0xd2c
    abd0: d65f03c0     	ret
    abd4: d503249f     	bti	j
    abd8: b0ffffc0     	adrp	x0, 0x3000
    abdc: 91377400     	add	x0, x0, #0xddd
    abe0: d65f03c0     	ret
    abe4: d503249f     	bti	j
    abe8: b0ffffc0     	adrp	x0, 0x3000
    abec: 91347c00     	add	x0, x0, #0xd1f
    abf0: d65f03c0     	ret
    abf4: d503249f     	bti	j
    abf8: b0ffffc0     	adrp	x0, 0x3000
    abfc: 913f5400     	add	x0, x0, #0xfd5
    ac00: d65f03c0     	ret
    ac04: d503249f     	bti	j
    ac08: b0ffffc0     	adrp	x0, 0x3000
    ac0c: 9132b000     	add	x0, x0, #0xcac
    ac10: d65f03c0     	ret
    ac14: d503249f     	bti	j
    ac18: b0ffffc0     	adrp	x0, 0x3000
    ac1c: 913f2000     	add	x0, x0, #0xfc8
    ac20: d65f03c0     	ret
    ac24: d503249f     	bti	j
    ac28: b0ffffc0     	adrp	x0, 0x3000
    ac2c: 91264800     	add	x0, x0, #0x992
    ac30: d65f03c0     	ret
    ac34: d503249f     	bti	j
    ac38: b0ffffc0     	adrp	x0, 0x3000
    ac3c: 913d7800     	add	x0, x0, #0xf5e
    ac40: d65f03c0     	ret
    ac44: d503249f     	bti	j
    ac48: b0ffffc0     	adrp	x0, 0x3000
    ac4c: 91319000     	add	x0, x0, #0xc64
    ac50: d65f03c0     	ret
    ac54: d503249f     	bti	j
    ac58: b0ffffc0     	adrp	x0, 0x3000
    ac5c: 913ae800     	add	x0, x0, #0xeba
    ac60: d65f03c0     	ret
    ac64: d503249f     	bti	j
    ac68: b0ffffc0     	adrp	x0, 0x3000
    ac6c: 9131d800     	add	x0, x0, #0xc76
    ac70: d65f03c0     	ret
    ac74: d503249f     	bti	j
    ac78: b0ffffc0     	adrp	x0, 0x3000
    ac7c: 91396400     	add	x0, x0, #0xe59
    ac80: d65f03c0     	ret
    ac84: d503249f     	bti	j
    ac88: b0ffffc0     	adrp	x0, 0x3000
    ac8c: 91272800     	add	x0, x0, #0x9ca
    ac90: d65f03c0     	ret
    ac94: d503249f     	bti	j
    ac98: b0ffffc0     	adrp	x0, 0x3000
    ac9c: 91300c00     	add	x0, x0, #0xc03
    aca0: d65f03c0     	ret
    aca4: d503249f     	bti	j
    aca8: b0ffffc0     	adrp	x0, 0x3000
    acac: 91284000     	add	x0, x0, #0xa10
    acb0: d65f03c0     	ret
    acb4: d503249f     	bti	j
    acb8: b0ffffc0     	adrp	x0, 0x3000
    acbc: 912a7000     	add	x0, x0, #0xa9c
    acc0: d65f03c0     	ret
    acc4: d503249f     	bti	j
    acc8: b0ffffc0     	adrp	x0, 0x3000
    accc: 91353800     	add	x0, x0, #0xd4e
    acd0: d65f03c0     	ret
    acd4: d503249f     	bti	j
    acd8: b0ffffc0     	adrp	x0, 0x3000
    acdc: 91234400     	add	x0, x0, #0x8d1
    ace0: d65f03c0     	ret
    ace4: d503249f     	bti	j
    ace8: b0ffffc0     	adrp	x0, 0x3000
    acec: 9137a800     	add	x0, x0, #0xdea
    acf0: d65f03c0     	ret
    acf4: d503249f     	bti	j
    acf8: b0ffffc0     	adrp	x0, 0x3000
    acfc: 913f8800     	add	x0, x0, #0xfe2
    ad00: d65f03c0     	ret
    ad04: d503249f     	bti	j
    ad08: b0ffffc0     	adrp	x0, 0x3000
    ad0c: 91357800     	add	x0, x0, #0xd5e
    ad10: d65f03c0     	ret
    ad14: d503249f     	bti	j
    ad18: b0ffffc0     	adrp	x0, 0x3000
    ad1c: 912e6000     	add	x0, x0, #0xb98
    ad20: d65f03c0     	ret
    ad24: d503249f     	bti	j
    ad28: b0ffffc0     	adrp	x0, 0x3000
    ad2c: 913d2400     	add	x0, x0, #0xf49
    ad30: d65f03c0     	ret
    ad34: d503249f     	bti	j
    ad38: b0ffffc0     	adrp	x0, 0x3000
    ad3c: 9134e400     	add	x0, x0, #0xd39
    ad40: d65f03c0     	ret
    ad44: d503249f     	bti	j
    ad48: b0ffffc0     	adrp	x0, 0x3000
    ad4c: 9122ec00     	add	x0, x0, #0x8bb
    ad50: d65f03c0     	ret
    ad54: d503249f     	bti	j
    ad58: b0ffffc0     	adrp	x0, 0x3000
    ad5c: 912ab000     	add	x0, x0, #0xaac
    ad60: d65f03c0     	ret
    ad64: d503249f     	bti	j
    ad68: b0ffffc0     	adrp	x0, 0x3000
    ad6c: 912d1000     	add	x0, x0, #0xb44
    ad70: d65f03c0     	ret
    ad74: d503249f     	bti	j
    ad78: b0ffffc0     	adrp	x0, 0x3000
    ad7c: 91325800     	add	x0, x0, #0xc96
    ad80: d65f03c0     	ret
    ad84: b0ffffc0     	adrp	x0, 0x3000
    ad88: 91267c00     	add	x0, x0, #0x99f
    ad8c: d65f03c0     	ret
    ad90: d503249f     	bti	j
    ad94: b0ffffc0     	adrp	x0, 0x3000
    ad98: 912a5000     	add	x0, x0, #0xa94
    ad9c: d503249f     	bti	j
    ada0: d65f03c0     	ret
    ada4: d503245f     	bti	c
    ada8: 51081c08     	sub	w8, w0, #0x207
    adac: 7100211f     	cmp	w8, #0x8
    adb0: 540001c8     	b.hi	0xade8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x550>
    adb4: 52800029     	mov	w9, #0x1                // =1
    adb8: 1ac82129     	lsl	w9, w9, w8
    adbc: 5280022a     	mov	w10, #0x11              // =17
    adc0: 6a0a013f     	tst	w9, w10
    adc4: 54000221     	b.ne	0xae08 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x570>
    adc8: 5280110a     	mov	w10, #0x88              // =136
    adcc: 6a0a013f     	tst	w9, w10
    add0: 54000201     	b.ne	0xae10 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x578>
    add4: 52800029     	mov	w9, #0x1                // =1
    add8: 1ac82128     	lsl	w8, w9, w8
    addc: 52802809     	mov	w9, #0x140              // =320
    ade0: 6a09011f     	tst	w8, w9
    ade4: 54000121     	b.ne	0xae08 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x570>
    ade8: 7100601f     	cmp	w0, #0x18
    adec: 54000168     	b.hi	0xae18 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x580>
    adf0: 52800028     	mov	w8, #0x1                // =1
    adf4: 528e0009     	mov	w9, #0x7000             // =28672
    adf8: 1ac02108     	lsl	w8, w8, w0
    adfc: 72a03009     	movk	w9, #0x180, lsl #16
    ae00: 6a09011f     	tst	w8, w9
    ae04: 540000a0     	b.eq	0xae18 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x580>
    ae08: 52800020     	mov	w0, #0x1                // =1
    ae0c: d65f03c0     	ret
    ae10: 52800040     	mov	w0, #0x2                // =2
    ae14: d65f03c0     	ret
    ae18: 2a1f03e0     	mov	w0, wzr
    ae1c: d65f03c0     	ret
    ae20: d503245f     	bti	c
    ae24: 7104081f     	cmp	w0, #0x102
    ae28: 54000168     	b.hi	0xae54 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x5bc>
    ae2c: b0ffffc9     	adrp	x9, 0x3000
    ae30: 2a0003e8     	mov	w8, w0
    ae34: 911a8d29     	add	x9, x9, #0x6a3
    ae38: 100000aa     	adr	x10, 0xae4c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x5b4>
    ae3c: 3868692b     	ldrb	w11, [x9, x8]
    ae40: 8b0b094a     	add	x10, x10, x11, lsl #2
    ae44: 1e221000     	fmov	s0, #4.00000000
    ae48: d61f0140     	br	x10
    ae4c: d503249f     	bti	j
    ae50: d65f03c0     	ret
    ae54: 51080008     	sub	w8, w0, #0x200
    ae58: 71003d1f     	cmp	w8, #0xf
    ae5c: 540001e8     	b.hi	0xae98 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x600>
    ae60: 52800029     	mov	w9, #0x1                // =1
    ae64: 1ac82128     	lsl	w8, w9, w8
    ae68: 528430e9     	mov	w9, #0x2187             // =8583
    ae6c: 6a09011f     	tst	w8, w9
    ae70: 540000e1     	b.ne	0xae8c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x5f4>
    ae74: 52888f09     	mov	w9, #0x4478             // =17528
    ae78: 6a09011f     	tst	w8, w9
    ae7c: 54000141     	b.ne	0xaea4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x60c>
    ae80: d503249f     	bti	j
    ae84: 1e211000     	fmov	s0, #3.00000000
    ae88: d65f03c0     	ret
    ae8c: d503249f     	bti	j
    ae90: 1e2f1000     	fmov	s0, #1.50000000
    ae94: d65f03c0     	ret
    ae98: 510c0008     	sub	w8, w0, #0x300
    ae9c: 7100091f     	cmp	w8, #0x2
    aea0: 54000082     	b.hs	0xaeb0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x618>
    aea4: d503249f     	bti	j
    aea8: 1e201000     	fmov	s0, #2.00000000
    aeac: d65f03c0     	ret
    aeb0: d503249f     	bti	j
    aeb4: 1e2703e0     	fmov	s0, wzr
    aeb8: d65f03c0     	ret
    aebc: d503233f     	paciasp
    aec0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    aec4: 910003fd     	mov	x29, sp
    aec8: 94000316     	bl	0xbb20 <_ZN3sdm18GetBufferFormatBppENS_17LayerBufferFormatE@plt>
    aecc: 1e202008     	fcmp	s0, #0.0
    aed0: 54000061     	b.ne	0xaedc <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x644>
    aed4: 2a1f03e0     	mov	w0, wzr
    aed8: 1400000f     	b	0xaf14 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x67c>
    aedc: 1e2f1001     	fmov	s1, #1.50000000
    aee0: 1e212000     	fcmp	s0, s1
    aee4: 54000061     	b.ne	0xaef0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x658>
    aee8: 52804000     	mov	w0, #0x200              // =512
    aeec: 1400000a     	b	0xaf14 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x67c>
    aef0: 1e211001     	fmov	s1, #3.00000000
    aef4: 1e212000     	fcmp	s0, s1
    aef8: 54000061     	b.ne	0xaf04 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x66c>
    aefc: 52802000     	mov	w0, #0x100              // =256
    af00: 14000005     	b	0xaf14 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x67c>
    af04: 1e390008     	fcvtzu	w8, s0
    af08: 3707fe68     	tbnz	w8, #0x0, 0xaed4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x63c>
    af0c: 52802009     	mov	w9, #0x100              // =256
    af10: 1ac80920     	udiv	w0, w9, w8
    af14: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    af18: d50323bf     	autiasp
    af1c: d65f03c0     	ret
    af20: d503245f     	bti	c
    af24: 51081c08     	sub	w8, w0, #0x207
    af28: 7100211f     	cmp	w8, #0x8
    af2c: 54000088     	b.hi	0xaf3c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x6a4>
    af30: 52803b29     	mov	w9, #0x1d9              // =473
    af34: 1ac82529     	lsr	w9, w9, w8
    af38: 37000069     	tbnz	w9, #0x0, 0xaf44 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x6ac>
    af3c: 12800bc0     	mov	w0, #-0x5f              // =-95
    af40: d65f03c0     	ret
    af44: d0ffffc9     	adrp	x9, 0x4000
    af48: d0ffffca     	adrp	x10, 0x4000
    af4c: d0ffffcb     	adrp	x11, 0x4000
    af50: 937e7d08     	sbfiz	x8, x8, #2, #32
    af54: 91001129     	add	x9, x9, #0x4
    af58: 9101314a     	add	x10, x10, #0x4c
    af5c: 9100a16b     	add	x11, x11, #0x28
    af60: b8686929     	ldr	w9, [x9, x8]
    af64: b868694a     	ldr	w10, [x10, x8]
    af68: b8686968     	ldr	w8, [x11, x8]
    af6c: 2a1f03e0     	mov	w0, wzr
    af70: 29002829     	stp	w9, w10, [x1]
    af74: 29012828     	stp	w8, w10, [x1, #0x8]
    af78: d65f03c0     	ret
    af7c: d503245f     	bti	c
    af80: 71005c1f     	cmp	w0, #0x17
    af84: 540000c8     	b.hi	0xaf9c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x704>
    af88: 529218e8     	mov	w8, #0x90c7             // =37063
    af8c: 72a01328     	movk	w8, #0x99, lsl #16
    af90: 1ac02508     	lsr	w8, w8, w0
    af94: 12000100     	and	w0, w8, #0x1
    af98: d65f03c0     	ret
    af9c: 2a1f03e0     	mov	w0, wzr
    afa0: d65f03c0     	ret
    afa4: d503245f     	bti	c
    afa8: b9400008     	ldr	w8, [x0]
    afac: 52800020     	mov	w0, #0x1                // =1
    afb0: 7100251f     	cmp	w8, #0x9
    afb4: 54000060     	b.eq	0xafc0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x728>
    afb8: 7100311f     	cmp	w8, #0xc
    afbc: 54000041     	b.ne	0xafc4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x72c>
    afc0: d65f03c0     	ret
    afc4: 2a1f03e0     	mov	w0, wzr
    afc8: d65f03c0     	ret
    afcc: d503233f     	paciasp
    afd0: fc1e0fe8     	str	d8, [sp, #-0x20]!
    afd4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    afd8: 910043fd     	add	x29, sp, #0x10
    afdc: 1e212000     	fcmp	s0, s1
    afe0: 1e214c02     	fcsel	s2, s0, s1, mi
    afe4: 1e204c20     	fcsel	s0, s1, s0, mi
    afe8: 1e202048     	fcmp	s2, #0.0
    afec: 54000120     	b.eq	0xb010 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x778>
    aff0: 4ea21c41     	mov	v1.16b, v2.16b
    aff4: 4ea21c48     	mov	v8.16b, v2.16b
    aff8: 940002ce     	bl	0xbb30 <fmodf@plt>
    affc: 4ea01c02     	mov	v2.16b, v0.16b
    b000: 1e202008     	fcmp	s0, #0.0
    b004: 4ea81d00     	mov	v0.16b, v8.16b
    b008: 54ffff41     	b.ne	0xaff0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x758>
    b00c: 14000002     	b	0xb014 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x77c>
    b010: 4ea01c08     	mov	v8.16b, v0.16b
    b014: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    b018: 4ea81d00     	mov	v0.16b, v8.16b
    b01c: fc4207e8     	ldr	d8, [sp], #0x20
    b020: d50323bf     	autiasp
    b024: d65f03c0     	ret
    b028: d503233f     	paciasp
    b02c: fc1d0fea     	str	d10, [sp, #-0x30]!
    b030: 6d0123e9     	stp	d9, d8, [sp, #0x10]
    b034: a9027bfd     	stp	x29, x30, [sp, #0x20]
    b038: 910083fd     	add	x29, sp, #0x20
    b03c: 1e212000     	fcmp	s0, s1
    b040: 4ea11c28     	mov	v8.16b, v1.16b
    b044: 1e214c01     	fcsel	s1, s0, s1, mi
    b048: 4ea01c09     	mov	v9.16b, v0.16b
    b04c: 1e204d00     	fcsel	s0, s8, s0, mi
    b050: 1e202028     	fcmp	s1, #0.0
    b054: 54000100     	b.eq	0xb074 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x7dc>
    b058: 4ea11c2a     	mov	v10.16b, v1.16b
    b05c: 940002b5     	bl	0xbb30 <fmodf@plt>
    b060: 4ea01c01     	mov	v1.16b, v0.16b
    b064: 1e202008     	fcmp	s0, #0.0
    b068: 4eaa1d40     	mov	v0.16b, v10.16b
    b06c: 54ffff61     	b.ne	0xb058 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x7c0>
    b070: 14000002     	b	0xb078 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x7e0>
    b074: 4ea01c0a     	mov	v10.16b, v0.16b
    b078: 1e280920     	fmul	s0, s9, s8
    b07c: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    b080: 6d4123e9     	ldp	d9, d8, [sp, #0x10]
    b084: 1e2a1800     	fdiv	s0, s0, s10
    b088: fc4307ea     	ldr	d10, [sp], #0x30
    b08c: d50323bf     	autiasp
    b090: d65f03c0     	ret
    b094: d503233f     	paciasp
    b098: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    b09c: a9014ff4     	stp	x20, x19, [sp, #0x10]
    b0a0: 910003fd     	mov	x29, sp
    b0a4: b9400008     	ldr	w8, [x0]
    b0a8: 37f801e8     	tbnz	w8, #0x1f, 0xb0e4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x84c>
    b0ac: b0000008     	adrp	x8, 0xc000
    b0b0: f9416908     	ldr	x8, [x8, #0x2d0]
    b0b4: aa0003f3     	mov	x19, x0
    b0b8: d2874840     	mov	x0, #0x3a42             // =14914
    b0bc: f2b0a680     	movk	x0, #0x8534, lsl #16
    b0c0: f9400114     	ldr	x20, [x8]
    b0c4: f2c02b40     	movk	x0, #0x15a, lsl #32
    b0c8: f2e8f9c0     	movk	x0, #0x47ce, lsl #48
    b0cc: aa1403e1     	mov	x1, x20
    b0d0: 94000204     	bl	0xb8e0 <__cfi_slowpath@plt>
    b0d4: b9400260     	ldr	w0, [x19]
    b0d8: d63f0280     	blr	x20
    b0dc: 12800008     	mov	w8, #-0x1               // =-1
    b0e0: b9000268     	str	w8, [x19]
    b0e4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    b0e8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    b0ec: d50323bf     	autiasp
    b0f0: d65f03c0     	ret
    b0f4: d503233f     	paciasp
    b0f8: d10103ff     	sub	sp, sp, #0x40
    b0fc: a9027bfd     	stp	x29, x30, [sp, #0x20]
    b100: f9001bf3     	str	x19, [sp, #0x30]
    b104: 910083fd     	add	x29, sp, #0x20
    b108: d53bd053     	mrs	x19, TPIDR_EL0
    b10c: f9401668     	ldr	x8, [x19, #0x28]
    b110: 910023e1     	add	x1, sp, #0x8
    b114: 52800020     	mov	w0, #0x1                // =1
    b118: f81f83a8     	stur	x8, [x29, #-0x8]
    b11c: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    b120: 94000288     	bl	0xbb40 <clock_gettime@plt>
    b124: 6d4083e1     	ldp	d1, d0, [sp, #0x8]
    b128: f9401668     	ldr	x8, [x19, #0x28]
    b12c: f85f83a9     	ldur	x9, [x29, #-0x8]
    b130: eb09011f     	cmp	x8, x9
    b134: 540001c1     	b.ne	0xb16c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x8d4>
    b138: d2d9aca8     	mov	x8, #0xcd6500000000     // =225833675390976
    b13c: f2e839a8     	movk	x8, #0x41cd, lsl #48
    b140: 7e61d821     	ucvtf	d1, d1
    b144: 9e670102     	fmov	d2, x8
    b148: f9401bf3     	ldr	x19, [sp, #0x30]
    b14c: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    b150: 1e620821     	fmul	d1, d1, d2
    b154: 7e61d800     	ucvtf	d0, d0
    b158: 1e602820     	fadd	d0, d1, d0
    b15c: 9e790000     	fcvtzu	x0, d0
    b160: 910103ff     	add	sp, sp, #0x40
    b164: d50323bf     	autiasp
    b168: d65f03c0     	ret
    b16c: 940001e1     	bl	0xb8f0 <__stack_chk_fail@plt>
    b170: d503233f     	paciasp
    b174: d10103ff     	sub	sp, sp, #0x40
    b178: a9017bfd     	stp	x29, x30, [sp, #0x10]
    b17c: a90257f6     	stp	x22, x21, [sp, #0x20]
    b180: a9034ff4     	stp	x20, x19, [sp, #0x30]
    b184: 910043fd     	add	x29, sp, #0x10
    b188: d53bd056     	mrs	x22, TPIDR_EL0
    b18c: f94016c8     	ldr	x8, [x22, #0x28]
    b190: 52800021     	mov	w1, #0x1                // =1
    b194: 52800049     	mov	w9, #0x2                // =2
    b198: 910003e2     	mov	x2, sp
    b19c: 72a80001     	movk	w1, #0x4000, lsl #16
    b1a0: 2a1f03e0     	mov	w0, wzr
    b1a4: f90007e8     	str	x8, [sp, #0x8]
    b1a8: b90003e9     	str	w9, [sp]
    b1ac: 94000269     	bl	0xbb50 <sched_setscheduler@plt>
    b1b0: 340002a0     	cbz	w0, 0xb204 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x96c>
    b1b4: b0000008     	adrp	x8, 0xc000
    b1b8: f9415908     	ldr	x8, [x8, #0x2b0]
    b1bc: f9400113     	ldr	x19, [x8]
    b1c0: 94000268     	bl	0xbb60 <__errno@plt>
    b1c4: f9400275     	ldr	x21, [x19]
    b1c8: b9400014     	ldr	w20, [x0]
    b1cc: d286e3a0     	mov	x0, #0x371d             // =14109
    b1d0: f2ac3560     	movk	x0, #0x61ab, lsl #16
    b1d4: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    b1d8: f2e12cc0     	movk	x0, #0x966, lsl #48
    b1dc: aa1503e1     	mov	x1, x21
    b1e0: 940001c0     	bl	0xb8e0 <__cfi_slowpath@plt>
    b1e4: f94006a8     	ldr	x8, [x21, #0x8]
    b1e8: 90ffffc1     	adrp	x1, 0x3000
    b1ec: 90ffffc2     	adrp	x2, 0x3000
    b1f0: 912ba421     	add	x1, x1, #0xae9
    b1f4: 91320842     	add	x2, x2, #0xc82
    b1f8: aa1303e0     	mov	x0, x19
    b1fc: 2a1403e3     	mov	w3, w20
    b200: d63f0100     	blr	x8
    b204: f94016c8     	ldr	x8, [x22, #0x28]
    b208: f94007e9     	ldr	x9, [sp, #0x8]
    b20c: eb09011f     	cmp	x8, x9
    b210: 540000e1     	b.ne	0xb22c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x994>
    b214: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    b218: a94257f6     	ldp	x22, x21, [sp, #0x20]
    b21c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    b220: 910103ff     	add	sp, sp, #0x40
    b224: d50323bf     	autiasp
    b228: d65f03c0     	ret
    b22c: 940001b1     	bl	0xb8f0 <__stack_chk_fail@plt>
    b230: d503233f     	paciasp
    b234: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    b238: 910003fd     	mov	x29, sp
    b23c: b9400088     	ldr	w8, [x4]
    b240: b9400069     	ldr	w9, [x3]
    b244: 6b090108     	subs	w8, w8, w9
    b248: 54000406     	b.vs	0xb2c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa30>
    b24c: 6b080008     	subs	w8, w0, w8
    b250: 540003c6     	b.vs	0xb2c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa30>
    b254: 13017d0a     	asr	w10, w8, #1
    b258: 6b0a0129     	subs	w9, w9, w10
    b25c: 54000366     	b.vs	0xb2c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa30>
    b260: b9000069     	str	w9, [x3]
    b264: b9400089     	ldr	w9, [x4]
    b268: 2b0a0129     	adds	w9, w9, w10
    b26c: 54000166     	b.vs	0xb298 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa00>
    b270: 12000108     	and	w8, w8, #0x1
    b274: 2b080128     	adds	w8, w9, w8
    b278: 54000106     	b.vs	0xb298 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa00>
    b27c: b9000088     	str	w8, [x4]
    b280: b9400069     	ldr	w9, [x3]
    b284: 6b01013f     	cmp	w9, w1
    b288: 540000ca     	b.ge	0xb2a0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa08>
    b28c: 2b000028     	adds	w8, w1, w0
    b290: b9000061     	str	w1, [x3]
    b294: 54000127     	b.vc	0xb2b8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa20>
    b298: 2a1f03e0     	mov	w0, wzr
    b29c: 9400018d     	bl	0xb8d0 <abort@plt>
    b2a0: 6b02011f     	cmp	w8, w2
    b2a4: 540000cd     	b.le	0xb2bc <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa24>
    b2a8: 6b000048     	subs	w8, w2, w0
    b2ac: b9000082     	str	w2, [x4]
    b2b0: 540000c6     	b.vs	0xb2c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa30>
    b2b4: aa0303e4     	mov	x4, x3
    b2b8: b9000088     	str	w8, [x4]
    b2bc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    b2c0: d50323bf     	autiasp
    b2c4: d65f03c0     	ret
    b2c8: 528002a0     	mov	w0, #0x15               // =21
    b2cc: 94000181     	bl	0xb8d0 <abort@plt>
    b2d0: d503233f     	paciasp
    b2d4: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    b2d8: f9000bf7     	str	x23, [sp, #0x10]
    b2dc: a90257f6     	stp	x22, x21, [sp, #0x20]
    b2e0: a9034ff4     	stp	x20, x19, [sp, #0x30]
    b2e4: 910003fd     	mov	x29, sp
    b2e8: aa0103f4     	mov	x20, x1
    b2ec: 7100607f     	cmp	w3, #0x18
    b2f0: aa0003f3     	mov	x19, x0
    b2f4: 540000e8     	b.hi	0xb310 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa78>
    b2f8: 52800028     	mov	w8, #0x1                // =1
    b2fc: 528e0009     	mov	w9, #0x7000             // =28672
    b300: 1ac32108     	lsl	w8, w8, w3
    b304: 72a03009     	movk	w9, #0x180, lsl #16
    b308: 6a09011f     	tst	w8, w9
    b30c: 54000121     	b.ne	0xb330 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa98>
    b310: 51081c68     	sub	w8, w3, #0x207
    b314: 7100111f     	cmp	w8, #0x4
    b318: 54001588     	b.hi	0xb5c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd30>
    b31c: 52800029     	mov	w9, #0x1                // =1
    b320: 1ac82128     	lsl	w8, w9, w8
    b324: 52800329     	mov	w9, #0x19               // =25
    b328: 6a09011f     	tst	w8, w9
    b32c: 540014e0     	b.eq	0xb5c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd30>
    b330: 2d410660     	ldp	s0, s1, [x19, #0x8]
    b334: 2d400a63     	ldp	s3, s2, [x19]
    b338: 1e233804     	fsub	s4, s0, s3
    b33c: 1e223825     	fsub	s5, s1, s2
    b340: 1e390088     	fcvtzu	w8, s4
    b344: 1e3900a9     	fcvtzu	w9, s5
    b348: 9ba97d0a     	umull	x10, w8, w9
    b34c: eb4a83ff     	cmp	xzr, x10, lsr #32
    b350: 54001501     	b.ne	0xb5f0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd58>
    b354: 1ac2094b     	udiv	w11, w10, w2
    b358: 1b02a96a     	msub	w10, w11, w2, w10
    b35c: 3400136a     	cbz	w10, 0xb5c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd30>
    b360: bd400286     	ldr	s6, [x20]
    b364: 1e262060     	fcmp	s3, s6
    b368: 54000141     	b.ne	0xb390 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xaf8>
    b36c: bd400684     	ldr	s4, [x20, #0x4]
    b370: 1e242040     	fcmp	s2, s4
    b374: 540000e1     	b.ne	0xb390 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xaf8>
    b378: bd400a84     	ldr	s4, [x20, #0x8]
    b37c: 1e242000     	fcmp	s0, s4
    b380: 54000081     	b.ne	0xb390 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xaf8>
    b384: bd400e84     	ldr	s4, [x20, #0xc]
    b388: 1e242020     	fcmp	s1, s4
    b38c: 540011e0     	b.eq	0xb5c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd30>
    b390: 1ac2090a     	udiv	w10, w8, w2
    b394: 1b02a14a     	msub	w10, w10, w2, w8
    b398: 6b0a004a     	subs	w10, w2, w10
    b39c: 54001223     	b.lo	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b3a0: 1ac2092b     	udiv	w11, w9, w2
    b3a4: 1b02a56b     	msub	w11, w11, w2, w9
    b3a8: 6b0b004b     	subs	w11, w2, w11
    b3ac: 540011a3     	b.lo	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b3b0: 2b0a0115     	adds	w21, w8, w10
    b3b4: 540011a2     	b.hs	0xb5e8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd50>
    b3b8: 2b0b0136     	adds	w22, w9, w11
    b3bc: 54001162     	b.hs	0xb5e8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd50>
    b3c0: 2d411285     	ldp	s5, s4, [x20, #0x8]
    b3c4: bd400687     	ldr	s7, [x20, #0x4]
    b3c8: 1e2638a6     	fsub	s6, s5, s6
    b3cc: 1e3900cc     	fcvtzu	w12, s6
    b3d0: 1e273886     	fsub	s6, s4, s7
    b3d4: 6b0c02bf     	cmp	w21, w12
    b3d8: 1e3900cc     	fcvtzu	w12, s6
    b3dc: 540000c9     	b.ls	0xb3f4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xb5c>
    b3e0: 6b0c02df     	cmp	w22, w12
    b3e4: 540001c9     	b.ls	0xb41c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xb84>
    b3e8: 3dc00280     	ldr	q0, [x20]
    b3ec: 3d800260     	str	q0, [x19]
    b3f0: 14000076     	b	0xb5c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd30>
    b3f4: 6b0c02df     	cmp	w22, w12
    b3f8: 54000708     	b.hi	0xb4d8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xc40>
    b3fc: 9ba97d49     	umull	x9, w10, w9
    b400: eb4983ff     	cmp	xzr, x9, lsr #32
    b404: 54000f61     	b.ne	0xb5f0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd58>
    b408: 9ba87d68     	umull	x8, w11, w8
    b40c: eb4883ff     	cmp	xzr, x8, lsr #32
    b410: 54000f01     	b.ne	0xb5f0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd58>
    b414: 6b08013f     	cmp	w9, w8
    b418: 54000609     	b.ls	0xb4d8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xc40>
    b41c: b0000008     	adrp	x8, 0xc000
    b420: f9415d08     	ldr	x8, [x8, #0x2b8]
    b424: 39400108     	ldrb	w8, [x8]
    b428: 360002c8     	tbz	w8, #0x0, 0xb480 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xbe8>
    b42c: b0000008     	adrp	x8, 0xc000
    b430: f9415908     	ldr	x8, [x8, #0x2b0]
    b434: d286e3a0     	mov	x0, #0x371d             // =14109
    b438: f2ac3560     	movk	x0, #0x61ab, lsl #16
    b43c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    b440: f9400115     	ldr	x21, [x8]
    b444: f2e12cc0     	movk	x0, #0x966, lsl #48
    b448: f94002b7     	ldr	x23, [x21]
    b44c: aa1703e1     	mov	x1, x23
    b450: 94000124     	bl	0xb8e0 <__cfi_slowpath@plt>
    b454: f94012e8     	ldr	x8, [x23, #0x20]
    b458: 90ffffc1     	adrp	x1, 0x3000
    b45c: 90ffffc2     	adrp	x2, 0x3000
    b460: 9127a421     	add	x1, x1, #0x9e9
    b464: 9123ac42     	add	x2, x2, #0x8eb
    b468: aa1503e0     	mov	x0, x21
    b46c: 2a1603e3     	mov	w3, w22
    b470: d63f0100     	blr	x8
    b474: bd400662     	ldr	s2, [x19, #0x4]
    b478: bd400e61     	ldr	s1, [x19, #0xc]
    b47c: bd400e84     	ldr	s4, [x20, #0xc]
    b480: 1e380048     	fcvtzs	w8, s2
    b484: 1e380029     	fcvtzs	w9, s1
    b488: 6b08012a     	subs	w10, w9, w8
    b48c: 54000aa6     	b.vs	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b490: 6b0a02ca     	subs	w10, w22, w10
    b494: 54000a66     	b.vs	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b498: 13017d4b     	asr	w11, w10, #1
    b49c: 6b0b0108     	subs	w8, w8, w11
    b4a0: 54000a06     	b.vs	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b4a4: 2b0b0129     	adds	w9, w9, w11
    b4a8: 54000a06     	b.vs	0xb5e8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd50>
    b4ac: 1200014a     	and	w10, w10, #0x1
    b4b0: 2b0a0129     	adds	w9, w9, w10
    b4b4: 540009a6     	b.vs	0xb5e8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd50>
    b4b8: 37f806e8     	tbnz	w8, #0x1f, 0xb594 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xcfc>
    b4bc: 1e38008a     	fcvtzs	w10, s4
    b4c0: 6b0a013f     	cmp	w9, w10
    b4c4: 540006cd     	b.le	0xb59c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd04>
    b4c8: 6b160148     	subs	w8, w10, w22
    b4cc: 540008a6     	b.vs	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b4d0: 2a0a03e9     	mov	w9, w10
    b4d4: 14000032     	b	0xb59c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd04>
    b4d8: b0000008     	adrp	x8, 0xc000
    b4dc: f9415d08     	ldr	x8, [x8, #0x2b8]
    b4e0: 39400108     	ldrb	w8, [x8]
    b4e4: 360002c8     	tbz	w8, #0x0, 0xb53c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xca4>
    b4e8: b0000008     	adrp	x8, 0xc000
    b4ec: f9415908     	ldr	x8, [x8, #0x2b0]
    b4f0: d286e3a0     	mov	x0, #0x371d             // =14109
    b4f4: f2ac3560     	movk	x0, #0x61ab, lsl #16
    b4f8: f2d19f20     	movk	x0, #0x8cf9, lsl #32
    b4fc: f9400116     	ldr	x22, [x8]
    b500: f2e12cc0     	movk	x0, #0x966, lsl #48
    b504: f94002d7     	ldr	x23, [x22]
    b508: aa1703e1     	mov	x1, x23
    b50c: 940000f5     	bl	0xb8e0 <__cfi_slowpath@plt>
    b510: f94012e8     	ldr	x8, [x23, #0x20]
    b514: 90ffffc1     	adrp	x1, 0x3000
    b518: 90ffffc2     	adrp	x2, 0x3000
    b51c: 913e8821     	add	x1, x1, #0xfa2
    b520: 9123ac42     	add	x2, x2, #0x8eb
    b524: aa1603e0     	mov	x0, x22
    b528: 2a1503e3     	mov	w3, w21
    b52c: d63f0100     	blr	x8
    b530: bd400263     	ldr	s3, [x19]
    b534: bd400a60     	ldr	s0, [x19, #0x8]
    b538: bd400a85     	ldr	s5, [x20, #0x8]
    b53c: 1e380068     	fcvtzs	w8, s3
    b540: 1e380009     	fcvtzs	w9, s0
    b544: 6b08012a     	subs	w10, w9, w8
    b548: 540004c6     	b.vs	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b54c: 6b0a02aa     	subs	w10, w21, w10
    b550: 54000486     	b.vs	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b554: 13017d4b     	asr	w11, w10, #1
    b558: 6b0b0108     	subs	w8, w8, w11
    b55c: 54000426     	b.vs	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b560: 2b0b0129     	adds	w9, w9, w11
    b564: 54000426     	b.vs	0xb5e8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd50>
    b568: 1200014a     	and	w10, w10, #0x1
    b56c: 2b0a0129     	adds	w9, w9, w10
    b570: 540003c6     	b.vs	0xb5e8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd50>
    b574: 37f801e8     	tbnz	w8, #0x1f, 0xb5b0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd18>
    b578: 1e3800aa     	fcvtzs	w10, s5
    b57c: 6b0a013f     	cmp	w9, w10
    b580: 540001cd     	b.le	0xb5b8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd20>
    b584: 6b150148     	subs	w8, w10, w21
    b588: 540002c6     	b.vs	0xb5e0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd48>
    b58c: 2a0a03e9     	mov	w9, w10
    b590: 1400000a     	b	0xb5b8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd20>
    b594: 2a1f03e8     	mov	w8, wzr
    b598: 2a1603e9     	mov	w9, w22
    b59c: 1e220100     	scvtf	s0, w8
    b5a0: 1e220121     	scvtf	s1, w9
    b5a4: bd000660     	str	s0, [x19, #0x4]
    b5a8: bd000e61     	str	s1, [x19, #0xc]
    b5ac: 14000007     	b	0xb5c8 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xd30>
    b5b0: 2a1f03e8     	mov	w8, wzr
    b5b4: 2a1503e9     	mov	w9, w21
    b5b8: 1e220100     	scvtf	s0, w8
    b5bc: 1e220121     	scvtf	s1, w9
    b5c0: bd000260     	str	s0, [x19]
    b5c4: bd000a61     	str	s1, [x19, #0x8]
    b5c8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    b5cc: a94257f6     	ldp	x22, x21, [sp, #0x20]
    b5d0: f9400bf7     	ldr	x23, [sp, #0x10]
    b5d4: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    b5d8: d50323bf     	autiasp
    b5dc: d65f03c0     	ret
    b5e0: 528002a0     	mov	w0, #0x15               // =21
    b5e4: 940000bb     	bl	0xb8d0 <abort@plt>
    b5e8: 2a1f03e0     	mov	w0, wzr
    b5ec: 940000b9     	bl	0xb8d0 <abort@plt>
    b5f0: 52800180     	mov	w0, #0xc                // =12
    b5f4: 940000b7     	bl	0xb8d0 <abort@plt>

000000000000b5f8 <sdm::Debug::GetExternalResolution(char*)>:
    b5f8: d503245f     	bti	c
    b5fc: 17ffebcd     	b	0x6530 <.text+0x530>

000000000000b600 <sdm::Debug::GetIdleTimeoutMs(unsigned int*, unsigned int*)>:
    b600: d503245f     	bti	c
    b604: 17ffebe9     	b	0x65a8 <.text+0x5a8>

000000000000b608 <sdm::Debug::GetMaxPipesPerMixer(sdm::DisplayType)>:
    b608: d503245f     	bti	c
    b60c: 17ffec9c     	b	0x687c <.text+0x87c>

000000000000b610 <sdm::Debug::GetWindowRect(bool, float*, float*, float*, float*)>:
    b610: d503245f     	bti	c
    b614: 17ffeee0     	b	0x7194 <.text+0x1194>

000000000000b618 <sdm::Debug::GetMixerResolution(unsigned int*, unsigned int*)>:
    b618: d503245f     	bti	c
    b61c: 17ffee6e     	b	0x6fd4 <.text+0xfd4>

000000000000b620 <sdm::Debug::GetReducedConfig(unsigned int*, unsigned int*)>:
    b620: d503245f     	bti	c
    b624: 17ffef95     	b	0x7478 <.text+0x1478>

000000000000b628 <sdm::Debug::GetSimulationFlag()>:
    b628: d503245f     	bti	c
    b62c: 17ffeb9b     	b	0x6498 <.text+0x498>

000000000000b630 <sdm::Debug::GetMaxUpscale()>:
    b630: d503245f     	bti	c
    b634: 17ffecda     	b	0x699c <.text+0x99c>

000000000000b638 <sdm::Debug::GetSecondaryMaxFetchLayers()>:
    b638: d503245f     	bti	c
    b63c: 17ffefe2     	b	0x75c4 <.text+0x15c4>

000000000000b640 <sdm::Debug::GetProperty(char const*, char*)>:
    b640: d503245f     	bti	c
    b644: 17fff009     	b	0x7668 <.text+0x1668>

000000000000b648 <sdm::Debug::GetProperty(char const*, int*)>:
    b648: d503245f     	bti	c
    b64c: 17fff025     	b	0x76e0 <.text+0x16e0>

000000000000b650 <sdm::Debug::IsRotatorDownScaleDisabled()>:
    b650: d503245f     	bti	c
    b654: 17ffec12     	b	0x669c <.text+0x69c>

000000000000b658 <sdm::Debug::IsRotatorEnabledForUi()>:
    b658: d503245f     	bti	c
    b65c: 17ffec38     	b	0x673c <.text+0x73c>

000000000000b660 <sdm::Debug::IsDecimationDisabled()>:
    b660: d503245f     	bti	c
    b664: 17ffec5e     	b	0x67dc <.text+0x7dc>

000000000000b668 <sdm::Debug::IsVideoModeEnabled()>:
    b668: d503245f     	bti	c
    b66c: 17ffecf2     	b	0x6a34 <.text+0xa34>

000000000000b670 <sdm::Debug::IsRotatorUbwcDisabled()>:
    b670: d503245f     	bti	c
    b674: 17ffed18     	b	0x6ad4 <.text+0xad4>

000000000000b678 <sdm::Debug::IsRotatorSplitDisabled()>:
    b678: d503245f     	bti	c
    b67c: 17ffed3e     	b	0x6b74 <.text+0xb74>

000000000000b680 <sdm::Debug::IsScalarDisabled()>:
    b680: d503245f     	bti	c
    b684: 17ffed64     	b	0x6c14 <.text+0xc14>

000000000000b688 <sdm::Debug::IsUbwcTiledFrameBuffer()>:
    b688: d503245f     	bti	c
    b68c: 17ffed8a     	b	0x6cb4 <.text+0xcb4>

000000000000b690 <sdm::Debug::IsAVRDisabled()>:
    b690: d503245f     	bti	c
    b694: 17ffedb0     	b	0x6d54 <.text+0xd54>

000000000000b698 <sdm::Debug::IsExtAnimDisabled()>:
    b698: d503245f     	bti	c
    b69c: 17ffedd6     	b	0x6df4 <.text+0xdf4>

000000000000b6a0 <sdm::Debug::IsPartialSplitDisabled()>:
    b6a0: d503245f     	bti	c
    b6a4: 17ffedfc     	b	0x6e94 <.text+0xe94>

000000000000b6a8 <sdm::Debug::IsSrcSplitPreferred()>:
    b6a8: d503245f     	bti	c
    b6ac: 17ffee22     	b	0x6f34 <.text+0xf34>

000000000000b6b0 <sdm::Debug::GetPropertyDisableInlineMode()>:
    b6b0: d503245f     	bti	c
    b6b4: 17fff029     	b	0x7758 <.text+0x1758>

000000000000b6b8 <sdm::Debug::GetPropertyDisableOfflineMode()>:
    b6b8: d503245f     	bti	c
    b6bc: 17fff054     	b	0x780c <.text+0x180c>

000000000000b6c0 <sdm::IsValid(sdm::LayerRect const&)>:
    b6c0: d503245f     	bti	c
    b6c4: 17fff4a5     	b	0x8958 <__cfi_check+0x958>

000000000000b6c8 <sdm::LogI(sdm::DebugTag, char const*, sdm::LayerRect const&)>:
    b6c8: d503245f     	bti	c
    b6cc: 17fff4c1     	b	0x89d0 <__cfi_check+0x9d0>

000000000000b6d0 <sdm::Log(sdm::DebugTag, char const*, sdm::LayerRect const&)>:
    b6d0: d503245f     	bti	c
    b6d4: 17fff4f5     	b	0x8aa8 <__cfi_check+0xaa8>

000000000000b6d8 <sdm::Normalize(unsigned int const&, unsigned int const&, sdm::LayerRect*)>:
    b6d8: d503245f     	bti	c
    b6dc: 17fff529     	b	0x8b80 <__cfi_check+0xb80>

000000000000b6e0 <sdm::Reposition(sdm::LayerRect const&, int const&, int const&)>:
    b6e0: d503245f     	bti	c
    b6e4: 17fff586     	b	0x8cfc <__cfi_check+0xcfc>

000000000000b6e8 <sdm::IsCongruent(sdm::LayerRect const&, sdm::LayerRect const&)>:
    b6e8: d503245f     	bti	c
    b6ec: 17fff4a5     	b	0x8980 <__cfi_check+0x980>

000000000000b6f0 <sdm::Contains(sdm::LayerRect const&, sdm::LayerRect const&)>:
    b6f0: d503245f     	bti	c
    b6f4: 17fff59c     	b	0x8d64 <__cfi_check+0xd64>

000000000000b6f8 <sdm::Subtract(sdm::LayerRect const&, sdm::LayerRect const&, sdm::LayerRect*)>:
    b6f8: d503245f     	bti	c
    b6fc: 17fff5ba     	b	0x8de4 <__cfi_check+0xde4>

000000000000b700 <sdm::Intersection(sdm::LayerRect const&, sdm::LayerRect const&)>:
    b700: d503245f     	bti	c
    b704: 17fff554     	b	0x8c54 <__cfi_check+0xc54>

000000000000b708 <sdm::Subtract(sdm::LayerRect const&, sdm::LayerRect const&)>:
    b708: d503245f     	bti	c
    b70c: 17fff5e6     	b	0x8ea4 <__cfi_check+0xea4>

000000000000b710 <sdm::Union(sdm::LayerRect const&, sdm::LayerRect const&)>:
    b710: d503245f     	bti	c
    b714: 17fff60a     	b	0x8f3c <__cfi_check+0xf3c>

000000000000b718 <sdm::SplitLeftRight(sdm::LayerRect const&, unsigned int, unsigned int, bool, sdm::LayerRect*)>:
    b718: d503245f     	bti	c
    b71c: 17fff62d     	b	0x8fd0 <__cfi_check+0xfd0>

000000000000b720 <sdm::SplitTopBottom(sdm::LayerRect const&, unsigned int, unsigned int, bool, sdm::LayerRect*)>:
    b720: d503245f     	bti	c
    b724: 17fff6dc     	b	0x9294 <__cfi_check+0x1294>

000000000000b728 <sdm::MapRect(sdm::LayerRect const&, sdm::LayerRect const&, sdm::LayerRect const&, sdm::LayerRect*)>:
    b728: d503245f     	bti	c
    b72c: 17fff78b     	b	0x9558 <__cfi_check+0x1558>

000000000000b730 <sdm::TransformHV(sdm::LayerRect const&, sdm::LayerRect const&, sdm::LayerTransform const&, sdm::LayerRect*)>:
    b730: d503245f     	bti	c
    b734: 17fff7de     	b	0x96ac <__cfi_check+0x16ac>

000000000000b738 <sdm::GetOrientation(sdm::LayerRect const&)>:
    b738: d503245f     	bti	c
    b73c: 17fff802     	b	0x9744 <__cfi_check+0x1744>

000000000000b740 <sdm::GetCropAndDestination(sdm::LayerRect const&, sdm::LayerRect const&, bool, float*, float*, float*, float*)>:
    b740: d503245f     	bti	c
    b744: 17fff80c     	b	0x9774 <__cfi_check+0x1774>

000000000000b748 <sdm::GetScaleFactor(sdm::LayerRect const&, sdm::LayerRect const&, bool, float*, float*)>:
    b748: d503245f     	bti	c
    b74c: 17fff872     	b	0x9914 <__cfi_check+0x1914>

000000000000b750 <sdm::PthreadCancel(long)>:
    b750: d503245f     	bti	c
    b754: 17fff899     	b	0x99b8 <__cfi_check+0x19b8>

000000000000b758 <sdm::Sys::getline_(std::__1::basic_fstream<char, std::__1::char_traits<char>>&, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>&)>:
    b758: d503245f     	bti	c
    b75c: 17fff89a     	b	0x99c4 <__cfi_check+0x19c4>

000000000000b760 <std::__1::basic_istream<char, std::__1::char_traits<char>>& std::__1::getline<char, std::__1::char_traits<char>, std::__1::allocator<char>>(std::__1::basic_istream<char, std::__1::char_traits<char>>&, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>&, char)>:
    b760: d503245f     	bti	c
    b764: 17fff8c9     	b	0x9a88 <__cfi_check+0x1a88>

000000000000b768 <sdm::Fence::Set(sdm::BufferSyncHandler*)>:
    b768: d503245f     	bti	c
    b76c: 17fff9a0     	b	0x9dec <sdm::Fence::~Fence()+0x48>

000000000000b770 <sdm::Fence::Create(int, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&)>:
    b770: d503245f     	bti	c
    b774: 17fff9a3     	b	0x9e00 <sdm::Fence::~Fence()+0x5c>

000000000000b778 <sdm::Fence::Merge(std::__1::shared_ptr<sdm::Fence> const&, std::__1::shared_ptr<sdm::Fence> const&)>:
    b778: d503245f     	bti	c
    b77c: 17fff9ef     	b	0x9f38 <sdm::Fence::~Fence()+0x194>

000000000000b780 <sdm::Fence::Merge(std::__1::vector<std::__1::shared_ptr<sdm::Fence>, std::__1::allocator<std::__1::shared_ptr<sdm::Fence>>> const&, bool)>:
    b780: d503245f     	bti	c
    b784: 17fffa8c     	b	0xa1b4 <sdm::Fence::~Fence()+0x410>

000000000000b788 <sdm::Fence::Wait(std::__1::shared_ptr<sdm::Fence> const&, int)>:
    b788: d503245f     	bti	c
    b78c: 17fffaeb     	b	0xa338 <sdm::Fence::~Fence()+0x594>

000000000000b790 <sdm::Fence::Dup(std::__1::shared_ptr<sdm::Fence> const&)>:
    b790: d503245f     	bti	c
    b794: 17fff9db     	b	0x9f00 <sdm::Fence::~Fence()+0x15c>

000000000000b798 <sdm::Fence::Get(std::__1::shared_ptr<sdm::Fence> const&)>:
    b798: d503245f     	bti	c
    b79c: 17fff9e0     	b	0x9f1c <sdm::Fence::~Fence()+0x178>

000000000000b7a0 <sdm::Fence::Wait(std::__1::shared_ptr<sdm::Fence> const&)>:
    b7a0: d503245f     	bti	c
    b7a4: 17fffb03     	b	0xa3b0 <sdm::Fence::~Fence()+0x60c>

000000000000b7a8 <sdm::Fence::GetStatus(std::__1::shared_ptr<sdm::Fence> const&)>:
    b7a8: d503245f     	bti	c
    b7ac: 17fffb1e     	b	0xa424 <sdm::Fence::~Fence()+0x680>

000000000000b7b0 <sdm::Fence::GetStr(std::__1::shared_ptr<sdm::Fence> const&)>:
    b7b0: d503245f     	bti	c
    b7b4: 17fffb3c     	b	0xa4a4 <sdm::Fence::~Fence()+0x700>

000000000000b7b8 <sdm::Fence::Dump(std::__1::basic_ostringstream<char, std::__1::char_traits<char>, std::__1::allocator<char>>*)>:
    b7b8: d503245f     	bti	c
    b7bc: 17fffb41     	b	0xa4c0 <sdm::Fence::~Fence()+0x71c>

000000000000b7c0 <std::__1::basic_ostream<char, std::__1::char_traits<char>>& std::__1::__put_character_sequence<char, std::__1::char_traits<char>>(std::__1::basic_ostream<char, std::__1::char_traits<char>>&, char const*, unsigned long)>:
    b7c0: d503245f     	bti	c
    b7c4: 17fffb50     	b	0xa504 <sdm::Fence::~Fence()+0x760>

000000000000b7c8 <sdm::IsRgbFormat(sdm::LayerBufferFormat const&)>:
    b7c8: d503245f     	bti	c
    b7cc: 17fffc9e     	b	0xaa44 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x1ac>

000000000000b7d0 <sdm::GetFormatString(sdm::LayerBufferFormat const&)>:
    b7d0: d503245f     	bti	c
    b7d4: 17fffca1     	b	0xaa58 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x1c0>

000000000000b7d8 <sdm::GetBufferLayout(sdm::LayerBufferFormat)>:
    b7d8: d503245f     	bti	c
    b7dc: 17fffd72     	b	0xada4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x50c>

000000000000b7e0 <sdm::GetBufferFormatBpp(sdm::LayerBufferFormat)>:
    b7e0: d503245f     	bti	c
    b7e4: 17fffd8f     	b	0xae20 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x588>

000000000000b7e8 <sdm::GetCwbAlignmentFactor(sdm::LayerBufferFormat)>:
    b7e8: d503245f     	bti	c
    b7ec: 17fffdb4     	b	0xaebc <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x624>

000000000000b7f0 <sdm::GetBufferFormatTileSize(sdm::LayerBufferFormat, sdm::FormatTileSize*)>:
    b7f0: d503245f     	bti	c
    b7f4: 17fffdcb     	b	0xaf20 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x688>

000000000000b7f8 <sdm::IsUBWCFormat(sdm::LayerBufferFormat)>:
    b7f8: d503245f     	bti	c
    b7fc: 17fffc71     	b	0xa9c0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x128>

000000000000b800 <sdm::Is10BitFormat(sdm::LayerBufferFormat)>:
    b800: d503245f     	bti	c
    b804: 17fffc84     	b	0xaa14 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x17c>

000000000000b808 <sdm::HasAlphaChannel(sdm::LayerBufferFormat)>:
    b808: d503245f     	bti	c
    b80c: 17fffddc     	b	0xaf7c <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x6e4>

000000000000b810 <sdm::IsWideColor(ColorPrimaries const&)>:
    b810: d503245f     	bti	c
    b814: 17fffde4     	b	0xafa4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x70c>

000000000000b818 <sdm::gcd(float, float)>:
    b818: d503245f     	bti	c
    b81c: 17fffdec     	b	0xafcc <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x734>

000000000000b820 <sdm::lcm(float, float)>:
    b820: d503245f     	bti	c
    b824: 17fffe01     	b	0xb028 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x790>

000000000000b828 <sdm::CloseFd(int*)>:
    b828: d503245f     	bti	c
    b82c: 17fffe1a     	b	0xb094 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x7fc>

000000000000b830 <sdm::GetSystemTimeInNs()>:
    b830: d503245f     	bti	c
    b834: 17fffe30     	b	0xb0f4 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x85c>

000000000000b838 <sdm::SetRealTimePriority()>:
    b838: d503245f     	bti	c
    b83c: 17fffe4d     	b	0xb170 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x8d8>

000000000000b840 <sdm::AdjustSize(int, int, int, int*, int*)>:
    b840: d503245f     	bti	c
    b844: 17fffe7b     	b	0xb230 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0x998>

000000000000b848 <sdm::ApplyCwbRoiRestrictions(sdm::LayerRect&, sdm::LayerRect const&, int, sdm::LayerBufferFormat)>:
    b848: d503245f     	bti	c
    b84c: 17fffea1     	b	0xb2d0 <void std::__1::vector<int, std::__1::allocator<int>>::__push_back_slow_path<int const&>(int const&)+0xa38>

Disassembly of section .plt:

000000000000b850 <.plt>:
    b850: d503245f     	bti	c
    b854: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    b858: b0000010     	adrp	x16, 0xc000
    b85c: f9417611     	ldr	x17, [x16, #0x2e8]
    b860: 910ba210     	add	x16, x16, #0x2e8
    b864: d61f0220     	br	x17
    b868: d503201f     	nop
    b86c: d503201f     	nop

000000000000b870 <__cxa_finalize@plt>:
    b870: b0000010     	adrp	x16, 0xc000
    b874: f9417a11     	ldr	x17, [x16, #0x2f0]
    b878: 910bc210     	add	x16, x16, #0x2f0
    b87c: d61f0220     	br	x17

000000000000b880 <__cxa_atexit@plt>:
    b880: b0000010     	adrp	x16, 0xc000
    b884: f9417e11     	ldr	x17, [x16, #0x2f8]
    b888: 910be210     	add	x16, x16, #0x2f8
    b88c: d61f0220     	br	x17

000000000000b890 <strlen@plt>:
    b890: b0000010     	adrp	x16, 0xc000
    b894: f9418211     	ldr	x17, [x16, #0x300]
    b898: 910c0210     	add	x16, x16, #0x300
    b89c: d61f0220     	br	x17

000000000000b8a0 <_Znwm@plt>:
    b8a0: b0000010     	adrp	x16, 0xc000
    b8a4: f9418611     	ldr	x17, [x16, #0x308]
    b8a8: 910c2210     	add	x16, x16, #0x308
    b8ac: d61f0220     	br	x17

000000000000b8b0 <memcpy@plt>:
    b8b0: b0000010     	adrp	x16, 0xc000
    b8b4: f9418a11     	ldr	x17, [x16, #0x310]
    b8b8: 910c4210     	add	x16, x16, #0x310
    b8bc: d61f0220     	br	x17

000000000000b8c0 <_ZNKSt3__121__basic_string_commonILb1EE20__throw_length_errorEv@plt>:
    b8c0: b0000010     	adrp	x16, 0xc000
    b8c4: f9418e11     	ldr	x17, [x16, #0x318]
    b8c8: 910c6210     	add	x16, x16, #0x318
    b8cc: d61f0220     	br	x17

000000000000b8d0 <abort@plt>:
    b8d0: b0000010     	adrp	x16, 0xc000
    b8d4: f9419211     	ldr	x17, [x16, #0x320]
    b8d8: 910c8210     	add	x16, x16, #0x320
    b8dc: d61f0220     	br	x17

000000000000b8e0 <__cfi_slowpath@plt>:
    b8e0: b0000010     	adrp	x16, 0xc000
    b8e4: f9419611     	ldr	x17, [x16, #0x328]
    b8e8: 910ca210     	add	x16, x16, #0x328
    b8ec: d61f0220     	br	x17

000000000000b8f0 <__stack_chk_fail@plt>:
    b8f0: b0000010     	adrp	x16, 0xc000
    b8f4: f9419a11     	ldr	x17, [x16, #0x330]
    b8f8: 910cc210     	add	x16, x16, #0x330
    b8fc: d61f0220     	br	x17

000000000000b900 <sscanf@plt>:
    b900: b0000010     	adrp	x16, 0xc000
    b904: f9419e11     	ldr	x17, [x16, #0x338]
    b908: 910ce210     	add	x16, x16, #0x338
    b90c: d61f0220     	br	x17

000000000000b910 <_ZNSt3__14stofERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPm@plt>:
    b910: b0000010     	adrp	x16, 0xc000
    b914: f941a211     	ldr	x17, [x16, #0x340]
    b918: 910d0210     	add	x16, x16, #0x340
    b91c: d61f0220     	br	x17

000000000000b920 <_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE4findEcm@plt>:
    b920: b0000010     	adrp	x16, 0xc000
    b924: f941a611     	ldr	x17, [x16, #0x348]
    b928: 910d2210     	add	x16, x16, #0x348
    b92c: d61f0220     	br	x17

000000000000b930 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_mmRKS4_@plt>:
    b930: b0000010     	adrp	x16, 0xc000
    b934: f941aa11     	ldr	x17, [x16, #0x350]
    b938: 910d4210     	add	x16, x16, #0x350
    b93c: d61f0220     	br	x17

000000000000b940 <_ZdlPv@plt>:
    b940: b0000010     	adrp	x16, 0xc000
    b944: f941ae11     	ldr	x17, [x16, #0x358]
    b948: 910d6210     	add	x16, x16, #0x358
    b94c: d61f0220     	br	x17

000000000000b950 <_ZNSt3__14stoiERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPmi@plt>:
    b950: b0000010     	adrp	x16, 0xc000
    b954: f941b211     	ldr	x17, [x16, #0x360]
    b958: 910d8210     	add	x16, x16, #0x360
    b95c: d61f0220     	br	x17

000000000000b960 <atoi@plt>:
    b960: b0000010     	adrp	x16, 0xc000
    b964: f941b611     	ldr	x17, [x16, #0x368]
    b968: 910da210     	add	x16, x16, #0x368
    b96c: d61f0220     	br	x17

000000000000b970 <_ZN3sdm21GetCropAndDestinationERKNS_9LayerRectES2_bPfS3_S3_S3_@plt>:
    b970: b0000010     	adrp	x16, 0xc000
    b974: f941ba11     	ldr	x17, [x16, #0x370]
    b978: 910dc210     	add	x16, x16, #0x370
    b97c: d61f0220     	br	x17

000000000000b980 <_ZNKSt3__18ios_base6getlocEv@plt>:
    b980: b0000010     	adrp	x16, 0xc000
    b984: f941be11     	ldr	x17, [x16, #0x378]
    b988: 910de210     	add	x16, x16, #0x378
    b98c: d61f0220     	br	x17

000000000000b990 <_ZNKSt3__16locale9use_facetERNS0_2idE@plt>:
    b990: b0000010     	adrp	x16, 0xc000
    b994: f941c211     	ldr	x17, [x16, #0x380]
    b998: 910e0210     	add	x16, x16, #0x380
    b99c: d61f0220     	br	x17

000000000000b9a0 <_ZNSt3__16localeD1Ev@plt>:
    b9a0: b0000010     	adrp	x16, 0xc000
    b9a4: f941c611     	ldr	x17, [x16, #0x388]
    b9a8: 910e2210     	add	x16, x16, #0x388
    b9ac: d61f0220     	br	x17

000000000000b9b0 <_ZNSt3__17getlineIcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_@plt>:
    b9b0: b0000010     	adrp	x16, 0xc000
    b9b4: f941ca11     	ldr	x17, [x16, #0x390]
    b9b8: 910e4210     	add	x16, x16, #0x390
    b9bc: d61f0220     	br	x17

000000000000b9c0 <_ZNSt3__113basic_istreamIcNS_11char_traitsIcEEE6sentryC1ERS3_b@plt>:
    b9c0: b0000010     	adrp	x16, 0xc000
    b9c4: f941ce11     	ldr	x17, [x16, #0x398]
    b9c8: 910e6210     	add	x16, x16, #0x398
    b9cc: d61f0220     	br	x17

000000000000b9d0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc@plt>:
    b9d0: b0000010     	adrp	x16, 0xc000
    b9d4: f941d211     	ldr	x17, [x16, #0x3a0]
    b9d8: 910e8210     	add	x16, x16, #0x3a0
    b9dc: d61f0220     	br	x17

000000000000b9e0 <_ZNSt3__18ios_base5clearEj@plt>:
    b9e0: b0000010     	adrp	x16, 0xc000
    b9e4: f941d611     	ldr	x17, [x16, #0x3a8]
    b9e8: 910ea210     	add	x16, x16, #0x3a8
    b9ec: d61f0220     	br	x17

000000000000b9f0 <dlclose@plt>:
    b9f0: b0000010     	adrp	x16, 0xc000
    b9f4: f941da11     	ldr	x17, [x16, #0x3b0]
    b9f8: 910ec210     	add	x16, x16, #0x3b0
    b9fc: d61f0220     	br	x17

000000000000ba00 <dlopen@plt>:
    ba00: b0000010     	adrp	x16, 0xc000
    ba04: f941de11     	ldr	x17, [x16, #0x3b8]
    ba08: 910ee210     	add	x16, x16, #0x3b8
    ba0c: d61f0220     	br	x17

000000000000ba10 <dlsym@plt>:
    ba10: b0000010     	adrp	x16, 0xc000
    ba14: f941e211     	ldr	x17, [x16, #0x3c0]
    ba18: 910f0210     	add	x16, x16, #0x3c0
    ba1c: d61f0220     	br	x17

000000000000ba20 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>:
    ba20: b0000010     	adrp	x16, 0xc000
    ba24: f941e611     	ldr	x17, [x16, #0x3c8]
    ba28: 910f2210     	add	x16, x16, #0x3c8
    ba2c: d61f0220     	br	x17

000000000000ba30 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>:
    ba30: b0000010     	adrp	x16, 0xc000
    ba34: f941ea11     	ldr	x17, [x16, #0x3d0]
    ba38: 910f4210     	add	x16, x16, #0x3d0
    ba3c: d61f0220     	br	x17

000000000000ba40 <close@plt>:
    ba40: b0000010     	adrp	x16, 0xc000
    ba44: f941ee11     	ldr	x17, [x16, #0x3d8]
    ba48: 910f6210     	add	x16, x16, #0x3d8
    ba4c: d61f0220     	br	x17

000000000000ba50 <_ZNSt3__119__shared_weak_countD2Ev@plt>:
    ba50: b0000010     	adrp	x16, 0xc000
    ba54: f941f211     	ldr	x17, [x16, #0x3e0]
    ba58: 910f8210     	add	x16, x16, #0x3e0
    ba5c: d61f0220     	br	x17

000000000000ba60 <dup@plt>:
    ba60: b0000010     	adrp	x16, 0xc000
    ba64: f941f611     	ldr	x17, [x16, #0x3e8]
    ba68: 910fa210     	add	x16, x16, #0x3e8
    ba6c: d61f0220     	br	x17

000000000000ba70 <_ZNSt3__19to_stringEi@plt>:
    ba70: b0000010     	adrp	x16, 0xc000
    ba74: f941fa11     	ldr	x17, [x16, #0x3f0]
    ba78: 910fc210     	add	x16, x16, #0x3f0
    ba7c: d61f0220     	br	x17

000000000000ba80 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6insertEmPKc@plt>:
    ba80: b0000010     	adrp	x16, 0xc000
    ba84: f941fe11     	ldr	x17, [x16, #0x3f8]
    ba88: 910fe210     	add	x16, x16, #0x3f8
    ba8c: d61f0220     	br	x17

000000000000ba90 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKc@plt>:
    ba90: b0000010     	adrp	x16, 0xc000
    ba94: f9420211     	ldr	x17, [x16, #0x400]
    ba98: 91100210     	add	x16, x16, #0x400
    ba9c: d61f0220     	br	x17

000000000000baa0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm@plt>:
    baa0: b0000010     	adrp	x16, 0xc000
    baa4: f9420611     	ldr	x17, [x16, #0x408]
    baa8: 91102210     	add	x16, x16, #0x408
    baac: d61f0220     	br	x17

000000000000bab0 <_ZN3sdm5Fence5MergeERKNSt3__110shared_ptrIS0_EES5_@plt>:
    bab0: b0000010     	adrp	x16, 0xc000
    bab4: f9420a11     	ldr	x17, [x16, #0x410]
    bab8: 91104210     	add	x16, x16, #0x410
    babc: d61f0220     	br	x17

000000000000bac0 <_ZNSt3__124__put_character_sequenceIcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m@plt>:
    bac0: b0000010     	adrp	x16, 0xc000
    bac4: f9420e11     	ldr	x17, [x16, #0x418]
    bac8: 91106210     	add	x16, x16, #0x418
    bacc: d61f0220     	br	x17

000000000000bad0 <_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_@plt>:
    bad0: b0000010     	adrp	x16, 0xc000
    bad4: f9421211     	ldr	x17, [x16, #0x420]
    bad8: 91108210     	add	x16, x16, #0x420
    badc: d61f0220     	br	x17

000000000000bae0 <memset@plt>:
    bae0: b0000010     	adrp	x16, 0xc000
    bae4: f9421611     	ldr	x17, [x16, #0x428]
    bae8: 9110a210     	add	x16, x16, #0x428
    baec: d61f0220     	br	x17

000000000000baf0 <_ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev@plt>:
    baf0: b0000010     	adrp	x16, 0xc000
    baf4: f9421a11     	ldr	x17, [x16, #0x430]
    baf8: 9110c210     	add	x16, x16, #0x430
    bafc: d61f0220     	br	x17

000000000000bb00 <_ZNSt3__16vectorIiNS_9allocatorIiEEE21__push_back_slow_pathIRKiEEvOT_@plt>:
    bb00: b0000010     	adrp	x16, 0xc000
    bb04: f9421e11     	ldr	x17, [x16, #0x438]
    bb08: 9110e210     	add	x16, x16, #0x438
    bb0c: d61f0220     	br	x17

000000000000bb10 <_ZNKSt3__120__vector_base_commonILb1EE20__throw_length_errorEv@plt>:
    bb10: b0000010     	adrp	x16, 0xc000
    bb14: f9422211     	ldr	x17, [x16, #0x440]
    bb18: 91110210     	add	x16, x16, #0x440
    bb1c: d61f0220     	br	x17

000000000000bb20 <_ZN3sdm18GetBufferFormatBppENS_17LayerBufferFormatE@plt>:
    bb20: b0000010     	adrp	x16, 0xc000
    bb24: f9422611     	ldr	x17, [x16, #0x448]
    bb28: 91112210     	add	x16, x16, #0x448
    bb2c: d61f0220     	br	x17

000000000000bb30 <fmodf@plt>:
    bb30: b0000010     	adrp	x16, 0xc000
    bb34: f9422a11     	ldr	x17, [x16, #0x450]
    bb38: 91114210     	add	x16, x16, #0x450
    bb3c: d61f0220     	br	x17

000000000000bb40 <clock_gettime@plt>:
    bb40: b0000010     	adrp	x16, 0xc000
    bb44: f9422e11     	ldr	x17, [x16, #0x458]
    bb48: 91116210     	add	x16, x16, #0x458
    bb4c: d61f0220     	br	x17

000000000000bb50 <sched_setscheduler@plt>:
    bb50: b0000010     	adrp	x16, 0xc000
    bb54: f9423211     	ldr	x17, [x16, #0x460]
    bb58: 91118210     	add	x16, x16, #0x460
    bb5c: d61f0220     	br	x17

000000000000bb60 <__errno@plt>:
    bb60: b0000010     	adrp	x16, 0xc000
    bb64: f9423611     	ldr	x17, [x16, #0x468]
    bb68: 9111a210     	add	x16, x16, #0x468
    bb6c: d61f0220     	br	x17

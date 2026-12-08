
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/bin/hw/vendor.qti.secure_element@1.2-service:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000006000 <.text>:
    6000: d503249f     	bti	j
    6004: d280001d     	mov	x29, #0x0               // =0
    6008: d280001e     	mov	x30, #0x0               // =0
    600c: 910003e0     	mov	x0, sp
    6010: 14000001     	b	0x6014 <.text+0x14>
    6014: d503233f     	paciasp
    6018: d100c3ff     	sub	sp, sp, #0x30
    601c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    6020: 910083fd     	add	x29, sp, #0x20
    6024: d0000028     	adrp	x8, 0xc000
    6028: d0000029     	adrp	x9, 0xc000
    602c: d000002a     	adrp	x10, 0xc000
    6030: 91000108     	add	x8, x8, #0x0
    6034: 91004129     	add	x9, x9, #0x10
    6038: 9100e14a     	add	x10, x10, #0x38
    603c: a900a7e8     	stp	x8, x9, [sp, #0x8]
    6040: f9000fea     	str	x10, [sp, #0x18]
    6044: d0000022     	adrp	x2, 0xc000
    6048: f9423c42     	ldr	x2, [x2, #0x478]
    604c: 910023e3     	add	x3, sp, #0x8
    6050: aa1f03e1     	mov	x1, xzr
    6054: 94001577     	bl	0xb630 <__libc_init@plt>

0000000000006058 <__ubsan_handle_type_mismatch_minimal>:
    6058: d503233f     	paciasp
    605c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6060: d50320ff     	xpaclri
    6064: aa1e03e0     	mov	x0, x30
    6068: 9400000f     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    606c: 36000160     	tbz	w0, #0x0, 0x6098 <__ubsan_handle_type_mismatch_minimal+0x40>
    6070: b0fffff3     	adrp	x19, 0x3000
    6074: 9139c673     	add	x19, x19, #0xe71
    6078: aa1303e0     	mov	x0, x19
    607c: 94001573     	bl	0xb648 <strlen@plt>
    6080: aa0003e2     	mov	x2, x0
    6084: 52800040     	mov	w0, #0x2                // =2
    6088: aa1303e1     	mov	x1, x19
    608c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6090: d50323bf     	autiasp
    6094: 14001573     	b	0xb660 <write@plt>
    6098: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    609c: d50323bf     	autiasp
    60a0: d65f03c0     	ret
    60a4: d503233f     	paciasp
    60a8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    60ac: b4000620     	cbz	x0, 0x6170 <__ubsan_handle_type_mismatch_minimal+0x118>
    60b0: f000002a     	adrp	x10, 0xd000
    60b4: b946d149     	ldr	w9, [x10, #0x6d0]
    60b8: 7100513f     	cmp	w9, #0x14
    60bc: 540000c9     	b.ls	0x60d4 <__ubsan_handle_type_mismatch_minimal+0x7c>
    60c0: 2a1f03e8     	mov	w8, wzr
    60c4: 2a0803e0     	mov	w0, w8
    60c8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    60cc: d50323bf     	autiasp
    60d0: d65f03c0     	ret
    60d4: f000002b     	adrp	x11, 0xd000
    60d8: f000002c     	adrp	x12, 0xd000
    60dc: 911b416b     	add	x11, x11, #0x6d0
    60e0: 911b618c     	add	x12, x12, #0x6d8
    60e4: 34000189     	cbz	w9, 0x6114 <__ubsan_handle_type_mismatch_minimal+0xbc>
    60e8: 7100513f     	cmp	w9, #0x14
    60ec: 54000140     	b.eq	0x6114 <__ubsan_handle_type_mismatch_minimal+0xbc>
    60f0: 2a0903e8     	mov	w8, w9
    60f4: aa0c03ed     	mov	x13, x12
    60f8: f94001ae     	ldr	x14, [x13]
    60fc: b40001ce     	cbz	x14, 0x6134 <__ubsan_handle_type_mismatch_minimal+0xdc>
    6100: eb0001df     	cmp	x14, x0
    6104: 54000360     	b.eq	0x6170 <__ubsan_handle_type_mismatch_minimal+0x118>
    6108: f1000508     	subs	x8, x8, #0x1
    610c: 910021ad     	add	x13, x13, #0x8
    6110: 54ffff41     	b.ne	0x60f8 <__ubsan_handle_type_mismatch_minimal+0xa0>
    6114: 11000528     	add	w8, w9, #0x1
    6118: 885ffd6d     	ldaxr	w13, [x11]
    611c: 6b0901bf     	cmp	w13, w9
    6120: 54000081     	b.ne	0x6130 <__ubsan_handle_type_mismatch_minimal+0xd8>
    6124: 880dfd68     	stlxr	w13, w8, [x11]
    6128: 35ffff8d     	cbnz	w13, 0x6118 <__ubsan_handle_type_mismatch_minimal+0xc0>
    612c: 14000007     	b	0x6148 <__ubsan_handle_type_mismatch_minimal+0xf0>
    6130: d5033f5f     	clrex
    6134: b946d149     	ldr	w9, [x10, #0x6d0]
    6138: 2a1f03e8     	mov	w8, wzr
    613c: 7100553f     	cmp	w9, #0x15
    6140: 54fffd23     	b.lo	0x60e4 <__ubsan_handle_type_mismatch_minimal+0x8c>
    6144: 17ffffe0     	b	0x60c4 <__ubsan_handle_type_mismatch_minimal+0x6c>
    6148: 7100513f     	cmp	w9, #0x14
    614c: 540001c1     	b.ne	0x6184 <__ubsan_handle_type_mismatch_minimal+0x12c>
    6150: b0fffff3     	adrp	x19, 0x3000
    6154: 91148673     	add	x19, x19, #0x521
    6158: aa1303e0     	mov	x0, x19
    615c: 9400153b     	bl	0xb648 <strlen@plt>
    6160: aa0003e2     	mov	x2, x0
    6164: 52800040     	mov	w0, #0x2                // =2
    6168: aa1303e1     	mov	x1, x19
    616c: 9400153d     	bl	0xb660 <write@plt>
    6170: 2a1f03e8     	mov	w8, wzr
    6174: 2a0803e0     	mov	w0, w8
    6178: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    617c: d50323bf     	autiasp
    6180: d65f03c0     	ret
    6184: 8b294d68     	add	x8, x11, w9, uxtw #3
    6188: f9000500     	str	x0, [x8, #0x8]
    618c: 52800028     	mov	w8, #0x1                // =1
    6190: 2a0803e0     	mov	w0, w8
    6194: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6198: d50323bf     	autiasp
    619c: d65f03c0     	ret
    61a0: d503233f     	paciasp
    61a4: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    61a8: aa0003f3     	mov	x19, x0
    61ac: 94001527     	bl	0xb648 <strlen@plt>
    61b0: aa0003e2     	mov	x2, x0
    61b4: 52800040     	mov	w0, #0x2                // =2
    61b8: aa1303e1     	mov	x1, x19
    61bc: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    61c0: d50323bf     	autiasp
    61c4: 14001527     	b	0xb660 <write@plt>

00000000000061c8 <__ubsan_handle_type_mismatch_minimal_abort>:
    61c8: d503233f     	paciasp
    61cc: f81f0ffe     	str	x30, [sp, #-0x10]!
    61d0: b0ffffe0     	adrp	x0, 0x3000
    61d4: 9139c400     	add	x0, x0, #0xe71
    61d8: 97fffff2     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    61dc: b0ffffe0     	adrp	x0, 0x3000
    61e0: 9113d000     	add	x0, x0, #0x4f4
    61e4: 94000001     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>
    61e8: d503233f     	paciasp
    61ec: f81f0ffe     	str	x30, [sp, #-0x10]!
    61f0: d0000028     	adrp	x8, 0xc000
    61f4: f9424108     	ldr	x8, [x8, #0x480]
    61f8: b4000048     	cbz	x8, 0x6200 <__ubsan_handle_type_mismatch_minimal_abort+0x38>
    61fc: 9400151f     	bl	0xb678 <android_set_abort_message@plt>
    6200: 94001524     	bl	0xb690 <abort@plt>

0000000000006204 <__ubsan_handle_alignment_assumption_minimal>:
    6204: d503233f     	paciasp
    6208: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    620c: d50320ff     	xpaclri
    6210: aa1e03e0     	mov	x0, x30
    6214: 97ffffa4     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6218: 36000160     	tbz	w0, #0x0, 0x6244 <__ubsan_handle_alignment_assumption_minimal+0x40>
    621c: b0fffff3     	adrp	x19, 0x3000
    6220: 912fba73     	add	x19, x19, #0xbee
    6224: aa1303e0     	mov	x0, x19
    6228: 94001508     	bl	0xb648 <strlen@plt>
    622c: aa0003e2     	mov	x2, x0
    6230: 52800040     	mov	w0, #0x2                // =2
    6234: aa1303e1     	mov	x1, x19
    6238: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    623c: d50323bf     	autiasp
    6240: 14001508     	b	0xb660 <write@plt>
    6244: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6248: d50323bf     	autiasp
    624c: d65f03c0     	ret

0000000000006250 <__ubsan_handle_alignment_assumption_minimal_abort>:
    6250: d503233f     	paciasp
    6254: f81f0ffe     	str	x30, [sp, #-0x10]!
    6258: b0ffffe0     	adrp	x0, 0x3000
    625c: 912fb800     	add	x0, x0, #0xbee
    6260: 97ffffd0     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6264: b0ffffe0     	adrp	x0, 0x3000
    6268: 91233800     	add	x0, x0, #0x8ce
    626c: 97ffffdf     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006270 <__ubsan_handle_add_overflow_minimal>:
    6270: d503233f     	paciasp
    6274: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6278: d50320ff     	xpaclri
    627c: aa1e03e0     	mov	x0, x30
    6280: 97ffff89     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6284: 36000160     	tbz	w0, #0x0, 0x62b0 <__ubsan_handle_add_overflow_minimal+0x40>
    6288: b0fffff3     	adrp	x19, 0x3000
    628c: 911e1a73     	add	x19, x19, #0x786
    6290: aa1303e0     	mov	x0, x19
    6294: 940014ed     	bl	0xb648 <strlen@plt>
    6298: aa0003e2     	mov	x2, x0
    629c: 52800040     	mov	w0, #0x2                // =2
    62a0: aa1303e1     	mov	x1, x19
    62a4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    62a8: d50323bf     	autiasp
    62ac: 140014ed     	b	0xb660 <write@plt>
    62b0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    62b4: d50323bf     	autiasp
    62b8: d65f03c0     	ret

00000000000062bc <__ubsan_handle_add_overflow_minimal_abort>:
    62bc: d503233f     	paciasp
    62c0: f81f0ffe     	str	x30, [sp, #-0x10]!
    62c4: b0ffffe0     	adrp	x0, 0x3000
    62c8: 911e1800     	add	x0, x0, #0x786
    62cc: 97ffffb5     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    62d0: b0ffffe0     	adrp	x0, 0x3000
    62d4: 910d4000     	add	x0, x0, #0x350
    62d8: 97ffffc4     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000062dc <__ubsan_handle_sub_overflow_minimal>:
    62dc: d503233f     	paciasp
    62e0: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    62e4: d50320ff     	xpaclri
    62e8: aa1e03e0     	mov	x0, x30
    62ec: 97ffff6e     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    62f0: 36000160     	tbz	w0, #0x0, 0x631c <__ubsan_handle_sub_overflow_minimal+0x40>
    62f4: b0fffff3     	adrp	x19, 0x3000
    62f8: 911c4673     	add	x19, x19, #0x711
    62fc: aa1303e0     	mov	x0, x19
    6300: 940014d2     	bl	0xb648 <strlen@plt>
    6304: aa0003e2     	mov	x2, x0
    6308: 52800040     	mov	w0, #0x2                // =2
    630c: aa1303e1     	mov	x1, x19
    6310: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6314: d50323bf     	autiasp
    6318: 140014d2     	b	0xb660 <write@plt>
    631c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6320: d50323bf     	autiasp
    6324: d65f03c0     	ret

0000000000006328 <__ubsan_handle_sub_overflow_minimal_abort>:
    6328: d503233f     	paciasp
    632c: f81f0ffe     	str	x30, [sp, #-0x10]!
    6330: b0ffffe0     	adrp	x0, 0x3000
    6334: 911c4400     	add	x0, x0, #0x711
    6338: 97ffff9a     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    633c: b0ffffe0     	adrp	x0, 0x3000
    6340: 9131dc00     	add	x0, x0, #0xc77
    6344: 97ffffa9     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006348 <__ubsan_handle_mul_overflow_minimal>:
    6348: d503233f     	paciasp
    634c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6350: d50320ff     	xpaclri
    6354: aa1e03e0     	mov	x0, x30
    6358: 97ffff53     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    635c: 36000160     	tbz	w0, #0x0, 0x6388 <__ubsan_handle_mul_overflow_minimal+0x40>
    6360: b0fffff3     	adrp	x19, 0x3000
    6364: 9135ee73     	add	x19, x19, #0xd7b
    6368: aa1303e0     	mov	x0, x19
    636c: 940014b7     	bl	0xb648 <strlen@plt>
    6370: aa0003e2     	mov	x2, x0
    6374: 52800040     	mov	w0, #0x2                // =2
    6378: aa1303e1     	mov	x1, x19
    637c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6380: d50323bf     	autiasp
    6384: 140014b7     	b	0xb660 <write@plt>
    6388: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    638c: d50323bf     	autiasp
    6390: d65f03c0     	ret

0000000000006394 <__ubsan_handle_mul_overflow_minimal_abort>:
    6394: d503233f     	paciasp
    6398: f81f0ffe     	str	x30, [sp, #-0x10]!
    639c: b0ffffe0     	adrp	x0, 0x3000
    63a0: 9135ec00     	add	x0, x0, #0xd7b
    63a4: 97ffff7f     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    63a8: b0ffffe0     	adrp	x0, 0x3000
    63ac: 91128000     	add	x0, x0, #0x4a0
    63b0: 97ffff8e     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000063b4 <__ubsan_handle_negate_overflow_minimal>:
    63b4: d503233f     	paciasp
    63b8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    63bc: d50320ff     	xpaclri
    63c0: aa1e03e0     	mov	x0, x30
    63c4: 97ffff38     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    63c8: 36000160     	tbz	w0, #0x0, 0x63f4 <__ubsan_handle_negate_overflow_minimal+0x40>
    63cc: b0fffff3     	adrp	x19, 0x3000
    63d0: 91322e73     	add	x19, x19, #0xc8b
    63d4: aa1303e0     	mov	x0, x19
    63d8: 9400149c     	bl	0xb648 <strlen@plt>
    63dc: aa0003e2     	mov	x2, x0
    63e0: 52800040     	mov	w0, #0x2                // =2
    63e4: aa1303e1     	mov	x1, x19
    63e8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    63ec: d50323bf     	autiasp
    63f0: 1400149c     	b	0xb660 <write@plt>
    63f4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    63f8: d50323bf     	autiasp
    63fc: d65f03c0     	ret

0000000000006400 <__ubsan_handle_negate_overflow_minimal_abort>:
    6400: d503233f     	paciasp
    6404: f81f0ffe     	str	x30, [sp, #-0x10]!
    6408: b0ffffe0     	adrp	x0, 0x3000
    640c: 91322c00     	add	x0, x0, #0xc8b
    6410: 97ffff64     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6414: b0ffffe0     	adrp	x0, 0x3000
    6418: 9123a800     	add	x0, x0, #0x8ea
    641c: 97ffff73     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006420 <__ubsan_handle_divrem_overflow_minimal>:
    6420: d503233f     	paciasp
    6424: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6428: d50320ff     	xpaclri
    642c: aa1e03e0     	mov	x0, x30
    6430: 97ffff1d     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6434: 36000160     	tbz	w0, #0x0, 0x6460 <__ubsan_handle_divrem_overflow_minimal+0x40>
    6438: b0fffff3     	adrp	x19, 0x3000
    643c: 91270e73     	add	x19, x19, #0x9c3
    6440: aa1303e0     	mov	x0, x19
    6444: 94001481     	bl	0xb648 <strlen@plt>
    6448: aa0003e2     	mov	x2, x0
    644c: 52800040     	mov	w0, #0x2                // =2
    6450: aa1303e1     	mov	x1, x19
    6454: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6458: d50323bf     	autiasp
    645c: 14001481     	b	0xb660 <write@plt>
    6460: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6464: d50323bf     	autiasp
    6468: d65f03c0     	ret

000000000000646c <__ubsan_handle_divrem_overflow_minimal_abort>:
    646c: d503233f     	paciasp
    6470: f81f0ffe     	str	x30, [sp, #-0x10]!
    6474: b0ffffe0     	adrp	x0, 0x3000
    6478: 91270c00     	add	x0, x0, #0x9c3
    647c: 97ffff49     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6480: b0ffffe0     	adrp	x0, 0x3000
    6484: 913d6800     	add	x0, x0, #0xf5a
    6488: 97ffff58     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000648c <__ubsan_handle_shift_out_of_bounds_minimal>:
    648c: d503233f     	paciasp
    6490: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6494: d50320ff     	xpaclri
    6498: aa1e03e0     	mov	x0, x30
    649c: 97ffff02     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    64a0: 36000160     	tbz	w0, #0x0, 0x64cc <__ubsan_handle_shift_out_of_bounds_minimal+0x40>
    64a4: d0fffff3     	adrp	x19, 0x4000
    64a8: 91037273     	add	x19, x19, #0xdc
    64ac: aa1303e0     	mov	x0, x19
    64b0: 94001466     	bl	0xb648 <strlen@plt>
    64b4: aa0003e2     	mov	x2, x0
    64b8: 52800040     	mov	w0, #0x2                // =2
    64bc: aa1303e1     	mov	x1, x19
    64c0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    64c4: d50323bf     	autiasp
    64c8: 14001466     	b	0xb660 <write@plt>
    64cc: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    64d0: d50323bf     	autiasp
    64d4: d65f03c0     	ret

00000000000064d8 <__ubsan_handle_shift_out_of_bounds_minimal_abort>:
    64d8: d503233f     	paciasp
    64dc: f81f0ffe     	str	x30, [sp, #-0x10]!
    64e0: d0ffffe0     	adrp	x0, 0x4000
    64e4: 91037000     	add	x0, x0, #0xdc
    64e8: 97ffff2e     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    64ec: b0ffffe0     	adrp	x0, 0x3000
    64f0: 91351400     	add	x0, x0, #0xd45
    64f4: 97ffff3d     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000064f8 <__ubsan_handle_out_of_bounds_minimal>:
    64f8: d503233f     	paciasp
    64fc: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6500: d50320ff     	xpaclri
    6504: aa1e03e0     	mov	x0, x30
    6508: 97fffee7     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    650c: 36000160     	tbz	w0, #0x0, 0x6538 <__ubsan_handle_out_of_bounds_minimal+0x40>
    6510: b0fffff3     	adrp	x19, 0x3000
    6514: 910d9273     	add	x19, x19, #0x364
    6518: aa1303e0     	mov	x0, x19
    651c: 9400144b     	bl	0xb648 <strlen@plt>
    6520: aa0003e2     	mov	x2, x0
    6524: 52800040     	mov	w0, #0x2                // =2
    6528: aa1303e1     	mov	x1, x19
    652c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6530: d50323bf     	autiasp
    6534: 1400144b     	b	0xb660 <write@plt>
    6538: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    653c: d50323bf     	autiasp
    6540: d65f03c0     	ret

0000000000006544 <__ubsan_handle_out_of_bounds_minimal_abort>:
    6544: d503233f     	paciasp
    6548: f81f0ffe     	str	x30, [sp, #-0x10]!
    654c: b0ffffe0     	adrp	x0, 0x3000
    6550: 910d9000     	add	x0, x0, #0x364
    6554: 97ffff13     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6558: b0ffffe0     	adrp	x0, 0x3000
    655c: 91328c00     	add	x0, x0, #0xca3
    6560: 97ffff22     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006564 <__ubsan_handle_builtin_unreachable_minimal>:
    6564: d503233f     	paciasp
    6568: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    656c: d50320ff     	xpaclri
    6570: aa1e03e0     	mov	x0, x30
    6574: 97fffecc     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6578: 36000160     	tbz	w0, #0x0, 0x65a4 <__ubsan_handle_builtin_unreachable_minimal+0x40>
    657c: b0fffff3     	adrp	x19, 0x3000
    6580: 91276e73     	add	x19, x19, #0x9db
    6584: aa1303e0     	mov	x0, x19
    6588: 94001430     	bl	0xb648 <strlen@plt>
    658c: aa0003e2     	mov	x2, x0
    6590: 52800040     	mov	w0, #0x2                // =2
    6594: aa1303e1     	mov	x1, x19
    6598: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    659c: d50323bf     	autiasp
    65a0: 14001430     	b	0xb660 <write@plt>
    65a4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    65a8: d50323bf     	autiasp
    65ac: d65f03c0     	ret

00000000000065b0 <__ubsan_handle_missing_return_minimal>:
    65b0: d503233f     	paciasp
    65b4: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    65b8: d50320ff     	xpaclri
    65bc: aa1e03e0     	mov	x0, x30
    65c0: 97fffeb9     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    65c4: 36000160     	tbz	w0, #0x0, 0x65f0 <__ubsan_handle_missing_return_minimal+0x40>
    65c8: b0fffff3     	adrp	x19, 0x3000
    65cc: 91177673     	add	x19, x19, #0x5dd
    65d0: aa1303e0     	mov	x0, x19
    65d4: 9400141d     	bl	0xb648 <strlen@plt>
    65d8: aa0003e2     	mov	x2, x0
    65dc: 52800040     	mov	w0, #0x2                // =2
    65e0: aa1303e1     	mov	x1, x19
    65e4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    65e8: d50323bf     	autiasp
    65ec: 1400141d     	b	0xb660 <write@plt>
    65f0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    65f4: d50323bf     	autiasp
    65f8: d65f03c0     	ret

00000000000065fc <__ubsan_handle_vla_bound_not_positive_minimal>:
    65fc: d503233f     	paciasp
    6600: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6604: d50320ff     	xpaclri
    6608: aa1e03e0     	mov	x0, x30
    660c: 97fffea6     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6610: 36000160     	tbz	w0, #0x0, 0x663c <__ubsan_handle_vla_bound_not_positive_minimal+0x40>
    6614: b0fffff3     	adrp	x19, 0x3000
    6618: 913dc673     	add	x19, x19, #0xf71
    661c: aa1303e0     	mov	x0, x19
    6620: 9400140a     	bl	0xb648 <strlen@plt>
    6624: aa0003e2     	mov	x2, x0
    6628: 52800040     	mov	w0, #0x2                // =2
    662c: aa1303e1     	mov	x1, x19
    6630: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6634: d50323bf     	autiasp
    6638: 1400140a     	b	0xb660 <write@plt>
    663c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6640: d50323bf     	autiasp
    6644: d65f03c0     	ret

0000000000006648 <__ubsan_handle_vla_bound_not_positive_minimal_abort>:
    6648: d503233f     	paciasp
    664c: f81f0ffe     	str	x30, [sp, #-0x10]!
    6650: b0ffffe0     	adrp	x0, 0x3000
    6654: 913dc400     	add	x0, x0, #0xf71
    6658: 97fffed2     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    665c: b0ffffe0     	adrp	x0, 0x3000
    6660: 911a9000     	add	x0, x0, #0x6a4
    6664: 97fffee1     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006668 <__ubsan_handle_float_cast_overflow_minimal>:
    6668: d503233f     	paciasp
    666c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6670: d50320ff     	xpaclri
    6674: aa1e03e0     	mov	x0, x30
    6678: 97fffe8b     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    667c: 36000160     	tbz	w0, #0x0, 0x66a8 <__ubsan_handle_float_cast_overflow_minimal+0x40>
    6680: b0fffff3     	adrp	x19, 0x3000
    6684: 9129fa73     	add	x19, x19, #0xa7e
    6688: aa1303e0     	mov	x0, x19
    668c: 940013ef     	bl	0xb648 <strlen@plt>
    6690: aa0003e2     	mov	x2, x0
    6694: 52800040     	mov	w0, #0x2                // =2
    6698: aa1303e1     	mov	x1, x19
    669c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    66a0: d50323bf     	autiasp
    66a4: 140013ef     	b	0xb660 <write@plt>
    66a8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    66ac: d50323bf     	autiasp
    66b0: d65f03c0     	ret

00000000000066b4 <__ubsan_handle_float_cast_overflow_minimal_abort>:
    66b4: d503233f     	paciasp
    66b8: f81f0ffe     	str	x30, [sp, #-0x10]!
    66bc: b0ffffe0     	adrp	x0, 0x3000
    66c0: 9129f800     	add	x0, x0, #0xa7e
    66c4: 97fffeb7     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    66c8: d0ffffe0     	adrp	x0, 0x4000
    66cc: 9103e000     	add	x0, x0, #0xf8
    66d0: 97fffec6     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000066d4 <__ubsan_handle_load_invalid_value_minimal>:
    66d4: d503233f     	paciasp
    66d8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    66dc: d50320ff     	xpaclri
    66e0: aa1e03e0     	mov	x0, x30
    66e4: 97fffe70     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    66e8: 36000160     	tbz	w0, #0x0, 0x6714 <__ubsan_handle_load_invalid_value_minimal+0x40>
    66ec: b0fffff3     	adrp	x19, 0x3000
    66f0: 91240673     	add	x19, x19, #0x901
    66f4: aa1303e0     	mov	x0, x19
    66f8: 940013d4     	bl	0xb648 <strlen@plt>
    66fc: aa0003e2     	mov	x2, x0
    6700: 52800040     	mov	w0, #0x2                // =2
    6704: aa1303e1     	mov	x1, x19
    6708: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    670c: d50323bf     	autiasp
    6710: 140013d4     	b	0xb660 <write@plt>
    6714: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6718: d50323bf     	autiasp
    671c: d65f03c0     	ret

0000000000006720 <__ubsan_handle_load_invalid_value_minimal_abort>:
    6720: d503233f     	paciasp
    6724: f81f0ffe     	str	x30, [sp, #-0x10]!
    6728: b0ffffe0     	adrp	x0, 0x3000
    672c: 91240400     	add	x0, x0, #0x901
    6730: 97fffe9c     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6734: b0ffffe0     	adrp	x0, 0x3000
    6738: 912d9c00     	add	x0, x0, #0xb67
    673c: 97fffeab     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006740 <__ubsan_handle_invalid_builtin_minimal>:
    6740: d503233f     	paciasp
    6744: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6748: d50320ff     	xpaclri
    674c: aa1e03e0     	mov	x0, x30
    6750: 97fffe55     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6754: 36000160     	tbz	w0, #0x0, 0x6780 <__ubsan_handle_invalid_builtin_minimal+0x40>
    6758: b0fffff3     	adrp	x19, 0x3000
    675c: 9132e273     	add	x19, x19, #0xcb8
    6760: aa1303e0     	mov	x0, x19
    6764: 940013b9     	bl	0xb648 <strlen@plt>
    6768: aa0003e2     	mov	x2, x0
    676c: 52800040     	mov	w0, #0x2                // =2
    6770: aa1303e1     	mov	x1, x19
    6774: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6778: d50323bf     	autiasp
    677c: 140013b9     	b	0xb660 <write@plt>
    6780: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6784: d50323bf     	autiasp
    6788: d65f03c0     	ret

000000000000678c <__ubsan_handle_invalid_builtin_minimal_abort>:
    678c: d503233f     	paciasp
    6790: f81f0ffe     	str	x30, [sp, #-0x10]!
    6794: b0ffffe0     	adrp	x0, 0x3000
    6798: 9132e000     	add	x0, x0, #0xcb8
    679c: 97fffe81     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    67a0: b0ffffe0     	adrp	x0, 0x3000
    67a4: 910de800     	add	x0, x0, #0x37a
    67a8: 97fffe90     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000067ac <__ubsan_handle_invalid_objc_cast_minimal>:
    67ac: d503233f     	paciasp
    67b0: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    67b4: d50320ff     	xpaclri
    67b8: aa1e03e0     	mov	x0, x30
    67bc: 97fffe3a     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    67c0: 36000160     	tbz	w0, #0x0, 0x67ec <__ubsan_handle_invalid_objc_cast_minimal+0x40>
    67c4: b0fffff3     	adrp	x19, 0x3000
    67c8: 913e4273     	add	x19, x19, #0xf90
    67cc: aa1303e0     	mov	x0, x19
    67d0: 9400139e     	bl	0xb648 <strlen@plt>
    67d4: aa0003e2     	mov	x2, x0
    67d8: 52800040     	mov	w0, #0x2                // =2
    67dc: aa1303e1     	mov	x1, x19
    67e0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    67e4: d50323bf     	autiasp
    67e8: 1400139e     	b	0xb660 <write@plt>
    67ec: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    67f0: d50323bf     	autiasp
    67f4: d65f03c0     	ret

00000000000067f8 <__ubsan_handle_invalid_objc_cast_minimal_abort>:
    67f8: d503233f     	paciasp
    67fc: f81f0ffe     	str	x30, [sp, #-0x10]!
    6800: b0ffffe0     	adrp	x0, 0x3000
    6804: 913e4000     	add	x0, x0, #0xf90
    6808: 97fffe66     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    680c: b0ffffe0     	adrp	x0, 0x3000
    6810: 9120b400     	add	x0, x0, #0x82d
    6814: 97fffe75     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006818 <__ubsan_handle_function_type_mismatch_minimal>:
    6818: d503233f     	paciasp
    681c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6820: d50320ff     	xpaclri
    6824: aa1e03e0     	mov	x0, x30
    6828: 97fffe1f     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    682c: 36000160     	tbz	w0, #0x0, 0x6858 <__ubsan_handle_function_type_mismatch_minimal+0x40>
    6830: b0fffff3     	adrp	x19, 0x3000
    6834: 911f8a73     	add	x19, x19, #0x7e2
    6838: aa1303e0     	mov	x0, x19
    683c: 94001383     	bl	0xb648 <strlen@plt>
    6840: aa0003e2     	mov	x2, x0
    6844: 52800040     	mov	w0, #0x2                // =2
    6848: aa1303e1     	mov	x1, x19
    684c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6850: d50323bf     	autiasp
    6854: 14001383     	b	0xb660 <write@plt>
    6858: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    685c: d50323bf     	autiasp
    6860: d65f03c0     	ret

0000000000006864 <__ubsan_handle_function_type_mismatch_minimal_abort>:
    6864: d503233f     	paciasp
    6868: f81f0ffe     	str	x30, [sp, #-0x10]!
    686c: b0ffffe0     	adrp	x0, 0x3000
    6870: 911f8800     	add	x0, x0, #0x7e2
    6874: 97fffe4b     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6878: b0ffffe0     	adrp	x0, 0x3000
    687c: 91200400     	add	x0, x0, #0x801
    6880: 97fffe5a     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006884 <__ubsan_handle_implicit_conversion_minimal>:
    6884: d503233f     	paciasp
    6888: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    688c: d50320ff     	xpaclri
    6890: aa1e03e0     	mov	x0, x30
    6894: 97fffe04     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6898: 36000160     	tbz	w0, #0x0, 0x68c4 <__ubsan_handle_implicit_conversion_minimal+0x40>
    689c: b0fffff3     	adrp	x19, 0x3000
    68a0: 910e4673     	add	x19, x19, #0x391
    68a4: aa1303e0     	mov	x0, x19
    68a8: 94001368     	bl	0xb648 <strlen@plt>
    68ac: aa0003e2     	mov	x2, x0
    68b0: 52800040     	mov	w0, #0x2                // =2
    68b4: aa1303e1     	mov	x1, x19
    68b8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    68bc: d50323bf     	autiasp
    68c0: 14001368     	b	0xb660 <write@plt>
    68c4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    68c8: d50323bf     	autiasp
    68cc: d65f03c0     	ret

00000000000068d0 <__ubsan_handle_implicit_conversion_minimal_abort>:
    68d0: d503233f     	paciasp
    68d4: f81f0ffe     	str	x30, [sp, #-0x10]!
    68d8: b0ffffe0     	adrp	x0, 0x3000
    68dc: 910e4400     	add	x0, x0, #0x391
    68e0: 97fffe30     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    68e4: b0ffffe0     	adrp	x0, 0x3000
    68e8: 91383400     	add	x0, x0, #0xe0d
    68ec: 97fffe3f     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000068f0 <__ubsan_handle_nonnull_arg_minimal>:
    68f0: d503233f     	paciasp
    68f4: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    68f8: d50320ff     	xpaclri
    68fc: aa1e03e0     	mov	x0, x30
    6900: 97fffde9     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6904: 36000160     	tbz	w0, #0x0, 0x6930 <__ubsan_handle_nonnull_arg_minimal+0x40>
    6908: b0fffff3     	adrp	x19, 0x3000
    690c: 912c7673     	add	x19, x19, #0xb1d
    6910: aa1303e0     	mov	x0, x19
    6914: 9400134d     	bl	0xb648 <strlen@plt>
    6918: aa0003e2     	mov	x2, x0
    691c: 52800040     	mov	w0, #0x2                // =2
    6920: aa1303e1     	mov	x1, x19
    6924: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6928: d50323bf     	autiasp
    692c: 1400134d     	b	0xb660 <write@plt>
    6930: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6934: d50323bf     	autiasp
    6938: d65f03c0     	ret

000000000000693c <__ubsan_handle_nonnull_arg_minimal_abort>:
    693c: d503233f     	paciasp
    6940: f81f0ffe     	str	x30, [sp, #-0x10]!
    6944: b0ffffe0     	adrp	x0, 0x3000
    6948: 912c7400     	add	x0, x0, #0xb1d
    694c: 97fffe15     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6950: b0ffffe0     	adrp	x0, 0x3000
    6954: 9119e800     	add	x0, x0, #0x67a
    6958: 97fffe24     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000695c <__ubsan_handle_nonnull_return_minimal>:
    695c: d503233f     	paciasp
    6960: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6964: d50320ff     	xpaclri
    6968: aa1e03e0     	mov	x0, x30
    696c: 97fffdce     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6970: 36000160     	tbz	w0, #0x0, 0x699c <__ubsan_handle_nonnull_return_minimal+0x40>
    6974: b0fffff3     	adrp	x19, 0x3000
    6978: 9117d273     	add	x19, x19, #0x5f4
    697c: aa1303e0     	mov	x0, x19
    6980: 94001332     	bl	0xb648 <strlen@plt>
    6984: aa0003e2     	mov	x2, x0
    6988: 52800040     	mov	w0, #0x2                // =2
    698c: aa1303e1     	mov	x1, x19
    6990: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6994: d50323bf     	autiasp
    6998: 14001332     	b	0xb660 <write@plt>
    699c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    69a0: d50323bf     	autiasp
    69a4: d65f03c0     	ret

00000000000069a8 <__ubsan_handle_nonnull_return_minimal_abort>:
    69a8: d503233f     	paciasp
    69ac: f81f0ffe     	str	x30, [sp, #-0x10]!
    69b0: b0ffffe0     	adrp	x0, 0x3000
    69b4: 9117d000     	add	x0, x0, #0x5f4
    69b8: 97fffdfa     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    69bc: b0ffffe0     	adrp	x0, 0x3000
    69c0: 91334000     	add	x0, x0, #0xcd0
    69c4: 97fffe09     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000069c8 <__ubsan_handle_nullability_arg_minimal>:
    69c8: d503233f     	paciasp
    69cc: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    69d0: d50320ff     	xpaclri
    69d4: aa1e03e0     	mov	x0, x30
    69d8: 97fffdb3     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    69dc: 36000160     	tbz	w0, #0x0, 0x6a08 <__ubsan_handle_nullability_arg_minimal+0x40>
    69e0: b0fffff3     	adrp	x19, 0x3000
    69e4: 91142673     	add	x19, x19, #0x509
    69e8: aa1303e0     	mov	x0, x19
    69ec: 94001317     	bl	0xb648 <strlen@plt>
    69f0: aa0003e2     	mov	x2, x0
    69f4: 52800040     	mov	w0, #0x2                // =2
    69f8: aa1303e1     	mov	x1, x19
    69fc: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6a00: d50323bf     	autiasp
    6a04: 14001317     	b	0xb660 <write@plt>
    6a08: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6a0c: d50323bf     	autiasp
    6a10: d65f03c0     	ret

0000000000006a14 <__ubsan_handle_nullability_arg_minimal_abort>:
    6a14: d503233f     	paciasp
    6a18: f81f0ffe     	str	x30, [sp, #-0x10]!
    6a1c: b0ffffe0     	adrp	x0, 0x3000
    6a20: 91142400     	add	x0, x0, #0x509
    6a24: 97fffddf     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6a28: b0ffffe0     	adrp	x0, 0x3000
    6a2c: 911a3400     	add	x0, x0, #0x68d
    6a30: 97fffdee     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006a34 <__ubsan_handle_nullability_return_minimal>:
    6a34: d503233f     	paciasp
    6a38: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6a3c: d50320ff     	xpaclri
    6a40: aa1e03e0     	mov	x0, x30
    6a44: 97fffd98     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6a48: 36000160     	tbz	w0, #0x0, 0x6a74 <__ubsan_handle_nullability_return_minimal+0x40>
    6a4c: b0fffff3     	adrp	x19, 0x3000
    6a50: 910eb673     	add	x19, x19, #0x3ad
    6a54: aa1303e0     	mov	x0, x19
    6a58: 940012fc     	bl	0xb648 <strlen@plt>
    6a5c: aa0003e2     	mov	x2, x0
    6a60: 52800040     	mov	w0, #0x2                // =2
    6a64: aa1303e1     	mov	x1, x19
    6a68: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6a6c: d50323bf     	autiasp
    6a70: 140012fc     	b	0xb660 <write@plt>
    6a74: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6a78: d50323bf     	autiasp
    6a7c: d65f03c0     	ret

0000000000006a80 <__ubsan_handle_nullability_return_minimal_abort>:
    6a80: d503233f     	paciasp
    6a84: f81f0ffe     	str	x30, [sp, #-0x10]!
    6a88: b0ffffe0     	adrp	x0, 0x3000
    6a8c: 910eb400     	add	x0, x0, #0x3ad
    6a90: 97fffdc4     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6a94: b0ffffe0     	adrp	x0, 0x3000
    6a98: 91339800     	add	x0, x0, #0xce6
    6a9c: 97fffdd3     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006aa0 <__ubsan_handle_pointer_overflow_minimal>:
    6aa0: d503233f     	paciasp
    6aa4: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6aa8: d50320ff     	xpaclri
    6aac: aa1e03e0     	mov	x0, x30
    6ab0: 97fffd7d     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6ab4: 36000160     	tbz	w0, #0x0, 0x6ae0 <__ubsan_handle_pointer_overflow_minimal+0x40>
    6ab8: b0fffff3     	adrp	x19, 0x3000
    6abc: 913aae73     	add	x19, x19, #0xeab
    6ac0: aa1303e0     	mov	x0, x19
    6ac4: 940012e1     	bl	0xb648 <strlen@plt>
    6ac8: aa0003e2     	mov	x2, x0
    6acc: 52800040     	mov	w0, #0x2                // =2
    6ad0: aa1303e1     	mov	x1, x19
    6ad4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6ad8: d50323bf     	autiasp
    6adc: 140012e1     	b	0xb660 <write@plt>
    6ae0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6ae4: d50323bf     	autiasp
    6ae8: d65f03c0     	ret

0000000000006aec <__ubsan_handle_pointer_overflow_minimal_abort>:
    6aec: d503233f     	paciasp
    6af0: f81f0ffe     	str	x30, [sp, #-0x10]!
    6af4: b0ffffe0     	adrp	x0, 0x3000
    6af8: 913aac00     	add	x0, x0, #0xeab
    6afc: 97fffda9     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6b00: b0ffffe0     	adrp	x0, 0x3000
    6b04: 91211800     	add	x0, x0, #0x846
    6b08: 97fffdb8     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006b0c <__ubsan_handle_cfi_check_fail_minimal>:
    6b0c: d503233f     	paciasp
    6b10: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6b14: d50320ff     	xpaclri
    6b18: aa1e03e0     	mov	x0, x30
    6b1c: 97fffd62     	bl	0x60a4 <__ubsan_handle_type_mismatch_minimal+0x4c>
    6b20: 36000160     	tbz	w0, #0x0, 0x6b4c <__ubsan_handle_cfi_check_fail_minimal+0x40>
    6b24: b0fffff3     	adrp	x19, 0x3000
    6b28: 91364273     	add	x19, x19, #0xd90
    6b2c: aa1303e0     	mov	x0, x19
    6b30: 940012c6     	bl	0xb648 <strlen@plt>
    6b34: aa0003e2     	mov	x2, x0
    6b38: 52800040     	mov	w0, #0x2                // =2
    6b3c: aa1303e1     	mov	x1, x19
    6b40: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6b44: d50323bf     	autiasp
    6b48: 140012c6     	b	0xb660 <write@plt>
    6b4c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6b50: d50323bf     	autiasp
    6b54: d65f03c0     	ret

0000000000006b58 <__ubsan_handle_cfi_check_fail_minimal_abort>:
    6b58: d503233f     	paciasp
    6b5c: f81f0ffe     	str	x30, [sp, #-0x10]!
    6b60: b0ffffe0     	adrp	x0, 0x3000
    6b64: 91364000     	add	x0, x0, #0xd90
    6b68: 97fffd8e     	bl	0x61a0 <__ubsan_handle_type_mismatch_minimal+0x148>
    6b6c: b0ffffe0     	adrp	x0, 0x3000
    6b70: 91369c00     	add	x0, x0, #0xda7
    6b74: 97fffd9d     	bl	0x61e8 <__ubsan_handle_type_mismatch_minimal_abort+0x20>
    6b78: d503233f     	paciasp
    6b7c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    6b80: 910003fd     	mov	x29, sp
    6b84: b40000e0     	cbz	x0, 0x6ba0 <__ubsan_handle_cfi_check_fail_minimal_abort+0x48>
    6b88: 39400008     	ldrb	w8, [x0]
    6b8c: 7100151f     	cmp	w8, #0x5
    6b90: 54000083     	b.lo	0x6ba0 <__ubsan_handle_cfi_check_fail_minimal_abort+0x48>
    6b94: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    6b98: d50323bf     	autiasp
    6b9c: d65f03c0     	ret
    6ba0: 52800040     	mov	w0, #0x2                // =2
    6ba4: 940012bb     	bl	0xb690 <abort@plt>
    6ba8: d503233f     	paciasp
    6bac: d10583ff     	sub	sp, sp, #0x160
    6bb0: a9117bfd     	stp	x29, x30, [sp, #0x110]
    6bb4: f90093fc     	str	x28, [sp, #0x120]
    6bb8: a9135ff8     	stp	x24, x23, [sp, #0x130]
    6bbc: a91457f6     	stp	x22, x21, [sp, #0x140]
    6bc0: a9154ff4     	stp	x20, x19, [sp, #0x150]
    6bc4: 910443fd     	add	x29, sp, #0x110
    6bc8: d53bd055     	mrs	x21, TPIDR_EL0
    6bcc: f94016a8     	ldr	x8, [x21, #0x28]
    6bd0: d0fffff3     	adrp	x19, 0x4000
    6bd4: 91030673     	add	x19, x19, #0xc1
    6bd8: b0ffffe2     	adrp	x2, 0x3000
    6bdc: 910fa842     	add	x2, x2, #0x3ea
    6be0: 528000c0     	mov	w0, #0x6                // =6
    6be4: aa1303e1     	mov	x1, x19
    6be8: 9101c3f6     	add	x22, sp, #0x70
    6bec: f81f83a8     	stur	x8, [x29, #-0x8]
    6bf0: 940012ae     	bl	0xb6a8 <__android_log_print@plt>
    6bf4: 52800140     	mov	w0, #0xa                // =10
    6bf8: 52800021     	mov	w1, #0x1                // =1
    6bfc: 940012b1     	bl	0xb6c0 <_ZN7android8hardware22configureRpcThreadpoolEmb@plt>
    6c00: b0ffffe2     	adrp	x2, 0x3000
    6c04: b0ffffe3     	adrp	x3, 0x3000
    6c08: 913a7c42     	add	x2, x2, #0xe9f
    6c0c: 91378463     	add	x3, x3, #0xde1
    6c10: 52800060     	mov	w0, #0x3                // =3
    6c14: aa1303e1     	mov	x1, x19
    6c18: 940012a4     	bl	0xb6a8 <__android_log_print@plt>
    6c1c: 52800040     	mov	w0, #0x2                // =2
    6c20: 940012ae     	bl	0xb6d8 <_Z22checkeSEClientRequired15ESE_CLIENT_INTF@plt>
    6c24: 940012b3     	bl	0xb6f0 <_Z21getJcopUpdateRequiredv@plt>
    6c28: f0000034     	adrp	x20, 0xd000
    6c2c: 3920a280     	strb	w0, [x20, #0x828]
    6c30: 940012b6     	bl	0xb708 <_Z19getLsUpdateRequiredv@plt>
    6c34: f0000033     	adrp	x19, 0xd000
    6c38: 3920c260     	strb	w0, [x19, #0x830]
    6c3c: 940012b9     	bl	0xb720 <_Z17getJcopUpdateIntfv@plt>
    6c40: 92401c08     	and	x8, x0, #0xff
    6c44: f0000038     	adrp	x24, 0xd000
    6c48: f9041f08     	str	x8, [x24, #0x838]
    6c4c: 940012bb     	bl	0xb738 <_Z15getLsUpdateIntfv@plt>
    6c50: 3960a288     	ldrb	w8, [x20, #0x828]
    6c54: 92401c09     	and	x9, x0, #0xff
    6c58: f0000037     	adrp	x23, 0xd000
    6c5c: f90422e9     	str	x9, [x23, #0x840]
    6c60: 34000068     	cbz	w8, 0x6c6c <__ubsan_handle_cfi_check_fail_minimal_abort+0x114>
    6c64: f9441f08     	ldr	x8, [x24, #0x838]
    6c68: b50000a8     	cbnz	x8, 0x6c7c <__ubsan_handle_cfi_check_fail_minimal_abort+0x124>
    6c6c: 72001c1f     	tst	w0, #0xff
    6c70: 540001e0     	b.eq	0x6cac <__ubsan_handle_cfi_check_fail_minimal_abort+0x154>
    6c74: 3960c268     	ldrb	w8, [x19, #0x830]
    6c78: 340001a8     	cbz	w8, 0x6cac <__ubsan_handle_cfi_check_fail_minimal_abort+0x154>
    6c7c: d0ffffe1     	adrp	x1, 0x4000
    6c80: d0ffffe2     	adrp	x2, 0x4000
    6c84: b0ffffe3     	adrp	x3, 0x3000
    6c88: 91030421     	add	x1, x1, #0xc1
    6c8c: 91006042     	add	x2, x2, #0x18
    6c90: 91192863     	add	x3, x3, #0x64a
    6c94: 528000c0     	mov	w0, #0x6                // =6
    6c98: 52800024     	mov	w4, #0x1                // =1
    6c9c: 52800033     	mov	w19, #0x1               // =1
    6ca0: 94001282     	bl	0xb6a8 <__android_log_print@plt>
    6ca4: f0000028     	adrp	x8, 0xd000
    6ca8: b9077913     	str	w19, [x8, #0x778]
    6cac: b0ffffe0     	adrp	x0, 0x3000
    6cb0: b0ffffe2     	adrp	x2, 0x3000
    6cb4: 6f00e400     	movi	v0.2d, #0000000000000000
    6cb8: 913ea800     	add	x0, x0, #0xfaa
    6cbc: 913c4c42     	add	x2, x2, #0xf13
    6cc0: 9101c3e1     	add	x1, sp, #0x70
    6cc4: 3c84c2c0     	stur	q0, [x22, #0x4c]
    6cc8: ad0182c0     	stp	q0, q0, [x22, #0x30]
    6ccc: 3d800ac0     	str	q0, [x22, #0x20]
    6cd0: ad0383e0     	stp	q0, q0, [sp, #0x70]
    6cd4: 3c85c3e0     	stur	q0, [sp, #0x5c]
    6cd8: ad0203e0     	stp	q0, q0, [sp, #0x40]
    6cdc: ad0103e0     	stp	q0, q0, [sp, #0x20]
    6ce0: 3d8007e0     	str	q0, [sp, #0x10]
    6ce4: 9400129b     	bl	0xb750 <property_get@plt>
    6ce8: b0ffffe0     	adrp	x0, 0x3000
    6cec: b0ffffe2     	adrp	x2, 0x3000
    6cf0: 911c9800     	add	x0, x0, #0x726
    6cf4: 91247042     	add	x2, x2, #0x91c
    6cf8: 910043e1     	add	x1, sp, #0x10
    6cfc: 94001295     	bl	0xb750 <property_get@plt>
    6d00: b94073e8     	ldr	w8, [sp, #0x70]
    6d04: b84733e9     	ldur	w9, [sp, #0x73]
    6d08: 528c2cea     	mov	w10, #0x6167            // =24935
    6d0c: 528cadcb     	mov	w11, #0x656e            // =25966
    6d10: 72adce4a     	movk	w10, #0x6e72, lsl #16
    6d14: 72a00e8b     	movk	w11, #0x74, lsl #16
    6d18: 4a0a0108     	eor	w8, w8, w10
    6d1c: 4a0b0129     	eor	w9, w9, w11
    6d20: 2a090108     	orr	w8, w8, w9
    6d24: 35000108     	cbnz	w8, 0x6d44 <__ubsan_handle_cfi_check_fail_minimal_abort+0x1ec>
    6d28: 794023e8     	ldrh	w8, [sp, #0x10]
    6d2c: 39404be9     	ldrb	w9, [sp, #0x12]
    6d30: 5289c92a     	mov	w10, #0x4e49            // =20041
    6d34: 4a0a0108     	eor	w8, w8, w10
    6d38: 2a090108     	orr	w8, w8, w9
    6d3c: 72003d1f     	tst	w8, #0xffff
    6d40: 54000ae0     	b.eq	0x6e9c <__ubsan_handle_cfi_check_fail_minimal_abort+0x344>
    6d44: f9403be8     	ldr	x8, [sp, #0x70]
    6d48: d28c2ce9     	mov	x9, #0x6167             // =24935
    6d4c: f2adce49     	movk	x9, #0x6e72, lsl #16
    6d50: f2ce8ca9     	movk	x9, #0x7465, lsl #32
    6d54: f2e00e09     	movk	x9, #0x70, lsl #48
    6d58: eb09011f     	cmp	x8, x9
    6d5c: 54000101     	b.ne	0x6d7c <__ubsan_handle_cfi_check_fail_minimal_abort+0x224>
    6d60: 794023e8     	ldrh	w8, [sp, #0x10]
    6d64: 39404be9     	ldrb	w9, [sp, #0x12]
    6d68: 5289c92a     	mov	w10, #0x4e49            // =20041
    6d6c: 4a0a0108     	eor	w8, w8, w10
    6d70: 2a090108     	orr	w8, w8, w9
    6d74: 72003d1f     	tst	w8, #0xffff
    6d78: 54000920     	b.eq	0x6e9c <__ubsan_handle_cfi_check_fail_minimal_abort+0x344>
    6d7c: 52800300     	mov	w0, #0x18               // =24
    6d80: f90007ff     	str	xzr, [sp, #0x8]
    6d84: 94001279     	bl	0xb768 <_Znwm@plt>
    6d88: aa0003f4     	mov	x20, x0
    6d8c: f8008e9f     	str	xzr, [x20, #0x8]!
    6d90: aa0003f3     	mov	x19, x0
    6d94: f900001f     	str	xzr, [x0]
    6d98: f900081f     	str	xzr, [x0, #0x10]
    6d9c: aa1403e0     	mov	x0, x20
    6da0: 94001278     	bl	0xb780 <_ZN7android7RefBaseC2Ev@plt>
    6da4: d0000028     	adrp	x8, 0xc000
    6da8: d0000029     	adrp	x9, 0xc000
    6dac: 91012108     	add	x8, x8, #0x48
    6db0: 91044129     	add	x9, x9, #0x110
    6db4: ca1303aa     	eor	x10, x29, x19
    6db8: 91006108     	add	x8, x8, #0x18
    6dbc: 9100e129     	add	x9, x9, #0x38
    6dc0: f13ffd5f     	cmp	x10, #0xfff
    6dc4: f9000268     	str	x8, [x19]
    6dc8: f9000289     	str	x9, [x20]
    6dcc: f90007f3     	str	x19, [sp, #0x8]
    6dd0: 54000068     	b.hi	0x6ddc <__ubsan_handle_cfi_check_fail_minimal_abort+0x284>
    6dd4: 94001271     	bl	0xb798 <_ZN7android23sp_report_stack_pointerEv@plt>
    6dd8: f9400268     	ldr	x8, [x19]
    6ddc: f85e8108     	ldur	x8, [x8, #-0x18]
    6de0: d0000034     	adrp	x20, 0xc000
    6de4: 91044294     	add	x20, x20, #0x110
    6de8: 8b080273     	add	x19, x19, x8
    6dec: f9400261     	ldr	x1, [x19]
    6df0: 9100e288     	add	x8, x20, #0x38
    6df4: eb08003f     	cmp	x1, x8
    6df8: 54001681     	b.ne	0x70c8 <__ubsan_handle_cfi_check_fail_minimal_abort+0x570>
    6dfc: 910023e1     	add	x1, sp, #0x8
    6e00: aa1303e0     	mov	x0, x19
    6e04: 9400126b     	bl	0xb7b0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    6e08: f94007f3     	ldr	x19, [sp, #0x8]
    6e0c: d0000028     	adrp	x8, 0xc000
    6e10: 91012108     	add	x8, x8, #0x48
    6e14: 91006108     	add	x8, x8, #0x18
    6e18: f9400261     	ldr	x1, [x19]
    6e1c: eb08003f     	cmp	x1, x8
    6e20: 54001601     	b.ne	0x70e0 <__ubsan_handle_cfi_check_fail_minimal_abort+0x588>
    6e24: 528a6ca9     	mov	w9, #0x5365             // =21349
    6e28: 52800108     	mov	w8, #0x8                // =8
    6e2c: 72a628a9     	movk	w9, #0x3145, lsl #16
    6e30: d10103a1     	sub	x1, x29, #0x40
    6e34: aa1303e0     	mov	x0, x19
    6e38: a93c7fbf     	stp	xzr, xzr, [x29, #-0x40]
    6e3c: f81d03bf     	stur	xzr, [x29, #-0x30]
    6e40: 381c03a8     	sturb	w8, [x29, #-0x40]
    6e44: b80612c9     	stur	w9, [x22, #0x61]
    6e48: 381c53bf     	sturb	wzr, [x29, #-0x3b]
    6e4c: 9400125f     	bl	0xb7c8 <_ZN7android8hardware14secure_element4V1_214ISecureElement17registerAsServiceERKNSt3__112basic_stringIcNS4_11char_traitsIcEENS4_9allocatorIcEEEE@plt>
    6e50: 385c03a8     	ldurb	w8, [x29, #-0x40]
    6e54: 2a0003f3     	mov	w19, w0
    6e58: 36000068     	tbz	w8, #0x0, 0x6e64 <__ubsan_handle_cfi_check_fail_minimal_abort+0x30c>
    6e5c: f85d03a0     	ldur	x0, [x29, #-0x30]
    6e60: 94001260     	bl	0xb7e0 <_ZdlPv@plt>
    6e64: 35001233     	cbnz	w19, 0x70a8 <__ubsan_handle_cfi_check_fail_minimal_abort+0x550>
    6e68: f94007e8     	ldr	x8, [sp, #0x8]
    6e6c: b4000248     	cbz	x8, 0x6eb4 <__ubsan_handle_cfi_check_fail_minimal_abort+0x35c>
    6e70: f9400109     	ldr	x9, [x8]
    6e74: f85e8129     	ldur	x9, [x9, #-0x18]
    6e78: 8b090113     	add	x19, x8, x9
    6e7c: f9400261     	ldr	x1, [x19]
    6e80: 9100e288     	add	x8, x20, #0x38
    6e84: eb08003f     	cmp	x1, x8
    6e88: 54001381     	b.ne	0x70f8 <__ubsan_handle_cfi_check_fail_minimal_abort+0x5a0>
    6e8c: 910023e1     	add	x1, sp, #0x8
    6e90: aa1303e0     	mov	x0, x19
    6e94: 94001259     	bl	0xb7f8 <_ZNK7android7RefBase9decStrongEPKv@plt>
    6e98: 14000007     	b	0x6eb4 <__ubsan_handle_cfi_check_fail_minimal_abort+0x35c>
    6e9c: d0ffffe1     	adrp	x1, 0x4000
    6ea0: b0ffffe2     	adrp	x2, 0x3000
    6ea4: 91030421     	add	x1, x1, #0xc1
    6ea8: 912a6842     	add	x2, x2, #0xa9a
    6eac: 528000c0     	mov	w0, #0x6                // =6
    6eb0: 940011fe     	bl	0xb6a8 <__android_log_print@plt>
    6eb4: d0ffffe1     	adrp	x1, 0x4000
    6eb8: b0ffffe2     	adrp	x2, 0x3000
    6ebc: b0ffffe3     	adrp	x3, 0x3000
    6ec0: 91030421     	add	x1, x1, #0xc1
    6ec4: 913a7c42     	add	x2, x2, #0xe9f
    6ec8: 9125d863     	add	x3, x3, #0x976
    6ecc: 52800060     	mov	w0, #0x3                // =3
    6ed0: 940011f6     	bl	0xb6a8 <__android_log_print@plt>
    6ed4: 94001207     	bl	0xb6f0 <_Z21getJcopUpdateRequiredv@plt>
    6ed8: 72001c1f     	tst	w0, #0xff
    6edc: 54000260     	b.eq	0x6f28 <__ubsan_handle_cfi_check_fail_minimal_abort+0x3d0>
    6ee0: f9441f08     	ldr	x8, [x24, #0x838]
    6ee4: f100091f     	cmp	x8, #0x2
    6ee8: 54000500     	b.eq	0x6f88 <__ubsan_handle_cfi_check_fail_minimal_abort+0x430>
    6eec: f100051f     	cmp	x8, #0x1
    6ef0: 540001c1     	b.ne	0x6f28 <__ubsan_handle_cfi_check_fail_minimal_abort+0x3d0>
    6ef4: d0ffffe1     	adrp	x1, 0x4000
    6ef8: d0ffffe2     	adrp	x2, 0x4000
    6efc: b0ffffe3     	adrp	x3, 0x3000
    6f00: 91030421     	add	x1, x1, #0xc1
    6f04: 91006042     	add	x2, x2, #0x18
    6f08: 91192863     	add	x3, x3, #0x64a
    6f0c: 528000c0     	mov	w0, #0x6                // =6
    6f10: 52800044     	mov	w4, #0x2                // =2
    6f14: 52800053     	mov	w19, #0x2               // =2
    6f18: 940011e4     	bl	0xb6a8 <__android_log_print@plt>
    6f1c: f0000028     	adrp	x8, 0xd000
    6f20: b9077913     	str	w19, [x8, #0x778]
    6f24: 14000053     	b	0x7070 <__ubsan_handle_cfi_check_fail_minimal_abort+0x518>
    6f28: f0000033     	adrp	x19, 0xd000
    6f2c: b9477a68     	ldr	w8, [x19, #0x778]
    6f30: 7100091f     	cmp	w8, #0x2
    6f34: 54000660     	b.eq	0x7000 <__ubsan_handle_cfi_check_fail_minimal_abort+0x4a8>
    6f38: 940011f4     	bl	0xb708 <_Z19getLsUpdateRequiredv@plt>
    6f3c: 72001c1f     	tst	w0, #0xff
    6f40: 540003e0     	b.eq	0x6fbc <__ubsan_handle_cfi_check_fail_minimal_abort+0x464>
    6f44: f94422e8     	ldr	x8, [x23, #0x840]
    6f48: f100091f     	cmp	x8, #0x2
    6f4c: 54000440     	b.eq	0x6fd4 <__ubsan_handle_cfi_check_fail_minimal_abort+0x47c>
    6f50: f100051f     	cmp	x8, #0x1
    6f54: 54000341     	b.ne	0x6fbc <__ubsan_handle_cfi_check_fail_minimal_abort+0x464>
    6f58: d0ffffe1     	adrp	x1, 0x4000
    6f5c: d0ffffe2     	adrp	x2, 0x4000
    6f60: b0ffffe3     	adrp	x3, 0x3000
    6f64: 91030421     	add	x1, x1, #0xc1
    6f68: 91006042     	add	x2, x2, #0x18
    6f6c: 91192863     	add	x3, x3, #0x64a
    6f70: 528000c0     	mov	w0, #0x6                // =6
    6f74: 52800084     	mov	w4, #0x4                // =4
    6f78: 52800094     	mov	w20, #0x4               // =4
    6f7c: 940011cb     	bl	0xb6a8 <__android_log_print@plt>
    6f80: b9077a74     	str	w20, [x19, #0x778]
    6f84: 1400003b     	b	0x7070 <__ubsan_handle_cfi_check_fail_minimal_abort+0x518>
    6f88: d0ffffe1     	adrp	x1, 0x4000
    6f8c: d0ffffe2     	adrp	x2, 0x4000
    6f90: b0ffffe3     	adrp	x3, 0x3000
    6f94: 91030421     	add	x1, x1, #0xc1
    6f98: 91006042     	add	x2, x2, #0x18
    6f9c: 91192863     	add	x3, x3, #0x64a
    6fa0: 528000c0     	mov	w0, #0x6                // =6
    6fa4: 52800044     	mov	w4, #0x2                // =2
    6fa8: 52800053     	mov	w19, #0x2               // =2
    6fac: 940011bf     	bl	0xb6a8 <__android_log_print@plt>
    6fb0: f0000028     	adrp	x8, 0xd000
    6fb4: b9077913     	str	w19, [x8, #0x778]
    6fb8: 14000012     	b	0x7000 <__ubsan_handle_cfi_check_fail_minimal_abort+0x4a8>
    6fbc: b9477a68     	ldr	w8, [x19, #0x778]
    6fc0: 7100111f     	cmp	w8, #0x4
    6fc4: 540001e0     	b.eq	0x7000 <__ubsan_handle_cfi_check_fail_minimal_abort+0x4a8>
    6fc8: 7100091f     	cmp	w8, #0x2
    6fcc: 540001a0     	b.eq	0x7000 <__ubsan_handle_cfi_check_fail_minimal_abort+0x4a8>
    6fd0: 14000028     	b	0x7070 <__ubsan_handle_cfi_check_fail_minimal_abort+0x518>
    6fd4: d0ffffe1     	adrp	x1, 0x4000
    6fd8: d0ffffe2     	adrp	x2, 0x4000
    6fdc: b0ffffe3     	adrp	x3, 0x3000
    6fe0: 91030421     	add	x1, x1, #0xc1
    6fe4: 91006042     	add	x2, x2, #0x18
    6fe8: 91192863     	add	x3, x3, #0x64a
    6fec: 528000c0     	mov	w0, #0x6                // =6
    6ff0: 52800084     	mov	w4, #0x4                // =4
    6ff4: 52800094     	mov	w20, #0x4               // =4
    6ff8: 940011ac     	bl	0xb6a8 <__android_log_print@plt>
    6ffc: b9077a74     	str	w20, [x19, #0x778]
    7000: 6f00e400     	movi	v0.2d, #0000000000000000
    7004: d10103a0     	sub	x0, x29, #0x40
    7008: f90007ff     	str	xzr, [sp, #0x8]
    700c: f81f03bf     	stur	xzr, [x29, #-0x10]
    7010: ad0382c0     	stp	q0, q0, [x22, #0x70]
    7014: 3d801ac0     	str	q0, [x22, #0x60]
    7018: 940011fe     	bl	0xb810 <pthread_attr_init@plt>
    701c: d10103a0     	sub	x0, x29, #0x40
    7020: 52800021     	mov	w1, #0x1                // =1
    7024: 94001201     	bl	0xb828 <pthread_attr_setdetachstate@plt>
    7028: 90000022     	adrp	x2, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    702c: 91182042     	add	x2, x2, #0x608
    7030: 910023e0     	add	x0, sp, #0x8
    7034: d10103a1     	sub	x1, x29, #0x40
    7038: aa1f03e3     	mov	x3, xzr
    703c: 94001201     	bl	0xb840 <pthread_create@plt>
    7040: 90ffffe8     	adrp	x8, 0x3000
    7044: b0ffffe9     	adrp	x9, 0x4000
    7048: 9137d908     	add	x8, x8, #0xdf6
    704c: 91009d29     	add	x9, x9, #0x27
    7050: 7100001f     	cmp	w0, #0x0
    7054: b0ffffe1     	adrp	x1, 0x4000
    7058: 9a880122     	csel	x2, x9, x8, eq
    705c: 91030421     	add	x1, x1, #0xc1
    7060: 52800060     	mov	w0, #0x3                // =3
    7064: 94001191     	bl	0xb6a8 <__android_log_print@plt>
    7068: d10103a0     	sub	x0, x29, #0x40
    706c: 940011fb     	bl	0xb858 <pthread_attr_destroy@plt>
    7070: 94001200     	bl	0xb870 <_ZN7android8hardware17joinRpcThreadpoolEv@plt>
    7074: f94016a8     	ldr	x8, [x21, #0x28]
    7078: f85f83a9     	ldur	x9, [x29, #-0x8]
    707c: eb09011f     	cmp	x8, x9
    7080: 54000481     	b.ne	0x7110 <__ubsan_handle_cfi_check_fail_minimal_abort+0x5b8>
    7084: a9554ff4     	ldp	x20, x19, [sp, #0x150]
    7088: a95457f6     	ldp	x22, x21, [sp, #0x140]
    708c: a9535ff8     	ldp	x24, x23, [sp, #0x130]
    7090: f94093fc     	ldr	x28, [sp, #0x120]
    7094: a9517bfd     	ldp	x29, x30, [sp, #0x110]
    7098: 2a1f03e0     	mov	w0, wzr
    709c: 910583ff     	add	sp, sp, #0x160
    70a0: d50323bf     	autiasp
    70a4: d65f03c0     	ret
    70a8: 90ffffe0     	adrp	x0, 0x3000
    70ac: b0ffffe1     	adrp	x1, 0x4000
    70b0: 90ffffe2     	adrp	x2, 0x3000
    70b4: 9121d400     	add	x0, x0, #0x875
    70b8: 91030421     	add	x1, x1, #0xc1
    70bc: 91249c42     	add	x2, x2, #0x927
    70c0: 2a1303e3     	mov	w3, w19
    70c4: 940011f1     	bl	0xb888 <__android_log_assert@plt>
    70c8: d29ef500     	mov	x0, #0xf7a8             // =63400
    70cc: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    70d0: f2ca35e0     	movk	x0, #0x51af, lsl #32
    70d4: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    70d8: 940011f2     	bl	0xb8a0 <__cfi_slowpath@plt>
    70dc: 17ffff48     	b	0x6dfc <__ubsan_handle_cfi_check_fail_minimal_abort+0x2a4>
    70e0: d2966520     	mov	x0, #0xb329             // =45865
    70e4: f2a64080     	movk	x0, #0x3204, lsl #16
    70e8: f2d96520     	movk	x0, #0xcb29, lsl #32
    70ec: f2f3b140     	movk	x0, #0x9d8a, lsl #48
    70f0: 940011ec     	bl	0xb8a0 <__cfi_slowpath@plt>
    70f4: 17ffff4c     	b	0x6e24 <__ubsan_handle_cfi_check_fail_minimal_abort+0x2cc>
    70f8: d29ef500     	mov	x0, #0xf7a8             // =63400
    70fc: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    7100: f2ca35e0     	movk	x0, #0x51af, lsl #32
    7104: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    7108: 940011e6     	bl	0xb8a0 <__cfi_slowpath@plt>
    710c: 17ffff60     	b	0x6e8c <__ubsan_handle_cfi_check_fail_minimal_abort+0x334>
    7110: 940011ea     	bl	0xb8b8 <__stack_chk_fail@plt>
		...

0000000000008000 <__cfi_check>:
    8000: d503245f     	bti	c
    8004: d29ea8c8     	mov	x8, #0xf546             // =62790
    8008: f2a89508     	movk	x8, #0x44a8, lsl #16
    800c: f2cebfa8     	movk	x8, #0x75fd, lsl #32
    8010: f2fc4488     	movk	x8, #0xe224, lsl #48
    8014: eb08001f     	cmp	x0, x8
    8018: 540003ac     	b.gt	0x808c <__cfi_check+0x8c>
    801c: d2848308     	mov	x8, #0x2418             // =9240
    8020: f2bb8cc8     	movk	x8, #0xdc66, lsl #16
    8024: f2c91f48     	movk	x8, #0x48fa, lsl #32
    8028: f2f74508     	movk	x8, #0xba28, lsl #48
    802c: eb08001f     	cmp	x0, x8
    8030: 540005cd     	b.le	0x80e8 <__cfi_check+0xe8>
    8034: d29a38c8     	mov	x8, #0xd1c6             // =53702
    8038: f2acea88     	movk	x8, #0x6754, lsl #16
    803c: f2debe08     	movk	x8, #0xf5f0, lsl #32
    8040: f2f84768     	movk	x8, #0xc23b, lsl #48
    8044: eb08001f     	cmp	x0, x8
    8048: 54000a6c     	b.gt	0x8194 <__cfi_check+0x194>
    804c: d2848328     	mov	x8, #0x2419             // =9241
    8050: f2bb8cc8     	movk	x8, #0xdc66, lsl #16
    8054: f2c91f48     	movk	x8, #0x48fa, lsl #32
    8058: f2f74508     	movk	x8, #0xba28, lsl #48
    805c: eb08001f     	cmp	x0, x8
    8060: 54000dc0     	b.eq	0x8218 <__cfi_check+0x218>
    8064: d29ef508     	mov	x8, #0xf7a8             // =63400
    8068: f2a59b88     	movk	x8, #0x2cdc, lsl #16
    806c: f2ca35e8     	movk	x8, #0x51af, lsl #32
    8070: f2f7e5a8     	movk	x8, #0xbf2d, lsl #48
    8074: eb08001f     	cmp	x0, x8
    8078: 54000e21     	b.ne	0x823c <__cfi_check+0x23c>
    807c: 90000028     	adrp	x8, 0xc000
    8080: 91044108     	add	x8, x8, #0x110
    8084: 9100e108     	add	x8, x8, #0x38
    8088: 14000052     	b	0x81d0 <__cfi_check+0x1d0>
    808c: d2881788     	mov	x8, #0x40bc             // =16572
    8090: f2ba9ba8     	movk	x8, #0xd4dd, lsl #16
    8094: f2cab028     	movk	x8, #0x5581, lsl #32
    8098: f2e06c48     	movk	x8, #0x362, lsl #48
    809c: eb08001f     	cmp	x0, x8
    80a0: 5400050d     	b.le	0x8140 <__cfi_check+0x140>
    80a4: d2959548     	mov	x8, #0xacaa             // =44202
    80a8: f2bac1a8     	movk	x8, #0xd60d, lsl #16
    80ac: f2ca2ec8     	movk	x8, #0x5176, lsl #32
    80b0: f2ec0bc8     	movk	x8, #0x605e, lsl #48
    80b4: eb08001f     	cmp	x0, x8
    80b8: 5400092c     	b.gt	0x81dc <__cfi_check+0x1dc>
    80bc: d28817a8     	mov	x8, #0x40bd             // =16573
    80c0: f2ba9ba8     	movk	x8, #0xd4dd, lsl #16
    80c4: f2cab028     	movk	x8, #0x5581, lsl #32
    80c8: f2e06c48     	movk	x8, #0x362, lsl #48
    80cc: eb08001f     	cmp	x0, x8
    80d0: 54000aa0     	b.eq	0x8224 <__cfi_check+0x224>
    80d4: d28ae9a8     	mov	x8, #0x574d             // =22349
    80d8: f2b9bfa8     	movk	x8, #0xcdfd, lsl #16
    80dc: f2ddc088     	movk	x8, #0xee04, lsl #32
    80e0: f2eab0a8     	movk	x8, #0x5585, lsl #48
    80e4: 14000036     	b	0x81bc <__cfi_check+0x1bc>
    80e8: d29ea808     	mov	x8, #0xf540             // =62784
    80ec: f2ad07e8     	movk	x8, #0x683f, lsl #16
    80f0: f2cc55c8     	movk	x8, #0x62ae, lsl #32
    80f4: f2f19668     	movk	x8, #0x8cb3, lsl #48
    80f8: eb08001f     	cmp	x0, x8
    80fc: 54000ae0     	b.eq	0x8258 <__cfi_check+0x258>
    8100: d2966528     	mov	x8, #0xb329             // =45865
    8104: f2a64088     	movk	x8, #0x3204, lsl #16
    8108: f2d96528     	movk	x8, #0xcb29, lsl #32
    810c: f2f3b148     	movk	x8, #0x9d8a, lsl #48
    8110: eb08001f     	cmp	x0, x8
    8114: 54000580     	b.eq	0x81c4 <__cfi_check+0x1c4>
    8118: d281f028     	mov	x8, #0xf81              // =3969
    811c: f2a02108     	movk	x8, #0x108, lsl #16
    8120: f2d503c8     	movk	x8, #0xa81e, lsl #32
    8124: f2f5fa28     	movk	x8, #0xafd1, lsl #48
    8128: eb08001f     	cmp	x0, x8
    812c: 54000881     	b.ne	0x823c <__cfi_check+0x23c>
    8130: 90000028     	adrp	x8, 0xc000
    8134: 9105e108     	add	x8, x8, #0x178
    8138: 91004108     	add	x8, x8, #0x10
    813c: 14000025     	b	0x81d0 <__cfi_check+0x1d0>
    8140: d29ea8e8     	mov	x8, #0xf547             // =62791
    8144: f2a89508     	movk	x8, #0x44a8, lsl #16
    8148: f2cebfa8     	movk	x8, #0x75fd, lsl #32
    814c: f2fc4488     	movk	x8, #0xe224, lsl #48
    8150: eb08001f     	cmp	x0, x8
    8154: 54000880     	b.eq	0x8264 <__cfi_check+0x264>
    8158: d2914e88     	mov	x8, #0x8a74             // =35444
    815c: f2b4a748     	movk	x8, #0xa53a, lsl #16
    8160: f2ca0e08     	movk	x8, #0x5070, lsl #32
    8164: f2fd0a68     	movk	x8, #0xe853, lsl #48
    8168: eb08001f     	cmp	x0, x8
    816c: 540002c0     	b.eq	0x81c4 <__cfi_check+0x1c4>
    8170: d28488a8     	mov	x8, #0x2445             // =9285
    8174: f2a52488     	movk	x8, #0x2924, lsl #16
    8178: f2d487c8     	movk	x8, #0xa43e, lsl #32
    817c: f2e05668     	movk	x8, #0x2b3, lsl #48
    8180: eb08001f     	cmp	x0, x8
    8184: 540005c1     	b.ne	0x823c <__cfi_check+0x23c>
    8188: f0000008     	adrp	x8, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    818c: 91172108     	add	x8, x8, #0x5c8
    8190: 14000010     	b	0x81d0 <__cfi_check+0x1d0>
    8194: d29a38e8     	mov	x8, #0xd1c7             // =53703
    8198: f2acea88     	movk	x8, #0x6754, lsl #16
    819c: f2debe08     	movk	x8, #0xf5f0, lsl #32
    81a0: f2f84768     	movk	x8, #0xc23b, lsl #48
    81a4: eb08001f     	cmp	x0, x8
    81a8: 540000e0     	b.eq	0x81c4 <__cfi_check+0x1c4>
    81ac: d2981fa8     	mov	x8, #0xc0fd             // =49405
    81b0: f2b28608     	movk	x8, #0x9430, lsl #16
    81b4: f2dbdf88     	movk	x8, #0xdefc, lsl #32
    81b8: f2fc3d88     	movk	x8, #0xe1ec, lsl #48
    81bc: eb08001f     	cmp	x0, x8
    81c0: 540003e1     	b.ne	0x823c <__cfi_check+0x23c>
    81c4: 90000028     	adrp	x8, 0xc000
    81c8: 91012108     	add	x8, x8, #0x48
    81cc: 91006108     	add	x8, x8, #0x18
    81d0: eb08003f     	cmp	x1, x8
    81d4: 54000341     	b.ne	0x823c <__cfi_check+0x23c>
    81d8: d65f03c0     	ret
    81dc: d2959568     	mov	x8, #0xacab             // =44203
    81e0: f2bac1a8     	movk	x8, #0xd60d, lsl #16
    81e4: f2ca2ec8     	movk	x8, #0x5176, lsl #32
    81e8: f2ec0bc8     	movk	x8, #0x605e, lsl #48
    81ec: eb08001f     	cmp	x0, x8
    81f0: 54000400     	b.eq	0x8270 <__cfi_check+0x270>
    81f4: d2979aa8     	mov	x8, #0xbcd5             // =48341
    81f8: f2af5b08     	movk	x8, #0x7ad8, lsl #16
    81fc: f2d41f68     	movk	x8, #0xa0fb, lsl #32
    8200: f2efc088     	movk	x8, #0x7e04, lsl #48
    8204: eb08001f     	cmp	x0, x8
    8208: 540001a1     	b.ne	0x823c <__cfi_check+0x23c>
    820c: f0000008     	adrp	x8, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    8210: 9117a108     	add	x8, x8, #0x5e8
    8214: 14000006     	b	0x822c <__cfi_check+0x22c>
    8218: f0000008     	adrp	x8, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    821c: 91174108     	add	x8, x8, #0x5d0
    8220: 17ffffec     	b	0x81d0 <__cfi_check+0x1d0>
    8224: f0000008     	adrp	x8, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    8228: 91176108     	add	x8, x8, #0x5d8
    822c: cb080028     	sub	x8, x1, x8
    8230: 93c80d08     	ror	x8, x8, #0x3
    8234: f100091f     	cmp	x8, #0x2
    8238: 54fffd03     	b.lo	0x81d8 <__cfi_check+0x1d8>
    823c: d503233f     	paciasp
    8240: f81f0ffe     	str	x30, [sp, #-0x10]!
    8244: aa0203e0     	mov	x0, x2
    8248: 97fffa4c     	bl	0x6b78 <__ubsan_handle_cfi_check_fail_minimal_abort+0x20>
    824c: f84107fe     	ldr	x30, [sp], #0x10
    8250: d50323bf     	autiasp
    8254: d65f03c0     	ret
    8258: f0000008     	adrp	x8, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    825c: 91182108     	add	x8, x8, #0x608
    8260: 17ffffdc     	b	0x81d0 <__cfi_check+0x1d0>
    8264: f0000008     	adrp	x8, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    8268: 9117e108     	add	x8, x8, #0x5f8
    826c: 17ffffd9     	b	0x81d0 <__cfi_check+0x1d0>
    8270: f0000008     	adrp	x8, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    8274: 91180108     	add	x8, x8, #0x600
    8278: 17ffffd6     	b	0x81d0 <__cfi_check+0x1d0>
    827c: d503233f     	paciasp
    8280: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8284: f9000bf3     	str	x19, [sp, #0x10]
    8288: 910003fd     	mov	x29, sp
    828c: b0000033     	adrp	x19, 0xd000
    8290: b0000021     	adrp	x1, 0xd000
    8294: 90000000     	adrp	x0, 0x8000 <__cfi_check>
    8298: 911b2273     	add	x19, x19, #0x6c8
    829c: 911e0021     	add	x1, x1, #0x780
    82a0: 910f0000     	add	x0, x0, #0x3c0
    82a4: aa1303e2     	mov	x2, x19
    82a8: f900003f     	str	xzr, [x1]
    82ac: 94000d89     	bl	0xb8d0 <__cxa_atexit@plt>
    82b0: aa1303e2     	mov	x2, x19
    82b4: f9400bf3     	ldr	x19, [sp, #0x10]
    82b8: b0000021     	adrp	x1, 0xd000
    82bc: 911e2021     	add	x1, x1, #0x788
    82c0: 90000000     	adrp	x0, 0x8000 <__cfi_check>
    82c4: 910f0000     	add	x0, x0, #0x3c0
    82c8: f900003f     	str	xzr, [x1]
    82cc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    82d0: d50323bf     	autiasp
    82d4: 14000d7f     	b	0xb8d0 <__cxa_atexit@plt>
    82d8: d503233f     	paciasp
    82dc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    82e0: f9000bf3     	str	x19, [sp, #0x10]
    82e4: 910003fd     	mov	x29, sp
    82e8: 90000020     	adrp	x0, 0xc000
    82ec: f9424400     	ldr	x0, [x0, #0x488]
    82f0: b0000033     	adrp	x19, 0xd000
    82f4: b0000021     	adrp	x1, 0xd000
    82f8: 911b2273     	add	x19, x19, #0x6c8
    82fc: 911e4021     	add	x1, x1, #0x790
    8300: aa1303e2     	mov	x2, x19
    8304: 94000d73     	bl	0xb8d0 <__cxa_atexit@plt>
    8308: b0000021     	adrp	x1, 0xd000
    830c: 90000000     	adrp	x0, 0x8000 <__cfi_check>
    8310: 911ee021     	add	x1, x1, #0x7b8
    8314: 910f0000     	add	x0, x0, #0x3c0
    8318: aa1303e2     	mov	x2, x19
    831c: f900003f     	str	xzr, [x1]
    8320: 94000d6c     	bl	0xb8d0 <__cxa_atexit@plt>
    8324: aa1303e2     	mov	x2, x19
    8328: f9400bf3     	ldr	x19, [sp, #0x10]
    832c: b0000021     	adrp	x1, 0xd000
    8330: 911f0021     	add	x1, x1, #0x7c0
    8334: 90000000     	adrp	x0, 0x8000 <__cfi_check>
    8338: 910f0000     	add	x0, x0, #0x3c0
    833c: f900003f     	str	xzr, [x1]
    8340: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8344: d50323bf     	autiasp
    8348: 14000d62     	b	0xb8d0 <__cxa_atexit@plt>
    834c: d503233f     	paciasp
    8350: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8354: f9000bf3     	str	x19, [sp, #0x10]
    8358: 910003fd     	mov	x29, sp
    835c: b0000033     	adrp	x19, 0xd000
    8360: 911f2273     	add	x19, x19, #0x7c8
    8364: 52800128     	mov	w8, #0x9                // =9
    8368: 52800120     	mov	w0, #0x9                // =9
    836c: a9007e7f     	stp	xzr, xzr, [x19]
    8370: b9000a68     	str	w8, [x19, #0x8]
    8374: 94000d5d     	bl	0xb8e8 <_Znam@plt>
    8378: 90ffffe8     	adrp	x8, 0x4000
    837c: fd40a900     	ldr	d0, [x8, #0x150]
    8380: 52801de9     	mov	w9, #0xef               // =239
    8384: f9000260     	str	x0, [x19]
    8388: 39002009     	strb	w9, [x0, #0x8]
    838c: fd000000     	str	d0, [x0]
    8390: d0000000     	adrp	x0, 0xa000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1ad0>
    8394: b0000022     	adrp	x2, 0xd000
    8398: 52800028     	mov	w8, #0x1                // =1
    839c: 91248000     	add	x0, x0, #0x920
    83a0: 911b2042     	add	x2, x2, #0x6c8
    83a4: aa1303e1     	mov	x1, x19
    83a8: 39003268     	strb	w8, [x19, #0xc]
    83ac: 94000d49     	bl	0xb8d0 <__cxa_atexit@plt>
    83b0: f9400bf3     	ldr	x19, [sp, #0x10]
    83b4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    83b8: d50323bf     	autiasp
    83bc: d65f03c0     	ret
    83c0: d503233f     	paciasp
    83c4: d10083ff     	sub	sp, sp, #0x20
    83c8: a9017bfd     	stp	x29, x30, [sp, #0x10]
    83cc: 910043fd     	add	x29, sp, #0x10
    83d0: f9400009     	ldr	x9, [x0]
    83d4: b4000209     	cbz	x9, 0x8414 <__cfi_check+0x414>
    83d8: f940012a     	ldr	x10, [x9]
    83dc: aa0003e8     	mov	x8, x0
    83e0: f85e814a     	ldur	x10, [x10, #-0x18]
    83e4: 8b0a0120     	add	x0, x9, x10
    83e8: f9400001     	ldr	x1, [x0]
    83ec: 90000029     	adrp	x9, 0xc000
    83f0: 91044129     	add	x9, x9, #0x110
    83f4: 9100e129     	add	x9, x9, #0x38
    83f8: eb09003f     	cmp	x1, x9
    83fc: 54000141     	b.ne	0x8424 <__cfi_check+0x424>
    8400: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    8404: aa0803e1     	mov	x1, x8
    8408: 910083ff     	add	sp, sp, #0x20
    840c: d50323bf     	autiasp
    8410: 14000cfa     	b	0xb7f8 <_ZNK7android7RefBase9decStrongEPKv@plt>
    8414: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    8418: 910083ff     	add	sp, sp, #0x20
    841c: d50323bf     	autiasp
    8420: d65f03c0     	ret
    8424: a90003e8     	stp	x8, x0, [sp]
    8428: d29ef500     	mov	x0, #0xf7a8             // =63400
    842c: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    8430: f2ca35e0     	movk	x0, #0x51af, lsl #32
    8434: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    8438: 94000d1a     	bl	0xb8a0 <__cfi_slowpath@plt>
    843c: a94003e8     	ldp	x8, x0, [sp]
    8440: 17fffff0     	b	0x8400 <__cfi_check+0x400>

0000000000008444 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_>:
    8444: d503233f     	paciasp
    8448: d10103ff     	sub	sp, sp, #0x40
    844c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    8450: a90257f6     	stp	x22, x21, [sp, #0x20]
    8454: a9034ff4     	stp	x20, x19, [sp, #0x30]
    8458: 910043fd     	add	x29, sp, #0x10
    845c: f9400015     	ldr	x21, [x0]
    8460: f9400034     	ldr	x20, [x1]
    8464: 90000036     	adrp	x22, 0xc000
    8468: aa0003f3     	mov	x19, x0
    846c: 910442d6     	add	x22, x22, #0x110
    8470: b4000154     	cbz	x20, 0x8498 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_+0x54>
    8474: f9400288     	ldr	x8, [x20]
    8478: f85e8108     	ldur	x8, [x8, #-0x18]
    847c: 8b080280     	add	x0, x20, x8
    8480: f9400001     	ldr	x1, [x0]
    8484: 9100e2c8     	add	x8, x22, #0x38
    8488: eb08003f     	cmp	x1, x8
    848c: 54000321     	b.ne	0x84f0 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_+0xac>
    8490: aa1303e1     	mov	x1, x19
    8494: 94000cc7     	bl	0xb7b0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    8498: b4000155     	cbz	x21, 0x84c0 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_+0x7c>
    849c: f94002a8     	ldr	x8, [x21]
    84a0: f85e8108     	ldur	x8, [x8, #-0x18]
    84a4: 8b0802a0     	add	x0, x21, x8
    84a8: f9400001     	ldr	x1, [x0]
    84ac: 9100e2c8     	add	x8, x22, #0x38
    84b0: eb08003f     	cmp	x1, x8
    84b4: 540002e1     	b.ne	0x8510 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_+0xcc>
    84b8: aa1303e1     	mov	x1, x19
    84bc: 94000ccf     	bl	0xb7f8 <_ZNK7android7RefBase9decStrongEPKv@plt>
    84c0: f9400268     	ldr	x8, [x19]
    84c4: eb0802bf     	cmp	x21, x8
    84c8: 54000040     	b.eq	0x84d0 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_+0x8c>
    84cc: 94000d0d     	bl	0xb900 <_ZN7android14sp_report_raceEv@plt>
    84d0: f9000274     	str	x20, [x19]
    84d4: aa1303e0     	mov	x0, x19
    84d8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    84dc: a94257f6     	ldp	x22, x21, [sp, #0x20]
    84e0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    84e4: 910103ff     	add	sp, sp, #0x40
    84e8: d50323bf     	autiasp
    84ec: d65f03c0     	ret
    84f0: f90007e0     	str	x0, [sp, #0x8]
    84f4: d29ef500     	mov	x0, #0xf7a8             // =63400
    84f8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    84fc: f2ca35e0     	movk	x0, #0x51af, lsl #32
    8500: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    8504: 94000ce7     	bl	0xb8a0 <__cfi_slowpath@plt>
    8508: f94007e0     	ldr	x0, [sp, #0x8]
    850c: 17ffffe1     	b	0x8490 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_+0x4c>
    8510: aa0003f6     	mov	x22, x0
    8514: d29ef500     	mov	x0, #0xf7a8             // =63400
    8518: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    851c: f2ca35e0     	movk	x0, #0x51af, lsl #32
    8520: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    8524: 94000cdf     	bl	0xb8a0 <__cfi_slowpath@plt>
    8528: aa1603e0     	mov	x0, x22
    852c: 17ffffe3     	b	0x84b8 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_+0x74>

0000000000008530 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_>:
    8530: d503233f     	paciasp
    8534: d10103ff     	sub	sp, sp, #0x40
    8538: a9017bfd     	stp	x29, x30, [sp, #0x10]
    853c: a90257f6     	stp	x22, x21, [sp, #0x20]
    8540: a9034ff4     	stp	x20, x19, [sp, #0x30]
    8544: 910043fd     	add	x29, sp, #0x10
    8548: f9400015     	ldr	x21, [x0]
    854c: f9400034     	ldr	x20, [x1]
    8550: 90000036     	adrp	x22, 0xc000
    8554: aa0003f3     	mov	x19, x0
    8558: 910442d6     	add	x22, x22, #0x110
    855c: b4000154     	cbz	x20, 0x8584 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x54>
    8560: f9400288     	ldr	x8, [x20]
    8564: f85e8108     	ldur	x8, [x8, #-0x18]
    8568: 8b080280     	add	x0, x20, x8
    856c: f9400001     	ldr	x1, [x0]
    8570: 9100e2c8     	add	x8, x22, #0x38
    8574: eb08003f     	cmp	x1, x8
    8578: 54000321     	b.ne	0x85dc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xac>
    857c: aa1303e1     	mov	x1, x19
    8580: 94000c8c     	bl	0xb7b0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    8584: b4000155     	cbz	x21, 0x85ac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x7c>
    8588: f94002a8     	ldr	x8, [x21]
    858c: f85e8108     	ldur	x8, [x8, #-0x18]
    8590: 8b0802a0     	add	x0, x21, x8
    8594: f9400001     	ldr	x1, [x0]
    8598: 9100e2c8     	add	x8, x22, #0x38
    859c: eb08003f     	cmp	x1, x8
    85a0: 540002e1     	b.ne	0x85fc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xcc>
    85a4: aa1303e1     	mov	x1, x19
    85a8: 94000c94     	bl	0xb7f8 <_ZNK7android7RefBase9decStrongEPKv@plt>
    85ac: f9400268     	ldr	x8, [x19]
    85b0: eb0802bf     	cmp	x21, x8
    85b4: 54000040     	b.eq	0x85bc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x8c>
    85b8: 94000cd2     	bl	0xb900 <_ZN7android14sp_report_raceEv@plt>
    85bc: f9000274     	str	x20, [x19]
    85c0: aa1303e0     	mov	x0, x19
    85c4: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    85c8: a94257f6     	ldp	x22, x21, [sp, #0x20]
    85cc: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    85d0: 910103ff     	add	sp, sp, #0x40
    85d4: d50323bf     	autiasp
    85d8: d65f03c0     	ret
    85dc: f90007e0     	str	x0, [sp, #0x8]
    85e0: d29ef500     	mov	x0, #0xf7a8             // =63400
    85e4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    85e8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    85ec: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    85f0: 94000cac     	bl	0xb8a0 <__cfi_slowpath@plt>
    85f4: f94007e0     	ldr	x0, [sp, #0x8]
    85f8: 17ffffe1     	b	0x857c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x4c>
    85fc: aa0003f6     	mov	x22, x0
    8600: d29ef500     	mov	x0, #0xf7a8             // =63400
    8604: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    8608: f2ca35e0     	movk	x0, #0x51af, lsl #32
    860c: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    8610: 94000ca4     	bl	0xb8a0 <__cfi_slowpath@plt>
    8614: aa1603e0     	mov	x0, x22
    8618: 17ffffe3     	b	0x85a4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x74>
    861c: d503233f     	paciasp
    8620: d10303ff     	sub	sp, sp, #0xc0
    8624: a9087bfd     	stp	x29, x30, [sp, #0x80]
    8628: f9004bf7     	str	x23, [sp, #0x90]
    862c: a90a57f6     	stp	x22, x21, [sp, #0xa0]
    8630: a90b4ff4     	stp	x20, x19, [sp, #0xb0]
    8634: 910203fd     	add	x29, sp, #0x80
    8638: d53bd057     	mrs	x23, TPIDR_EL0
    863c: f94016e9     	ldr	x9, [x23, #0x28]
    8640: 6f00e400     	movi	v0.2d, #0000000000000000
    8644: aa0803f3     	mov	x19, x8
    8648: f81f83a9     	stur	x9, [x29, #-0x8]
    864c: f81f03bf     	stur	xzr, [x29, #-0x10]
    8650: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    8654: f9400029     	ldr	x9, [x1]
    8658: b40005a9     	cbz	x9, 0x870c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1dc>
    865c: b0000028     	adrp	x8, 0xd000
    8660: b9477908     	ldr	w8, [x8, #0x778]
    8664: aa0103f4     	mov	x20, x1
    8668: 340005c8     	cbz	w8, 0x8720 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1f0>
    866c: 90ffffe1     	adrp	x1, 0x4000
    8670: 90ffffe2     	adrp	x2, 0x4000
    8674: f0ffffc3     	adrp	x3, 0x3000
    8678: 91030421     	add	x1, x1, #0xc1
    867c: 9100fc42     	add	x2, x2, #0x3f
    8680: 91340063     	add	x3, x3, #0xd00
    8684: 528000c0     	mov	w0, #0x6                // =6
    8688: 94000c08     	bl	0xb6a8 <__android_log_print@plt>
    868c: b0000035     	adrp	x21, 0xd000
    8690: 911ee2b5     	add	x21, x21, #0x7b8
    8694: aa1503e0     	mov	x0, x21
    8698: aa1403e1     	mov	x1, x20
    869c: 97ffff6a     	bl	0x8444 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_>
    86a0: f94002b5     	ldr	x21, [x21]
    86a4: d2976380     	mov	x0, #0xbb1c             // =47900
    86a8: f2a541c0     	movk	x0, #0x2a0e, lsl #16
    86ac: f2de41a0     	movk	x0, #0xf20d, lsl #32
    86b0: f94002b6     	ldr	x22, [x21]
    86b4: f2ecdce0     	movk	x0, #0x66e7, lsl #48
    86b8: aa1603e1     	mov	x1, x22
    86bc: 94000c79     	bl	0xb8a0 <__cfi_slowpath@plt>
    86c0: f94036c9     	ldr	x9, [x22, #0x68]
    86c4: 9100a3e8     	add	x8, sp, #0x28
    86c8: aa1503e0     	mov	x0, x21
    86cc: 2a1f03e1     	mov	w1, wzr
    86d0: d63f0120     	blr	x9
    86d4: d100c3a0     	sub	x0, x29, #0x30
    86d8: 9100a3e1     	add	x1, sp, #0x28
    86dc: 94000c8f     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    86e0: 9100a3e0     	add	x0, sp, #0x28
    86e4: 94000c93     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    86e8: b85d03a8     	ldur	w8, [x29, #-0x30]
    86ec: 52800029     	mov	w9, #0x1                // =1
    86f0: 381f03a9     	sturb	w9, [x29, #-0x10]
    86f4: 340004a8     	cbz	w8, 0x8788 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x258>
    86f8: 90ffffe1     	adrp	x1, 0x4000
    86fc: f0ffffc2     	adrp	x2, 0x3000
    8700: 91030421     	add	x1, x1, #0xc1
    8704: 91154042     	add	x2, x2, #0x550
    8708: 1400000c     	b	0x8738 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x208>
    870c: 90ffffe1     	adrp	x1, 0x4000
    8710: f0ffffc2     	adrp	x2, 0x3000
    8714: 91030421     	add	x1, x1, #0xc1
    8718: 912b0c42     	add	x2, x2, #0xac3
    871c: 14000007     	b	0x8738 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x208>
    8720: 94000c8a     	bl	0xb948 <_Z8ese_initv@plt>
    8724: 34000460     	cbz	w0, 0x87b0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x280>
    8728: 90ffffe1     	adrp	x1, 0x4000
    872c: f0ffffc2     	adrp	x2, 0x3000
    8730: 91030421     	add	x1, x1, #0xc1
    8734: 9115d042     	add	x2, x2, #0x574
    8738: f0ffffc3     	adrp	x3, 0x3000
    873c: 91340063     	add	x3, x3, #0xd00
    8740: 528000c0     	mov	w0, #0x6                // =6
    8744: 94000bd9     	bl	0xb6a8 <__android_log_print@plt>
    8748: 6f00e400     	movi	v0.2d, #0000000000000000
    874c: d100c3a0     	sub	x0, x29, #0x30
    8750: 3900827f     	strb	wzr, [x19, #0x20]
    8754: ad000260     	stp	q0, q0, [x19]
    8758: 94000c76     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    875c: f94016e8     	ldr	x8, [x23, #0x28]
    8760: f85f83a9     	ldur	x9, [x29, #-0x8]
    8764: eb09011f     	cmp	x8, x9
    8768: 540005c1     	b.ne	0x8820 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2f0>
    876c: a94b4ff4     	ldp	x20, x19, [sp, #0xb0]
    8770: a94a57f6     	ldp	x22, x21, [sp, #0xa0]
    8774: f9404bf7     	ldr	x23, [sp, #0x90]
    8778: a9487bfd     	ldp	x29, x30, [sp, #0x80]
    877c: 910303ff     	add	sp, sp, #0xc0
    8780: d50323bf     	autiasp
    8784: d65f03c0     	ret
    8788: b0000020     	adrp	x0, 0xd000
    878c: 911e0000     	add	x0, x0, #0x780
    8790: aa1403e1     	mov	x1, x20
    8794: 97ffff2c     	bl	0x8444 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_>
    8798: 6f00e400     	movi	v0.2d, #0000000000000000
    879c: 910003e0     	mov	x0, sp
    87a0: ad0003e0     	stp	q0, q0, [sp]
    87a4: 390083ff     	strb	wzr, [sp, #0x20]
    87a8: 94000c62     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    87ac: 17ffffe7     	b	0x8748 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x218>
    87b0: b0000035     	adrp	x21, 0xd000
    87b4: 911ee2b5     	add	x21, x21, #0x7b8
    87b8: aa1503e0     	mov	x0, x21
    87bc: aa1403e1     	mov	x1, x20
    87c0: 97ffff21     	bl	0x8444 <_ZN7android2spINS_8hardware14secure_element4V1_025ISecureElementHalCallbackEEaSERKS5_>
    87c4: f94002b4     	ldr	x20, [x21]
    87c8: d2976380     	mov	x0, #0xbb1c             // =47900
    87cc: f2a541c0     	movk	x0, #0x2a0e, lsl #16
    87d0: f2de41a0     	movk	x0, #0xf20d, lsl #32
    87d4: f9400295     	ldr	x21, [x20]
    87d8: f2ecdce0     	movk	x0, #0x66e7, lsl #48
    87dc: aa1503e1     	mov	x1, x21
    87e0: 94000c30     	bl	0xb8a0 <__cfi_slowpath@plt>
    87e4: f94036a9     	ldr	x9, [x21, #0x68]
    87e8: 9100a3e8     	add	x8, sp, #0x28
    87ec: 52800021     	mov	w1, #0x1                // =1
    87f0: aa1403e0     	mov	x0, x20
    87f4: 52800035     	mov	w21, #0x1               // =1
    87f8: d63f0120     	blr	x9
    87fc: d100c3a0     	sub	x0, x29, #0x30
    8800: 9100a3e1     	add	x1, sp, #0x28
    8804: 94000c45     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    8808: 9100a3e0     	add	x0, sp, #0x28
    880c: 94000c49     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    8810: b85d03a8     	ldur	w8, [x29, #-0x30]
    8814: 381f03b5     	sturb	w21, [x29, #-0x10]
    8818: 35fff708     	cbnz	w8, 0x86f8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1c8>
    881c: 17ffffcb     	b	0x8748 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x218>
    8820: 94000c26     	bl	0xb8b8 <__stack_chk_fail@plt>
    8824: d503233f     	paciasp
    8828: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    882c: a9015ffc     	stp	x28, x23, [sp, #0x10]
    8830: a90257f6     	stp	x22, x21, [sp, #0x20]
    8834: a9034ff4     	stp	x20, x19, [sp, #0x30]
    8838: 910003fd     	mov	x29, sp
    883c: d14043ff     	sub	sp, sp, #0x10, lsl #12  // =0x10000
    8840: d100c3ff     	sub	sp, sp, #0x30
    8844: d53bd057     	mrs	x23, TPIDR_EL0
    8848: aa0803f3     	mov	x19, x8
    884c: f94016e8     	ldr	x8, [x23, #0x28]
    8850: 52800062     	mov	w2, #0x3                // =3
    8854: aa0103f4     	mov	x20, x1
    8858: 910093e0     	add	x0, sp, #0x24
    885c: 72a00022     	movk	w2, #0x1, lsl #16
    8860: 2a1f03e1     	mov	w1, wzr
    8864: f81f83a8     	stur	x8, [x29, #-0x8]
    8868: 94000c3e     	bl	0xb960 <memset@plt>
    886c: 910093e0     	add	x0, sp, #0x24
    8870: 910033e1     	add	x1, sp, #0xc
    8874: a9017fff     	stp	xzr, xzr, [sp, #0x10]
    8878: b9000fff     	str	wzr, [sp, #0xc]
    887c: 94000c3f     	bl	0xb978 <_Z13gpqese_getATRPhPj@plt>
    8880: 34000460     	cbz	w0, 0x890c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x3dc>
    8884: 90ffffe1     	adrp	x1, 0x4000
    8888: f0ffffc2     	adrp	x2, 0x3000
    888c: f0ffffc3     	adrp	x3, 0x3000
    8890: 91030421     	add	x1, x1, #0xc1
    8894: 913c6842     	add	x2, x2, #0xf1a
    8898: 913cb863     	add	x3, x3, #0xf2e
    889c: 528000c0     	mov	w0, #0x6                // =6
    88a0: 94000b82     	bl	0xb6a8 <__android_log_print@plt>
    88a4: f9401280     	ldr	x0, [x20, #0x20]
    88a8: b4000560     	cbz	x0, 0x8954 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x424>
    88ac: f9400008     	ldr	x8, [x0]
    88b0: 910043e1     	add	x1, sp, #0x10
    88b4: f9401908     	ldr	x8, [x8, #0x30]
    88b8: d63f0100     	blr	x8
    88bc: 394073e8     	ldrb	w8, [sp, #0x1c]
    88c0: 6f00e400     	movi	v0.2d, #0000000000000000
    88c4: 3900827f     	strb	wzr, [x19, #0x20]
    88c8: ad000260     	stp	q0, q0, [x19]
    88cc: 34000088     	cbz	w8, 0x88dc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x3ac>
    88d0: f9400be0     	ldr	x0, [sp, #0x10]
    88d4: b4000040     	cbz	x0, 0x88dc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x3ac>
    88d8: 94000c2e     	bl	0xb990 <_ZdaPv@plt>
    88dc: f94016e8     	ldr	x8, [x23, #0x28]
    88e0: f85f83a9     	ldur	x9, [x29, #-0x8]
    88e4: eb09011f     	cmp	x8, x9
    88e8: 54000381     	b.ne	0x8958 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x428>
    88ec: 914043ff     	add	sp, sp, #0x10, lsl #12  // =0x10000
    88f0: 9100c3ff     	add	sp, sp, #0x30
    88f4: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    88f8: a94257f6     	ldp	x22, x21, [sp, #0x20]
    88fc: a9415ffc     	ldp	x28, x23, [sp, #0x10]
    8900: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    8904: d50323bf     	autiasp
    8908: d65f03c0     	ret
    890c: b9400ff5     	ldr	w21, [sp, #0xc]
    8910: aa1503e0     	mov	x0, x21
    8914: 94000bf5     	bl	0xb8e8 <_Znam@plt>
    8918: 2a1f03e1     	mov	w1, wzr
    891c: aa1503e2     	mov	x2, x21
    8920: aa0003f6     	mov	x22, x0
    8924: 94000c0f     	bl	0xb960 <memset@plt>
    8928: 52800028     	mov	w8, #0x1                // =1
    892c: 910093e2     	add	x2, sp, #0x24
    8930: aa1603e0     	mov	x0, x22
    8934: aa1503e1     	mov	x1, x21
    8938: aa1503e3     	mov	x3, x21
    893c: f9000bf6     	str	x22, [sp, #0x10]
    8940: b9001bf5     	str	w21, [sp, #0x18]
    8944: 390073e8     	strb	w8, [sp, #0x1c]
    8948: 94000c18     	bl	0xb9a8 <_Z7memscpyPvmPKvm@plt>
    894c: f9401280     	ldr	x0, [x20, #0x20]
    8950: b5fffae0     	cbnz	x0, 0x88ac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x37c>
    8954: 94000002     	bl	0x895c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x42c>
    8958: 94000bd8     	bl	0xb8b8 <__stack_chk_fail@plt>
    895c: d503233f     	paciasp
    8960: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    8964: 910003fd     	mov	x29, sp
    8968: 94000b4a     	bl	0xb690 <abort@plt>
    896c: d503233f     	paciasp
    8970: d10243ff     	sub	sp, sp, #0x90
    8974: a9067bfd     	stp	x29, x30, [sp, #0x60]
    8978: a90757f6     	stp	x22, x21, [sp, #0x70]
    897c: a9084ff4     	stp	x20, x19, [sp, #0x80]
    8980: 910183fd     	add	x29, sp, #0x60
    8984: d53bd056     	mrs	x22, TPIDR_EL0
    8988: aa0803f3     	mov	x19, x8
    898c: f94016c8     	ldr	x8, [x22, #0x28]
    8990: 90ffffe1     	adrp	x1, 0x4000
    8994: f0ffffc2     	adrp	x2, 0x3000
    8998: f0ffffc3     	adrp	x3, 0x3000
    899c: 91030421     	add	x1, x1, #0xc1
    89a0: 9138a042     	add	x2, x2, #0xe28
    89a4: 9138c863     	add	x3, x3, #0xe32
    89a8: 52800060     	mov	w0, #0x3                // =3
    89ac: f81f83a8     	stur	x8, [x29, #-0x8]
    89b0: 94000b3e     	bl	0xb6a8 <__android_log_print@plt>
    89b4: 6f00e400     	movi	v0.2d, #0000000000000000
    89b8: f9002bff     	str	xzr, [sp, #0x50]
    89bc: ad0183e0     	stp	q0, q0, [sp, #0x30]
    89c0: 94000c00     	bl	0xb9c0 <_Z11gpqese_openv@plt>
    89c4: 34000540     	cbz	w0, 0x8a6c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x53c>
    89c8: b0000028     	adrp	x8, 0xd000
    89cc: f943dd14     	ldr	x20, [x8, #0x7b8]
    89d0: b4000374     	cbz	x20, 0x8a3c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x50c>
    89d4: f9400295     	ldr	x21, [x20]
    89d8: d2976380     	mov	x0, #0xbb1c             // =47900
    89dc: f2a541c0     	movk	x0, #0x2a0e, lsl #16
    89e0: f2de41a0     	movk	x0, #0xf20d, lsl #32
    89e4: f2ecdce0     	movk	x0, #0x66e7, lsl #48
    89e8: aa1503e1     	mov	x1, x21
    89ec: 94000bad     	bl	0xb8a0 <__cfi_slowpath@plt>
    89f0: f94036a9     	ldr	x9, [x21, #0x68]
    89f4: 910023e8     	add	x8, sp, #0x8
    89f8: aa1403e0     	mov	x0, x20
    89fc: 2a1f03e1     	mov	w1, wzr
    8a00: d63f0120     	blr	x9
    8a04: 9100c3e0     	add	x0, sp, #0x30
    8a08: 910023e1     	add	x1, sp, #0x8
    8a0c: 94000bc3     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    8a10: 910023e0     	add	x0, sp, #0x8
    8a14: 94000bc7     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    8a18: b94033e8     	ldr	w8, [sp, #0x30]
    8a1c: 52800029     	mov	w9, #0x1                // =1
    8a20: 390143e9     	strb	w9, [sp, #0x50]
    8a24: 340000c8     	cbz	w8, 0x8a3c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x50c>
    8a28: 90ffffe1     	adrp	x1, 0x4000
    8a2c: f0ffffc2     	adrp	x2, 0x3000
    8a30: 91030421     	add	x1, x1, #0xc1
    8a34: 91154042     	add	x2, x2, #0x550
    8a38: 14000005     	b	0x8a4c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x51c>
    8a3c: 90ffffe1     	adrp	x1, 0x4000
    8a40: f0ffffc2     	adrp	x2, 0x3000
    8a44: 91030421     	add	x1, x1, #0xc1
    8a48: 91220842     	add	x2, x2, #0x882
    8a4c: f0ffffc3     	adrp	x3, 0x3000
    8a50: 9138c863     	add	x3, x3, #0xe32
    8a54: 528000c0     	mov	w0, #0x6                // =6
    8a58: 94000b14     	bl	0xb6a8 <__android_log_print@plt>
    8a5c: 6f00e400     	movi	v0.2d, #0000000000000000
    8a60: ad000260     	stp	q0, q0, [x19]
    8a64: 7900427f     	strh	wzr, [x19, #0x20]
    8a68: 1400000d     	b	0x8a9c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x56c>
    8a6c: 90ffffe1     	adrp	x1, 0x4000
    8a70: f0ffffc2     	adrp	x2, 0x3000
    8a74: f0ffffc3     	adrp	x3, 0x3000
    8a78: 91030421     	add	x1, x1, #0xc1
    8a7c: 910f2042     	add	x2, x2, #0x3c8
    8a80: 9138c863     	add	x3, x3, #0xe32
    8a84: 52800060     	mov	w0, #0x3                // =3
    8a88: 94000b08     	bl	0xb6a8 <__android_log_print@plt>
    8a8c: 6f00e400     	movi	v0.2d, #0000000000000000
    8a90: 52802008     	mov	w8, #0x100              // =256
    8a94: ad000260     	stp	q0, q0, [x19]
    8a98: 79004268     	strh	w8, [x19, #0x20]
    8a9c: 9100c3e0     	add	x0, sp, #0x30
    8aa0: 94000ba4     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    8aa4: f94016c8     	ldr	x8, [x22, #0x28]
    8aa8: f85f83a9     	ldur	x9, [x29, #-0x8]
    8aac: eb09011f     	cmp	x8, x9
    8ab0: 540000e1     	b.ne	0x8acc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x59c>
    8ab4: a9484ff4     	ldp	x20, x19, [sp, #0x80]
    8ab8: a94757f6     	ldp	x22, x21, [sp, #0x70]
    8abc: a9467bfd     	ldp	x29, x30, [sp, #0x60]
    8ac0: 910243ff     	add	sp, sp, #0x90
    8ac4: d50323bf     	autiasp
    8ac8: d65f03c0     	ret
    8acc: 94000b7b     	bl	0xb8b8 <__stack_chk_fail@plt>
    8ad0: d503233f     	paciasp
    8ad4: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    8ad8: f9000bfc     	str	x28, [sp, #0x10]
    8adc: a9025ff8     	stp	x24, x23, [sp, #0x20]
    8ae0: a90357f6     	stp	x22, x21, [sp, #0x30]
    8ae4: a9044ff4     	stp	x20, x19, [sp, #0x40]
    8ae8: 910003fd     	mov	x29, sp
    8aec: d140c3ff     	sub	sp, sp, #0x30, lsl #12  // =0x30000
    8af0: d112c3ff     	sub	sp, sp, #0x4b0
    8af4: d53bd057     	mrs	x23, TPIDR_EL0
    8af8: aa0803f3     	mov	x19, x8
    8afc: f94016e8     	ldr	x8, [x23, #0x28]
    8b00: b0000020     	adrp	x0, 0xd000
    8b04: 911e4000     	add	x0, x0, #0x790
    8b08: aa0203f4     	mov	x20, x2
    8b0c: aa0103f5     	mov	x21, x1
    8b10: f81f83a8     	stur	x8, [x29, #-0x8]
    8b14: 94000bb1     	bl	0xb9d8 <_ZNSt3__15mutex4lockEv@plt>
    8b18: 914083e0     	add	x0, sp, #0x20, lsl #12  // =0x20000
    8b1c: 52800062     	mov	w2, #0x3                // =3
    8b20: 91129000     	add	x0, x0, #0x4a4
    8b24: 72a00022     	movk	w2, #0x1, lsl #16
    8b28: 2a1f03e1     	mov	w1, wzr
    8b2c: 94000b8d     	bl	0xb960 <memset@plt>
    8b30: 914043e0     	add	x0, sp, #0x10, lsl #12  // =0x10000
    8b34: 52800142     	mov	w2, #0xa                // =10
    8b38: 91126000     	add	x0, x0, #0x498
    8b3c: 72a00022     	movk	w2, #0x1, lsl #16
    8b40: 2a1f03e1     	mov	w1, wzr
    8b44: 94000b87     	bl	0xb960 <memset@plt>
    8b48: 52800062     	mov	w2, #0x3                // =3
    8b4c: 911253e0     	add	x0, sp, #0x494
    8b50: 72a00022     	movk	w2, #0x1, lsl #16
    8b54: 2a1f03e1     	mov	w1, wzr
    8b58: 94000b82     	bl	0xb960 <memset@plt>
    8b5c: 90ffffe1     	adrp	x1, 0x4000
    8b60: 91058821     	add	x1, x1, #0x162
    8b64: 910253e0     	add	x0, sp, #0x94
    8b68: 52808002     	mov	w2, #0x400              // =1024
    8b6c: a902ffff     	stp	xzr, xzr, [sp, #0x28]
    8b70: a9047fff     	stp	xzr, xzr, [sp, #0x40]
    8b74: f9001fff     	str	xzr, [sp, #0x38]
    8b78: 94000b9e     	bl	0xb9f0 <memcpy@plt>
    8b7c: 90fffff6     	adrp	x22, 0x4000
    8b80: 910306d6     	add	x22, x22, #0xc1
    8b84: f0ffffc2     	adrp	x2, 0x3000
    8b88: f0ffffc3     	adrp	x3, 0x3000
    8b8c: 6f00e400     	movi	v0.2d, #0000000000000000
    8b90: 9138a042     	add	x2, x2, #0xe28
    8b94: 913b1063     	add	x3, x3, #0xec4
    8b98: 52800060     	mov	w0, #0x3                // =3
    8b9c: aa1603e1     	mov	x1, x22
    8ba0: b90093ff     	str	wzr, [sp, #0x90]
    8ba4: ad0383e0     	stp	q0, q0, [sp, #0x70]
    8ba8: ad0283e0     	stp	q0, q0, [sp, #0x50]
    8bac: 94000abf     	bl	0xb6a8 <__android_log_print@plt>
    8bb0: f94002a1     	ldr	x1, [x21]
    8bb4: b9400aa2     	ldr	w2, [x21, #0x8]
    8bb8: 52800063     	mov	w3, #0x3                // =3
    8bbc: 911253e0     	add	x0, sp, #0x494
    8bc0: 72a00023     	movk	w3, #0x1, lsl #16
    8bc4: 94000b91     	bl	0xba08 <__memcpy_chk@plt>
    8bc8: 395253e3     	ldrb	w3, [sp, #0x494]
    8bcc: 395257e4     	ldrb	w4, [sp, #0x495]
    8bd0: 39525be5     	ldrb	w5, [sp, #0x496]
    8bd4: 39525fe6     	ldrb	w6, [sp, #0x497]
    8bd8: f0ffffc2     	adrp	x2, 0x3000
    8bdc: 91164842     	add	x2, x2, #0x592
    8be0: 528000c0     	mov	w0, #0x6                // =6
    8be4: aa1603e1     	mov	x1, x22
    8be8: 94000ab0     	bl	0xb6a8 <__android_log_print@plt>
    8bec: b0000036     	adrp	x22, 0xd000
    8bf0: 911f62d6     	add	x22, x22, #0x7d8
    8bf4: 08dffec8     	ldarb	w8, [x22]
    8bf8: 360027e8     	tbz	w8, #0x0, 0x90f4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xbc4>
    8bfc: b0000028     	adrp	x8, 0xd000
    8c00: f943f101     	ldr	x1, [x8, #0x7e0]
    8c04: 90000028     	adrp	x8, 0xc000
    8c08: 9105e108     	add	x8, x8, #0x178
    8c0c: 91004108     	add	x8, x8, #0x10
    8c10: eb08003f     	cmp	x1, x8
    8c14: 540028e1     	b.ne	0x9130 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xc00>
    8c18: 08dffec8     	ldarb	w8, [x22]
    8c1c: 36002988     	tbz	w8, #0x0, 0x914c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xc1c>
    8c20: 914043e3     	add	x3, sp, #0x10, lsl #12  // =0x10000
    8c24: 9100a3e2     	add	x2, sp, #0x28
    8c28: 91126063     	add	x3, x3, #0x498
    8c2c: 52800061     	mov	w1, #0x3                // =3
    8c30: aa1503e0     	mov	x0, x21
    8c34: 9400074a     	bl	0xa95c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x242c>
    8c38: 08dffec8     	ldarb	w8, [x22]
    8c3c: 36002a68     	tbz	w8, #0x0, 0x9188 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xc58>
    8c40: 7100101f     	cmp	w0, #0x4
    8c44: 54000141     	b.ne	0x8c6c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x73c>
    8c48: 90ffffe1     	adrp	x1, 0x4000
    8c4c: f0ffffc2     	adrp	x2, 0x3000
    8c50: 91030421     	add	x1, x1, #0xc1
    8c54: 91106842     	add	x2, x2, #0x41a
    8c58: f0ffffc3     	adrp	x3, 0x3000
    8c5c: 913b1063     	add	x3, x3, #0xec4
    8c60: 528000c0     	mov	w0, #0x6                // =6
    8c64: 94000a91     	bl	0xb6a8 <__android_log_print@plt>
    8c68: 1400002a     	b	0x8d10 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x7e0>
    8c6c: 08dffec8     	ldarb	w8, [x22]
    8c70: 36002b68     	tbz	w8, #0x0, 0x91dc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xcac>
    8c74: 71000c1f     	cmp	w0, #0x3
    8c78: 540000a0     	b.eq	0x8c8c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x75c>
    8c7c: 08dffec8     	ldarb	w8, [x22]
    8c80: 36002d68     	tbz	w8, #0x0, 0x922c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xcfc>
    8c84: 7100141f     	cmp	w0, #0x5
    8c88: 540008a1     	b.ne	0x8d9c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x86c>
    8c8c: 52801208     	mov	w8, #0x90               // =144
    8c90: 52800040     	mov	w0, #0x2                // =2
    8c94: 79004be8     	strh	w8, [sp, #0x24]
    8c98: 94000b14     	bl	0xb8e8 <_Znam@plt>
    8c9c: b9404bea     	ldr	w10, [sp, #0x48]
    8ca0: f94023e8     	ldr	x8, [sp, #0x40]
    8ca4: aa0003f5     	mov	x21, x0
    8ca8: 7900001f     	strh	wzr, [x0]
    8cac: 3400014a     	cbz	w10, 0x8cd4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x7a4>
    8cb0: 7100055f     	cmp	w10, #0x1
    8cb4: 5280002a     	mov	w10, #0x1               // =1
    8cb8: aa1f03e9     	mov	x9, xzr
    8cbc: 9a8a054a     	cinc	x10, x10, ne
    8cc0: 3869690b     	ldrb	w11, [x8, x9]
    8cc4: 38296aab     	strb	w11, [x21, x9]
    8cc8: 91000529     	add	x9, x9, #0x1
    8ccc: eb0a013f     	cmp	x9, x10
    8cd0: 54ffff83     	b.lo	0x8cc0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x790>
    8cd4: 394133e9     	ldrb	w9, [sp, #0x4c]
    8cd8: 34000089     	cbz	w9, 0x8ce8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x7b8>
    8cdc: b4000068     	cbz	x8, 0x8ce8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x7b8>
    8ce0: aa0803e0     	mov	x0, x8
    8ce4: 94000b2b     	bl	0xb990 <_ZdaPv@plt>
    8ce8: 52800048     	mov	w8, #0x2                // =2
    8cec: 52800029     	mov	w9, #0x1                // =1
    8cf0: 910093e2     	add	x2, sp, #0x24
    8cf4: 52800041     	mov	w1, #0x2                // =2
    8cf8: 52800043     	mov	w3, #0x2                // =2
    8cfc: aa1503e0     	mov	x0, x21
    8d00: f90023f5     	str	x21, [sp, #0x40]
    8d04: b9004be8     	str	w8, [sp, #0x48]
    8d08: 390133e9     	strb	w9, [sp, #0x4c]
    8d0c: 94000b27     	bl	0xb9a8 <_Z7memscpyPvmPKvm@plt>
    8d10: f9401280     	ldr	x0, [x20, #0x20]
    8d14: b4002620     	cbz	x0, 0x91d8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xca8>
    8d18: f9400008     	ldr	x8, [x0]
    8d1c: 910103e1     	add	x1, sp, #0x40
    8d20: f9401908     	ldr	x8, [x8, #0x30]
    8d24: d63f0100     	blr	x8
    8d28: 3940f3e8     	ldrb	w8, [sp, #0x3c]
    8d2c: 6f00e400     	movi	v0.2d, #0000000000000000
    8d30: 3900827f     	strb	wzr, [x19, #0x20]
    8d34: ad000260     	stp	q0, q0, [x19]
    8d38: 34000088     	cbz	w8, 0x8d48 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x818>
    8d3c: f9401be0     	ldr	x0, [sp, #0x30]
    8d40: b4000040     	cbz	x0, 0x8d48 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x818>
    8d44: 94000b13     	bl	0xb990 <_ZdaPv@plt>
    8d48: 394133e8     	ldrb	w8, [sp, #0x4c]
    8d4c: 34000088     	cbz	w8, 0x8d5c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x82c>
    8d50: f94023e0     	ldr	x0, [sp, #0x40]
    8d54: b4000040     	cbz	x0, 0x8d5c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x82c>
    8d58: 94000b0e     	bl	0xb990 <_ZdaPv@plt>
    8d5c: b0000020     	adrp	x0, 0xd000
    8d60: 911e4000     	add	x0, x0, #0x790
    8d64: 94000b2f     	bl	0xba20 <_ZNSt3__15mutex6unlockEv@plt>
    8d68: f94016e8     	ldr	x8, [x23, #0x28]
    8d6c: f85f83a9     	ldur	x9, [x29, #-0x8]
    8d70: eb09011f     	cmp	x8, x9
    8d74: 54002b01     	b.ne	0x92d4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xda4>
    8d78: 9140c3ff     	add	sp, sp, #0x30, lsl #12  // =0x30000
    8d7c: 9112c3ff     	add	sp, sp, #0x4b0
    8d80: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    8d84: a94357f6     	ldp	x22, x21, [sp, #0x30]
    8d88: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    8d8c: f9400bfc     	ldr	x28, [sp, #0x10]
    8d90: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    8d94: d50323bf     	autiasp
    8d98: d65f03c0     	ret
    8d9c: 08dffec8     	ldarb	w8, [x22]
    8da0: 360026e8     	tbz	w8, #0x0, 0x927c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xd4c>
    8da4: 7100041f     	cmp	w0, #0x1
    8da8: 540005e1     	b.ne	0x8e64 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x934>
    8dac: b9402bf5     	ldr	w21, [sp, #0x28]
    8db0: aa1503e0     	mov	x0, x21
    8db4: 94000acd     	bl	0xb8e8 <_Znam@plt>
    8db8: 2a1f03e1     	mov	w1, wzr
    8dbc: aa1503e2     	mov	x2, x21
    8dc0: aa0003f6     	mov	x22, x0
    8dc4: 94000ae7     	bl	0xb960 <memset@plt>
    8dc8: b9403be8     	ldr	w8, [sp, #0x38]
    8dcc: f9401be0     	ldr	x0, [sp, #0x30]
    8dd0: 6b15011f     	cmp	w8, w21
    8dd4: 1a953109     	csel	w9, w8, w21, lo
    8dd8: 34000109     	cbz	w9, 0x8df8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x8c8>
    8ddc: aa1f03e8     	mov	x8, xzr
    8de0: 2a0903e9     	mov	w9, w9
    8de4: 3868680a     	ldrb	w10, [x0, x8]
    8de8: 38286aca     	strb	w10, [x22, x8]
    8dec: 91000508     	add	x8, x8, #0x1
    8df0: eb09011f     	cmp	x8, x9
    8df4: 54ffff83     	b.lo	0x8de4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x8b4>
    8df8: 3940f3e8     	ldrb	w8, [sp, #0x3c]
    8dfc: 34000068     	cbz	w8, 0x8e08 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x8d8>
    8e00: b4000040     	cbz	x0, 0x8e08 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x8d8>
    8e04: 94000ae3     	bl	0xb990 <_ZdaPv@plt>
    8e08: 914043e2     	add	x2, sp, #0x10, lsl #12  // =0x10000
    8e0c: 52800028     	mov	w8, #0x1                // =1
    8e10: 91126042     	add	x2, x2, #0x498
    8e14: aa1603e0     	mov	x0, x22
    8e18: aa1503e1     	mov	x1, x21
    8e1c: aa1503e3     	mov	x3, x21
    8e20: f9001bf6     	str	x22, [sp, #0x30]
    8e24: b9003bf5     	str	w21, [sp, #0x38]
    8e28: 3900f3e8     	strb	w8, [sp, #0x3c]
    8e2c: 94000adf     	bl	0xb9a8 <_Z7memscpyPvmPKvm@plt>
    8e30: 914083e3     	add	x3, sp, #0x20, lsl #12  // =0x20000
    8e34: 9100c3e0     	add	x0, sp, #0x30
    8e38: 91129063     	add	x3, x3, #0x4a4
    8e3c: 9100b3e4     	add	x4, sp, #0x2c
    8e40: 52800021     	mov	w1, #0x1                // =1
    8e44: 2a1f03e2     	mov	w2, wzr
    8e48: 94000afc     	bl	0xba38 <_Z12transmitApduRKN7android8hardware8hidl_vecIhEEbjPhPi@plt>
    8e4c: 340001c0     	cbz	w0, 0x8e84 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x954>
    8e50: 90ffffe1     	adrp	x1, 0x4000
    8e54: f0ffffc2     	adrp	x2, 0x3000
    8e58: 91030421     	add	x1, x1, #0xc1
    8e5c: 91226442     	add	x2, x2, #0x899
    8e60: 17ffff7e     	b	0x8c58 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x728>
    8e64: 914083e3     	add	x3, sp, #0x20, lsl #12  // =0x20000
    8e68: 91129063     	add	x3, x3, #0x4a4
    8e6c: 9100b3e4     	add	x4, sp, #0x2c
    8e70: 52801fe2     	mov	w2, #0xff               // =255
    8e74: aa1503e0     	mov	x0, x21
    8e78: 2a1f03e1     	mov	w1, wzr
    8e7c: 94000aef     	bl	0xba38 <_Z12transmitApduRKN7android8hardware8hidl_vecIhEEbjPhPi@plt>
    8e80: 35fffe80     	cbnz	w0, 0x8e50 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x920>
    8e84: 395253e8     	ldrb	w8, [sp, #0x494]
    8e88: 395257e9     	ldrb	w9, [sp, #0x495]
    8e8c: b9402ff8     	ldr	w24, [sp, #0x2c]
    8e90: 0a080128     	and	w8, w9, w8
    8e94: 7103fd1f     	cmp	w8, #0xff
    8e98: 54000bc1     	b.ne	0x9010 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xae0>
    8e9c: 39525be8     	ldrb	w8, [sp, #0x496]
    8ea0: 7102ad1f     	cmp	w8, #0xab
    8ea4: 54000b61     	b.ne	0x9010 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xae0>
    8ea8: 39525fe8     	ldrb	w8, [sp, #0x497]
    8eac: 7103351f     	cmp	w8, #0xcd
    8eb0: 54000b01     	b.ne	0x9010 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xae0>
    8eb4: 7100031f     	cmp	w24, #0x0
    8eb8: 910143f5     	add	x21, sp, #0x50
    8ebc: 1a98a708     	cinc	w8, w24, lt
    8ec0: 914083e1     	add	x1, sp, #0x20, lsl #12  // =0x20000
    8ec4: 13017d02     	asr	w2, w8, #1
    8ec8: b27e02a0     	orr	x0, x21, #0x4
    8ecc: 91129021     	add	x1, x1, #0x4a4
    8ed0: 52800803     	mov	w3, #0x40               // =64
    8ed4: 914083f6     	add	x22, sp, #0x20, lsl #12 // =0x20000
    8ed8: b90053e2     	str	w2, [sp, #0x50]
    8edc: 911292d6     	add	x22, x22, #0x4a4
    8ee0: 94000aca     	bl	0xba08 <__memcpy_chk@plt>
    8ee4: b9402fe8     	ldr	w8, [sp, #0x2c]
    8ee8: 52800069     	mov	w9, #0x3                // =3
    8eec: 72a00029     	movk	w9, #0x1, lsl #16
    8ef0: 7100011f     	cmp	w8, #0x0
    8ef4: 1a88a508     	cinc	w8, w8, lt
    8ef8: 13017d08     	asr	w8, w8, #1
    8efc: 6b09011f     	cmp	w8, w9
    8f00: 54001e68     	b.hi	0x92cc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xd9c>
    8f04: b94053e2     	ldr	w2, [sp, #0x50]
    8f08: 910092a0     	add	x0, x21, #0x24
    8f0c: 8b2842c1     	add	x1, x22, w8, uxtw
    8f10: 52800403     	mov	w3, #0x20               // =32
    8f14: 94000abd     	bl	0xba08 <__memcpy_chk@plt>
    8f18: 910143e0     	add	x0, sp, #0x50
    8f1c: 910253e1     	add	x1, sp, #0x94
    8f20: 94000acc     	bl	0xba50 <_Z20ecc_sign_pubkey_cplcP17qpay_ecc_pubkey_tPc@plt>
    8f24: b9402ff5     	ldr	w21, [sp, #0x2c]
    8f28: 910253e0     	add	x0, sp, #0x94
    8f2c: 52808001     	mov	w1, #0x400              // =1024
    8f30: 94000ace     	bl	0xba68 <__strlen_chk@plt>
    8f34: 90ffffe1     	adrp	x1, 0x4000
    8f38: 90ffffe2     	adrp	x2, 0x4000
    8f3c: aa0003e4     	mov	x4, x0
    8f40: 91030421     	add	x1, x1, #0xc1
    8f44: 9101c842     	add	x2, x2, #0x72
    8f48: 528000c0     	mov	w0, #0x6                // =6
    8f4c: 2a1503e3     	mov	w3, w21
    8f50: 940009d6     	bl	0xb6a8 <__android_log_print@plt>
    8f54: 910253e0     	add	x0, sp, #0x94
    8f58: 52808001     	mov	w1, #0x400              // =1024
    8f5c: 94000ac3     	bl	0xba68 <__strlen_chk@plt>
    8f60: aa0003f6     	mov	x22, x0
    8f64: d360fc08     	lsr	x8, x0, #32
    8f68: b4000088     	cbz	x8, 0x8f78 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xa48>
    8f6c: f0ffffc0     	adrp	x0, 0x3000
    8f70: 91346000     	add	x0, x0, #0xd18
    8f74: 94000ac3     	bl	0xba80 <_ZN7android8hardware7details14logAlwaysFatalEPKc@plt>
    8f78: aa1603e0     	mov	x0, x22
    8f7c: 94000a5b     	bl	0xb8e8 <_Znam@plt>
    8f80: 2a1f03e1     	mov	w1, wzr
    8f84: aa1603e2     	mov	x2, x22
    8f88: aa0003f5     	mov	x21, x0
    8f8c: 94000a75     	bl	0xb960 <memset@plt>
    8f90: b9404be8     	ldr	w8, [sp, #0x48]
    8f94: f94023e0     	ldr	x0, [sp, #0x40]
    8f98: 6b16011f     	cmp	w8, w22
    8f9c: 1a963109     	csel	w9, w8, w22, lo
    8fa0: 34000109     	cbz	w9, 0x8fc0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xa90>
    8fa4: aa1f03e8     	mov	x8, xzr
    8fa8: 2a0903e9     	mov	w9, w9
    8fac: 3868680a     	ldrb	w10, [x0, x8]
    8fb0: 38286aaa     	strb	w10, [x21, x8]
    8fb4: 91000508     	add	x8, x8, #0x1
    8fb8: eb09011f     	cmp	x8, x9
    8fbc: 54ffff83     	b.lo	0x8fac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xa7c>
    8fc0: 394133e8     	ldrb	w8, [sp, #0x4c]
    8fc4: 34000068     	cbz	w8, 0x8fd0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xaa0>
    8fc8: b4000040     	cbz	x0, 0x8fd0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xaa0>
    8fcc: 94000a71     	bl	0xb990 <_ZdaPv@plt>
    8fd0: 52800028     	mov	w8, #0x1                // =1
    8fd4: 910253e0     	add	x0, sp, #0x94
    8fd8: 52808001     	mov	w1, #0x400              // =1024
    8fdc: f90023f5     	str	x21, [sp, #0x40]
    8fe0: b9004bf6     	str	w22, [sp, #0x48]
    8fe4: 390133e8     	strb	w8, [sp, #0x4c]
    8fe8: 94000aa0     	bl	0xba68 <__strlen_chk@plt>
    8fec: aa0003f6     	mov	x22, x0
    8ff0: 910253e0     	add	x0, sp, #0x94
    8ff4: 52808001     	mov	w1, #0x400              // =1024
    8ff8: 94000a9c     	bl	0xba68 <__strlen_chk@plt>
    8ffc: aa0003e3     	mov	x3, x0
    9000: 910253e2     	add	x2, sp, #0x94
    9004: aa1503e0     	mov	x0, x21
    9008: aa1603e1     	mov	x1, x22
    900c: 17ffff40     	b	0x8d0c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x7dc>
    9010: 93407f16     	sxtw	x22, w24
    9014: 36f80098     	tbz	w24, #0x1f, 0x9024 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xaf4>
    9018: d0ffffc0     	adrp	x0, 0x3000
    901c: 91346000     	add	x0, x0, #0xd18
    9020: 94000a98     	bl	0xba80 <_ZN7android8hardware7details14logAlwaysFatalEPKc@plt>
    9024: aa1603e0     	mov	x0, x22
    9028: 94000a30     	bl	0xb8e8 <_Znam@plt>
    902c: 2a1f03e1     	mov	w1, wzr
    9030: aa1603e2     	mov	x2, x22
    9034: aa0003f5     	mov	x21, x0
    9038: 94000a4a     	bl	0xb960 <memset@plt>
    903c: b9404be8     	ldr	w8, [sp, #0x48]
    9040: f94023e0     	ldr	x0, [sp, #0x40]
    9044: 6b18011f     	cmp	w8, w24
    9048: 1a983109     	csel	w9, w8, w24, lo
    904c: 34000109     	cbz	w9, 0x906c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xb3c>
    9050: aa1f03e8     	mov	x8, xzr
    9054: 2a0903e9     	mov	w9, w9
    9058: 3868680a     	ldrb	w10, [x0, x8]
    905c: 38286aaa     	strb	w10, [x21, x8]
    9060: 91000508     	add	x8, x8, #0x1
    9064: eb09011f     	cmp	x8, x9
    9068: 54ffff83     	b.lo	0x9058 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xb28>
    906c: 394133e8     	ldrb	w8, [sp, #0x4c]
    9070: 34000068     	cbz	w8, 0x907c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xb4c>
    9074: b4000040     	cbz	x0, 0x907c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xb4c>
    9078: 94000a46     	bl	0xb990 <_ZdaPv@plt>
    907c: b9802fe1     	ldrsw	x1, [sp, #0x2c]
    9080: 914083e2     	add	x2, sp, #0x20, lsl #12  // =0x20000
    9084: 52800028     	mov	w8, #0x1                // =1
    9088: 91129042     	add	x2, x2, #0x4a4
    908c: aa1503e0     	mov	x0, x21
    9090: aa0103e3     	mov	x3, x1
    9094: f90023f5     	str	x21, [sp, #0x40]
    9098: b9004bf8     	str	w24, [sp, #0x48]
    909c: 390133e8     	strb	w8, [sp, #0x4c]
    90a0: 94000a42     	bl	0xb9a8 <_Z7memscpyPvmPKvm@plt>
    90a4: d0ffffc9     	adrp	x9, 0x3000
    90a8: 9136f529     	add	x9, x9, #0xdbd
    90ac: f94023e1     	ldr	x1, [sp, #0x40]
    90b0: f9400129     	ldr	x9, [x9]
    90b4: b9402fe2     	ldr	w2, [sp, #0x2c]
    90b8: 52800288     	mov	w8, #0x14               // =20
    90bc: 5287440a     	mov	w10, #0x3a20            // =14880
    90c0: 910023e0     	add	x0, sp, #0x8
    90c4: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    90c8: f9000fff     	str	xzr, [sp, #0x18]
    90cc: 390023e8     	strb	w8, [sp, #0x8]
    90d0: 780113ea     	sturh	w10, [sp, #0x11]
    90d4: f80093e9     	stur	x9, [sp, #0x9]
    90d8: 39004fff     	strb	wzr, [sp, #0x13]
    90dc: 94000a6f     	bl	0xba98 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi@plt>
    90e0: 394023e8     	ldrb	w8, [sp, #0x8]
    90e4: 3607e168     	tbz	w8, #0x0, 0x8d10 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x7e0>
    90e8: f9400fe0     	ldr	x0, [sp, #0x18]
    90ec: 940009bd     	bl	0xb7e0 <_ZdlPv@plt>
    90f0: 17ffff08     	b	0x8d10 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x7e0>
    90f4: 90000020     	adrp	x0, 0xd000
    90f8: 911f6000     	add	x0, x0, #0x7d8
    90fc: 94000a6d     	bl	0xbab0 <__cxa_guard_acquire@plt>
    9100: 34ffd7e0     	cbz	w0, 0x8bfc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x6cc>
    9104: f0000008     	adrp	x8, 0xc000
    9108: 9105e108     	add	x8, x8, #0x178
    910c: 90000029     	adrp	x9, 0xd000
    9110: 90000020     	adrp	x0, 0xd000
    9114: 911f8129     	add	x9, x9, #0x7e0
    9118: 91004108     	add	x8, x8, #0x10
    911c: 911f6000     	add	x0, x0, #0x7d8
    9120: f9000128     	str	x8, [x9]
    9124: 7900113f     	strh	wzr, [x9, #0x8]
    9128: 94000a68     	bl	0xbac8 <__cxa_guard_release@plt>
    912c: 17fffeb4     	b	0x8bfc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x6cc>
    9130: d281f020     	mov	x0, #0xf81              // =3969
    9134: f2a02100     	movk	x0, #0x108, lsl #16
    9138: f2d503c0     	movk	x0, #0xa81e, lsl #32
    913c: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    9140: 940009d8     	bl	0xb8a0 <__cfi_slowpath@plt>
    9144: 08dffec8     	ldarb	w8, [x22]
    9148: 3707d6c8     	tbnz	w8, #0x0, 0x8c20 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x6f0>
    914c: 90000020     	adrp	x0, 0xd000
    9150: 911f6000     	add	x0, x0, #0x7d8
    9154: 94000a57     	bl	0xbab0 <__cxa_guard_acquire@plt>
    9158: 34ffd640     	cbz	w0, 0x8c20 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x6f0>
    915c: f0000008     	adrp	x8, 0xc000
    9160: 9105e108     	add	x8, x8, #0x178
    9164: 90000029     	adrp	x9, 0xd000
    9168: 90000020     	adrp	x0, 0xd000
    916c: 911f8129     	add	x9, x9, #0x7e0
    9170: 91004108     	add	x8, x8, #0x10
    9174: 911f6000     	add	x0, x0, #0x7d8
    9178: f9000128     	str	x8, [x9]
    917c: 7900113f     	strh	wzr, [x9, #0x8]
    9180: 94000a52     	bl	0xbac8 <__cxa_guard_release@plt>
    9184: 17fffea7     	b	0x8c20 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x6f0>
    9188: 90000028     	adrp	x8, 0xd000
    918c: 911f6108     	add	x8, x8, #0x7d8
    9190: 2a0003f8     	mov	w24, w0
    9194: aa0803e0     	mov	x0, x8
    9198: 94000a46     	bl	0xbab0 <__cxa_guard_acquire@plt>
    919c: 2a0003e8     	mov	w8, w0
    91a0: 2a1803e0     	mov	w0, w24
    91a4: 34ffd4e8     	cbz	w8, 0x8c40 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x710>
    91a8: f0000008     	adrp	x8, 0xc000
    91ac: 9105e108     	add	x8, x8, #0x178
    91b0: 90000029     	adrp	x9, 0xd000
    91b4: 90000020     	adrp	x0, 0xd000
    91b8: 911f8129     	add	x9, x9, #0x7e0
    91bc: 91004108     	add	x8, x8, #0x10
    91c0: 911f6000     	add	x0, x0, #0x7d8
    91c4: f9000128     	str	x8, [x9]
    91c8: 7900113f     	strh	wzr, [x9, #0x8]
    91cc: 94000a3f     	bl	0xbac8 <__cxa_guard_release@plt>
    91d0: 2a1803e0     	mov	w0, w24
    91d4: 17fffe9b     	b	0x8c40 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x710>
    91d8: 97fffde1     	bl	0x895c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x42c>
    91dc: 90000028     	adrp	x8, 0xd000
    91e0: 911f6108     	add	x8, x8, #0x7d8
    91e4: 2a0003f8     	mov	w24, w0
    91e8: aa0803e0     	mov	x0, x8
    91ec: 94000a31     	bl	0xbab0 <__cxa_guard_acquire@plt>
    91f0: 2a0003e8     	mov	w8, w0
    91f4: 2a1803e0     	mov	w0, w24
    91f8: 34ffd3e8     	cbz	w8, 0x8c74 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x744>
    91fc: f0000008     	adrp	x8, 0xc000
    9200: 9105e108     	add	x8, x8, #0x178
    9204: 90000029     	adrp	x9, 0xd000
    9208: 90000020     	adrp	x0, 0xd000
    920c: 911f8129     	add	x9, x9, #0x7e0
    9210: 91004108     	add	x8, x8, #0x10
    9214: 911f6000     	add	x0, x0, #0x7d8
    9218: f9000128     	str	x8, [x9]
    921c: 7900113f     	strh	wzr, [x9, #0x8]
    9220: 94000a2a     	bl	0xbac8 <__cxa_guard_release@plt>
    9224: 2a1803e0     	mov	w0, w24
    9228: 17fffe93     	b	0x8c74 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x744>
    922c: 90000028     	adrp	x8, 0xd000
    9230: 911f6108     	add	x8, x8, #0x7d8
    9234: 2a0003f8     	mov	w24, w0
    9238: aa0803e0     	mov	x0, x8
    923c: 94000a1d     	bl	0xbab0 <__cxa_guard_acquire@plt>
    9240: 2a0003e8     	mov	w8, w0
    9244: 2a1803e0     	mov	w0, w24
    9248: 34ffd1e8     	cbz	w8, 0x8c84 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x754>
    924c: f0000008     	adrp	x8, 0xc000
    9250: 9105e108     	add	x8, x8, #0x178
    9254: 90000029     	adrp	x9, 0xd000
    9258: 90000020     	adrp	x0, 0xd000
    925c: 911f8129     	add	x9, x9, #0x7e0
    9260: 91004108     	add	x8, x8, #0x10
    9264: 911f6000     	add	x0, x0, #0x7d8
    9268: f9000128     	str	x8, [x9]
    926c: 7900113f     	strh	wzr, [x9, #0x8]
    9270: 94000a16     	bl	0xbac8 <__cxa_guard_release@plt>
    9274: 2a1803e0     	mov	w0, w24
    9278: 17fffe83     	b	0x8c84 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x754>
    927c: 90000028     	adrp	x8, 0xd000
    9280: 911f6108     	add	x8, x8, #0x7d8
    9284: 2a0003f6     	mov	w22, w0
    9288: aa0803e0     	mov	x0, x8
    928c: 94000a09     	bl	0xbab0 <__cxa_guard_acquire@plt>
    9290: 2a0003e8     	mov	w8, w0
    9294: 2a1603e0     	mov	w0, w22
    9298: 34ffd868     	cbz	w8, 0x8da4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x874>
    929c: f0000008     	adrp	x8, 0xc000
    92a0: 9105e108     	add	x8, x8, #0x178
    92a4: 90000029     	adrp	x9, 0xd000
    92a8: 90000020     	adrp	x0, 0xd000
    92ac: 911f8129     	add	x9, x9, #0x7e0
    92b0: 91004108     	add	x8, x8, #0x10
    92b4: 911f6000     	add	x0, x0, #0x7d8
    92b8: f9000128     	str	x8, [x9]
    92bc: 7900113f     	strh	wzr, [x9, #0x8]
    92c0: 94000a02     	bl	0xbac8 <__cxa_guard_release@plt>
    92c4: 2a1603e0     	mov	w0, w22
    92c8: 17fffeb7     	b	0x8da4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x874>
    92cc: 52800240     	mov	w0, #0x12               // =18
    92d0: 940008f0     	bl	0xb690 <abort@plt>
    92d4: 94000979     	bl	0xb8b8 <__stack_chk_fail@plt>
    92d8: d503233f     	paciasp
    92dc: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    92e0: a9015ffc     	stp	x28, x23, [sp, #0x10]
    92e4: a90257f6     	stp	x22, x21, [sp, #0x20]
    92e8: a9034ff4     	stp	x20, x19, [sp, #0x30]
    92ec: 910003fd     	mov	x29, sp
    92f0: d14043ff     	sub	sp, sp, #0x10, lsl #12  // =0x10000
    92f4: d10203ff     	sub	sp, sp, #0x80
    92f8: d53bd057     	mrs	x23, TPIDR_EL0
    92fc: aa0803f3     	mov	x19, x8
    9300: f94016e8     	ldr	x8, [x23, #0x28]
    9304: 90000020     	adrp	x0, 0xd000
    9308: 911e4000     	add	x0, x0, #0x790
    930c: aa0303f4     	mov	x20, x3
    9310: 2a0203f5     	mov	w21, w2
    9314: aa0103f6     	mov	x22, x1
    9318: f81f83a8     	stur	x8, [x29, #-0x8]
    931c: 940009af     	bl	0xb9d8 <_ZNSt3__15mutex4lockEv@plt>
    9320: 52800062     	mov	w2, #0x3                // =3
    9324: 9101d3e0     	add	x0, sp, #0x74
    9328: 72a00022     	movk	w2, #0x1, lsl #16
    932c: 2a1f03e1     	mov	w1, wzr
    9330: 9400098c     	bl	0xb960 <memset@plt>
    9334: f0ffffc1     	adrp	x1, 0x4000
    9338: d0ffffc2     	adrp	x2, 0x3000
    933c: d0ffffc3     	adrp	x3, 0x3000
    9340: 52801fe8     	mov	w8, #0xff               // =255
    9344: 91030421     	add	x1, x1, #0xc1
    9348: 9138a042     	add	x2, x2, #0xe28
    934c: 91341463     	add	x3, x3, #0xd05
    9350: 52800060     	mov	w0, #0x3                // =3
    9354: a905ffff     	stp	xzr, xzr, [sp, #0x58]
    9358: f90037ff     	str	xzr, [sp, #0x68]
    935c: 2904ffff     	stp	wzr, wzr, [sp, #0x24]
    9360: 390163e8     	strb	w8, [sp, #0x58]
    9364: 940008d1     	bl	0xb6a8 <__android_log_print@plt>
    9368: 90000029     	adrp	x9, 0xd000
    936c: 911f6129     	add	x9, x9, #0x7d8
    9370: 08dffd2a     	ldarb	w10, [x9]
    9374: 90000028     	adrp	x8, 0xd000
    9378: 911f8108     	add	x8, x8, #0x7e0
    937c: 36001a4a     	tbz	w10, #0x0, 0x96c4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1194>
    9380: 9000002a     	adrp	x10, 0xd000
    9384: f943f141     	ldr	x1, [x10, #0x7e0]
    9388: f000000b     	adrp	x11, 0xc000
    938c: 9105e16b     	add	x11, x11, #0x178
    9390: 9100416c     	add	x12, x11, #0x10
    9394: eb0c003f     	cmp	x1, x12
    9398: 54001c01     	b.ne	0x9718 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x11e8>
    939c: 08dffd29     	ldarb	w9, [x9]
    93a0: 36001d89     	tbz	w9, #0x0, 0x9750 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1220>
    93a4: f943f141     	ldr	x1, [x10, #0x7e0]
    93a8: 91004169     	add	x9, x11, #0x10
    93ac: eb09003f     	cmp	x1, x9
    93b0: 54001fe1     	b.ne	0x97ac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x127c>
    93b4: 39402509     	ldrb	w9, [x8, #0x9]
    93b8: 39402108     	ldrb	w8, [x8, #0x8]
    93bc: 12000129     	and	w9, w9, #0x1
    93c0: 2a080128     	orr	w8, w9, w8
    93c4: 34000268     	cbz	w8, 0x9410 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xee0>
    93c8: f0ffffc1     	adrp	x1, 0x4000
    93cc: d0ffffc2     	adrp	x2, 0x3000
    93d0: d0ffffc3     	adrp	x3, 0x3000
    93d4: 91030421     	add	x1, x1, #0xc1
    93d8: 91106842     	add	x2, x2, #0x41a
    93dc: 91341463     	add	x3, x3, #0xd05
    93e0: 528000c0     	mov	w0, #0x6                // =6
    93e4: 940008b1     	bl	0xb6a8 <__android_log_print@plt>
    93e8: 528000a8     	mov	w8, #0x5                // =5
    93ec: 3900b3e8     	strb	w8, [sp, #0x2c]
    93f0: f9401280     	ldr	x0, [x20, #0x20]
    93f4: b4001ec0     	cbz	x0, 0x97cc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x129c>
    93f8: f9400008     	ldr	x8, [x0]
    93fc: 910163e1     	add	x1, sp, #0x58
    9400: 9100b3e2     	add	x2, sp, #0x2c
    9404: f9401908     	ldr	x8, [x8, #0x30]
    9408: d63f0100     	blr	x8
    940c: 14000097     	b	0x9668 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1138>
    9410: 910093e2     	add	x2, sp, #0x24
    9414: 9101d3e3     	add	x3, sp, #0x74
    9418: 9100a3e4     	add	x4, sp, #0x28
    941c: aa1603e0     	mov	x0, x22
    9420: 2a1503e1     	mov	w1, w21
    9424: 2a1f03e5     	mov	w5, wzr
    9428: 940009ae     	bl	0xbae0 <_Z11openChannelRKN7android8hardware8hidl_vecIhEEhPiPhS5_b@plt>
    942c: 35000800     	cbnz	w0, 0x952c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xffc>
    9430: b9402bf5     	ldr	w21, [sp, #0x28]
    9434: 71000abf     	cmp	w21, #0x2
    9438: 540007ab     	b.lt	0x952c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xffc>
    943c: b94027e8     	ldr	w8, [sp, #0x24]
    9440: aa1503e0     	mov	x0, x21
    9444: 390163e8     	strb	w8, [sp, #0x58]
    9448: 94000928     	bl	0xb8e8 <_Znam@plt>
    944c: 2a1f03e1     	mov	w1, wzr
    9450: aa1503e2     	mov	x2, x21
    9454: aa0003f6     	mov	x22, x0
    9458: 94000942     	bl	0xb960 <memset@plt>
    945c: b9406be8     	ldr	w8, [sp, #0x68]
    9460: f94033e0     	ldr	x0, [sp, #0x60]
    9464: 6b15011f     	cmp	w8, w21
    9468: 1a953109     	csel	w9, w8, w21, lo
    946c: 34000109     	cbz	w9, 0x948c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xf5c>
    9470: aa1f03e8     	mov	x8, xzr
    9474: 2a0903e9     	mov	w9, w9
    9478: 3868680a     	ldrb	w10, [x0, x8]
    947c: 38286aca     	strb	w10, [x22, x8]
    9480: 91000508     	add	x8, x8, #0x1
    9484: eb09011f     	cmp	x8, x9
    9488: 54ffff83     	b.lo	0x9478 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xf48>
    948c: 3941b3e9     	ldrb	w9, [sp, #0x6c]
    9490: 2a1503e8     	mov	w8, w21
    9494: 340000a9     	cbz	w9, 0x94a8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xf78>
    9498: 2a1503e8     	mov	w8, w21
    949c: b4000060     	cbz	x0, 0x94a8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xf78>
    94a0: 9400093c     	bl	0xb990 <_ZdaPv@plt>
    94a4: b9402be8     	ldr	w8, [sp, #0x28]
    94a8: 93407d01     	sxtw	x1, w8
    94ac: 52800029     	mov	w9, #0x1                // =1
    94b0: 9101d3e2     	add	x2, sp, #0x74
    94b4: aa1603e0     	mov	x0, x22
    94b8: aa0103e3     	mov	x3, x1
    94bc: f90033f6     	str	x22, [sp, #0x60]
    94c0: b9006bf5     	str	w21, [sp, #0x68]
    94c4: 3901b3e9     	strb	w9, [sp, #0x6c]
    94c8: 94000938     	bl	0xb9a8 <_Z7memscpyPvmPKvm@plt>
    94cc: 52800600     	mov	w0, #0x30               // =48
    94d0: 940008a6     	bl	0xb768 <_Znwm@plt>
    94d4: d0ffffc9     	adrp	x9, 0x3000
    94d8: f0ffffc8     	adrp	x8, 0x4000
    94dc: 91110929     	add	x9, x9, #0x442
    94e0: ad400121     	ldp	q1, q0, [x9]
    94e4: 3dc05102     	ldr	q2, [x8, #0x140]
    94e8: f841f128     	ldur	x8, [x9, #0x1f]
    94ec: f94033e1     	ldr	x1, [sp, #0x60]
    94f0: b9402be2     	ldr	w2, [sp, #0x28]
    94f4: ad000001     	stp	q1, q0, [x0]
    94f8: f801f008     	stur	x8, [x0, #0x1f]
    94fc: f9000be0     	str	x0, [sp, #0x10]
    9500: 39009c1f     	strb	wzr, [x0, #0x27]
    9504: 910003e0     	mov	x0, sp
    9508: 3d8003e2     	str	q2, [sp]
    950c: 94000963     	bl	0xba98 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi@plt>
    9510: 394003e9     	ldrb	w9, [sp]
    9514: 2a1f03e8     	mov	w8, wzr
    9518: 36000889     	tbz	w9, #0x0, 0x9628 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x10f8>
    951c: f9400be0     	ldr	x0, [sp, #0x10]
    9520: 940008b0     	bl	0xb7e0 <_ZdlPv@plt>
    9524: 2a1f03e8     	mov	w8, wzr
    9528: 14000040     	b	0x9628 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x10f8>
    952c: 129ffee8     	mov	w8, #-0xfff8            // =-65528
    9530: 6b08001f     	cmp	w0, w8
    9534: 54000200     	b.eq	0x9574 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1044>
    9538: 129ffe68     	mov	w8, #-0xfff4            // =-65524
    953c: 6b08001f     	cmp	w0, w8
    9540: 54000641     	b.ne	0x9608 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x10d8>
    9544: f0ffffc1     	adrp	x1, 0x4000
    9548: d0ffffc2     	adrp	x2, 0x3000
    954c: d0ffffc3     	adrp	x3, 0x3000
    9550: 91030421     	add	x1, x1, #0xc1
    9554: 9127dc42     	add	x2, x2, #0x9f7
    9558: 91341463     	add	x3, x3, #0xd05
    955c: 528000c0     	mov	w0, #0x6                // =6
    9560: 94000852     	bl	0xb6a8 <__android_log_print@plt>
    9564: 52801fe8     	mov	w8, #0xff               // =255
    9568: 390163e8     	strb	w8, [sp, #0x58]
    956c: 52800048     	mov	w8, #0x2                // =2
    9570: 1400002e     	b	0x9628 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x10f8>
    9574: f0ffffd6     	adrp	x22, 0x4000
    9578: 910306d6     	add	x22, x22, #0xc1
    957c: d0ffffc2     	adrp	x2, 0x3000
    9580: d0ffffc3     	adrp	x3, 0x3000
    9584: 91257c42     	add	x2, x2, #0x95f
    9588: 91341463     	add	x3, x3, #0xd05
    958c: 528000c0     	mov	w0, #0x6                // =6
    9590: aa1603e1     	mov	x1, x22
    9594: 94000845     	bl	0xb6a8 <__android_log_print@plt>
    9598: b94027e8     	ldr	w8, [sp, #0x24]
    959c: d0ffffc2     	adrp	x2, 0x3000
    95a0: d0ffffc3     	adrp	x3, 0x3000
    95a4: 913a1c42     	add	x2, x2, #0xe87
    95a8: 12001d15     	and	w21, w8, #0xff
    95ac: 91285c63     	add	x3, x3, #0xa17
    95b0: 52800060     	mov	w0, #0x3                // =3
    95b4: aa1603e1     	mov	x1, x22
    95b8: 2a1503e4     	mov	w4, w21
    95bc: 390163e8     	strb	w8, [sp, #0x58]
    95c0: 9400083a     	bl	0xb6a8 <__android_log_print@plt>
    95c4: 2a1503e0     	mov	w0, w21
    95c8: 9400094c     	bl	0xbaf8 <_Z14closeGPChannelh@plt>
    95cc: 34000220     	cbz	w0, 0x9610 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x10e0>
    95d0: f0ffffc1     	adrp	x1, 0x4000
    95d4: d0ffffc2     	adrp	x2, 0x3000
    95d8: d0ffffc3     	adrp	x3, 0x3000
    95dc: 91030421     	add	x1, x1, #0xc1
    95e0: 910c4042     	add	x2, x2, #0x310
    95e4: 91285c63     	add	x3, x3, #0xa17
    95e8: 528000c0     	mov	w0, #0x6                // =6
    95ec: 2a1503e4     	mov	w4, w21
    95f0: 9400082e     	bl	0xb6a8 <__android_log_print@plt>
    95f4: 6f00e400     	movi	v0.2d, #0000000000000000
    95f8: 52802008     	mov	w8, #0x100              // =256
    95fc: ad0183e0     	stp	q0, q0, [sp, #0x30]
    9600: 7900a3e8     	strh	w8, [sp, #0x50]
    9604: 14000006     	b	0x961c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x10ec>
    9608: 52800028     	mov	w8, #0x1                // =1
    960c: 14000007     	b	0x9628 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x10f8>
    9610: 6f00e400     	movi	v0.2d, #0000000000000000
    9614: 7900a3ff     	strh	wzr, [sp, #0x50]
    9618: ad0183e0     	stp	q0, q0, [sp, #0x30]
    961c: 9100c3e0     	add	x0, sp, #0x30
    9620: 940008c4     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    9624: 52800068     	mov	w8, #0x3                // =3
    9628: 3900b3e8     	strb	w8, [sp, #0x2c]
    962c: f9401280     	ldr	x0, [x20, #0x20]
    9630: b4000ce0     	cbz	x0, 0x97cc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x129c>
    9634: f9400008     	ldr	x8, [x0]
    9638: 910163e1     	add	x1, sp, #0x58
    963c: 9100b3e2     	add	x2, sp, #0x2c
    9640: f9401908     	ldr	x8, [x8, #0x30]
    9644: d63f0100     	blr	x8
    9648: f0ffffc1     	adrp	x1, 0x4000
    964c: d0ffffc2     	adrp	x2, 0x3000
    9650: d0ffffc3     	adrp	x3, 0x3000
    9654: 91030421     	add	x1, x1, #0xc1
    9658: 91358042     	add	x2, x2, #0xd60
    965c: 91341463     	add	x3, x3, #0xd05
    9660: 52800060     	mov	w0, #0x3                // =3
    9664: 94000811     	bl	0xb6a8 <__android_log_print@plt>
    9668: 3941b3e8     	ldrb	w8, [sp, #0x6c]
    966c: 6f00e400     	movi	v0.2d, #0000000000000000
    9670: 3900827f     	strb	wzr, [x19, #0x20]
    9674: ad000260     	stp	q0, q0, [x19]
    9678: 34000088     	cbz	w8, 0x9688 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1158>
    967c: f94033e0     	ldr	x0, [sp, #0x60]
    9680: b4000040     	cbz	x0, 0x9688 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1158>
    9684: 940008c3     	bl	0xb990 <_ZdaPv@plt>
    9688: 90000020     	adrp	x0, 0xd000
    968c: 911e4000     	add	x0, x0, #0x790
    9690: 940008e4     	bl	0xba20 <_ZNSt3__15mutex6unlockEv@plt>
    9694: f94016e8     	ldr	x8, [x23, #0x28]
    9698: f85f83a9     	ldur	x9, [x29, #-0x8]
    969c: eb09011f     	cmp	x8, x9
    96a0: 54000981     	b.ne	0x97d0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x12a0>
    96a4: 914043ff     	add	sp, sp, #0x10, lsl #12  // =0x10000
    96a8: 910203ff     	add	sp, sp, #0x80
    96ac: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    96b0: a94257f6     	ldp	x22, x21, [sp, #0x20]
    96b4: a9415ffc     	ldp	x28, x23, [sp, #0x10]
    96b8: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    96bc: d50323bf     	autiasp
    96c0: d65f03c0     	ret
    96c4: 90000020     	adrp	x0, 0xd000
    96c8: 911f6000     	add	x0, x0, #0x7d8
    96cc: 940008f9     	bl	0xbab0 <__cxa_guard_acquire@plt>
    96d0: 90000029     	adrp	x9, 0xd000
    96d4: 90000028     	adrp	x8, 0xd000
    96d8: 911f6129     	add	x9, x9, #0x7d8
    96dc: 911f8108     	add	x8, x8, #0x7e0
    96e0: 34ffe500     	cbz	w0, 0x9380 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xe50>
    96e4: f0000009     	adrp	x9, 0xc000
    96e8: 9105e129     	add	x9, x9, #0x178
    96ec: 90000020     	adrp	x0, 0xd000
    96f0: 91004129     	add	x9, x9, #0x10
    96f4: 911f6000     	add	x0, x0, #0x7d8
    96f8: f9000109     	str	x9, [x8]
    96fc: 7900111f     	strh	wzr, [x8, #0x8]
    9700: 940008f2     	bl	0xbac8 <__cxa_guard_release@plt>
    9704: 90000029     	adrp	x9, 0xd000
    9708: 90000028     	adrp	x8, 0xd000
    970c: 911f6129     	add	x9, x9, #0x7d8
    9710: 911f8108     	add	x8, x8, #0x7e0
    9714: 17ffff1b     	b	0x9380 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xe50>
    9718: d281f020     	mov	x0, #0xf81              // =3969
    971c: f2a02100     	movk	x0, #0x108, lsl #16
    9720: f2d503c0     	movk	x0, #0xa81e, lsl #32
    9724: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    9728: 9400085e     	bl	0xb8a0 <__cfi_slowpath@plt>
    972c: f000000b     	adrp	x11, 0xc000
    9730: 90000029     	adrp	x9, 0xd000
    9734: 90000028     	adrp	x8, 0xd000
    9738: 9105e16b     	add	x11, x11, #0x178
    973c: 9000002a     	adrp	x10, 0xd000
    9740: 911f6129     	add	x9, x9, #0x7d8
    9744: 911f8108     	add	x8, x8, #0x7e0
    9748: 08dffd29     	ldarb	w9, [x9]
    974c: 3707e2c9     	tbnz	w9, #0x0, 0x93a4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xe74>
    9750: 90000020     	adrp	x0, 0xd000
    9754: 911f6000     	add	x0, x0, #0x7d8
    9758: 940008d6     	bl	0xbab0 <__cxa_guard_acquire@plt>
    975c: f000000b     	adrp	x11, 0xc000
    9760: 90000028     	adrp	x8, 0xd000
    9764: 9105e16b     	add	x11, x11, #0x178
    9768: 9000002a     	adrp	x10, 0xd000
    976c: 911f8108     	add	x8, x8, #0x7e0
    9770: 34ffe1a0     	cbz	w0, 0x93a4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xe74>
    9774: f0000009     	adrp	x9, 0xc000
    9778: 9105e129     	add	x9, x9, #0x178
    977c: 90000020     	adrp	x0, 0xd000
    9780: 91004129     	add	x9, x9, #0x10
    9784: 911f6000     	add	x0, x0, #0x7d8
    9788: f9000109     	str	x9, [x8]
    978c: 7900111f     	strh	wzr, [x8, #0x8]
    9790: 940008ce     	bl	0xbac8 <__cxa_guard_release@plt>
    9794: f000000b     	adrp	x11, 0xc000
    9798: 90000028     	adrp	x8, 0xd000
    979c: 9105e16b     	add	x11, x11, #0x178
    97a0: 9000002a     	adrp	x10, 0xd000
    97a4: 911f8108     	add	x8, x8, #0x7e0
    97a8: 17fffeff     	b	0x93a4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xe74>
    97ac: d281f020     	mov	x0, #0xf81              // =3969
    97b0: f2a02100     	movk	x0, #0x108, lsl #16
    97b4: f2d503c0     	movk	x0, #0xa81e, lsl #32
    97b8: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    97bc: 94000839     	bl	0xb8a0 <__cfi_slowpath@plt>
    97c0: 90000028     	adrp	x8, 0xd000
    97c4: 911f8108     	add	x8, x8, #0x7e0
    97c8: 17fffefb     	b	0x93b4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0xe84>
    97cc: 97fffc64     	bl	0x895c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x42c>
    97d0: 9400083a     	bl	0xb8b8 <__stack_chk_fail@plt>
    97d4: d503233f     	paciasp
    97d8: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    97dc: a9016ffc     	stp	x28, x27, [sp, #0x10]
    97e0: a90267fa     	stp	x26, x25, [sp, #0x20]
    97e4: a9035ff8     	stp	x24, x23, [sp, #0x30]
    97e8: a90457f6     	stp	x22, x21, [sp, #0x40]
    97ec: a9054ff4     	stp	x20, x19, [sp, #0x50]
    97f0: 910003fd     	mov	x29, sp
    97f4: d14043ff     	sub	sp, sp, #0x10, lsl #12  // =0x10000
    97f8: d104c3ff     	sub	sp, sp, #0x130
    97fc: d53bd057     	mrs	x23, TPIDR_EL0
    9800: aa0803f3     	mov	x19, x8
    9804: f94016e8     	ldr	x8, [x23, #0x28]
    9808: 90000020     	adrp	x0, 0xd000
    980c: 911e4000     	add	x0, x0, #0x790
    9810: aa0303f4     	mov	x20, x3
    9814: 2a0203f5     	mov	w21, w2
    9818: aa0103f6     	mov	x22, x1
    981c: f81f03a8     	stur	x8, [x29, #-0x10]
    9820: 9400086e     	bl	0xb9d8 <_ZNSt3__15mutex4lockEv@plt>
    9824: 52800062     	mov	w2, #0x3                // =3
    9828: 910473e0     	add	x0, sp, #0x11c
    982c: 72a00022     	movk	w2, #0x1, lsl #16
    9830: 2a1f03e1     	mov	w1, wzr
    9834: 9400084b     	bl	0xb960 <memset@plt>
    9838: f0ffffc1     	adrp	x1, 0x4000
    983c: d0ffffc2     	adrp	x2, 0x3000
    9840: d0ffffc3     	adrp	x3, 0x3000
    9844: 91030421     	add	x1, x1, #0xc1
    9848: 9138a042     	add	x2, x2, #0xe28
    984c: 912bb063     	add	x3, x3, #0xaec
    9850: 52800060     	mov	w0, #0x3                // =3
    9854: a910ffff     	stp	xzr, xzr, [sp, #0x108]
    9858: 2906ffff     	stp	wzr, wzr, [sp, #0x34]
    985c: a90fffff     	stp	xzr, xzr, [sp, #0xf8]
    9860: 94000792     	bl	0xb6a8 <__android_log_print@plt>
    9864: 90000039     	adrp	x25, 0xd000
    9868: 911f6339     	add	x25, x25, #0x7d8
    986c: 08dfff28     	ldarb	w8, [x25]
    9870: 90000038     	adrp	x24, 0xd000
    9874: 911f8318     	add	x24, x24, #0x7e0
    9878: 36003548     	tbz	w8, #0x0, 0x9f20 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x19f0>
    987c: 9000003b     	adrp	x27, 0xd000
    9880: f943f361     	ldr	x1, [x27, #0x7e0]
    9884: f000001a     	adrp	x26, 0xc000
    9888: 9105e35a     	add	x26, x26, #0x178
    988c: 91004348     	add	x8, x26, #0x10
    9890: eb08003f     	cmp	x1, x8
    9894: 54003601     	b.ne	0x9f54 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1a24>
    9898: 08dfff28     	ldarb	w8, [x25]
    989c: 360036a8     	tbz	w8, #0x0, 0x9f70 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1a40>
    98a0: 90000028     	adrp	x8, 0xd000
    98a4: 911f2108     	add	x8, x8, #0x7c8
    98a8: f94002c0     	ldr	x0, [x22]
    98ac: f9400101     	ldr	x1, [x8]
    98b0: b9400902     	ldr	w2, [x8, #0x8]
    98b4: 3940231c     	ldrb	w28, [x24, #0x8]
    98b8: 94000896     	bl	0xbb10 <memcmp@plt>
    98bc: 34000320     	cbz	w0, 0x9920 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x13f0>
    98c0: f943f361     	ldr	x1, [x27, #0x7e0]
    98c4: 91004348     	add	x8, x26, #0x10
    98c8: eb08003f     	cmp	x1, x8
    98cc: 2a1c03e8     	mov	w8, w28
    98d0: 540036c1     	b.ne	0x9fa8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1a78>
    98d4: 39402709     	ldrb	w9, [x24, #0x9]
    98d8: 12000129     	and	w9, w9, #0x1
    98dc: 2a080128     	orr	w8, w9, w8
    98e0: 34000328     	cbz	w8, 0x9944 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1414>
    98e4: d0ffffc1     	adrp	x1, 0x3000
    98e8: d0ffffc2     	adrp	x2, 0x3000
    98ec: 9130e421     	add	x1, x1, #0xc39
    98f0: 912f0442     	add	x2, x2, #0xbc1
    98f4: 528000c0     	mov	w0, #0x6                // =6
    98f8: 9400076c     	bl	0xb6a8 <__android_log_print@plt>
    98fc: f0ffffc1     	adrp	x1, 0x4000
    9900: d0ffffc2     	adrp	x2, 0x3000
    9904: d0ffffc3     	adrp	x3, 0x3000
    9908: 91030421     	add	x1, x1, #0xc1
    990c: 91106842     	add	x2, x2, #0x41a
    9910: 912bb063     	add	x3, x3, #0xaec
    9914: 528000c0     	mov	w0, #0x6                // =6
    9918: 94000764     	bl	0xb6a8 <__android_log_print@plt>
    991c: 14000022     	b	0x99a4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1474>
    9920: d0ffffc1     	adrp	x1, 0x3000
    9924: d0ffffc2     	adrp	x2, 0x3000
    9928: 52800028     	mov	w8, #0x1                // =1
    992c: 9130e421     	add	x1, x1, #0xc39
    9930: 91188842     	add	x2, x2, #0x622
    9934: 52800060     	mov	w0, #0x3                // =3
    9938: 39002308     	strb	w8, [x24, #0x8]
    993c: 9400075b     	bl	0xb6a8 <__android_log_print@plt>
    9940: 14000003     	b	0x994c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x141c>
    9944: 7100079f     	cmp	w28, #0x1
    9948: 54000441     	b.ne	0x99d0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x14a0>
    994c: 52800020     	mov	w0, #0x1                // =1
    9950: 5280003c     	mov	w28, #0x1               // =1
    9954: 94000875     	bl	0xbb28 <_Z24do_cold_reset_protectionb@plt>
    9958: 340003a0     	cbz	w0, 0x99cc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x149c>
    995c: f0ffffc1     	adrp	x1, 0x4000
    9960: d0ffffc2     	adrp	x2, 0x3000
    9964: d0ffffc3     	adrp	x3, 0x3000
    9968: 91030421     	add	x1, x1, #0xc1
    996c: 913b3442     	add	x2, x2, #0xecd
    9970: 912bb063     	add	x3, x3, #0xaec
    9974: 528000c0     	mov	w0, #0x6                // =6
    9978: 9400074c     	bl	0xb6a8 <__android_log_print@plt>
    997c: 08dfff28     	ldarb	w8, [x25]
    9980: 36003228     	tbz	w8, #0x0, 0x9fc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1a94>
    9984: f943f361     	ldr	x1, [x27, #0x7e0]
    9988: 91004348     	add	x8, x26, #0x10
    998c: eb08003f     	cmp	x1, x8
    9990: 54003341     	b.ne	0x9ff8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1ac8>
    9994: 08dfff28     	ldarb	w8, [x25]
    9998: 360033e8     	tbz	w8, #0x0, 0xa014 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1ae4>
    999c: 2a1f03e0     	mov	w0, wzr
    99a0: 940004c9     	bl	0xacc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2794>
    99a4: 528000a8     	mov	w8, #0x5                // =5
    99a8: 3900f3e8     	strb	w8, [sp, #0x3c]
    99ac: f9401280     	ldr	x0, [x20, #0x20]
    99b0: b4002fa0     	cbz	x0, 0x9fa4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1a74>
    99b4: f9400008     	ldr	x8, [x0]
    99b8: 910423e1     	add	x1, sp, #0x108
    99bc: 9100f3e2     	add	x2, sp, #0x3c
    99c0: f9401908     	ldr	x8, [x8, #0x30]
    99c4: d63f0100     	blr	x8
    99c8: 1400012c     	b	0x9e78 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1948>
    99cc: 9103e3f6     	add	x22, sp, #0xf8
    99d0: 9100d3e2     	add	x2, sp, #0x34
    99d4: 910473e3     	add	x3, sp, #0x11c
    99d8: 9100e3e4     	add	x4, sp, #0x38
    99dc: 52800025     	mov	w5, #0x1                // =1
    99e0: aa1603e0     	mov	x0, x22
    99e4: 2a1503e1     	mov	w1, w21
    99e8: 9400083e     	bl	0xbae0 <_Z11openChannelRKN7android8hardware8hidl_vecIhEEhPiPhS5_b@plt>
    99ec: 129ffe28     	mov	w8, #-0xfff2            // =-65522
    99f0: 6b08001f     	cmp	w0, w8
    99f4: 5400022c     	b.gt	0x9a38 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1508>
    99f8: 129ffee8     	mov	w8, #-0xfff8            // =-65528
    99fc: 6b08001f     	cmp	w0, w8
    9a00: 54001120     	b.eq	0x9c24 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x16f4>
    9a04: 129ffe68     	mov	w8, #-0xfff4            // =-65524
    9a08: 6b08001f     	cmp	w0, w8
    9a0c: 54000f81     	b.ne	0x9bfc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x16cc>
    9a10: f0ffffc1     	adrp	x1, 0x4000
    9a14: d0ffffc2     	adrp	x2, 0x3000
    9a18: d0ffffc3     	adrp	x3, 0x3000
    9a1c: 91030421     	add	x1, x1, #0xc1
    9a20: 9127dc42     	add	x2, x2, #0x9f7
    9a24: 912bb063     	add	x3, x3, #0xaec
    9a28: 528000c0     	mov	w0, #0x6                // =6
    9a2c: 9400071f     	bl	0xb6a8 <__android_log_print@plt>
    9a30: 52800048     	mov	w8, #0x2                // =2
    9a34: 14000101     	b	0x9e38 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1908>
    9a38: 129ffe08     	mov	w8, #-0xfff1            // =-65521
    9a3c: 6b08001f     	cmp	w0, w8
    9a40: 54001360     	b.eq	0x9cac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x177c>
    9a44: 35000dc0     	cbnz	w0, 0x9bfc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x16cc>
    9a48: f90007f4     	str	x20, [sp, #0x8]
    9a4c: b9403bf4     	ldr	w20, [sp, #0x38]
    9a50: 93407e96     	sxtw	x22, w20
    9a54: 36f80094     	tbz	w20, #0x1f, 0x9a64 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1534>
    9a58: d0ffffc0     	adrp	x0, 0x3000
    9a5c: 91346000     	add	x0, x0, #0xd18
    9a60: 94000808     	bl	0xba80 <_ZN7android8hardware7details14logAlwaysFatalEPKc@plt>
    9a64: aa1603e0     	mov	x0, x22
    9a68: 940007a0     	bl	0xb8e8 <_Znam@plt>
    9a6c: 2a1f03e1     	mov	w1, wzr
    9a70: aa1603e2     	mov	x2, x22
    9a74: aa0003f5     	mov	x21, x0
    9a78: 940007ba     	bl	0xb960 <memset@plt>
    9a7c: b94113e8     	ldr	w8, [sp, #0x110]
    9a80: f94087e0     	ldr	x0, [sp, #0x108]
    9a84: 6b14011f     	cmp	w8, w20
    9a88: 1a943109     	csel	w9, w8, w20, lo
    9a8c: 34000109     	cbz	w9, 0x9aac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x157c>
    9a90: aa1f03e8     	mov	x8, xzr
    9a94: 2a0903e9     	mov	w9, w9
    9a98: 3868680a     	ldrb	w10, [x0, x8]
    9a9c: 38286aaa     	strb	w10, [x21, x8]
    9aa0: 91000508     	add	x8, x8, #0x1
    9aa4: eb09011f     	cmp	x8, x9
    9aa8: 54ffff83     	b.lo	0x9a98 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1568>
    9aac: 394453e8     	ldrb	w8, [sp, #0x114]
    9ab0: 34000068     	cbz	w8, 0x9abc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x158c>
    9ab4: b4000040     	cbz	x0, 0x9abc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x158c>
    9ab8: 940007b6     	bl	0xb990 <_ZdaPv@plt>
    9abc: b9803be1     	ldrsw	x1, [sp, #0x38]
    9ac0: 52800028     	mov	w8, #0x1                // =1
    9ac4: 910473e2     	add	x2, sp, #0x11c
    9ac8: aa1503e0     	mov	x0, x21
    9acc: aa0103e3     	mov	x3, x1
    9ad0: f90087f5     	str	x21, [sp, #0x108]
    9ad4: b90113f4     	str	w20, [sp, #0x110]
    9ad8: 390453e8     	strb	w8, [sp, #0x114]
    9adc: 940007b3     	bl	0xb9a8 <_Z7memscpyPvmPKvm@plt>
    9ae0: 52800600     	mov	w0, #0x30               // =48
    9ae4: 94000721     	bl	0xb768 <_Znwm@plt>
    9ae8: d0ffffc9     	adrp	x9, 0x3000
    9aec: f0ffffc8     	adrp	x8, 0x4000
    9af0: 91289929     	add	x9, x9, #0xa26
    9af4: ad400121     	ldp	q1, q0, [x9]
    9af8: 3dc04d02     	ldr	q2, [x8, #0x130]
    9afc: f841d128     	ldur	x8, [x9, #0x1d]
    9b00: f94087e1     	ldr	x1, [sp, #0x108]
    9b04: b9403be2     	ldr	w2, [sp, #0x38]
    9b08: ad000001     	stp	q1, q0, [x0]
    9b0c: f801d008     	stur	x8, [x0, #0x1d]
    9b10: f90013e0     	str	x0, [sp, #0x20]
    9b14: 3900941f     	strb	wzr, [x0, #0x25]
    9b18: 910043e0     	add	x0, sp, #0x10
    9b1c: 3d8007e2     	str	q2, [sp, #0x10]
    9b20: 940007de     	bl	0xba98 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi@plt>
    9b24: 394043e8     	ldrb	w8, [sp, #0x10]
    9b28: 36000068     	tbz	w8, #0x0, 0x9b34 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1604>
    9b2c: f94013e0     	ldr	x0, [sp, #0x20]
    9b30: 9400072c     	bl	0xb7e0 <_ZdlPv@plt>
    9b34: f94007f4     	ldr	x20, [sp, #0x8]
    9b38: 7100079f     	cmp	w28, #0x1
    9b3c: 540017c1     	b.ne	0x9e34 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1904>
    9b40: 52800020     	mov	w0, #0x1                // =1
    9b44: 940007ff     	bl	0xbb40 <_Z14updateOSUState10OsuState_t@plt>
    9b48: f0ffffc1     	adrp	x1, 0x4000
    9b4c: 91030421     	add	x1, x1, #0xc1
    9b50: 340010a0     	cbz	w0, 0x9d64 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1834>
    9b54: d0ffffc2     	adrp	x2, 0x3000
    9b58: d0ffffc3     	adrp	x3, 0x3000
    9b5c: 91302c42     	add	x2, x2, #0xc0b
    9b60: 912bb063     	add	x3, x3, #0xaec
    9b64: 528000c0     	mov	w0, #0x6                // =6
    9b68: 940006d0     	bl	0xb6a8 <__android_log_print@plt>
    9b6c: 08dfff28     	ldarb	w8, [x25]
    9b70: 360026c8     	tbz	w8, #0x0, 0xa048 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1b18>
    9b74: f943f361     	ldr	x1, [x27, #0x7e0]
    9b78: 91004348     	add	x8, x26, #0x10
    9b7c: eb08003f     	cmp	x1, x8
    9b80: 540027e1     	b.ne	0xa07c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1b4c>
    9b84: 08dfff28     	ldarb	w8, [x25]
    9b88: 36002888     	tbz	w8, #0x0, 0xa098 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1b68>
    9b8c: 2a1f03e0     	mov	w0, wzr
    9b90: 9400044d     	bl	0xacc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2794>
    9b94: f0ffffc1     	adrp	x1, 0x4000
    9b98: d0ffffc2     	adrp	x2, 0x3000
    9b9c: d0ffffc3     	adrp	x3, 0x3000
    9ba0: 91030421     	add	x1, x1, #0xc1
    9ba4: 913a1c42     	add	x2, x2, #0xe87
    9ba8: 91285c63     	add	x3, x3, #0xa17
    9bac: 52800060     	mov	w0, #0x3                // =3
    9bb0: 2a1f03e4     	mov	w4, wzr
    9bb4: 940006bd     	bl	0xb6a8 <__android_log_print@plt>
    9bb8: 2a1f03e0     	mov	w0, wzr
    9bbc: 940007cf     	bl	0xbaf8 <_Z14closeGPChannelh@plt>
    9bc0: 34001980     	cbz	w0, 0x9ef0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x19c0>
    9bc4: f0ffffc1     	adrp	x1, 0x4000
    9bc8: d0ffffc2     	adrp	x2, 0x3000
    9bcc: d0ffffc3     	adrp	x3, 0x3000
    9bd0: 91030421     	add	x1, x1, #0xc1
    9bd4: 910c4042     	add	x2, x2, #0x310
    9bd8: 91285c63     	add	x3, x3, #0xa17
    9bdc: 528000c0     	mov	w0, #0x6                // =6
    9be0: 2a1f03e4     	mov	w4, wzr
    9be4: 940006b1     	bl	0xb6a8 <__android_log_print@plt>
    9be8: 6f00e400     	movi	v0.2d, #0000000000000000
    9bec: 52802008     	mov	w8, #0x100              // =256
    9bf0: ad0683e0     	stp	q0, q0, [sp, #0xd0]
    9bf4: 7901e3e8     	strh	w8, [sp, #0xf0]
    9bf8: 140000c1     	b	0x9efc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x19cc>
    9bfc: f0ffffc1     	adrp	x1, 0x4000
    9c00: d0ffffc2     	adrp	x2, 0x3000
    9c04: d0ffffc3     	adrp	x3, 0x3000
    9c08: 91030421     	add	x1, x1, #0xc1
    9c0c: 91182c42     	add	x2, x2, #0x60b
    9c10: 912bb063     	add	x3, x3, #0xaec
    9c14: 528000c0     	mov	w0, #0x6                // =6
    9c18: 940006a4     	bl	0xb6a8 <__android_log_print@plt>
    9c1c: 528000a8     	mov	w8, #0x5                // =5
    9c20: 14000086     	b	0x9e38 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1908>
    9c24: f0ffffd5     	adrp	x21, 0x4000
    9c28: 910306b5     	add	x21, x21, #0xc1
    9c2c: d0ffffc2     	adrp	x2, 0x3000
    9c30: d0ffffc3     	adrp	x3, 0x3000
    9c34: 91257c42     	add	x2, x2, #0x95f
    9c38: 912bb063     	add	x3, x3, #0xaec
    9c3c: 528000c0     	mov	w0, #0x6                // =6
    9c40: aa1503e1     	mov	x1, x21
    9c44: 94000699     	bl	0xb6a8 <__android_log_print@plt>
    9c48: d0ffffc2     	adrp	x2, 0x3000
    9c4c: d0ffffc3     	adrp	x3, 0x3000
    9c50: 913a1c42     	add	x2, x2, #0xe87
    9c54: 91285c63     	add	x3, x3, #0xa17
    9c58: 52800060     	mov	w0, #0x3                // =3
    9c5c: aa1503e1     	mov	x1, x21
    9c60: 2a1f03e4     	mov	w4, wzr
    9c64: 94000691     	bl	0xb6a8 <__android_log_print@plt>
    9c68: 2a1f03e0     	mov	w0, wzr
    9c6c: 940007a3     	bl	0xbaf8 <_Z14closeGPChannelh@plt>
    9c70: 34000620     	cbz	w0, 0x9d34 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1804>
    9c74: f0ffffc1     	adrp	x1, 0x4000
    9c78: d0ffffc2     	adrp	x2, 0x3000
    9c7c: d0ffffc3     	adrp	x3, 0x3000
    9c80: 91030421     	add	x1, x1, #0xc1
    9c84: 910c4042     	add	x2, x2, #0x310
    9c88: 91285c63     	add	x3, x3, #0xa17
    9c8c: 528000c0     	mov	w0, #0x6                // =6
    9c90: 2a1f03e4     	mov	w4, wzr
    9c94: 94000685     	bl	0xb6a8 <__android_log_print@plt>
    9c98: 6f00e400     	movi	v0.2d, #0000000000000000
    9c9c: 52802008     	mov	w8, #0x100              // =256
    9ca0: ad0383e0     	stp	q0, q0, [sp, #0x70]
    9ca4: 790123e8     	strh	w8, [sp, #0x90]
    9ca8: 14000026     	b	0x9d40 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1810>
    9cac: f0ffffd5     	adrp	x21, 0x4000
    9cb0: 910306b5     	add	x21, x21, #0xc1
    9cb4: d0ffffc2     	adrp	x2, 0x3000
    9cb8: d0ffffc3     	adrp	x3, 0x3000
    9cbc: 911e6c42     	add	x2, x2, #0x79b
    9cc0: 912bb063     	add	x3, x3, #0xaec
    9cc4: 528000c0     	mov	w0, #0x6                // =6
    9cc8: aa1503e1     	mov	x1, x21
    9ccc: 94000677     	bl	0xb6a8 <__android_log_print@plt>
    9cd0: d0ffffc2     	adrp	x2, 0x3000
    9cd4: d0ffffc3     	adrp	x3, 0x3000
    9cd8: 913a1c42     	add	x2, x2, #0xe87
    9cdc: 91285c63     	add	x3, x3, #0xa17
    9ce0: 52800060     	mov	w0, #0x3                // =3
    9ce4: aa1503e1     	mov	x1, x21
    9ce8: 2a1f03e4     	mov	w4, wzr
    9cec: 9400066f     	bl	0xb6a8 <__android_log_print@plt>
    9cf0: 2a1f03e0     	mov	w0, wzr
    9cf4: 94000781     	bl	0xbaf8 <_Z14closeGPChannelh@plt>
    9cf8: 34000280     	cbz	w0, 0x9d48 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1818>
    9cfc: f0ffffc1     	adrp	x1, 0x4000
    9d00: d0ffffc2     	adrp	x2, 0x3000
    9d04: d0ffffc3     	adrp	x3, 0x3000
    9d08: 91030421     	add	x1, x1, #0xc1
    9d0c: 910c4042     	add	x2, x2, #0x310
    9d10: 91285c63     	add	x3, x3, #0xa17
    9d14: 528000c0     	mov	w0, #0x6                // =6
    9d18: 2a1f03e4     	mov	w4, wzr
    9d1c: 94000663     	bl	0xb6a8 <__android_log_print@plt>
    9d20: 6f00e400     	movi	v0.2d, #0000000000000000
    9d24: 52802008     	mov	w8, #0x100              // =256
    9d28: ad0203e0     	stp	q0, q0, [sp, #0x40]
    9d2c: 7900c3e8     	strh	w8, [sp, #0x60]
    9d30: 14000009     	b	0x9d54 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1824>
    9d34: 6f00e400     	movi	v0.2d, #0000000000000000
    9d38: 790123ff     	strh	wzr, [sp, #0x90]
    9d3c: ad0383e0     	stp	q0, q0, [sp, #0x70]
    9d40: 9101c3e0     	add	x0, sp, #0x70
    9d44: 14000005     	b	0x9d58 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1828>
    9d48: 6f00e400     	movi	v0.2d, #0000000000000000
    9d4c: 7900c3ff     	strh	wzr, [sp, #0x60]
    9d50: ad0203e0     	stp	q0, q0, [sp, #0x40]
    9d54: 910103e0     	add	x0, sp, #0x40
    9d58: 940006f6     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    9d5c: 52800068     	mov	w8, #0x3                // =3
    9d60: 14000036     	b	0x9e38 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1908>
    9d64: d0ffffc2     	adrp	x2, 0x3000
    9d68: d0ffffc3     	adrp	x3, 0x3000
    9d6c: 913cd442     	add	x2, x2, #0xf35
    9d70: 912bb063     	add	x3, x3, #0xaec
    9d74: 52800060     	mov	w0, #0x3                // =3
    9d78: 9400064c     	bl	0xb6a8 <__android_log_print@plt>
    9d7c: 94000777     	bl	0xbb58 <_Z15resetJcopUpdatev@plt>
    9d80: 340005a0     	cbz	w0, 0x9e34 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1904>
    9d84: f0ffffc1     	adrp	x1, 0x4000
    9d88: d0ffffc2     	adrp	x2, 0x3000
    9d8c: d0ffffc3     	adrp	x3, 0x3000
    9d90: 91030421     	add	x1, x1, #0xc1
    9d94: 911d1442     	add	x2, x2, #0x745
    9d98: 912bb063     	add	x3, x3, #0xaec
    9d9c: 528000c0     	mov	w0, #0x6                // =6
    9da0: 94000642     	bl	0xb6a8 <__android_log_print@plt>
    9da4: 08dfff28     	ldarb	w8, [x25]
    9da8: 36001928     	tbz	w8, #0x0, 0xa0cc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1b9c>
    9dac: f943f361     	ldr	x1, [x27, #0x7e0]
    9db0: 91004348     	add	x8, x26, #0x10
    9db4: eb08003f     	cmp	x1, x8
    9db8: 54001a41     	b.ne	0xa100 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1bd0>
    9dbc: 08dfff28     	ldarb	w8, [x25]
    9dc0: 36001ae8     	tbz	w8, #0x0, 0xa11c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1bec>
    9dc4: 2a1f03e0     	mov	w0, wzr
    9dc8: 940003bf     	bl	0xacc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2794>
    9dcc: f0ffffc1     	adrp	x1, 0x4000
    9dd0: d0ffffc2     	adrp	x2, 0x3000
    9dd4: d0ffffc3     	adrp	x3, 0x3000
    9dd8: 91030421     	add	x1, x1, #0xc1
    9ddc: 913a1c42     	add	x2, x2, #0xe87
    9de0: 91285c63     	add	x3, x3, #0xa17
    9de4: 52800060     	mov	w0, #0x3                // =3
    9de8: 2a1f03e4     	mov	w4, wzr
    9dec: 9400062f     	bl	0xb6a8 <__android_log_print@plt>
    9df0: 2a1f03e0     	mov	w0, wzr
    9df4: 94000741     	bl	0xbaf8 <_Z14closeGPChannelh@plt>
    9df8: 34000880     	cbz	w0, 0x9f08 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x19d8>
    9dfc: f0ffffc1     	adrp	x1, 0x4000
    9e00: d0ffffc2     	adrp	x2, 0x3000
    9e04: d0ffffc3     	adrp	x3, 0x3000
    9e08: 91030421     	add	x1, x1, #0xc1
    9e0c: 910c4042     	add	x2, x2, #0x310
    9e10: 91285c63     	add	x3, x3, #0xa17
    9e14: 528000c0     	mov	w0, #0x6                // =6
    9e18: 2a1f03e4     	mov	w4, wzr
    9e1c: 94000623     	bl	0xb6a8 <__android_log_print@plt>
    9e20: 6f00e400     	movi	v0.2d, #0000000000000000
    9e24: 52802008     	mov	w8, #0x100              // =256
    9e28: ad0503e0     	stp	q0, q0, [sp, #0xa0]
    9e2c: 790183e8     	strh	w8, [sp, #0xc0]
    9e30: 14000039     	b	0x9f14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x19e4>
    9e34: 2a1f03e8     	mov	w8, wzr
    9e38: 3900f3e8     	strb	w8, [sp, #0x3c]
    9e3c: f9401280     	ldr	x0, [x20, #0x20]
    9e40: b4000b20     	cbz	x0, 0x9fa4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1a74>
    9e44: f9400008     	ldr	x8, [x0]
    9e48: 910423e1     	add	x1, sp, #0x108
    9e4c: 9100f3e2     	add	x2, sp, #0x3c
    9e50: f9401908     	ldr	x8, [x8, #0x30]
    9e54: d63f0100     	blr	x8
    9e58: f0ffffc1     	adrp	x1, 0x4000
    9e5c: d0ffffc2     	adrp	x2, 0x3000
    9e60: d0ffffc3     	adrp	x3, 0x3000
    9e64: 91030421     	add	x1, x1, #0xc1
    9e68: 91358042     	add	x2, x2, #0xd60
    9e6c: 912bb063     	add	x3, x3, #0xaec
    9e70: 52800060     	mov	w0, #0x3                // =3
    9e74: 9400060d     	bl	0xb6a8 <__android_log_print@plt>
    9e78: 394413e8     	ldrb	w8, [sp, #0x104]
    9e7c: 6f00e400     	movi	v0.2d, #0000000000000000
    9e80: 3900827f     	strb	wzr, [x19, #0x20]
    9e84: ad000260     	stp	q0, q0, [x19]
    9e88: 34000088     	cbz	w8, 0x9e98 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1968>
    9e8c: f9407fe0     	ldr	x0, [sp, #0xf8]
    9e90: b4000040     	cbz	x0, 0x9e98 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1968>
    9e94: 940006bf     	bl	0xb990 <_ZdaPv@plt>
    9e98: 394453e8     	ldrb	w8, [sp, #0x114]
    9e9c: 34000088     	cbz	w8, 0x9eac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x197c>
    9ea0: f94087e0     	ldr	x0, [sp, #0x108]
    9ea4: b4000040     	cbz	x0, 0x9eac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x197c>
    9ea8: 940006ba     	bl	0xb990 <_ZdaPv@plt>
    9eac: 90000020     	adrp	x0, 0xd000
    9eb0: 911e4000     	add	x0, x0, #0x790
    9eb4: 940006db     	bl	0xba20 <_ZNSt3__15mutex6unlockEv@plt>
    9eb8: f94016e8     	ldr	x8, [x23, #0x28]
    9ebc: f85f03a9     	ldur	x9, [x29, #-0x10]
    9ec0: eb09011f     	cmp	x8, x9
    9ec4: 54001461     	b.ne	0xa150 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1c20>
    9ec8: 914043ff     	add	sp, sp, #0x10, lsl #12  // =0x10000
    9ecc: 9104c3ff     	add	sp, sp, #0x130
    9ed0: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    9ed4: a94457f6     	ldp	x22, x21, [sp, #0x40]
    9ed8: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    9edc: a94267fa     	ldp	x26, x25, [sp, #0x20]
    9ee0: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    9ee4: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    9ee8: d50323bf     	autiasp
    9eec: d65f03c0     	ret
    9ef0: 6f00e400     	movi	v0.2d, #0000000000000000
    9ef4: 7901e3ff     	strh	wzr, [sp, #0xf0]
    9ef8: ad0683e0     	stp	q0, q0, [sp, #0xd0]
    9efc: 910343e0     	add	x0, sp, #0xd0
    9f00: 9400068c     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    9f04: 17fffea8     	b	0x99a4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1474>
    9f08: 6f00e400     	movi	v0.2d, #0000000000000000
    9f0c: 790183ff     	strh	wzr, [sp, #0xc0]
    9f10: ad0503e0     	stp	q0, q0, [sp, #0xa0]
    9f14: 910283e0     	add	x0, sp, #0xa0
    9f18: 94000686     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    9f1c: 17ffff40     	b	0x9c1c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x16ec>
    9f20: 90000020     	adrp	x0, 0xd000
    9f24: 911f6000     	add	x0, x0, #0x7d8
    9f28: 940006e2     	bl	0xbab0 <__cxa_guard_acquire@plt>
    9f2c: 34ffca80     	cbz	w0, 0x987c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x134c>
    9f30: f0000008     	adrp	x8, 0xc000
    9f34: 9105e108     	add	x8, x8, #0x178
    9f38: 90000020     	adrp	x0, 0xd000
    9f3c: 91004108     	add	x8, x8, #0x10
    9f40: 911f6000     	add	x0, x0, #0x7d8
    9f44: f9000308     	str	x8, [x24]
    9f48: 7900131f     	strh	wzr, [x24, #0x8]
    9f4c: 940006df     	bl	0xbac8 <__cxa_guard_release@plt>
    9f50: 17fffe4b     	b	0x987c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x134c>
    9f54: d281f020     	mov	x0, #0xf81              // =3969
    9f58: f2a02100     	movk	x0, #0x108, lsl #16
    9f5c: f2d503c0     	movk	x0, #0xa81e, lsl #32
    9f60: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    9f64: 9400064f     	bl	0xb8a0 <__cfi_slowpath@plt>
    9f68: 08dfff28     	ldarb	w8, [x25]
    9f6c: 3707c9a8     	tbnz	w8, #0x0, 0x98a0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1370>
    9f70: 90000020     	adrp	x0, 0xd000
    9f74: 911f6000     	add	x0, x0, #0x7d8
    9f78: 940006ce     	bl	0xbab0 <__cxa_guard_acquire@plt>
    9f7c: 34ffc920     	cbz	w0, 0x98a0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1370>
    9f80: f0000008     	adrp	x8, 0xc000
    9f84: 9105e108     	add	x8, x8, #0x178
    9f88: 90000020     	adrp	x0, 0xd000
    9f8c: 91004108     	add	x8, x8, #0x10
    9f90: 911f6000     	add	x0, x0, #0x7d8
    9f94: f9000308     	str	x8, [x24]
    9f98: 7900131f     	strh	wzr, [x24, #0x8]
    9f9c: 940006cb     	bl	0xbac8 <__cxa_guard_release@plt>
    9fa0: 17fffe40     	b	0x98a0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1370>
    9fa4: 97fffa6e     	bl	0x895c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x42c>
    9fa8: d281f020     	mov	x0, #0xf81              // =3969
    9fac: f2a02100     	movk	x0, #0x108, lsl #16
    9fb0: f2d503c0     	movk	x0, #0xa81e, lsl #32
    9fb4: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    9fb8: 9400063a     	bl	0xb8a0 <__cfi_slowpath@plt>
    9fbc: 39402308     	ldrb	w8, [x24, #0x8]
    9fc0: 17fffe45     	b	0x98d4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x13a4>
    9fc4: 90000020     	adrp	x0, 0xd000
    9fc8: 911f6000     	add	x0, x0, #0x7d8
    9fcc: 940006b9     	bl	0xbab0 <__cxa_guard_acquire@plt>
    9fd0: 34ffcda0     	cbz	w0, 0x9984 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1454>
    9fd4: f0000008     	adrp	x8, 0xc000
    9fd8: 9105e108     	add	x8, x8, #0x178
    9fdc: 90000020     	adrp	x0, 0xd000
    9fe0: 91004108     	add	x8, x8, #0x10
    9fe4: 911f6000     	add	x0, x0, #0x7d8
    9fe8: f9000308     	str	x8, [x24]
    9fec: 7900131f     	strh	wzr, [x24, #0x8]
    9ff0: 940006b6     	bl	0xbac8 <__cxa_guard_release@plt>
    9ff4: 17fffe64     	b	0x9984 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1454>
    9ff8: d281f020     	mov	x0, #0xf81              // =3969
    9ffc: f2a02100     	movk	x0, #0x108, lsl #16
    a000: f2d503c0     	movk	x0, #0xa81e, lsl #32
    a004: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    a008: 94000626     	bl	0xb8a0 <__cfi_slowpath@plt>
    a00c: 08dfff28     	ldarb	w8, [x25]
    a010: 3707cc68     	tbnz	w8, #0x0, 0x999c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x146c>
    a014: f0000000     	adrp	x0, 0xd000
    a018: 911f6000     	add	x0, x0, #0x7d8
    a01c: 940006a5     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a020: 34ffcbe0     	cbz	w0, 0x999c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x146c>
    a024: d0000008     	adrp	x8, 0xc000
    a028: 9105e108     	add	x8, x8, #0x178
    a02c: f0000000     	adrp	x0, 0xd000
    a030: 91004108     	add	x8, x8, #0x10
    a034: 911f6000     	add	x0, x0, #0x7d8
    a038: f9000308     	str	x8, [x24]
    a03c: 7900131f     	strh	wzr, [x24, #0x8]
    a040: 940006a2     	bl	0xbac8 <__cxa_guard_release@plt>
    a044: 17fffe56     	b	0x999c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x146c>
    a048: f0000000     	adrp	x0, 0xd000
    a04c: 911f6000     	add	x0, x0, #0x7d8
    a050: 94000698     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a054: 34ffd900     	cbz	w0, 0x9b74 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1644>
    a058: d0000008     	adrp	x8, 0xc000
    a05c: 9105e108     	add	x8, x8, #0x178
    a060: f0000000     	adrp	x0, 0xd000
    a064: 91004108     	add	x8, x8, #0x10
    a068: 911f6000     	add	x0, x0, #0x7d8
    a06c: f9000308     	str	x8, [x24]
    a070: 7900131f     	strh	wzr, [x24, #0x8]
    a074: 94000695     	bl	0xbac8 <__cxa_guard_release@plt>
    a078: 17fffebf     	b	0x9b74 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1644>
    a07c: d281f020     	mov	x0, #0xf81              // =3969
    a080: f2a02100     	movk	x0, #0x108, lsl #16
    a084: f2d503c0     	movk	x0, #0xa81e, lsl #32
    a088: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    a08c: 94000605     	bl	0xb8a0 <__cfi_slowpath@plt>
    a090: 08dfff28     	ldarb	w8, [x25]
    a094: 3707d7c8     	tbnz	w8, #0x0, 0x9b8c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x165c>
    a098: f0000000     	adrp	x0, 0xd000
    a09c: 911f6000     	add	x0, x0, #0x7d8
    a0a0: 94000684     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a0a4: 34ffd740     	cbz	w0, 0x9b8c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x165c>
    a0a8: d0000008     	adrp	x8, 0xc000
    a0ac: 9105e108     	add	x8, x8, #0x178
    a0b0: f0000000     	adrp	x0, 0xd000
    a0b4: 91004108     	add	x8, x8, #0x10
    a0b8: 911f6000     	add	x0, x0, #0x7d8
    a0bc: f9000308     	str	x8, [x24]
    a0c0: 7900131f     	strh	wzr, [x24, #0x8]
    a0c4: 94000681     	bl	0xbac8 <__cxa_guard_release@plt>
    a0c8: 17fffeb1     	b	0x9b8c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x165c>
    a0cc: f0000000     	adrp	x0, 0xd000
    a0d0: 911f6000     	add	x0, x0, #0x7d8
    a0d4: 94000677     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a0d8: 34ffe6a0     	cbz	w0, 0x9dac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x187c>
    a0dc: d0000008     	adrp	x8, 0xc000
    a0e0: 9105e108     	add	x8, x8, #0x178
    a0e4: f0000000     	adrp	x0, 0xd000
    a0e8: 91004108     	add	x8, x8, #0x10
    a0ec: 911f6000     	add	x0, x0, #0x7d8
    a0f0: f9000308     	str	x8, [x24]
    a0f4: 7900131f     	strh	wzr, [x24, #0x8]
    a0f8: 94000674     	bl	0xbac8 <__cxa_guard_release@plt>
    a0fc: 17ffff2c     	b	0x9dac <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x187c>
    a100: d281f020     	mov	x0, #0xf81              // =3969
    a104: f2a02100     	movk	x0, #0x108, lsl #16
    a108: f2d503c0     	movk	x0, #0xa81e, lsl #32
    a10c: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    a110: 940005e4     	bl	0xb8a0 <__cfi_slowpath@plt>
    a114: 08dfff28     	ldarb	w8, [x25]
    a118: 3707e568     	tbnz	w8, #0x0, 0x9dc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1894>
    a11c: f0000000     	adrp	x0, 0xd000
    a120: 911f6000     	add	x0, x0, #0x7d8
    a124: 94000663     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a128: 34ffe4e0     	cbz	w0, 0x9dc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1894>
    a12c: d0000008     	adrp	x8, 0xc000
    a130: 9105e108     	add	x8, x8, #0x178
    a134: f0000000     	adrp	x0, 0xd000
    a138: 91004108     	add	x8, x8, #0x10
    a13c: 911f6000     	add	x0, x0, #0x7d8
    a140: f9000308     	str	x8, [x24]
    a144: 7900131f     	strh	wzr, [x24, #0x8]
    a148: 94000660     	bl	0xbac8 <__cxa_guard_release@plt>
    a14c: 17ffff1e     	b	0x9dc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1894>
    a150: 940005da     	bl	0xb8b8 <__stack_chk_fail@plt>
    a154: d503233f     	paciasp
    a158: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a15c: f9000bf5     	str	x21, [sp, #0x10]
    a160: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a164: 910003fd     	mov	x29, sp
    a168: f0000000     	adrp	x0, 0xd000
    a16c: 911e4000     	add	x0, x0, #0x790
    a170: 2a0103f5     	mov	w21, w1
    a174: aa0803f3     	mov	x19, x8
    a178: 94000618     	bl	0xb9d8 <_ZNSt3__15mutex4lockEv@plt>
    a17c: 12001eb4     	and	w20, w21, #0xff
    a180: d0ffffc1     	adrp	x1, 0x4000
    a184: b0ffffc2     	adrp	x2, 0x3000
    a188: b0ffffc3     	adrp	x3, 0x3000
    a18c: 91030421     	add	x1, x1, #0xc1
    a190: 91217842     	add	x2, x2, #0x85e
    a194: 913bb863     	add	x3, x3, #0xeee
    a198: 52800060     	mov	w0, #0x3                // =3
    a19c: 2a1403e4     	mov	w4, w20
    a1a0: 94000542     	bl	0xb6a8 <__android_log_print@plt>
    a1a4: f0000008     	adrp	x8, 0xd000
    a1a8: 911f6108     	add	x8, x8, #0x7d8
    a1ac: 08dffd09     	ldarb	w9, [x8]
    a1b0: 36000609     	tbz	w9, #0x0, 0xa270 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1d40>
    a1b4: f0000009     	adrp	x9, 0xd000
    a1b8: f943f121     	ldr	x1, [x9, #0x7e0]
    a1bc: d0000009     	adrp	x9, 0xc000
    a1c0: 9105e129     	add	x9, x9, #0x178
    a1c4: 91004129     	add	x9, x9, #0x10
    a1c8: eb09003f     	cmp	x1, x9
    a1cc: 54000781     	b.ne	0xa2bc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1d8c>
    a1d0: 08dffd08     	ldarb	w8, [x8]
    a1d4: 36000868     	tbz	w8, #0x0, 0xa2e0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1db0>
    a1d8: 2a1503e0     	mov	w0, w21
    a1dc: 940002ba     	bl	0xacc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2794>
    a1e0: d0ffffc1     	adrp	x1, 0x4000
    a1e4: b0ffffc2     	adrp	x2, 0x3000
    a1e8: b0ffffc3     	adrp	x3, 0x3000
    a1ec: 91030421     	add	x1, x1, #0xc1
    a1f0: 913a1c42     	add	x2, x2, #0xe87
    a1f4: 91285c63     	add	x3, x3, #0xa17
    a1f8: 52800060     	mov	w0, #0x3                // =3
    a1fc: 2a1403e4     	mov	w4, w20
    a200: 9400052a     	bl	0xb6a8 <__android_log_print@plt>
    a204: 2a1503e0     	mov	w0, w21
    a208: 9400063c     	bl	0xbaf8 <_Z14closeGPChannelh@plt>
    a20c: 340001e0     	cbz	w0, 0xa248 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1d18>
    a210: d0ffffc1     	adrp	x1, 0x4000
    a214: b0ffffc2     	adrp	x2, 0x3000
    a218: b0ffffc3     	adrp	x3, 0x3000
    a21c: 91030421     	add	x1, x1, #0xc1
    a220: 910c4042     	add	x2, x2, #0x310
    a224: 91285c63     	add	x3, x3, #0xa17
    a228: 528000c0     	mov	w0, #0x6                // =6
    a22c: 2a1403e4     	mov	w4, w20
    a230: 9400051e     	bl	0xb6a8 <__android_log_print@plt>
    a234: 6f00e400     	movi	v0.2d, #0000000000000000
    a238: 52802008     	mov	w8, #0x100              // =256
    a23c: ad000260     	stp	q0, q0, [x19]
    a240: 79004268     	strh	w8, [x19, #0x20]
    a244: 14000004     	b	0xa254 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1d24>
    a248: 6f00e400     	movi	v0.2d, #0000000000000000
    a24c: 7900427f     	strh	wzr, [x19, #0x20]
    a250: ad000260     	stp	q0, q0, [x19]
    a254: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a258: f9400bf5     	ldr	x21, [sp, #0x10]
    a25c: f0000000     	adrp	x0, 0xd000
    a260: 911e4000     	add	x0, x0, #0x790
    a264: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a268: d50323bf     	autiasp
    a26c: 140005ed     	b	0xba20 <_ZNSt3__15mutex6unlockEv@plt>
    a270: f0000000     	adrp	x0, 0xd000
    a274: 911f6000     	add	x0, x0, #0x7d8
    a278: 9400060e     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a27c: f0000008     	adrp	x8, 0xd000
    a280: 911f6108     	add	x8, x8, #0x7d8
    a284: 34fff980     	cbz	w0, 0xa1b4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1c84>
    a288: d0000008     	adrp	x8, 0xc000
    a28c: 9105e108     	add	x8, x8, #0x178
    a290: f0000009     	adrp	x9, 0xd000
    a294: f0000000     	adrp	x0, 0xd000
    a298: 911f8129     	add	x9, x9, #0x7e0
    a29c: 91004108     	add	x8, x8, #0x10
    a2a0: 911f6000     	add	x0, x0, #0x7d8
    a2a4: f9000128     	str	x8, [x9]
    a2a8: 7900113f     	strh	wzr, [x9, #0x8]
    a2ac: 94000607     	bl	0xbac8 <__cxa_guard_release@plt>
    a2b0: f0000008     	adrp	x8, 0xd000
    a2b4: 911f6108     	add	x8, x8, #0x7d8
    a2b8: 17ffffbf     	b	0xa1b4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1c84>
    a2bc: d281f020     	mov	x0, #0xf81              // =3969
    a2c0: f2a02100     	movk	x0, #0x108, lsl #16
    a2c4: f2d503c0     	movk	x0, #0xa81e, lsl #32
    a2c8: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    a2cc: 94000575     	bl	0xb8a0 <__cfi_slowpath@plt>
    a2d0: f0000008     	adrp	x8, 0xd000
    a2d4: 911f6108     	add	x8, x8, #0x7d8
    a2d8: 08dffd08     	ldarb	w8, [x8]
    a2dc: 3707f7e8     	tbnz	w8, #0x0, 0xa1d8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1ca8>
    a2e0: f0000000     	adrp	x0, 0xd000
    a2e4: 911f6000     	add	x0, x0, #0x7d8
    a2e8: 940005f2     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a2ec: 34fff760     	cbz	w0, 0xa1d8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1ca8>
    a2f0: d0000008     	adrp	x8, 0xc000
    a2f4: 9105e108     	add	x8, x8, #0x178
    a2f8: f0000009     	adrp	x9, 0xd000
    a2fc: f0000000     	adrp	x0, 0xd000
    a300: 911f8129     	add	x9, x9, #0x7e0
    a304: 91004108     	add	x8, x8, #0x10
    a308: 911f6000     	add	x0, x0, #0x7d8
    a30c: f9000128     	str	x8, [x9]
    a310: 7900113f     	strh	wzr, [x9, #0x8]
    a314: 940005ed     	bl	0xbac8 <__cxa_guard_release@plt>
    a318: 17ffffb0     	b	0xa1d8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1ca8>
    a31c: d503233f     	paciasp
    a320: d10343ff     	sub	sp, sp, #0xd0
    a324: a9097bfd     	stp	x29, x30, [sp, #0x90]
    a328: f90053f7     	str	x23, [sp, #0xa0]
    a32c: a90b57f6     	stp	x22, x21, [sp, #0xb0]
    a330: a90c4ff4     	stp	x20, x19, [sp, #0xc0]
    a334: 910243fd     	add	x29, sp, #0x90
    a338: d53bd057     	mrs	x23, TPIDR_EL0
    a33c: f94016e9     	ldr	x9, [x23, #0x28]
    a340: 6f00e400     	movi	v0.2d, #0000000000000000
    a344: aa0803f3     	mov	x19, x8
    a348: f81f83a9     	stur	x9, [x29, #-0x8]
    a34c: f81f03bf     	stur	xzr, [x29, #-0x10]
    a350: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    a354: f9400029     	ldr	x9, [x1]
    a358: b4000689     	cbz	x9, 0xa428 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1ef8>
    a35c: f0000008     	adrp	x8, 0xd000
    a360: b9477908     	ldr	w8, [x8, #0x778]
    a364: aa0103f4     	mov	x20, x1
    a368: 340006a8     	cbz	w8, 0xa43c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1f0c>
    a36c: d0ffffc1     	adrp	x1, 0x4000
    a370: d0ffffc2     	adrp	x2, 0x4000
    a374: b0ffffc3     	adrp	x3, 0x3000
    a378: 91030421     	add	x1, x1, #0xc1
    a37c: 9100fc42     	add	x2, x2, #0x3f
    a380: 913f1c63     	add	x3, x3, #0xfc7
    a384: 528000c0     	mov	w0, #0x6                // =6
    a388: 940004c8     	bl	0xb6a8 <__android_log_print@plt>
    a38c: f0000015     	adrp	x21, 0xd000
    a390: 911f02b5     	add	x21, x21, #0x7c0
    a394: aa1503e0     	mov	x0, x21
    a398: aa1403e1     	mov	x1, x20
    a39c: 97fff865     	bl	0x8530 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_>
    a3a0: f94002b5     	ldr	x21, [x21]
    a3a4: b0ffffc1     	adrp	x1, 0x3000
    a3a8: 911b0821     	add	x1, x1, #0x6c2
    a3ac: 9100a3e0     	add	x0, sp, #0x28
    a3b0: 940005f0     	bl	0xbb70 <_ZN7android8hardware11hidl_stringC1EPKc@plt>
    a3b4: f94002b6     	ldr	x22, [x21]
    a3b8: d29436a0     	mov	x0, #0xa1b5             // =41397
    a3bc: f2b05ce0     	movk	x0, #0x82e7, lsl #16
    a3c0: f2c91de0     	movk	x0, #0x48ef, lsl #32
    a3c4: f2f7a4a0     	movk	x0, #0xbd25, lsl #48
    a3c8: aa1603e1     	mov	x1, x22
    a3cc: 94000535     	bl	0xb8a0 <__cfi_slowpath@plt>
    a3d0: f9403ac9     	ldr	x9, [x22, #0x70]
    a3d4: 9100e3e8     	add	x8, sp, #0x38
    a3d8: 9100a3e2     	add	x2, sp, #0x28
    a3dc: aa1503e0     	mov	x0, x21
    a3e0: 2a1f03e1     	mov	w1, wzr
    a3e4: d63f0120     	blr	x9
    a3e8: d100c3a0     	sub	x0, x29, #0x30
    a3ec: 9100e3e1     	add	x1, sp, #0x38
    a3f0: 9400054a     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    a3f4: 9100e3e0     	add	x0, sp, #0x38
    a3f8: 9400054e     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    a3fc: 9100a3e0     	add	x0, sp, #0x28
    a400: 940005e2     	bl	0xbb88 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    a404: b85d03a8     	ldur	w8, [x29, #-0x30]
    a408: 52800029     	mov	w9, #0x1                // =1
    a40c: 381f03a9     	sturb	w9, [x29, #-0x10]
    a410: 340004a8     	cbz	w8, 0xa4a4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1f74>
    a414: d0ffffc1     	adrp	x1, 0x4000
    a418: b0ffffc2     	adrp	x2, 0x3000
    a41c: 91030421     	add	x1, x1, #0xc1
    a420: 912cc442     	add	x2, x2, #0xb31
    a424: 1400000c     	b	0xa454 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1f24>
    a428: d0ffffc1     	adrp	x1, 0x4000
    a42c: b0ffffc2     	adrp	x2, 0x3000
    a430: 91030421     	add	x1, x1, #0xc1
    a434: 912b0c42     	add	x2, x2, #0xac3
    a438: 14000007     	b	0xa454 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1f24>
    a43c: 94000543     	bl	0xb948 <_Z8ese_initv@plt>
    a440: 34000460     	cbz	w0, 0xa4cc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1f9c>
    a444: d0ffffc1     	adrp	x1, 0x4000
    a448: b0ffffc2     	adrp	x2, 0x3000
    a44c: 91030421     	add	x1, x1, #0xc1
    a450: 9115d042     	add	x2, x2, #0x574
    a454: b0ffffc3     	adrp	x3, 0x3000
    a458: 913f1c63     	add	x3, x3, #0xfc7
    a45c: 528000c0     	mov	w0, #0x6                // =6
    a460: 94000492     	bl	0xb6a8 <__android_log_print@plt>
    a464: 6f00e400     	movi	v0.2d, #0000000000000000
    a468: d100c3a0     	sub	x0, x29, #0x30
    a46c: 3900827f     	strb	wzr, [x19, #0x20]
    a470: ad000260     	stp	q0, q0, [x19]
    a474: 9400052f     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    a478: f94016e8     	ldr	x8, [x23, #0x28]
    a47c: f85f83a9     	ldur	x9, [x29, #-0x8]
    a480: eb09011f     	cmp	x8, x9
    a484: 54001061     	b.ne	0xa690 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2160>
    a488: a94c4ff4     	ldp	x20, x19, [sp, #0xc0]
    a48c: a94b57f6     	ldp	x22, x21, [sp, #0xb0]
    a490: f94053f7     	ldr	x23, [sp, #0xa0]
    a494: a9497bfd     	ldp	x29, x30, [sp, #0x90]
    a498: 910343ff     	add	sp, sp, #0xd0
    a49c: d50323bf     	autiasp
    a4a0: d65f03c0     	ret
    a4a4: f0000000     	adrp	x0, 0xd000
    a4a8: 911e2000     	add	x0, x0, #0x788
    a4ac: aa1403e1     	mov	x1, x20
    a4b0: 97fff820     	bl	0x8530 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_>
    a4b4: 6f00e400     	movi	v0.2d, #0000000000000000
    a4b8: 910003e0     	mov	x0, sp
    a4bc: ad0003e0     	stp	q0, q0, [sp]
    a4c0: 390083ff     	strb	wzr, [sp, #0x20]
    a4c4: 9400051b     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    a4c8: 17ffffe7     	b	0xa464 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1f34>
    a4cc: f0000016     	adrp	x22, 0xd000
    a4d0: 911f62d6     	add	x22, x22, #0x7d8
    a4d4: 08dffec8     	ldarb	w8, [x22]
    a4d8: f0000015     	adrp	x21, 0xd000
    a4dc: 911f82b5     	add	x21, x21, #0x7e0
    a4e0: 360006e8     	tbz	w8, #0x0, 0xa5bc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x208c>
    a4e4: f0000009     	adrp	x9, 0xd000
    a4e8: f943f121     	ldr	x1, [x9, #0x7e0]
    a4ec: d0000008     	adrp	x8, 0xc000
    a4f0: 9105e108     	add	x8, x8, #0x178
    a4f4: 9100410a     	add	x10, x8, #0x10
    a4f8: eb0a003f     	cmp	x1, x10
    a4fc: 540007a1     	b.ne	0xa5f0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x20c0>
    a500: 08dffeca     	ldarb	w10, [x22]
    a504: 360008aa     	tbz	w10, #0x0, 0xa618 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x20e8>
    a508: f943f121     	ldr	x1, [x9, #0x7e0]
    a50c: 91004116     	add	x22, x8, #0x10
    a510: eb16003f     	cmp	x1, x22
    a514: 54000a61     	b.ne	0xa660 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2130>
    a518: 940005a2     	bl	0xbba0 <_Z16isJcopUpdateModev@plt>
    a51c: f94002a1     	ldr	x1, [x21]
    a520: 12000008     	and	w8, w0, #0x1
    a524: 390026a8     	strb	w8, [x21, #0x9]
    a528: eb16003f     	cmp	x1, x22
    a52c: 54000a61     	b.ne	0xa678 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2148>
    a530: f0000015     	adrp	x21, 0xd000
    a534: 911f02b5     	add	x21, x21, #0x7c0
    a538: aa1503e0     	mov	x0, x21
    a53c: aa1403e1     	mov	x1, x20
    a540: 97fff7fc     	bl	0x8530 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_>
    a544: f94002b4     	ldr	x20, [x21]
    a548: b0ffffc1     	adrp	x1, 0x3000
    a54c: 91372021     	add	x1, x1, #0xdc8
    a550: 9100a3e0     	add	x0, sp, #0x28
    a554: 94000587     	bl	0xbb70 <_ZN7android8hardware11hidl_stringC1EPKc@plt>
    a558: f9400295     	ldr	x21, [x20]
    a55c: d29436a0     	mov	x0, #0xa1b5             // =41397
    a560: f2b05ce0     	movk	x0, #0x82e7, lsl #16
    a564: f2c91de0     	movk	x0, #0x48ef, lsl #32
    a568: f2f7a4a0     	movk	x0, #0xbd25, lsl #48
    a56c: aa1503e1     	mov	x1, x21
    a570: 940004cc     	bl	0xb8a0 <__cfi_slowpath@plt>
    a574: f9403aa9     	ldr	x9, [x21, #0x70]
    a578: 9100e3e8     	add	x8, sp, #0x38
    a57c: 9100a3e2     	add	x2, sp, #0x28
    a580: 52800021     	mov	w1, #0x1                // =1
    a584: aa1403e0     	mov	x0, x20
    a588: 52800035     	mov	w21, #0x1               // =1
    a58c: d63f0120     	blr	x9
    a590: d100c3a0     	sub	x0, x29, #0x30
    a594: 9100e3e1     	add	x1, sp, #0x38
    a598: 940004e0     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    a59c: 9100e3e0     	add	x0, sp, #0x38
    a5a0: 940004e4     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    a5a4: 9100a3e0     	add	x0, sp, #0x28
    a5a8: 94000578     	bl	0xbb88 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    a5ac: b85d03a8     	ldur	w8, [x29, #-0x30]
    a5b0: 381f03b5     	sturb	w21, [x29, #-0x10]
    a5b4: 35fff308     	cbnz	w8, 0xa414 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1ee4>
    a5b8: 17ffffab     	b	0xa464 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1f34>
    a5bc: f0000000     	adrp	x0, 0xd000
    a5c0: 911f6000     	add	x0, x0, #0x7d8
    a5c4: 9400053b     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a5c8: 34fff8e0     	cbz	w0, 0xa4e4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1fb4>
    a5cc: d0000008     	adrp	x8, 0xc000
    a5d0: 9105e108     	add	x8, x8, #0x178
    a5d4: f0000000     	adrp	x0, 0xd000
    a5d8: 91004108     	add	x8, x8, #0x10
    a5dc: 911f6000     	add	x0, x0, #0x7d8
    a5e0: f90002a8     	str	x8, [x21]
    a5e4: 790012bf     	strh	wzr, [x21, #0x8]
    a5e8: 94000538     	bl	0xbac8 <__cxa_guard_release@plt>
    a5ec: 17ffffbe     	b	0xa4e4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1fb4>
    a5f0: d281f020     	mov	x0, #0xf81              // =3969
    a5f4: f2a02100     	movk	x0, #0x108, lsl #16
    a5f8: f2d503c0     	movk	x0, #0xa81e, lsl #32
    a5fc: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    a600: 940004a8     	bl	0xb8a0 <__cfi_slowpath@plt>
    a604: d0000008     	adrp	x8, 0xc000
    a608: 9105e108     	add	x8, x8, #0x178
    a60c: f0000009     	adrp	x9, 0xd000
    a610: 08dffeca     	ldarb	w10, [x22]
    a614: 3707f7aa     	tbnz	w10, #0x0, 0xa508 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1fd8>
    a618: f0000000     	adrp	x0, 0xd000
    a61c: 911f6000     	add	x0, x0, #0x7d8
    a620: aa0803f6     	mov	x22, x8
    a624: 94000523     	bl	0xbab0 <__cxa_guard_acquire@plt>
    a628: aa1603e8     	mov	x8, x22
    a62c: f0000009     	adrp	x9, 0xd000
    a630: 34fff6c0     	cbz	w0, 0xa508 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1fd8>
    a634: d0000008     	adrp	x8, 0xc000
    a638: 9105e108     	add	x8, x8, #0x178
    a63c: f0000000     	adrp	x0, 0xd000
    a640: 91004108     	add	x8, x8, #0x10
    a644: 911f6000     	add	x0, x0, #0x7d8
    a648: f90002a8     	str	x8, [x21]
    a64c: 790012bf     	strh	wzr, [x21, #0x8]
    a650: 9400051e     	bl	0xbac8 <__cxa_guard_release@plt>
    a654: aa1603e8     	mov	x8, x22
    a658: f0000009     	adrp	x9, 0xd000
    a65c: 17ffffab     	b	0xa508 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1fd8>
    a660: d281f020     	mov	x0, #0xf81              // =3969
    a664: f2a02100     	movk	x0, #0x108, lsl #16
    a668: f2d503c0     	movk	x0, #0xa81e, lsl #32
    a66c: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    a670: 9400048c     	bl	0xb8a0 <__cfi_slowpath@plt>
    a674: 17ffffa9     	b	0xa518 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x1fe8>
    a678: d281f020     	mov	x0, #0xf81              // =3969
    a67c: f2a02100     	movk	x0, #0x108, lsl #16
    a680: f2d503c0     	movk	x0, #0xa81e, lsl #32
    a684: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    a688: 94000486     	bl	0xb8a0 <__cfi_slowpath@plt>
    a68c: 17ffffa9     	b	0xa530 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2000>
    a690: 9400048a     	bl	0xb8b8 <__stack_chk_fail@plt>
    a694: d503233f     	paciasp
    a698: d102c3ff     	sub	sp, sp, #0xb0
    a69c: a9077bfd     	stp	x29, x30, [sp, #0x70]
    a6a0: f90043f7     	str	x23, [sp, #0x80]
    a6a4: a90957f6     	stp	x22, x21, [sp, #0x90]
    a6a8: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
    a6ac: 9101c3fd     	add	x29, sp, #0x70
    a6b0: d53bd056     	mrs	x22, TPIDR_EL0
    a6b4: aa0803f3     	mov	x19, x8
    a6b8: f94016c8     	ldr	x8, [x22, #0x28]
    a6bc: f0000017     	adrp	x23, 0xd000
    a6c0: b0ffffc1     	adrp	x1, 0x3000
    a6c4: 6f00e400     	movi	v0.2d, #0000000000000000
    a6c8: f81f83a8     	stur	x8, [x29, #-0x8]
    a6cc: f943e2f4     	ldr	x20, [x23, #0x7c0]
    a6d0: 911d6c21     	add	x1, x1, #0x75b
    a6d4: 910023e0     	add	x0, sp, #0x8
    a6d8: f81f03bf     	stur	xzr, [x29, #-0x10]
    a6dc: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    a6e0: 94000524     	bl	0xbb70 <_ZN7android8hardware11hidl_stringC1EPKc@plt>
    a6e4: f9400295     	ldr	x21, [x20]
    a6e8: d29436a0     	mov	x0, #0xa1b5             // =41397
    a6ec: f2b05ce0     	movk	x0, #0x82e7, lsl #16
    a6f0: f2c91de0     	movk	x0, #0x48ef, lsl #32
    a6f4: f2f7a4a0     	movk	x0, #0xbd25, lsl #48
    a6f8: aa1503e1     	mov	x1, x21
    a6fc: 94000469     	bl	0xb8a0 <__cfi_slowpath@plt>
    a700: f9403aa9     	ldr	x9, [x21, #0x70]
    a704: 910063e8     	add	x8, sp, #0x18
    a708: 910023e2     	add	x2, sp, #0x8
    a70c: aa1403e0     	mov	x0, x20
    a710: 2a1f03e1     	mov	w1, wzr
    a714: d63f0120     	blr	x9
    a718: d100c3a0     	sub	x0, x29, #0x30
    a71c: 910063e1     	add	x1, sp, #0x18
    a720: 9400047e     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    a724: 910063e0     	add	x0, sp, #0x18
    a728: 94000482     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    a72c: 910023e0     	add	x0, sp, #0x8
    a730: 94000516     	bl	0xbb88 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    a734: b85d03a8     	ldur	w8, [x29, #-0x30]
    a738: 52800029     	mov	w9, #0x1                // =1
    a73c: 381f03a9     	sturb	w9, [x29, #-0x10]
    a740: 340001a8     	cbz	w8, 0xa774 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2244>
    a744: d0ffffc1     	adrp	x1, 0x4000
    a748: b0ffffc2     	adrp	x2, 0x3000
    a74c: b0ffffc3     	adrp	x3, 0x3000
    a750: 91030421     	add	x1, x1, #0xc1
    a754: 912cc442     	add	x2, x2, #0xb31
    a758: 913bec63     	add	x3, x3, #0xefb
    a75c: 528000c0     	mov	w0, #0x6                // =6
    a760: 940003d2     	bl	0xb6a8 <__android_log_print@plt>
    a764: 6f00e400     	movi	v0.2d, #0000000000000000
    a768: ad000260     	stp	q0, q0, [x19]
    a76c: 52802008     	mov	w8, #0x100              // =256
    a770: 14000011     	b	0xa7b4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2284>
    a774: 2a1f03e0     	mov	w0, wzr
    a778: 94000510     	bl	0xbbb8 <_Z12gpqese_closej@plt>
    a77c: 35000060     	cbnz	w0, 0xa788 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2258>
    a780: 94000472     	bl	0xb948 <_Z8ese_initv@plt>
    a784: 34000340     	cbz	w0, 0xa7ec <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x22bc>
    a788: d0ffffc1     	adrp	x1, 0x4000
    a78c: b0ffffc2     	adrp	x2, 0x3000
    a790: 91030421     	add	x1, x1, #0xc1
    a794: 9111a842     	add	x2, x2, #0x46a
    a798: b0ffffc3     	adrp	x3, 0x3000
    a79c: 913bec63     	add	x3, x3, #0xefb
    a7a0: 528000c0     	mov	w0, #0x6                // =6
    a7a4: 940003c1     	bl	0xb6a8 <__android_log_print@plt>
    a7a8: 6f00e400     	movi	v0.2d, #0000000000000000
    a7ac: 52802008     	mov	w8, #0x100              // =256
    a7b0: ad000260     	stp	q0, q0, [x19]
    a7b4: 79004268     	strh	w8, [x19, #0x20]
    a7b8: d100c3a0     	sub	x0, x29, #0x30
    a7bc: 9400045d     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    a7c0: f94016c8     	ldr	x8, [x22, #0x28]
    a7c4: f85f83a9     	ldur	x9, [x29, #-0x8]
    a7c8: eb09011f     	cmp	x8, x9
    a7cc: 540005c1     	b.ne	0xa884 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2354>
    a7d0: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
    a7d4: a94957f6     	ldp	x22, x21, [sp, #0x90]
    a7d8: f94043f7     	ldr	x23, [sp, #0x80]
    a7dc: a9477bfd     	ldp	x29, x30, [sp, #0x70]
    a7e0: 9102c3ff     	add	sp, sp, #0xb0
    a7e4: d50323bf     	autiasp
    a7e8: d65f03c0     	ret
    a7ec: f943e2f4     	ldr	x20, [x23, #0x7c0]
    a7f0: d0ffffc1     	adrp	x1, 0x4000
    a7f4: 91044c21     	add	x1, x1, #0x113
    a7f8: 910023e0     	add	x0, sp, #0x8
    a7fc: 940004dd     	bl	0xbb70 <_ZN7android8hardware11hidl_stringC1EPKc@plt>
    a800: f9400295     	ldr	x21, [x20]
    a804: d29436a0     	mov	x0, #0xa1b5             // =41397
    a808: f2b05ce0     	movk	x0, #0x82e7, lsl #16
    a80c: f2c91de0     	movk	x0, #0x48ef, lsl #32
    a810: f2f7a4a0     	movk	x0, #0xbd25, lsl #48
    a814: aa1503e1     	mov	x1, x21
    a818: 94000422     	bl	0xb8a0 <__cfi_slowpath@plt>
    a81c: f9403aa9     	ldr	x9, [x21, #0x70]
    a820: 910063e8     	add	x8, sp, #0x18
    a824: 910023e2     	add	x2, sp, #0x8
    a828: 52800021     	mov	w1, #0x1                // =1
    a82c: aa1403e0     	mov	x0, x20
    a830: 52800035     	mov	w21, #0x1               // =1
    a834: d63f0120     	blr	x9
    a838: d100c3a0     	sub	x0, x29, #0x30
    a83c: 910063e1     	add	x1, sp, #0x18
    a840: 94000436     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    a844: 910063e0     	add	x0, sp, #0x18
    a848: 9400043a     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    a84c: 910023e0     	add	x0, sp, #0x8
    a850: 940004ce     	bl	0xbb88 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    a854: b85d03a8     	ldur	w8, [x29, #-0x30]
    a858: 381f03b5     	sturb	w21, [x29, #-0x10]
    a85c: 340000c8     	cbz	w8, 0xa874 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2344>
    a860: d0ffffc1     	adrp	x1, 0x4000
    a864: b0ffffc2     	adrp	x2, 0x3000
    a868: 91030421     	add	x1, x1, #0xc1
    a86c: 912cc442     	add	x2, x2, #0xb31
    a870: 17ffffca     	b	0xa798 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2268>
    a874: 6f00e400     	movi	v0.2d, #0000000000000000
    a878: 7900427f     	strh	wzr, [x19, #0x20]
    a87c: ad000260     	stp	q0, q0, [x19]
    a880: 17ffffce     	b	0xa7b8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2288>
    a884: 9400040d     	bl	0xb8b8 <__stack_chk_fail@plt>
    a888: d503245f     	bti	c
    a88c: 2a1f03e0     	mov	w0, wzr
    a890: d65f03c0     	ret
    a894: d503245f     	bti	c
    a898: 91002000     	add	x0, x0, #0x8
    a89c: 140004cd     	b	0xbbd0 <_ZN7android7RefBaseD2Ev@plt>
    a8a0: d503233f     	paciasp
    a8a4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a8a8: f9000bf3     	str	x19, [sp, #0x10]
    a8ac: 910003fd     	mov	x29, sp
    a8b0: aa0003f3     	mov	x19, x0
    a8b4: 91002000     	add	x0, x0, #0x8
    a8b8: 940004c6     	bl	0xbbd0 <_ZN7android7RefBaseD2Ev@plt>
    a8bc: aa1303e0     	mov	x0, x19
    a8c0: f9400bf3     	ldr	x19, [sp, #0x10]
    a8c4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a8c8: d50323bf     	autiasp
    a8cc: 140003c5     	b	0xb7e0 <_ZdlPv@plt>
    a8d0: d503245f     	bti	c
    a8d4: f9400008     	ldr	x8, [x0]
    a8d8: f85e8108     	ldur	x8, [x8, #-0x18]
    a8dc: 8b080008     	add	x8, x0, x8
    a8e0: 91002100     	add	x0, x8, #0x8
    a8e4: 140004bb     	b	0xbbd0 <_ZN7android7RefBaseD2Ev@plt>
    a8e8: d503233f     	paciasp
    a8ec: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a8f0: f9000bf3     	str	x19, [sp, #0x10]
    a8f4: 910003fd     	mov	x29, sp
    a8f8: f9400008     	ldr	x8, [x0]
    a8fc: f85e8108     	ldur	x8, [x8, #-0x18]
    a900: 8b080013     	add	x19, x0, x8
    a904: 91002260     	add	x0, x19, #0x8
    a908: 940004b2     	bl	0xbbd0 <_ZN7android7RefBaseD2Ev@plt>
    a90c: aa1303e0     	mov	x0, x19
    a910: f9400bf3     	ldr	x19, [sp, #0x10]
    a914: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a918: d50323bf     	autiasp
    a91c: 140003b1     	b	0xb7e0 <_ZdlPv@plt>
    a920: d503233f     	paciasp
    a924: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a928: f9000bf3     	str	x19, [sp, #0x10]
    a92c: 910003fd     	mov	x29, sp
    a930: 39403008     	ldrb	w8, [x0, #0xc]
    a934: aa0003f3     	mov	x19, x0
    a938: 34000088     	cbz	w8, 0xa948 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2418>
    a93c: f9400260     	ldr	x0, [x19]
    a940: b4000040     	cbz	x0, 0xa948 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2418>
    a944: 94000413     	bl	0xb990 <_ZdaPv@plt>
    a948: f900027f     	str	xzr, [x19]
    a94c: f9400bf3     	ldr	x19, [sp, #0x10]
    a950: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a954: d50323bf     	autiasp
    a958: d65f03c0     	ret
    a95c: d503233f     	paciasp
    a960: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    a964: a90167fa     	stp	x26, x25, [sp, #0x10]
    a968: a9025ff8     	stp	x24, x23, [sp, #0x20]
    a96c: a90357f6     	stp	x22, x21, [sp, #0x30]
    a970: a9044ff4     	stp	x20, x19, [sp, #0x40]
    a974: 910003fd     	mov	x29, sp
    a978: f0000017     	adrp	x23, 0xd000
    a97c: 911f82f7     	add	x23, x23, #0x7e0
    a980: 394022f6     	ldrb	w22, [x23, #0x8]
    a984: 12001c28     	and	w8, w1, #0xff
    a988: aa0003f4     	mov	x20, x0
    a98c: 71000d1f     	cmp	w8, #0x3
    a990: 2a1603fa     	mov	w26, w22
    a994: 540003a0     	b.eq	0xaa08 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x24d8>
    a998: 7100051f     	cmp	w8, #0x1
    a99c: 540013c1     	b.ne	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    a9a0: f0000008     	adrp	x8, 0xd000
    a9a4: 911f2108     	add	x8, x8, #0x7c8
    a9a8: f9400280     	ldr	x0, [x20]
    a9ac: f9400101     	ldr	x1, [x8]
    a9b0: b9400902     	ldr	w2, [x8, #0x8]
    a9b4: 94000457     	bl	0xbb10 <memcmp@plt>
    a9b8: 340005c0     	cbz	w0, 0xaa70 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2540>
    a9bc: f0000008     	adrp	x8, 0xd000
    a9c0: f943f101     	ldr	x1, [x8, #0x7e0]
    a9c4: d0000008     	adrp	x8, 0xc000
    a9c8: 9105e108     	add	x8, x8, #0x178
    a9cc: 91004108     	add	x8, x8, #0x10
    a9d0: eb08003f     	cmp	x1, x8
    a9d4: 54001501     	b.ne	0xac74 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2744>
    a9d8: 394026e8     	ldrb	w8, [x23, #0x9]
    a9dc: 12000108     	and	w8, w8, #0x1
    a9e0: 2a1a0108     	orr	w8, w8, w26
    a9e4: 34001188     	cbz	w8, 0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    a9e8: b0ffffc1     	adrp	x1, 0x3000
    a9ec: b0ffffc2     	adrp	x2, 0x3000
    a9f0: 9130e421     	add	x1, x1, #0xc39
    a9f4: 912f0442     	add	x2, x2, #0xbc1
    a9f8: 528000c0     	mov	w0, #0x6                // =6
    a9fc: 9400032b     	bl	0xb6a8 <__android_log_print@plt>
    aa00: 52800096     	mov	w22, #0x4               // =4
    aa04: 14000084     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    aa08: f0000018     	adrp	x24, 0xd000
    aa0c: f943f301     	ldr	x1, [x24, #0x7e0]
    aa10: d0000019     	adrp	x25, 0xc000
    aa14: 9105e339     	add	x25, x25, #0x178
    aa18: 91004328     	add	x8, x25, #0x10
    aa1c: aa0303f3     	mov	x19, x3
    aa20: aa0203f5     	mov	x21, x2
    aa24: eb08003f     	cmp	x1, x8
    aa28: 54001181     	b.ne	0xac58 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2728>
    aa2c: 394026e8     	ldrb	w8, [x23, #0x9]
    aa30: 12000108     	and	w8, w8, #0x1
    aa34: 2a1a0108     	orr	w8, w8, w26
    aa38: 340002e8     	cbz	w8, 0xaa94 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2564>
    aa3c: f9400281     	ldr	x1, [x20]
    aa40: b9400a82     	ldr	w2, [x20, #0x8]
    aa44: aa1303e0     	mov	x0, x19
    aa48: 940003ea     	bl	0xb9f0 <memcpy@plt>
    aa4c: f943f301     	ldr	x1, [x24, #0x7e0]
    aa50: 91004328     	add	x8, x25, #0x10
    aa54: eb08003f     	cmp	x1, x8
    aa58: 540011c1     	b.ne	0xac90 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2760>
    aa5c: 3940027a     	ldrb	w26, [x19]
    aa60: 7200075f     	tst	w26, #0x3
    aa64: 540001c0     	b.eq	0xaa9c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x256c>
    aa68: 52800096     	mov	w22, #0x4               // =4
    aa6c: 1400006a     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    aa70: b0ffffc1     	adrp	x1, 0x3000
    aa74: b0ffffc2     	adrp	x2, 0x3000
    aa78: 52800036     	mov	w22, #0x1               // =1
    aa7c: 9130e421     	add	x1, x1, #0xc39
    aa80: 91188842     	add	x2, x2, #0x622
    aa84: 52800060     	mov	w0, #0x3                // =3
    aa88: 390022f6     	strb	w22, [x23, #0x8]
    aa8c: 94000307     	bl	0xb6a8 <__android_log_print@plt>
    aa90: 14000061     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    aa94: 2a1f03f6     	mov	w22, wzr
    aa98: 1400005f     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    aa9c: b9400a96     	ldr	w22, [x20, #0x8]
    aaa0: 710016df     	cmp	w22, #0x5
    aaa4: 540000e1     	b.ne	0xaac0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2590>
    aaa8: d0ffffc1     	adrp	x1, 0x4000
    aaac: 91158821     	add	x1, x1, #0x562
    aab0: aa1303e0     	mov	x0, x19
    aab4: aa1603e2     	mov	x2, x22
    aab8: 94000416     	bl	0xbb10 <memcmp@plt>
    aabc: 340004c0     	cbz	w0, 0xab54 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2624>
    aac0: 7102035f     	cmp	w26, #0x80
    aac4: 54000421     	b.ne	0xab48 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2618>
    aac8: 39400668     	ldrb	w8, [x19, #0x1]
    aacc: 71037d1f     	cmp	w8, #0xdf
    aad0: 540003c1     	b.ne	0xab48 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2618>
    aad4: 39400a68     	ldrb	w8, [x19, #0x2]
    aad8: 7103bd1f     	cmp	w8, #0xef
    aadc: 54000461     	b.ne	0xab68 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2638>
    aae0: 39400a68     	ldrb	w8, [x19, #0x2]
    aae4: 7103bd1f     	cmp	w8, #0xef
    aae8: 54000301     	b.ne	0xab48 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2618>
    aaec: b0ffffc1     	adrp	x1, 0x3000
    aaf0: b0ffffc2     	adrp	x2, 0x3000
    aaf4: 9130e421     	add	x1, x1, #0xc39
    aaf8: 91293042     	add	x2, x2, #0xa4c
    aafc: 52800060     	mov	w0, #0x3                // =3
    ab00: 940002ea     	bl	0xb6a8 <__android_log_print@plt>
    ab04: 94000415     	bl	0xbb58 <_Z15resetJcopUpdatev@plt>
    ab08: 340000e0     	cbz	w0, 0xab24 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x25f4>
    ab0c: b0ffffc1     	adrp	x1, 0x3000
    ab10: b0ffffc2     	adrp	x2, 0x3000
    ab14: 9130e421     	add	x1, x1, #0xc39
    ab18: 913c0442     	add	x2, x2, #0xf01
    ab1c: 528000c0     	mov	w0, #0x6                // =6
    ab20: 940002e2     	bl	0xb6a8 <__android_log_print@plt>
    ab24: f943f301     	ldr	x1, [x24, #0x7e0]
    ab28: 91004328     	add	x8, x25, #0x10
    ab2c: eb08003f     	cmp	x1, x8
    ab30: 54000bc1     	b.ne	0xaca8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2778>
    ab34: 9400041b     	bl	0xbba0 <_Z16isJcopUpdateModev@plt>
    ab38: 12000008     	and	w8, w0, #0x1
    ab3c: 390026e8     	strb	w8, [x23, #0x9]
    ab40: 52800076     	mov	w22, #0x3               // =3
    ab44: 14000034     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    ab48: b90002b6     	str	w22, [x21]
    ab4c: 52800056     	mov	w22, #0x2               // =2
    ab50: 14000031     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    ab54: 394026e8     	ldrb	w8, [x23, #0x9]
    ab58: 7100011f     	cmp	w8, #0x0
    ab5c: 52800088     	mov	w8, #0x4                // =4
    ab60: 1a881516     	cinc	w22, w8, eq
    ab64: 1400002c     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    ab68: b0ffffc1     	adrp	x1, 0x3000
    ab6c: b0ffffc2     	adrp	x2, 0x3000
    ab70: 9130e421     	add	x1, x1, #0xc39
    ab74: 911eb842     	add	x2, x2, #0x7ae
    ab78: 52800060     	mov	w0, #0x3                // =3
    ab7c: 940002cb     	bl	0xb6a8 <__android_log_print@plt>
    ab80: 39401268     	ldrb	w8, [x19, #0x4]
    ab84: 34000248     	cbz	w8, 0xabcc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x269c>
    ab88: 71001adf     	cmp	w22, #0x6
    ab8c: 54000343     	b.lo	0xabf4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26c4>
    ab90: f10016c8     	subs	x8, x22, #0x5
    ab94: 54000963     	b.lo	0xacc0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2790>
    ab98: b90002a8     	str	w8, [x21]
    ab9c: b9400a89     	ldr	w9, [x20, #0x8]
    aba0: 7100153f     	cmp	w9, #0x5
    aba4: 54000240     	b.eq	0xabec <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26bc>
    aba8: f9400288     	ldr	x8, [x20]
    abac: d1001529     	sub	x9, x9, #0x5
    abb0: 52800036     	mov	w22, #0x1               // =1
    abb4: 91001508     	add	x8, x8, #0x5
    abb8: 3840150a     	ldrb	w10, [x8], #0x1
    abbc: f1000529     	subs	x9, x9, #0x1
    abc0: 3800166a     	strb	w10, [x19], #0x1
    abc4: 54ffffa1     	b.ne	0xabb8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2688>
    abc8: 14000013     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    abcc: 710022df     	cmp	w22, #0x8
    abd0: 54000123     	b.lo	0xabf4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26c4>
    abd4: f1001ec8     	subs	x8, x22, #0x7
    abd8: 54000743     	b.lo	0xacc0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2790>
    abdc: b90002a8     	str	w8, [x21]
    abe0: b9400a89     	ldr	w9, [x20, #0x8]
    abe4: 71001d3f     	cmp	w9, #0x7
    abe8: 54000261     	b.ne	0xac34 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2704>
    abec: 52800036     	mov	w22, #0x1               // =1
    abf0: 14000009     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    abf4: b0ffffc1     	adrp	x1, 0x3000
    abf8: b0ffffc2     	adrp	x2, 0x3000
    abfc: 9130e421     	add	x1, x1, #0xc39
    ac00: 913f4042     	add	x2, x2, #0xfd0
    ac04: 528000c0     	mov	w0, #0x6                // =6
    ac08: b90002bf     	str	wzr, [x21]
    ac0c: 940002a7     	bl	0xb6a8 <__android_log_print@plt>
    ac10: 52800036     	mov	w22, #0x1               // =1
    ac14: 2a1603e0     	mov	w0, w22
    ac18: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    ac1c: a94357f6     	ldp	x22, x21, [sp, #0x30]
    ac20: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    ac24: a94167fa     	ldp	x26, x25, [sp, #0x10]
    ac28: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    ac2c: d50323bf     	autiasp
    ac30: d65f03c0     	ret
    ac34: f9400288     	ldr	x8, [x20]
    ac38: d1001d29     	sub	x9, x9, #0x7
    ac3c: 52800036     	mov	w22, #0x1               // =1
    ac40: 91001d08     	add	x8, x8, #0x7
    ac44: 3840150a     	ldrb	w10, [x8], #0x1
    ac48: f1000529     	subs	x9, x9, #0x1
    ac4c: 3800166a     	strb	w10, [x19], #0x1
    ac50: 54ffffa1     	b.ne	0xac44 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2714>
    ac54: 17fffff0     	b	0xac14 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x26e4>
    ac58: d281f020     	mov	x0, #0xf81              // =3969
    ac5c: f2a02100     	movk	x0, #0x108, lsl #16
    ac60: f2d503c0     	movk	x0, #0xa81e, lsl #32
    ac64: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    ac68: 9400030e     	bl	0xb8a0 <__cfi_slowpath@plt>
    ac6c: 394022fa     	ldrb	w26, [x23, #0x8]
    ac70: 17ffff6f     	b	0xaa2c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x24fc>
    ac74: d281f020     	mov	x0, #0xf81              // =3969
    ac78: f2a02100     	movk	x0, #0x108, lsl #16
    ac7c: f2d503c0     	movk	x0, #0xa81e, lsl #32
    ac80: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    ac84: 94000307     	bl	0xb8a0 <__cfi_slowpath@plt>
    ac88: 394022fa     	ldrb	w26, [x23, #0x8]
    ac8c: 17ffff53     	b	0xa9d8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x24a8>
    ac90: d281f020     	mov	x0, #0xf81              // =3969
    ac94: f2a02100     	movk	x0, #0x108, lsl #16
    ac98: f2d503c0     	movk	x0, #0xa81e, lsl #32
    ac9c: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    aca0: 94000300     	bl	0xb8a0 <__cfi_slowpath@plt>
    aca4: 17ffff6e     	b	0xaa5c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x252c>
    aca8: d281f020     	mov	x0, #0xf81              // =3969
    acac: f2a02100     	movk	x0, #0x108, lsl #16
    acb0: f2d503c0     	movk	x0, #0xa81e, lsl #32
    acb4: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    acb8: 940002fa     	bl	0xb8a0 <__cfi_slowpath@plt>
    acbc: 17ffff9e     	b	0xab34 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2604>
    acc0: 97ffed9a     	bl	0x6328 <__ubsan_handle_sub_overflow_minimal_abort>
    acc4: d503233f     	paciasp
    acc8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    accc: f9000bf5     	str	x21, [sp, #0x10]
    acd0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    acd4: 910003fd     	mov	x29, sp
    acd8: d0000014     	adrp	x20, 0xc000
    acdc: 72001c1f     	tst	w0, #0xff
    ace0: f0000013     	adrp	x19, 0xd000
    ace4: 9105e294     	add	x20, x20, #0x178
    ace8: 540004a1     	b.ne	0xad7c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x284c>
    acec: f943f261     	ldr	x1, [x19, #0x7e0]
    acf0: 91004288     	add	x8, x20, #0x10
    acf4: eb08003f     	cmp	x1, x8
    acf8: 54000661     	b.ne	0xadc4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2894>
    acfc: f0000015     	adrp	x21, 0xd000
    ad00: 911f82b5     	add	x21, x21, #0x7e0
    ad04: 394026a8     	ldrb	w8, [x21, #0x9]
    ad08: 394022a9     	ldrb	w9, [x21, #0x8]
    ad0c: 12000108     	and	w8, w8, #0x1
    ad10: 2a090108     	orr	w8, w8, w9
    ad14: 34000348     	cbz	w8, 0xad7c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x284c>
    ad18: 52800040     	mov	w0, #0x2                // =2
    ad1c: 94000389     	bl	0xbb40 <_Z14updateOSUState10OsuState_t@plt>
    ad20: 340000e0     	cbz	w0, 0xad3c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x280c>
    ad24: b0ffffc1     	adrp	x1, 0x3000
    ad28: b0ffffc2     	adrp	x2, 0x3000
    ad2c: 9130e421     	add	x1, x1, #0xc39
    ad30: 91122c42     	add	x2, x2, #0x48b
    ad34: 528000c0     	mov	w0, #0x6                // =6
    ad38: 9400025c     	bl	0xb6a8 <__android_log_print@plt>
    ad3c: 2a1f03e0     	mov	w0, wzr
    ad40: 9400037a     	bl	0xbb28 <_Z24do_cold_reset_protectionb@plt>
    ad44: 340000e0     	cbz	w0, 0xad60 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2830>
    ad48: b0ffffc1     	adrp	x1, 0x3000
    ad4c: b0ffffc2     	adrp	x2, 0x3000
    ad50: 9130e421     	add	x1, x1, #0xc39
    ad54: 912bf442     	add	x2, x2, #0xafd
    ad58: 528000c0     	mov	w0, #0x6                // =6
    ad5c: 94000253     	bl	0xb6a8 <__android_log_print@plt>
    ad60: b0ffffc1     	adrp	x1, 0x3000
    ad64: d0ffffc2     	adrp	x2, 0x4000
    ad68: 9130e421     	add	x1, x1, #0xc39
    ad6c: 91029c42     	add	x2, x2, #0xa7
    ad70: 52800060     	mov	w0, #0x3                // =3
    ad74: 390022bf     	strb	wzr, [x21, #0x8]
    ad78: 9400024c     	bl	0xb6a8 <__android_log_print@plt>
    ad7c: f943f261     	ldr	x1, [x19, #0x7e0]
    ad80: 91004288     	add	x8, x20, #0x10
    ad84: eb08003f     	cmp	x1, x8
    ad88: 540000c1     	b.ne	0xada0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2870>
    ad8c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    ad90: f9400bf5     	ldr	x21, [sp, #0x10]
    ad94: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    ad98: d50323bf     	autiasp
    ad9c: d65f03c0     	ret
    ada0: d281f020     	mov	x0, #0xf81              // =3969
    ada4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    ada8: f9400bf5     	ldr	x21, [sp, #0x10]
    adac: f2a02100     	movk	x0, #0x108, lsl #16
    adb0: f2d503c0     	movk	x0, #0xa81e, lsl #32
    adb4: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    adb8: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    adbc: d50323bf     	autiasp
    adc0: 140002b8     	b	0xb8a0 <__cfi_slowpath@plt>
    adc4: d281f020     	mov	x0, #0xf81              // =3969
    adc8: f2a02100     	movk	x0, #0x108, lsl #16
    adcc: f2d503c0     	movk	x0, #0xa81e, lsl #32
    add0: f2f5fa20     	movk	x0, #0xafd1, lsl #48
    add4: 940002b3     	bl	0xb8a0 <__cfi_slowpath@plt>
    add8: 17ffffc9     	b	0xacfc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x27cc>
    addc: d503245f     	bti	c
    ade0: d65f03c0     	ret
    ade4: d503245f     	bti	c
    ade8: 1400027e     	b	0xb7e0 <_ZdlPv@plt>
    adec: d503245f     	bti	c
    adf0: 2a1f03e0     	mov	w0, wzr
    adf4: d65f03c0     	ret
    adf8: d503245f     	bti	c
    adfc: d65f03c0     	ret
    ae00: d503233f     	paciasp
    ae04: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    ae08: a9014ff4     	stp	x20, x19, [sp, #0x10]
    ae0c: 910003fd     	mov	x29, sp
    ae10: 2a1f03e8     	mov	w8, wzr
    ae14: b4000300     	cbz	x0, 0xae74 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2944>
    ae18: 340002e1     	cbz	w1, 0xae74 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2944>
    ae1c: aa0203f4     	mov	x20, x2
    ae20: b40002a2     	cbz	x2, 0xae74 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2944>
    ae24: 310004bf     	cmn	w5, #0x1
    ae28: 54000306     	b.vs	0xae88 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2958>
    ae2c: aa0403f3     	mov	x19, x4
    ae30: 52800024     	mov	w4, #0x1                // =1
    ae34: aa1403e2     	mov	x2, x20
    ae38: aa1303e5     	mov	x5, x19
    ae3c: 9400036b     	bl	0xbbe8 <_Z25prepare_and_do_transceivePKhiPhibPi@plt>
    ae40: b9400264     	ldr	w4, [x19]
    ae44: 39400285     	ldrb	w5, [x20]
    ae48: d0ffffc1     	adrp	x1, 0x4000
    ae4c: b0ffffc2     	adrp	x2, 0x3000
    ae50: b0ffffc3     	adrp	x3, 0x3000
    ae54: 91030421     	add	x1, x1, #0xc1
    ae58: 9122bc42     	add	x2, x2, #0x8af
    ae5c: 9129b863     	add	x3, x3, #0xa6e
    ae60: 528000c0     	mov	w0, #0x6                // =6
    ae64: 94000211     	bl	0xb6a8 <__android_log_print@plt>
    ae68: b9400268     	ldr	w8, [x19]
    ae6c: 7100051f     	cmp	w8, #0x1
    ae70: 1a9fd7e8     	cset	w8, gt
    ae74: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    ae78: 2a0803e0     	mov	w0, w8
    ae7c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    ae80: d50323bf     	autiasp
    ae84: d65f03c0     	ret
    ae88: 97ffed0d     	bl	0x62bc <__ubsan_handle_add_overflow_minimal_abort>
    ae8c: d503233f     	paciasp
    ae90: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    ae94: a9014ff4     	stp	x20, x19, [sp, #0x10]
    ae98: 910003fd     	mov	x29, sp
    ae9c: aa0003e8     	mov	x8, x0
    aea0: 2a1f03e0     	mov	w0, wzr
    aea4: b4000328     	cbz	x8, 0xaf08 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x29d8>
    aea8: 34000301     	cbz	w1, 0xaf08 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x29d8>
    aeac: aa0203f4     	mov	x20, x2
    aeb0: b40002c2     	cbz	x2, 0xaf08 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x29d8>
    aeb4: 310004bf     	cmn	w5, #0x1
    aeb8: 54000306     	b.vs	0xaf18 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x29e8>
    aebc: aa0403f3     	mov	x19, x4
    aec0: aa0803e0     	mov	x0, x8
    aec4: aa1403e2     	mov	x2, x20
    aec8: 2a1f03e4     	mov	w4, wzr
    aecc: aa1303e5     	mov	x5, x19
    aed0: 94000346     	bl	0xbbe8 <_Z25prepare_and_do_transceivePKhiPhibPi@plt>
    aed4: b9400264     	ldr	w4, [x19]
    aed8: 39400285     	ldrb	w5, [x20]
    aedc: d0ffffc1     	adrp	x1, 0x4000
    aee0: b0ffffc2     	adrp	x2, 0x3000
    aee4: b0ffffc3     	adrp	x3, 0x3000
    aee8: 91030421     	add	x1, x1, #0xc1
    aeec: 9122bc42     	add	x2, x2, #0x8af
    aef0: 910f7863     	add	x3, x3, #0x3de
    aef4: 528000c0     	mov	w0, #0x6                // =6
    aef8: 940001ec     	bl	0xb6a8 <__android_log_print@plt>
    aefc: b9400268     	ldr	w8, [x19]
    af00: 7100051f     	cmp	w8, #0x1
    af04: 1a9fd7e0     	cset	w0, gt
    af08: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    af0c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    af10: d50323bf     	autiasp
    af14: d65f03c0     	ret
    af18: 97ffece9     	bl	0x62bc <__ubsan_handle_add_overflow_minimal_abort>
    af1c: d503233f     	paciasp
    af20: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    af24: 910003fd     	mov	x29, sp
    af28: d0ffffc1     	adrp	x1, 0x4000
    af2c: b0ffffc2     	adrp	x2, 0x3000
    af30: b0ffffc3     	adrp	x3, 0x3000
    af34: 91030421     	add	x1, x1, #0xc1
    af38: 9121c042     	add	x2, x2, #0x870
    af3c: 911f3463     	add	x3, x3, #0x7cd
    af40: 52800060     	mov	w0, #0x3                // =3
    af44: 940001d9     	bl	0xb6a8 <__android_log_print@plt>
    af48: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    af4c: d50323bf     	autiasp
    af50: 14000302     	b	0xbb58 <_Z15resetJcopUpdatev@plt>
    af54: d503245f     	bti	c
    af58: 72003c1f     	tst	w0, #0xffff
    af5c: 1a9f07e0     	cset	w0, ne
    af60: d65f03c0     	ret
    af64: d503245f     	bti	c
    af68: 52800020     	mov	w0, #0x1                // =1
    af6c: d65f03c0     	ret
    af70: d503233f     	paciasp
    af74: d10283ff     	sub	sp, sp, #0xa0
    af78: a9077bfd     	stp	x29, x30, [sp, #0x70]
    af7c: a90857f6     	stp	x22, x21, [sp, #0x80]
    af80: a9094ff4     	stp	x20, x19, [sp, #0x90]
    af84: 9101c3fd     	add	x29, sp, #0x70
    af88: d53bd055     	mrs	x21, TPIDR_EL0
    af8c: f94016a8     	ldr	x8, [x21, #0x28]
    af90: d0ffffc1     	adrp	x1, 0x4000
    af94: d0ffffc2     	adrp	x2, 0x4000
    af98: b0ffffc3     	adrp	x3, 0x3000
    af9c: 91030421     	add	x1, x1, #0xc1
    afa0: 91049842     	add	x2, x2, #0x126
    afa4: 91197063     	add	x3, x3, #0x65c
    afa8: 52800060     	mov	w0, #0x3                // =3
    afac: f81f83a8     	stur	x8, [x29, #-0x8]
    afb0: 940001be     	bl	0xb6a8 <__android_log_print@plt>
    afb4: f0000016     	adrp	x22, 0xd000
    afb8: b9477ac8     	ldr	w8, [x22, #0x778]
    afbc: 7100111f     	cmp	w8, #0x4
    afc0: 54002448     	b.hi	0xb448 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2f18>
    afc4: d0ffffc9     	adrp	x9, 0x4000
    afc8: 91056129     	add	x9, x9, #0x158
    afcc: 1000008a     	adr	x10, 0xafdc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2aac>
    afd0: 7868792b     	ldrh	w11, [x9, x8, lsl #1]
    afd4: 8b0b094a     	add	x10, x10, x11, lsl #2
    afd8: d61f0140     	br	x10
    afdc: d503249f     	bti	j
    afe0: d0ffffc1     	adrp	x1, 0x4000
    afe4: b0ffffc2     	adrp	x2, 0x3000
    afe8: b0ffffc3     	adrp	x3, 0x3000
    afec: 91030421     	add	x1, x1, #0xc1
    aff0: 91390042     	add	x2, x2, #0xe40
    aff4: 91309063     	add	x3, x3, #0xc24
    aff8: 528000c0     	mov	w0, #0x6                // =6
    affc: 940001ab     	bl	0xb6a8 <__android_log_print@plt>
    b000: d0000008     	adrp	x8, 0xd000
    b004: 3960a108     	ldrb	w8, [x8, #0x828]
    b008: 340005c8     	cbz	w8, 0xb0c0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2b90>
    b00c: d0000008     	adrp	x8, 0xd000
    b010: f9441d08     	ldr	x8, [x8, #0x838]
    b014: f100051f     	cmp	x8, #0x1
    b018: 54002180     	b.eq	0xb448 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2f18>
    b01c: f100091f     	cmp	x8, #0x2
    b020: 54000501     	b.ne	0xb0c0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2b90>
    b024: 52800020     	mov	w0, #0x1                // =1
    b028: 9400011d     	bl	0xb49c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2f6c>
    b02c: 35000380     	cbnz	w0, 0xb09c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2b6c>
    b030: d0000000     	adrp	x0, 0xd000
    b034: 911fc000     	add	x0, x0, #0x7f0
    b038: 940002f2     	bl	0xbc00 <_Z11JCDNLD_InitP8IChannel@plt>
    b03c: 72001c1f     	tst	w0, #0xff
    b040: 54000140     	b.eq	0xb068 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2b38>
    b044: b0ffffc1     	adrp	x1, 0x4000
    b048: 90ffffc2     	adrp	x2, 0x3000
    b04c: 90ffffc3     	adrp	x3, 0x3000
    b050: 91030421     	add	x1, x1, #0xc1
    b054: 9112d042     	add	x2, x2, #0x4b4
    b058: 912f6463     	add	x3, x3, #0xbd9
    b05c: 528000c0     	mov	w0, #0x6                // =6
    b060: 94000192     	bl	0xb6a8 <__android_log_print@plt>
    b064: 1400000d     	b	0xb098 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2b68>
    b068: 940002ec     	bl	0xbc18 <_Z20JCDNLD_StartDownloadv@plt>
    b06c: 72001c1f     	tst	w0, #0xff
    b070: 54000120     	b.eq	0xb094 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2b64>
    b074: b0ffffc1     	adrp	x1, 0x4000
    b078: 90ffffc2     	adrp	x2, 0x3000
    b07c: 90ffffc3     	adrp	x3, 0x3000
    b080: 91030421     	add	x1, x1, #0xc1
    b084: 91135042     	add	x2, x2, #0x4d4
    b088: 912f6463     	add	x3, x3, #0xbd9
    b08c: 528000c0     	mov	w0, #0x6                // =6
    b090: 94000186     	bl	0xb6a8 <__android_log_print@plt>
    b094: 940002e7     	bl	0xbc30 <_Z13JCDNLD_DeInitv@plt>
    b098: 940002ec     	bl	0xbc48 <_Z9ese_closev@plt>
    b09c: b0ffffc1     	adrp	x1, 0x4000
    b0a0: b0ffffc2     	adrp	x2, 0x4000
    b0a4: 90ffffc3     	adrp	x3, 0x3000
    b0a8: 91030421     	add	x1, x1, #0xc1
    b0ac: 91006042     	add	x2, x2, #0x18
    b0b0: 911b5063     	add	x3, x3, #0x6d4
    b0b4: 528000c0     	mov	w0, #0x6                // =6
    b0b8: 52800064     	mov	w4, #0x3                // =3
    b0bc: 9400017b     	bl	0xb6a8 <__android_log_print@plt>
    b0c0: d503249f     	bti	j
    b0c4: b0ffffc1     	adrp	x1, 0x4000
    b0c8: 90ffffc2     	adrp	x2, 0x3000
    b0cc: 90ffffc3     	adrp	x3, 0x3000
    b0d0: 91030421     	add	x1, x1, #0xc1
    b0d4: 91311042     	add	x2, x2, #0xc44
    b0d8: 91309063     	add	x3, x3, #0xc24
    b0dc: 528000c0     	mov	w0, #0x6                // =6
    b0e0: 94000172     	bl	0xb6a8 <__android_log_print@plt>
    b0e4: d503249f     	bti	j
    b0e8: d0000008     	adrp	x8, 0xd000
    b0ec: 3960c108     	ldrb	w8, [x8, #0x830]
    b0f0: 34000568     	cbz	w8, 0xb19c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2c6c>
    b0f4: d0000008     	adrp	x8, 0xd000
    b0f8: f9442108     	ldr	x8, [x8, #0x840]
    b0fc: f100051f     	cmp	x8, #0x1
    b100: 54001140     	b.eq	0xb328 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2df8>
    b104: f100091f     	cmp	x8, #0x2
    b108: 540004a1     	b.ne	0xb19c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2c6c>
    b10c: b0ffffc1     	adrp	x1, 0x4000
    b110: 90ffffc2     	adrp	x2, 0x3000
    b114: b0ffffc3     	adrp	x3, 0x4000
    b118: 91030421     	add	x1, x1, #0xc1
    b11c: 9135a442     	add	x2, x2, #0xd69
    b120: 91033063     	add	x3, x3, #0xcc
    b124: 528000c0     	mov	w0, #0x6                // =6
    b128: 94000160     	bl	0xb6a8 <__android_log_print@plt>
    b12c: 2a1f03e0     	mov	w0, wzr
    b130: 940000db     	bl	0xb49c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2f6c>
    b134: 72001c1f     	tst	w0, #0xff
    b138: 54000201     	b.ne	0xb178 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2c48>
    b13c: b0ffffc1     	adrp	x1, 0x4000
    b140: b0ffffc2     	adrp	x2, 0x4000
    b144: 90ffffc3     	adrp	x3, 0x3000
    b148: 91030421     	add	x1, x1, #0xc1
    b14c: 91006042     	add	x2, x2, #0x18
    b150: 91192863     	add	x3, x3, #0x64a
    b154: 528000c0     	mov	w0, #0x6                // =6
    b158: 52800024     	mov	w4, #0x1                // =1
    b15c: 52800033     	mov	w19, #0x1               // =1
    b160: 94000152     	bl	0xb6a8 <__android_log_print@plt>
    b164: d0000000     	adrp	x0, 0xd000
    b168: 911fc000     	add	x0, x0, #0x7f0
    b16c: b9077ad3     	str	w19, [x22, #0x778]
    b170: 940002bc     	bl	0xbc60 <performLSDownload@plt>
    b174: 940002b5     	bl	0xbc48 <_Z9ese_closev@plt>
    b178: b0ffffc1     	adrp	x1, 0x4000
    b17c: b0ffffc2     	adrp	x2, 0x4000
    b180: 90ffffc3     	adrp	x3, 0x3000
    b184: 91030421     	add	x1, x1, #0xc1
    b188: 91006042     	add	x2, x2, #0x18
    b18c: 911b5063     	add	x3, x3, #0x6d4
    b190: 528000c0     	mov	w0, #0x6                // =6
    b194: 528000a4     	mov	w4, #0x5                // =5
    b198: 94000144     	bl	0xb6a8 <__android_log_print@plt>
    b19c: b0ffffd3     	adrp	x19, 0x4000
    b1a0: 90ffffd4     	adrp	x20, 0x3000
    b1a4: 91030673     	add	x19, x19, #0xc1
    b1a8: 90ffffc2     	adrp	x2, 0x3000
    b1ac: 91309294     	add	x20, x20, #0xc24
    b1b0: 913ff442     	add	x2, x2, #0xffd
    b1b4: 528000c0     	mov	w0, #0x6                // =6
    b1b8: aa1303e1     	mov	x1, x19
    b1bc: aa1403e3     	mov	x3, x20
    b1c0: 9400013a     	bl	0xb6a8 <__android_log_print@plt>
    b1c4: 90ffffc2     	adrp	x2, 0x3000
    b1c8: 911b9c42     	add	x2, x2, #0x6e7
    b1cc: 528000c0     	mov	w0, #0x6                // =6
    b1d0: aa1303e1     	mov	x1, x19
    b1d4: aa1403e3     	mov	x3, x20
    b1d8: 94000134     	bl	0xb6a8 <__android_log_print@plt>
    b1dc: d503249f     	bti	j
    b1e0: b0ffffd3     	adrp	x19, 0x4000
    b1e4: b0ffffd4     	adrp	x20, 0x4000
    b1e8: 91030673     	add	x19, x19, #0xc1
    b1ec: 91006294     	add	x20, x20, #0x18
    b1f0: 90ffffc3     	adrp	x3, 0x3000
    b1f4: 91192863     	add	x3, x3, #0x64a
    b1f8: 528000c0     	mov	w0, #0x6                // =6
    b1fc: aa1303e1     	mov	x1, x19
    b200: aa1403e2     	mov	x2, x20
    b204: 2a1f03e4     	mov	w4, wzr
    b208: 94000128     	bl	0xb6a8 <__android_log_print@plt>
    b20c: 90ffffc3     	adrp	x3, 0x3000
    b210: 911b5063     	add	x3, x3, #0x6d4
    b214: 528000c0     	mov	w0, #0x6                // =6
    b218: aa1303e1     	mov	x1, x19
    b21c: aa1403e2     	mov	x2, x20
    b220: 2a1f03e4     	mov	w4, wzr
    b224: b9077adf     	str	wzr, [x22, #0x778]
    b228: 94000120     	bl	0xb6a8 <__android_log_print@plt>
    b22c: d0000014     	adrp	x20, 0xd000
    b230: f943c288     	ldr	x8, [x20, #0x780]
    b234: 6f00e400     	movi	v0.2d, #0000000000000000
    b238: d0000013     	adrp	x19, 0xd000
    b23c: f81f03bf     	stur	xzr, [x29, #-0x10]
    b240: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    b244: b5000148     	cbnz	x8, 0xb26c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2d3c>
    b248: f943c668     	ldr	x8, [x19, #0x788]
    b24c: b5000108     	cbnz	x8, 0xb26c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2d3c>
    b250: b0ffffc1     	adrp	x1, 0x4000
    b254: 90ffffc2     	adrp	x2, 0x3000
    b258: 91030421     	add	x1, x1, #0xc1
    b25c: 912e0442     	add	x2, x2, #0xb81
    b260: 528000c0     	mov	w0, #0x6                // =6
    b264: 94000111     	bl	0xb6a8 <__android_log_print@plt>
    b268: 14000069     	b	0xb40c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2edc>
    b26c: 940001d5     	bl	0xb9c0 <_Z11gpqese_openv@plt>
    b270: f943c673     	ldr	x19, [x19, #0x788]
    b274: 34000260     	cbz	w0, 0xb2c0 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2d90>
    b278: b4000713     	cbz	x19, 0xb358 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2e28>
    b27c: 90ffffc1     	adrp	x1, 0x3000
    b280: 911cc821     	add	x1, x1, #0x732
    b284: 910003e0     	mov	x0, sp
    b288: 9400023a     	bl	0xbb70 <_ZN7android8hardware11hidl_stringC1EPKc@plt>
    b28c: f9400274     	ldr	x20, [x19]
    b290: d29436a0     	mov	x0, #0xa1b5             // =41397
    b294: f2b05ce0     	movk	x0, #0x82e7, lsl #16
    b298: f2c91de0     	movk	x0, #0x48ef, lsl #32
    b29c: f2f7a4a0     	movk	x0, #0xbd25, lsl #48
    b2a0: aa1403e1     	mov	x1, x20
    b2a4: 9400017f     	bl	0xb8a0 <__cfi_slowpath@plt>
    b2a8: f9403a89     	ldr	x9, [x20, #0x70]
    b2ac: 910043e8     	add	x8, sp, #0x10
    b2b0: 910003e2     	mov	x2, sp
    b2b4: aa1303e0     	mov	x0, x19
    b2b8: 2a1f03e1     	mov	w1, wzr
    b2bc: 14000012     	b	0xb304 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2dd4>
    b2c0: b4000693     	cbz	x19, 0xb390 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2e60>
    b2c4: 90ffffc1     	adrp	x1, 0x3000
    b2c8: 9114e421     	add	x1, x1, #0x539
    b2cc: 910003e0     	mov	x0, sp
    b2d0: 94000228     	bl	0xbb70 <_ZN7android8hardware11hidl_stringC1EPKc@plt>
    b2d4: f9400274     	ldr	x20, [x19]
    b2d8: d29436a0     	mov	x0, #0xa1b5             // =41397
    b2dc: f2b05ce0     	movk	x0, #0x82e7, lsl #16
    b2e0: f2c91de0     	movk	x0, #0x48ef, lsl #32
    b2e4: f2f7a4a0     	movk	x0, #0xbd25, lsl #48
    b2e8: aa1403e1     	mov	x1, x20
    b2ec: 9400016d     	bl	0xb8a0 <__cfi_slowpath@plt>
    b2f0: f9403a89     	ldr	x9, [x20, #0x70]
    b2f4: 910043e8     	add	x8, sp, #0x10
    b2f8: 910003e2     	mov	x2, sp
    b2fc: 52800021     	mov	w1, #0x1                // =1
    b300: aa1303e0     	mov	x0, x19
    b304: d63f0120     	blr	x9
    b308: d100c3a0     	sub	x0, x29, #0x30
    b30c: 910043e1     	add	x1, sp, #0x10
    b310: 94000182     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    b314: 910043e0     	add	x0, sp, #0x10
    b318: 94000186     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    b31c: 910003e0     	mov	x0, sp
    b320: 9400021a     	bl	0xbb88 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    b324: 1400002e     	b	0xb3dc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2eac>
    b328: b0ffffc1     	adrp	x1, 0x4000
    b32c: b0ffffc2     	adrp	x2, 0x4000
    b330: 90ffffc3     	adrp	x3, 0x3000
    b334: 91030421     	add	x1, x1, #0xc1
    b338: 91006042     	add	x2, x2, #0x18
    b33c: 91192863     	add	x3, x3, #0x64a
    b340: 528000c0     	mov	w0, #0x6                // =6
    b344: 52800084     	mov	w4, #0x4                // =4
    b348: 52800093     	mov	w19, #0x4               // =4
    b34c: 940000d7     	bl	0xb6a8 <__android_log_print@plt>
    b350: b9077ad3     	str	w19, [x22, #0x778]
    b354: 1400003d     	b	0xb448 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2f18>
    b358: f943c293     	ldr	x19, [x20, #0x780]
    b35c: b4000413     	cbz	x19, 0xb3dc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2eac>
    b360: f9400274     	ldr	x20, [x19]
    b364: d2976380     	mov	x0, #0xbb1c             // =47900
    b368: f2a541c0     	movk	x0, #0x2a0e, lsl #16
    b36c: f2de41a0     	movk	x0, #0xf20d, lsl #32
    b370: f2ecdce0     	movk	x0, #0x66e7, lsl #48
    b374: aa1403e1     	mov	x1, x20
    b378: 9400014a     	bl	0xb8a0 <__cfi_slowpath@plt>
    b37c: f9403689     	ldr	x9, [x20, #0x68]
    b380: 910043e8     	add	x8, sp, #0x10
    b384: aa1303e0     	mov	x0, x19
    b388: 2a1f03e1     	mov	w1, wzr
    b38c: 1400000e     	b	0xb3c4 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2e94>
    b390: f943c293     	ldr	x19, [x20, #0x780]
    b394: b4000253     	cbz	x19, 0xb3dc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2eac>
    b398: f9400274     	ldr	x20, [x19]
    b39c: d2976380     	mov	x0, #0xbb1c             // =47900
    b3a0: f2a541c0     	movk	x0, #0x2a0e, lsl #16
    b3a4: f2de41a0     	movk	x0, #0xf20d, lsl #32
    b3a8: f2ecdce0     	movk	x0, #0x66e7, lsl #48
    b3ac: aa1403e1     	mov	x1, x20
    b3b0: 9400013c     	bl	0xb8a0 <__cfi_slowpath@plt>
    b3b4: f9403689     	ldr	x9, [x20, #0x68]
    b3b8: 910043e8     	add	x8, sp, #0x10
    b3bc: 52800021     	mov	w1, #0x1                // =1
    b3c0: aa1303e0     	mov	x0, x19
    b3c4: d63f0120     	blr	x9
    b3c8: d100c3a0     	sub	x0, x29, #0x30
    b3cc: 910043e1     	add	x1, sp, #0x10
    b3d0: 94000152     	bl	0xb918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>
    b3d4: 910043e0     	add	x0, sp, #0x10
    b3d8: 94000156     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    b3dc: b85d03a8     	ldur	w8, [x29, #-0x30]
    b3e0: 52800029     	mov	w9, #0x1                // =1
    b3e4: 381f03a9     	sturb	w9, [x29, #-0x10]
    b3e8: 34000128     	cbz	w8, 0xb40c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2edc>
    b3ec: b0ffffc1     	adrp	x1, 0x4000
    b3f0: 90ffffc2     	adrp	x2, 0x3000
    b3f4: 90ffffc3     	adrp	x3, 0x3000
    b3f8: 91030421     	add	x1, x1, #0xc1
    b3fc: 91154042     	add	x2, x2, #0x550
    b400: 91207c63     	add	x3, x3, #0x81f
    b404: 528000c0     	mov	w0, #0x6                // =6
    b408: 940000a8     	bl	0xb6a8 <__android_log_print@plt>
    b40c: 6f00e400     	movi	v0.2d, #0000000000000000
    b410: d100c3a0     	sub	x0, x29, #0x30
    b414: 3900c3ff     	strb	wzr, [sp, #0x30]
    b418: ad0083e0     	stp	q0, q0, [sp, #0x10]
    b41c: 94000145     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    b420: 910043e0     	add	x0, sp, #0x10
    b424: 94000143     	bl	0xb930 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    b428: b0ffffc1     	adrp	x1, 0x4000
    b42c: 90ffffc2     	adrp	x2, 0x3000
    b430: 90ffffc3     	adrp	x3, 0x3000
    b434: 91030421     	add	x1, x1, #0xc1
    b438: 911db442     	add	x2, x2, #0x76d
    b43c: 91309063     	add	x3, x3, #0xc24
    b440: 528000c0     	mov	w0, #0x6                // =6
    b444: 94000099     	bl	0xb6a8 <__android_log_print@plt>
    b448: d503249f     	bti	j
    b44c: b0ffffc1     	adrp	x1, 0x4000
    b450: 90ffffc2     	adrp	x2, 0x3000
    b454: 90ffffc3     	adrp	x3, 0x3000
    b458: 91030421     	add	x1, x1, #0xc1
    b45c: 91263842     	add	x2, x2, #0x98e
    b460: 91197063     	add	x3, x3, #0x65c
    b464: 52800060     	mov	w0, #0x3                // =3
    b468: 94000090     	bl	0xb6a8 <__android_log_print@plt>
    b46c: f94016a8     	ldr	x8, [x21, #0x28]
    b470: f85f83a9     	ldur	x9, [x29, #-0x8]
    b474: eb09011f     	cmp	x8, x9
    b478: 54000101     	b.ne	0xb498 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2f68>
    b47c: a9494ff4     	ldp	x20, x19, [sp, #0x90]
    b480: a94857f6     	ldp	x22, x21, [sp, #0x80]
    b484: a9477bfd     	ldp	x29, x30, [sp, #0x70]
    b488: aa1f03e0     	mov	x0, xzr
    b48c: 910283ff     	add	sp, sp, #0xa0
    b490: d50323bf     	autiasp
    b494: d65f03c0     	ret
    b498: 94000108     	bl	0xb8b8 <__stack_chk_fail@plt>
    b49c: d503233f     	paciasp
    b4a0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    b4a4: 910003fd     	mov	x29, sp
    b4a8: b0ffffc1     	adrp	x1, 0x4000
    b4ac: 90ffffc2     	adrp	x2, 0x3000
    b4b0: 90ffffc3     	adrp	x3, 0x3000
    b4b4: 2a0003e4     	mov	w4, w0
    b4b8: 91030421     	add	x1, x1, #0xc1
    b4bc: 911c0c42     	add	x2, x2, #0x703
    b4c0: 912d6463     	add	x3, x3, #0xb59
    b4c4: 528000c0     	mov	w0, #0x6                // =6
    b4c8: 94000078     	bl	0xb6a8 <__android_log_print@plt>
    b4cc: 940001eb     	bl	0xbc78 <_Z8ese_openv@plt>
    b4d0: b0ffffc1     	adrp	x1, 0x4000
    b4d4: 91030421     	add	x1, x1, #0xc1
    b4d8: 72001c1f     	tst	w0, #0xff
    b4dc: 54000120     	b.eq	0xb500 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2fd0>
    b4e0: 90ffffc2     	adrp	x2, 0x3000
    b4e4: 90ffffc3     	adrp	x3, 0x3000
    b4e8: 91397442     	add	x2, x2, #0xe5d
    b4ec: 912d6463     	add	x3, x3, #0xb59
    b4f0: 528000c0     	mov	w0, #0x6                // =6
    b4f4: 9400006d     	bl	0xb6a8 <__android_log_print@plt>
    b4f8: 52800060     	mov	w0, #0x3                // =3
    b4fc: 14000030     	b	0xb5bc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x308c>
    b500: 90ffffc2     	adrp	x2, 0x3000
    b504: 90ffffc3     	adrp	x3, 0x3000
    b508: 91318842     	add	x2, x2, #0xc62
    b50c: 912d6463     	add	x3, x3, #0xb59
    b510: 52800060     	mov	w0, #0x3                // =3
    b514: 94000065     	bl	0xb6a8 <__android_log_print@plt>
    b518: 94000190     	bl	0xbb58 <_Z15resetJcopUpdatev@plt>
    b51c: b0ffffc1     	adrp	x1, 0x4000
    b520: 91030421     	add	x1, x1, #0xc1
    b524: 72001c1f     	tst	w0, #0xff
    b528: 54000140     	b.eq	0xb550 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x3020>
    b52c: 90ffffc2     	adrp	x2, 0x3000
    b530: 90ffffc3     	adrp	x3, 0x3000
    b534: 9126b842     	add	x2, x2, #0x9ae
    b538: 912d6463     	add	x3, x3, #0xb59
    b53c: 528000c0     	mov	w0, #0x6                // =6
    b540: 9400005a     	bl	0xb6a8 <__android_log_print@plt>
    b544: 940001c1     	bl	0xbc48 <_Z9ese_closev@plt>
    b548: 52800060     	mov	w0, #0x3                // =3
    b54c: 1400001c     	b	0xb5bc <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x308c>
    b550: 90ffffc2     	adrp	x2, 0x3000
    b554: 90ffffc3     	adrp	x3, 0x3000
    b558: 910cc042     	add	x2, x2, #0x330
    b55c: 912d6463     	add	x3, x3, #0xb59
    b560: 52800060     	mov	w0, #0x3                // =3
    b564: 94000051     	bl	0xb6a8 <__android_log_print@plt>
    b568: d0000008     	adrp	x8, 0xd000
    b56c: 90000009     	adrp	x9, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    b570: 9000000a     	adrp	x10, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    b574: 911fc108     	add	x8, x8, #0x7f0
    b578: 91174129     	add	x9, x9, #0x5d0
    b57c: 9117e14a     	add	x10, x10, #0x5f8
    b580: a9002909     	stp	x9, x10, [x8]
    b584: 90000009     	adrp	x9, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    b588: 9000000a     	adrp	x10, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    b58c: 9117a129     	add	x9, x9, #0x5e8
    b590: 9117c14a     	add	x10, x10, #0x5f0
    b594: 9000000b     	adrp	x11, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    b598: 9000000c     	adrp	x12, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    b59c: a9022909     	stp	x9, x10, [x8, #0x20]
    b5a0: 90000009     	adrp	x9, 0xb000 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2ad0>
    b5a4: 2a1f03e0     	mov	w0, wzr
    b5a8: 9117816b     	add	x11, x11, #0x5e0
    b5ac: 9117618c     	add	x12, x12, #0x5d8
    b5b0: 91180129     	add	x9, x9, #0x600
    b5b4: a901310b     	stp	x11, x12, [x8, #0x10]
    b5b8: f9001909     	str	x9, [x8, #0x30]
    b5bc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    b5c0: d50323bf     	autiasp
    b5c4: d65f03c0     	ret
    b5c8: d503245f     	bti	c
    b5cc: 17ffed77     	b	0x6ba8 <__ubsan_handle_cfi_check_fail_minimal_abort+0x50>
    b5d0: d503245f     	bti	c
    b5d4: 17fffe06     	b	0xadec <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x28bc>
    b5d8: d503245f     	bti	c
    b5dc: 17fffe09     	b	0xae00 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x28d0>
    b5e0: d503245f     	bti	c
    b5e4: 17fffe2a     	b	0xae8c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x295c>
    b5e8: d503245f     	bti	c
    b5ec: 17fffe03     	b	0xadf8 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x28c8>
    b5f0: d503245f     	bti	c
    b5f4: 17fffe4a     	b	0xaf1c <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x29ec>
    b5f8: d503245f     	bti	c
    b5fc: 17fffe56     	b	0xaf54 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2a24>
    b600: d503245f     	bti	c
    b604: 17fffe58     	b	0xaf64 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2a34>
    b608: d503245f     	bti	c
    b60c: 17fffe59     	b	0xaf70 <_ZN7android2spINS_8hardware14secure_element4V1_125ISecureElementHalCallbackEEaSERKS5_+0x2a40>

Disassembly of section .plt:

000000000000b610 <.plt>:
    b610: d503245f     	bti	c
    b614: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    b618: b0000010     	adrp	x16, 0xc000
    b61c: f9425211     	ldr	x17, [x16, #0x4a0]
    b620: 91128210     	add	x16, x16, #0x4a0
    b624: d61f0220     	br	x17
    b628: d503201f     	nop
    b62c: d503201f     	nop

000000000000b630 <__libc_init@plt>:
    b630: d503245f     	bti	c
    b634: b0000010     	adrp	x16, 0xc000
    b638: f9425611     	ldr	x17, [x16, #0x4a8]
    b63c: 9112a210     	add	x16, x16, #0x4a8
    b640: d61f0220     	br	x17
    b644: d503201f     	nop

000000000000b648 <strlen@plt>:
    b648: d503245f     	bti	c
    b64c: b0000010     	adrp	x16, 0xc000
    b650: f9425a11     	ldr	x17, [x16, #0x4b0]
    b654: 9112c210     	add	x16, x16, #0x4b0
    b658: d61f0220     	br	x17
    b65c: d503201f     	nop

000000000000b660 <write@plt>:
    b660: d503245f     	bti	c
    b664: b0000010     	adrp	x16, 0xc000
    b668: f9425e11     	ldr	x17, [x16, #0x4b8]
    b66c: 9112e210     	add	x16, x16, #0x4b8
    b670: d61f0220     	br	x17
    b674: d503201f     	nop

000000000000b678 <android_set_abort_message@plt>:
    b678: d503245f     	bti	c
    b67c: b0000010     	adrp	x16, 0xc000
    b680: f9426211     	ldr	x17, [x16, #0x4c0]
    b684: 91130210     	add	x16, x16, #0x4c0
    b688: d61f0220     	br	x17
    b68c: d503201f     	nop

000000000000b690 <abort@plt>:
    b690: d503245f     	bti	c
    b694: b0000010     	adrp	x16, 0xc000
    b698: f9426611     	ldr	x17, [x16, #0x4c8]
    b69c: 91132210     	add	x16, x16, #0x4c8
    b6a0: d61f0220     	br	x17
    b6a4: d503201f     	nop

000000000000b6a8 <__android_log_print@plt>:
    b6a8: d503245f     	bti	c
    b6ac: b0000010     	adrp	x16, 0xc000
    b6b0: f9426a11     	ldr	x17, [x16, #0x4d0]
    b6b4: 91134210     	add	x16, x16, #0x4d0
    b6b8: d61f0220     	br	x17
    b6bc: d503201f     	nop

000000000000b6c0 <_ZN7android8hardware22configureRpcThreadpoolEmb@plt>:
    b6c0: d503245f     	bti	c
    b6c4: b0000010     	adrp	x16, 0xc000
    b6c8: f9426e11     	ldr	x17, [x16, #0x4d8]
    b6cc: 91136210     	add	x16, x16, #0x4d8
    b6d0: d61f0220     	br	x17
    b6d4: d503201f     	nop

000000000000b6d8 <_Z22checkeSEClientRequired15ESE_CLIENT_INTF@plt>:
    b6d8: d503245f     	bti	c
    b6dc: b0000010     	adrp	x16, 0xc000
    b6e0: f9427211     	ldr	x17, [x16, #0x4e0]
    b6e4: 91138210     	add	x16, x16, #0x4e0
    b6e8: d61f0220     	br	x17
    b6ec: d503201f     	nop

000000000000b6f0 <_Z21getJcopUpdateRequiredv@plt>:
    b6f0: d503245f     	bti	c
    b6f4: b0000010     	adrp	x16, 0xc000
    b6f8: f9427611     	ldr	x17, [x16, #0x4e8]
    b6fc: 9113a210     	add	x16, x16, #0x4e8
    b700: d61f0220     	br	x17
    b704: d503201f     	nop

000000000000b708 <_Z19getLsUpdateRequiredv@plt>:
    b708: d503245f     	bti	c
    b70c: b0000010     	adrp	x16, 0xc000
    b710: f9427a11     	ldr	x17, [x16, #0x4f0]
    b714: 9113c210     	add	x16, x16, #0x4f0
    b718: d61f0220     	br	x17
    b71c: d503201f     	nop

000000000000b720 <_Z17getJcopUpdateIntfv@plt>:
    b720: d503245f     	bti	c
    b724: b0000010     	adrp	x16, 0xc000
    b728: f9427e11     	ldr	x17, [x16, #0x4f8]
    b72c: 9113e210     	add	x16, x16, #0x4f8
    b730: d61f0220     	br	x17
    b734: d503201f     	nop

000000000000b738 <_Z15getLsUpdateIntfv@plt>:
    b738: d503245f     	bti	c
    b73c: b0000010     	adrp	x16, 0xc000
    b740: f9428211     	ldr	x17, [x16, #0x500]
    b744: 91140210     	add	x16, x16, #0x500
    b748: d61f0220     	br	x17
    b74c: d503201f     	nop

000000000000b750 <property_get@plt>:
    b750: d503245f     	bti	c
    b754: b0000010     	adrp	x16, 0xc000
    b758: f9428611     	ldr	x17, [x16, #0x508]
    b75c: 91142210     	add	x16, x16, #0x508
    b760: d61f0220     	br	x17
    b764: d503201f     	nop

000000000000b768 <_Znwm@plt>:
    b768: d503245f     	bti	c
    b76c: b0000010     	adrp	x16, 0xc000
    b770: f9428a11     	ldr	x17, [x16, #0x510]
    b774: 91144210     	add	x16, x16, #0x510
    b778: d61f0220     	br	x17
    b77c: d503201f     	nop

000000000000b780 <_ZN7android7RefBaseC2Ev@plt>:
    b780: d503245f     	bti	c
    b784: b0000010     	adrp	x16, 0xc000
    b788: f9428e11     	ldr	x17, [x16, #0x518]
    b78c: 91146210     	add	x16, x16, #0x518
    b790: d61f0220     	br	x17
    b794: d503201f     	nop

000000000000b798 <_ZN7android23sp_report_stack_pointerEv@plt>:
    b798: d503245f     	bti	c
    b79c: b0000010     	adrp	x16, 0xc000
    b7a0: f9429211     	ldr	x17, [x16, #0x520]
    b7a4: 91148210     	add	x16, x16, #0x520
    b7a8: d61f0220     	br	x17
    b7ac: d503201f     	nop

000000000000b7b0 <_ZNK7android7RefBase9incStrongEPKv@plt>:
    b7b0: d503245f     	bti	c
    b7b4: b0000010     	adrp	x16, 0xc000
    b7b8: f9429611     	ldr	x17, [x16, #0x528]
    b7bc: 9114a210     	add	x16, x16, #0x528
    b7c0: d61f0220     	br	x17
    b7c4: d503201f     	nop

000000000000b7c8 <_ZN7android8hardware14secure_element4V1_214ISecureElement17registerAsServiceERKNSt3__112basic_stringIcNS4_11char_traitsIcEENS4_9allocatorIcEEEE@plt>:
    b7c8: d503245f     	bti	c
    b7cc: b0000010     	adrp	x16, 0xc000
    b7d0: f9429a11     	ldr	x17, [x16, #0x530]
    b7d4: 9114c210     	add	x16, x16, #0x530
    b7d8: d61f0220     	br	x17
    b7dc: d503201f     	nop

000000000000b7e0 <_ZdlPv@plt>:
    b7e0: d503245f     	bti	c
    b7e4: b0000010     	adrp	x16, 0xc000
    b7e8: f9429e11     	ldr	x17, [x16, #0x538]
    b7ec: 9114e210     	add	x16, x16, #0x538
    b7f0: d61f0220     	br	x17
    b7f4: d503201f     	nop

000000000000b7f8 <_ZNK7android7RefBase9decStrongEPKv@plt>:
    b7f8: d503245f     	bti	c
    b7fc: b0000010     	adrp	x16, 0xc000
    b800: f942a211     	ldr	x17, [x16, #0x540]
    b804: 91150210     	add	x16, x16, #0x540
    b808: d61f0220     	br	x17
    b80c: d503201f     	nop

000000000000b810 <pthread_attr_init@plt>:
    b810: d503245f     	bti	c
    b814: b0000010     	adrp	x16, 0xc000
    b818: f942a611     	ldr	x17, [x16, #0x548]
    b81c: 91152210     	add	x16, x16, #0x548
    b820: d61f0220     	br	x17
    b824: d503201f     	nop

000000000000b828 <pthread_attr_setdetachstate@plt>:
    b828: d503245f     	bti	c
    b82c: b0000010     	adrp	x16, 0xc000
    b830: f942aa11     	ldr	x17, [x16, #0x550]
    b834: 91154210     	add	x16, x16, #0x550
    b838: d61f0220     	br	x17
    b83c: d503201f     	nop

000000000000b840 <pthread_create@plt>:
    b840: d503245f     	bti	c
    b844: b0000010     	adrp	x16, 0xc000
    b848: f942ae11     	ldr	x17, [x16, #0x558]
    b84c: 91156210     	add	x16, x16, #0x558
    b850: d61f0220     	br	x17
    b854: d503201f     	nop

000000000000b858 <pthread_attr_destroy@plt>:
    b858: d503245f     	bti	c
    b85c: b0000010     	adrp	x16, 0xc000
    b860: f942b211     	ldr	x17, [x16, #0x560]
    b864: 91158210     	add	x16, x16, #0x560
    b868: d61f0220     	br	x17
    b86c: d503201f     	nop

000000000000b870 <_ZN7android8hardware17joinRpcThreadpoolEv@plt>:
    b870: d503245f     	bti	c
    b874: b0000010     	adrp	x16, 0xc000
    b878: f942b611     	ldr	x17, [x16, #0x568]
    b87c: 9115a210     	add	x16, x16, #0x568
    b880: d61f0220     	br	x17
    b884: d503201f     	nop

000000000000b888 <__android_log_assert@plt>:
    b888: d503245f     	bti	c
    b88c: b0000010     	adrp	x16, 0xc000
    b890: f942ba11     	ldr	x17, [x16, #0x570]
    b894: 9115c210     	add	x16, x16, #0x570
    b898: d61f0220     	br	x17
    b89c: d503201f     	nop

000000000000b8a0 <__cfi_slowpath@plt>:
    b8a0: d503245f     	bti	c
    b8a4: b0000010     	adrp	x16, 0xc000
    b8a8: f942be11     	ldr	x17, [x16, #0x578]
    b8ac: 9115e210     	add	x16, x16, #0x578
    b8b0: d61f0220     	br	x17
    b8b4: d503201f     	nop

000000000000b8b8 <__stack_chk_fail@plt>:
    b8b8: d503245f     	bti	c
    b8bc: b0000010     	adrp	x16, 0xc000
    b8c0: f942c211     	ldr	x17, [x16, #0x580]
    b8c4: 91160210     	add	x16, x16, #0x580
    b8c8: d61f0220     	br	x17
    b8cc: d503201f     	nop

000000000000b8d0 <__cxa_atexit@plt>:
    b8d0: d503245f     	bti	c
    b8d4: b0000010     	adrp	x16, 0xc000
    b8d8: f942c611     	ldr	x17, [x16, #0x588]
    b8dc: 91162210     	add	x16, x16, #0x588
    b8e0: d61f0220     	br	x17
    b8e4: d503201f     	nop

000000000000b8e8 <_Znam@plt>:
    b8e8: d503245f     	bti	c
    b8ec: b0000010     	adrp	x16, 0xc000
    b8f0: f942ca11     	ldr	x17, [x16, #0x590]
    b8f4: 91164210     	add	x16, x16, #0x590
    b8f8: d61f0220     	br	x17
    b8fc: d503201f     	nop

000000000000b900 <_ZN7android14sp_report_raceEv@plt>:
    b900: d503245f     	bti	c
    b904: b0000010     	adrp	x16, 0xc000
    b908: f942ce11     	ldr	x17, [x16, #0x598]
    b90c: 91166210     	add	x16, x16, #0x598
    b910: d61f0220     	br	x17
    b914: d503201f     	nop

000000000000b918 <_ZN7android8hardware7details13return_statusaSEOS2_@plt>:
    b918: d503245f     	bti	c
    b91c: b0000010     	adrp	x16, 0xc000
    b920: f942d211     	ldr	x17, [x16, #0x5a0]
    b924: 91168210     	add	x16, x16, #0x5a0
    b928: d61f0220     	br	x17
    b92c: d503201f     	nop

000000000000b930 <_ZN7android8hardware7details13return_statusD2Ev@plt>:
    b930: d503245f     	bti	c
    b934: b0000010     	adrp	x16, 0xc000
    b938: f942d611     	ldr	x17, [x16, #0x5a8]
    b93c: 9116a210     	add	x16, x16, #0x5a8
    b940: d61f0220     	br	x17
    b944: d503201f     	nop

000000000000b948 <_Z8ese_initv@plt>:
    b948: d503245f     	bti	c
    b94c: b0000010     	adrp	x16, 0xc000
    b950: f942da11     	ldr	x17, [x16, #0x5b0]
    b954: 9116c210     	add	x16, x16, #0x5b0
    b958: d61f0220     	br	x17
    b95c: d503201f     	nop

000000000000b960 <memset@plt>:
    b960: d503245f     	bti	c
    b964: b0000010     	adrp	x16, 0xc000
    b968: f942de11     	ldr	x17, [x16, #0x5b8]
    b96c: 9116e210     	add	x16, x16, #0x5b8
    b970: d61f0220     	br	x17
    b974: d503201f     	nop

000000000000b978 <_Z13gpqese_getATRPhPj@plt>:
    b978: d503245f     	bti	c
    b97c: b0000010     	adrp	x16, 0xc000
    b980: f942e211     	ldr	x17, [x16, #0x5c0]
    b984: 91170210     	add	x16, x16, #0x5c0
    b988: d61f0220     	br	x17
    b98c: d503201f     	nop

000000000000b990 <_ZdaPv@plt>:
    b990: d503245f     	bti	c
    b994: b0000010     	adrp	x16, 0xc000
    b998: f942e611     	ldr	x17, [x16, #0x5c8]
    b99c: 91172210     	add	x16, x16, #0x5c8
    b9a0: d61f0220     	br	x17
    b9a4: d503201f     	nop

000000000000b9a8 <_Z7memscpyPvmPKvm@plt>:
    b9a8: d503245f     	bti	c
    b9ac: b0000010     	adrp	x16, 0xc000
    b9b0: f942ea11     	ldr	x17, [x16, #0x5d0]
    b9b4: 91174210     	add	x16, x16, #0x5d0
    b9b8: d61f0220     	br	x17
    b9bc: d503201f     	nop

000000000000b9c0 <_Z11gpqese_openv@plt>:
    b9c0: d503245f     	bti	c
    b9c4: b0000010     	adrp	x16, 0xc000
    b9c8: f942ee11     	ldr	x17, [x16, #0x5d8]
    b9cc: 91176210     	add	x16, x16, #0x5d8
    b9d0: d61f0220     	br	x17
    b9d4: d503201f     	nop

000000000000b9d8 <_ZNSt3__15mutex4lockEv@plt>:
    b9d8: d503245f     	bti	c
    b9dc: b0000010     	adrp	x16, 0xc000
    b9e0: f942f211     	ldr	x17, [x16, #0x5e0]
    b9e4: 91178210     	add	x16, x16, #0x5e0
    b9e8: d61f0220     	br	x17
    b9ec: d503201f     	nop

000000000000b9f0 <memcpy@plt>:
    b9f0: d503245f     	bti	c
    b9f4: b0000010     	adrp	x16, 0xc000
    b9f8: f942f611     	ldr	x17, [x16, #0x5e8]
    b9fc: 9117a210     	add	x16, x16, #0x5e8
    ba00: d61f0220     	br	x17
    ba04: d503201f     	nop

000000000000ba08 <__memcpy_chk@plt>:
    ba08: d503245f     	bti	c
    ba0c: b0000010     	adrp	x16, 0xc000
    ba10: f942fa11     	ldr	x17, [x16, #0x5f0]
    ba14: 9117c210     	add	x16, x16, #0x5f0
    ba18: d61f0220     	br	x17
    ba1c: d503201f     	nop

000000000000ba20 <_ZNSt3__15mutex6unlockEv@plt>:
    ba20: d503245f     	bti	c
    ba24: b0000010     	adrp	x16, 0xc000
    ba28: f942fe11     	ldr	x17, [x16, #0x5f8]
    ba2c: 9117e210     	add	x16, x16, #0x5f8
    ba30: d61f0220     	br	x17
    ba34: d503201f     	nop

000000000000ba38 <_Z12transmitApduRKN7android8hardware8hidl_vecIhEEbjPhPi@plt>:
    ba38: d503245f     	bti	c
    ba3c: b0000010     	adrp	x16, 0xc000
    ba40: f9430211     	ldr	x17, [x16, #0x600]
    ba44: 91180210     	add	x16, x16, #0x600
    ba48: d61f0220     	br	x17
    ba4c: d503201f     	nop

000000000000ba50 <_Z20ecc_sign_pubkey_cplcP17qpay_ecc_pubkey_tPc@plt>:
    ba50: d503245f     	bti	c
    ba54: b0000010     	adrp	x16, 0xc000
    ba58: f9430611     	ldr	x17, [x16, #0x608]
    ba5c: 91182210     	add	x16, x16, #0x608
    ba60: d61f0220     	br	x17
    ba64: d503201f     	nop

000000000000ba68 <__strlen_chk@plt>:
    ba68: d503245f     	bti	c
    ba6c: b0000010     	adrp	x16, 0xc000
    ba70: f9430a11     	ldr	x17, [x16, #0x610]
    ba74: 91184210     	add	x16, x16, #0x610
    ba78: d61f0220     	br	x17
    ba7c: d503201f     	nop

000000000000ba80 <_ZN7android8hardware7details14logAlwaysFatalEPKc@plt>:
    ba80: d503245f     	bti	c
    ba84: b0000010     	adrp	x16, 0xc000
    ba88: f9430e11     	ldr	x17, [x16, #0x618]
    ba8c: 91186210     	add	x16, x16, #0x618
    ba90: d61f0220     	br	x17
    ba94: d503201f     	nop

000000000000ba98 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi@plt>:
    ba98: d503245f     	bti	c
    ba9c: b0000010     	adrp	x16, 0xc000
    baa0: f9431211     	ldr	x17, [x16, #0x620]
    baa4: 91188210     	add	x16, x16, #0x620
    baa8: d61f0220     	br	x17
    baac: d503201f     	nop

000000000000bab0 <__cxa_guard_acquire@plt>:
    bab0: d503245f     	bti	c
    bab4: b0000010     	adrp	x16, 0xc000
    bab8: f9431611     	ldr	x17, [x16, #0x628]
    babc: 9118a210     	add	x16, x16, #0x628
    bac0: d61f0220     	br	x17
    bac4: d503201f     	nop

000000000000bac8 <__cxa_guard_release@plt>:
    bac8: d503245f     	bti	c
    bacc: b0000010     	adrp	x16, 0xc000
    bad0: f9431a11     	ldr	x17, [x16, #0x630]
    bad4: 9118c210     	add	x16, x16, #0x630
    bad8: d61f0220     	br	x17
    badc: d503201f     	nop

000000000000bae0 <_Z11openChannelRKN7android8hardware8hidl_vecIhEEhPiPhS5_b@plt>:
    bae0: d503245f     	bti	c
    bae4: b0000010     	adrp	x16, 0xc000
    bae8: f9431e11     	ldr	x17, [x16, #0x638]
    baec: 9118e210     	add	x16, x16, #0x638
    baf0: d61f0220     	br	x17
    baf4: d503201f     	nop

000000000000baf8 <_Z14closeGPChannelh@plt>:
    baf8: d503245f     	bti	c
    bafc: b0000010     	adrp	x16, 0xc000
    bb00: f9432211     	ldr	x17, [x16, #0x640]
    bb04: 91190210     	add	x16, x16, #0x640
    bb08: d61f0220     	br	x17
    bb0c: d503201f     	nop

000000000000bb10 <memcmp@plt>:
    bb10: d503245f     	bti	c
    bb14: b0000010     	adrp	x16, 0xc000
    bb18: f9432611     	ldr	x17, [x16, #0x648]
    bb1c: 91192210     	add	x16, x16, #0x648
    bb20: d61f0220     	br	x17
    bb24: d503201f     	nop

000000000000bb28 <_Z24do_cold_reset_protectionb@plt>:
    bb28: d503245f     	bti	c
    bb2c: b0000010     	adrp	x16, 0xc000
    bb30: f9432a11     	ldr	x17, [x16, #0x650]
    bb34: 91194210     	add	x16, x16, #0x650
    bb38: d61f0220     	br	x17
    bb3c: d503201f     	nop

000000000000bb40 <_Z14updateOSUState10OsuState_t@plt>:
    bb40: d503245f     	bti	c
    bb44: b0000010     	adrp	x16, 0xc000
    bb48: f9432e11     	ldr	x17, [x16, #0x658]
    bb4c: 91196210     	add	x16, x16, #0x658
    bb50: d61f0220     	br	x17
    bb54: d503201f     	nop

000000000000bb58 <_Z15resetJcopUpdatev@plt>:
    bb58: d503245f     	bti	c
    bb5c: b0000010     	adrp	x16, 0xc000
    bb60: f9433211     	ldr	x17, [x16, #0x660]
    bb64: 91198210     	add	x16, x16, #0x660
    bb68: d61f0220     	br	x17
    bb6c: d503201f     	nop

000000000000bb70 <_ZN7android8hardware11hidl_stringC1EPKc@plt>:
    bb70: d503245f     	bti	c
    bb74: b0000010     	adrp	x16, 0xc000
    bb78: f9433611     	ldr	x17, [x16, #0x668]
    bb7c: 9119a210     	add	x16, x16, #0x668
    bb80: d61f0220     	br	x17
    bb84: d503201f     	nop

000000000000bb88 <_ZN7android8hardware11hidl_stringD1Ev@plt>:
    bb88: d503245f     	bti	c
    bb8c: b0000010     	adrp	x16, 0xc000
    bb90: f9433a11     	ldr	x17, [x16, #0x670]
    bb94: 9119c210     	add	x16, x16, #0x670
    bb98: d61f0220     	br	x17
    bb9c: d503201f     	nop

000000000000bba0 <_Z16isJcopUpdateModev@plt>:
    bba0: d503245f     	bti	c
    bba4: b0000010     	adrp	x16, 0xc000
    bba8: f9433e11     	ldr	x17, [x16, #0x678]
    bbac: 9119e210     	add	x16, x16, #0x678
    bbb0: d61f0220     	br	x17
    bbb4: d503201f     	nop

000000000000bbb8 <_Z12gpqese_closej@plt>:
    bbb8: d503245f     	bti	c
    bbbc: b0000010     	adrp	x16, 0xc000
    bbc0: f9434211     	ldr	x17, [x16, #0x680]
    bbc4: 911a0210     	add	x16, x16, #0x680
    bbc8: d61f0220     	br	x17
    bbcc: d503201f     	nop

000000000000bbd0 <_ZN7android7RefBaseD2Ev@plt>:
    bbd0: d503245f     	bti	c
    bbd4: b0000010     	adrp	x16, 0xc000
    bbd8: f9434611     	ldr	x17, [x16, #0x688]
    bbdc: 911a2210     	add	x16, x16, #0x688
    bbe0: d61f0220     	br	x17
    bbe4: d503201f     	nop

000000000000bbe8 <_Z25prepare_and_do_transceivePKhiPhibPi@plt>:
    bbe8: d503245f     	bti	c
    bbec: b0000010     	adrp	x16, 0xc000
    bbf0: f9434a11     	ldr	x17, [x16, #0x690]
    bbf4: 911a4210     	add	x16, x16, #0x690
    bbf8: d61f0220     	br	x17
    bbfc: d503201f     	nop

000000000000bc00 <_Z11JCDNLD_InitP8IChannel@plt>:
    bc00: d503245f     	bti	c
    bc04: b0000010     	adrp	x16, 0xc000
    bc08: f9434e11     	ldr	x17, [x16, #0x698]
    bc0c: 911a6210     	add	x16, x16, #0x698
    bc10: d61f0220     	br	x17
    bc14: d503201f     	nop

000000000000bc18 <_Z20JCDNLD_StartDownloadv@plt>:
    bc18: d503245f     	bti	c
    bc1c: b0000010     	adrp	x16, 0xc000
    bc20: f9435211     	ldr	x17, [x16, #0x6a0]
    bc24: 911a8210     	add	x16, x16, #0x6a0
    bc28: d61f0220     	br	x17
    bc2c: d503201f     	nop

000000000000bc30 <_Z13JCDNLD_DeInitv@plt>:
    bc30: d503245f     	bti	c
    bc34: b0000010     	adrp	x16, 0xc000
    bc38: f9435611     	ldr	x17, [x16, #0x6a8]
    bc3c: 911aa210     	add	x16, x16, #0x6a8
    bc40: d61f0220     	br	x17
    bc44: d503201f     	nop

000000000000bc48 <_Z9ese_closev@plt>:
    bc48: d503245f     	bti	c
    bc4c: b0000010     	adrp	x16, 0xc000
    bc50: f9435a11     	ldr	x17, [x16, #0x6b0]
    bc54: 911ac210     	add	x16, x16, #0x6b0
    bc58: d61f0220     	br	x17
    bc5c: d503201f     	nop

000000000000bc60 <performLSDownload@plt>:
    bc60: d503245f     	bti	c
    bc64: b0000010     	adrp	x16, 0xc000
    bc68: f9435e11     	ldr	x17, [x16, #0x6b8]
    bc6c: 911ae210     	add	x16, x16, #0x6b8
    bc70: d61f0220     	br	x17
    bc74: d503201f     	nop

000000000000bc78 <_Z8ese_openv@plt>:
    bc78: d503245f     	bti	c
    bc7c: b0000010     	adrp	x16, 0xc000
    bc80: f9436211     	ldr	x17, [x16, #0x6c0]
    bc84: 911b0210     	add	x16, x16, #0x6c0
    bc88: d61f0220     	br	x17
    bc8c: d503201f     	nop


<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/lib64/android.hardware.secure_element@1.0-impl.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000006000 <.text>:
    6000: d503245f     	bti	c
    6004: d0000020     	adrp	x0, 0xc000
    6008: 91000000     	add	x0, x0, #0x0
    600c: 140015b5     	b	0xb6e0 <__cxa_finalize@plt>
    6010: d503245f     	bti	c
    6014: d65f03c0     	ret
    6018: d503245f     	bti	c
    601c: 17fffffd     	b	0x6010 <.text+0x10>

0000000000006020 <__ubsan_handle_type_mismatch_minimal>:
    6020: d503233f     	paciasp
    6024: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6028: d50320ff     	xpaclri
    602c: aa1e03e0     	mov	x0, x30
    6030: 9400000f     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6034: 36000160     	tbz	w0, #0x0, 0x6060 <__ubsan_handle_type_mismatch_minimal+0x40>
    6038: b0fffff3     	adrp	x19, 0x3000
    603c: 9136ce73     	add	x19, x19, #0xdb3
    6040: aa1303e0     	mov	x0, x19
    6044: 940015ab     	bl	0xb6f0 <strlen@plt>
    6048: aa0003e2     	mov	x2, x0
    604c: 52800040     	mov	w0, #0x2                // =2
    6050: aa1303e1     	mov	x1, x19
    6054: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6058: d50323bf     	autiasp
    605c: 140015a9     	b	0xb700 <write@plt>
    6060: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6064: d50323bf     	autiasp
    6068: d65f03c0     	ret
    606c: d503233f     	paciasp
    6070: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6074: b4000620     	cbz	x0, 0x6138 <__ubsan_handle_type_mismatch_minimal+0x118>
    6078: f000002a     	adrp	x10, 0xd000
    607c: b9473949     	ldr	w9, [x10, #0x738]
    6080: 7100513f     	cmp	w9, #0x14
    6084: 540000c9     	b.ls	0x609c <__ubsan_handle_type_mismatch_minimal+0x7c>
    6088: 2a1f03e8     	mov	w8, wzr
    608c: 2a0803e0     	mov	w0, w8
    6090: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6094: d50323bf     	autiasp
    6098: d65f03c0     	ret
    609c: f000002b     	adrp	x11, 0xd000
    60a0: f000002c     	adrp	x12, 0xd000
    60a4: 911ce16b     	add	x11, x11, #0x738
    60a8: 911d018c     	add	x12, x12, #0x740
    60ac: 34000189     	cbz	w9, 0x60dc <__ubsan_handle_type_mismatch_minimal+0xbc>
    60b0: 7100513f     	cmp	w9, #0x14
    60b4: 54000140     	b.eq	0x60dc <__ubsan_handle_type_mismatch_minimal+0xbc>
    60b8: 2a0903e8     	mov	w8, w9
    60bc: aa0c03ed     	mov	x13, x12
    60c0: f94001ae     	ldr	x14, [x13]
    60c4: b40001ce     	cbz	x14, 0x60fc <__ubsan_handle_type_mismatch_minimal+0xdc>
    60c8: eb0001df     	cmp	x14, x0
    60cc: 54000360     	b.eq	0x6138 <__ubsan_handle_type_mismatch_minimal+0x118>
    60d0: f1000508     	subs	x8, x8, #0x1
    60d4: 910021ad     	add	x13, x13, #0x8
    60d8: 54ffff41     	b.ne	0x60c0 <__ubsan_handle_type_mismatch_minimal+0xa0>
    60dc: 11000528     	add	w8, w9, #0x1
    60e0: 885ffd6d     	ldaxr	w13, [x11]
    60e4: 6b0901bf     	cmp	w13, w9
    60e8: 54000081     	b.ne	0x60f8 <__ubsan_handle_type_mismatch_minimal+0xd8>
    60ec: 880dfd68     	stlxr	w13, w8, [x11]
    60f0: 35ffff8d     	cbnz	w13, 0x60e0 <__ubsan_handle_type_mismatch_minimal+0xc0>
    60f4: 14000007     	b	0x6110 <__ubsan_handle_type_mismatch_minimal+0xf0>
    60f8: d5033f5f     	clrex
    60fc: b9473949     	ldr	w9, [x10, #0x738]
    6100: 2a1f03e8     	mov	w8, wzr
    6104: 7100553f     	cmp	w9, #0x15
    6108: 54fffd23     	b.lo	0x60ac <__ubsan_handle_type_mismatch_minimal+0x8c>
    610c: 17ffffe0     	b	0x608c <__ubsan_handle_type_mismatch_minimal+0x6c>
    6110: 7100513f     	cmp	w9, #0x14
    6114: 540001c1     	b.ne	0x614c <__ubsan_handle_type_mismatch_minimal+0x12c>
    6118: b0fffff3     	adrp	x19, 0x3000
    611c: 910f4673     	add	x19, x19, #0x3d1
    6120: aa1303e0     	mov	x0, x19
    6124: 94001573     	bl	0xb6f0 <strlen@plt>
    6128: aa0003e2     	mov	x2, x0
    612c: 52800040     	mov	w0, #0x2                // =2
    6130: aa1303e1     	mov	x1, x19
    6134: 94001573     	bl	0xb700 <write@plt>
    6138: 2a1f03e8     	mov	w8, wzr
    613c: 2a0803e0     	mov	w0, w8
    6140: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6144: d50323bf     	autiasp
    6148: d65f03c0     	ret
    614c: 8b294d68     	add	x8, x11, w9, uxtw #3
    6150: f9000500     	str	x0, [x8, #0x8]
    6154: 52800028     	mov	w8, #0x1                // =1
    6158: 2a0803e0     	mov	w0, w8
    615c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6160: d50323bf     	autiasp
    6164: d65f03c0     	ret
    6168: d503233f     	paciasp
    616c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6170: aa0003f3     	mov	x19, x0
    6174: 9400155f     	bl	0xb6f0 <strlen@plt>
    6178: aa0003e2     	mov	x2, x0
    617c: 52800040     	mov	w0, #0x2                // =2
    6180: aa1303e1     	mov	x1, x19
    6184: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6188: d50323bf     	autiasp
    618c: 1400155d     	b	0xb700 <write@plt>

0000000000006190 <__ubsan_handle_type_mismatch_minimal_abort>:
    6190: d503233f     	paciasp
    6194: f81f0ffe     	str	x30, [sp, #-0x10]!
    6198: b0ffffe0     	adrp	x0, 0x3000
    619c: 9136cc00     	add	x0, x0, #0xdb3
    61a0: 97fffff2     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    61a4: b0ffffe0     	adrp	x0, 0x3000
    61a8: 910e9000     	add	x0, x0, #0x3a4
    61ac: 94000001     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>
    61b0: d503233f     	paciasp
    61b4: f81f0ffe     	str	x30, [sp, #-0x10]!
    61b8: d0000028     	adrp	x8, 0xc000
    61bc: f9426108     	ldr	x8, [x8, #0x4c0]
    61c0: b4000048     	cbz	x8, 0x61c8 <__ubsan_handle_type_mismatch_minimal_abort+0x38>
    61c4: 94001553     	bl	0xb710 <android_set_abort_message@plt>
    61c8: 94001556     	bl	0xb720 <abort@plt>

00000000000061cc <__ubsan_handle_alignment_assumption_minimal>:
    61cc: d503233f     	paciasp
    61d0: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    61d4: d50320ff     	xpaclri
    61d8: aa1e03e0     	mov	x0, x30
    61dc: 97ffffa4     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    61e0: 36000160     	tbz	w0, #0x0, 0x620c <__ubsan_handle_alignment_assumption_minimal+0x40>
    61e4: b0fffff3     	adrp	x19, 0x3000
    61e8: 912c9273     	add	x19, x19, #0xb24
    61ec: aa1303e0     	mov	x0, x19
    61f0: 94001540     	bl	0xb6f0 <strlen@plt>
    61f4: aa0003e2     	mov	x2, x0
    61f8: 52800040     	mov	w0, #0x2                // =2
    61fc: aa1303e1     	mov	x1, x19
    6200: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6204: d50323bf     	autiasp
    6208: 1400153e     	b	0xb700 <write@plt>
    620c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6210: d50323bf     	autiasp
    6214: d65f03c0     	ret

0000000000006218 <__ubsan_handle_alignment_assumption_minimal_abort>:
    6218: d503233f     	paciasp
    621c: f81f0ffe     	str	x30, [sp, #-0x10]!
    6220: b0ffffe0     	adrp	x0, 0x3000
    6224: 912c9000     	add	x0, x0, #0xb24
    6228: 97ffffd0     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    622c: b0ffffe0     	adrp	x0, 0x3000
    6230: 9120dc00     	add	x0, x0, #0x837
    6234: 97ffffdf     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006238 <__ubsan_handle_add_overflow_minimal>:
    6238: d503233f     	paciasp
    623c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6240: d50320ff     	xpaclri
    6244: aa1e03e0     	mov	x0, x30
    6248: 97ffff89     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    624c: 36000160     	tbz	w0, #0x0, 0x6278 <__ubsan_handle_add_overflow_minimal+0x40>
    6250: b0fffff3     	adrp	x19, 0x3000
    6254: 91189a73     	add	x19, x19, #0x626
    6258: aa1303e0     	mov	x0, x19
    625c: 94001525     	bl	0xb6f0 <strlen@plt>
    6260: aa0003e2     	mov	x2, x0
    6264: 52800040     	mov	w0, #0x2                // =2
    6268: aa1303e1     	mov	x1, x19
    626c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6270: d50323bf     	autiasp
    6274: 14001523     	b	0xb700 <write@plt>
    6278: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    627c: d50323bf     	autiasp
    6280: d65f03c0     	ret

0000000000006284 <__ubsan_handle_add_overflow_minimal_abort>:
    6284: d503233f     	paciasp
    6288: f81f0ffe     	str	x30, [sp, #-0x10]!
    628c: b0ffffe0     	adrp	x0, 0x3000
    6290: 91189800     	add	x0, x0, #0x626
    6294: 97ffffb5     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6298: b0ffffe0     	adrp	x0, 0x3000
    629c: 9107f000     	add	x0, x0, #0x1fc
    62a0: 97ffffc4     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000062a4 <__ubsan_handle_sub_overflow_minimal>:
    62a4: d503233f     	paciasp
    62a8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    62ac: d50320ff     	xpaclri
    62b0: aa1e03e0     	mov	x0, x30
    62b4: 97ffff6e     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    62b8: 36000160     	tbz	w0, #0x0, 0x62e4 <__ubsan_handle_sub_overflow_minimal+0x40>
    62bc: b0fffff3     	adrp	x19, 0x3000
    62c0: 9117e673     	add	x19, x19, #0x5f9
    62c4: aa1303e0     	mov	x0, x19
    62c8: 9400150a     	bl	0xb6f0 <strlen@plt>
    62cc: aa0003e2     	mov	x2, x0
    62d0: 52800040     	mov	w0, #0x2                // =2
    62d4: aa1303e1     	mov	x1, x19
    62d8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    62dc: d50323bf     	autiasp
    62e0: 14001508     	b	0xb700 <write@plt>
    62e4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    62e8: d50323bf     	autiasp
    62ec: d65f03c0     	ret

00000000000062f0 <__ubsan_handle_sub_overflow_minimal_abort>:
    62f0: d503233f     	paciasp
    62f4: f81f0ffe     	str	x30, [sp, #-0x10]!
    62f8: b0ffffe0     	adrp	x0, 0x3000
    62fc: 9117e400     	add	x0, x0, #0x5f9
    6300: 97ffff9a     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6304: b0ffffe0     	adrp	x0, 0x3000
    6308: 912f2c00     	add	x0, x0, #0xbcb
    630c: 97ffffa9     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006310 <__ubsan_handle_mul_overflow_minimal>:
    6310: d503233f     	paciasp
    6314: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6318: d50320ff     	xpaclri
    631c: aa1e03e0     	mov	x0, x30
    6320: 97ffff53     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6324: 36000160     	tbz	w0, #0x0, 0x6350 <__ubsan_handle_mul_overflow_minimal+0x40>
    6328: b0fffff3     	adrp	x19, 0x3000
    632c: 91336273     	add	x19, x19, #0xcd8
    6330: aa1303e0     	mov	x0, x19
    6334: 940014ef     	bl	0xb6f0 <strlen@plt>
    6338: aa0003e2     	mov	x2, x0
    633c: 52800040     	mov	w0, #0x2                // =2
    6340: aa1303e1     	mov	x1, x19
    6344: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6348: d50323bf     	autiasp
    634c: 140014ed     	b	0xb700 <write@plt>
    6350: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6354: d50323bf     	autiasp
    6358: d65f03c0     	ret

000000000000635c <__ubsan_handle_mul_overflow_minimal_abort>:
    635c: d503233f     	paciasp
    6360: f81f0ffe     	str	x30, [sp, #-0x10]!
    6364: b0ffffe0     	adrp	x0, 0x3000
    6368: 91336000     	add	x0, x0, #0xcd8
    636c: 97ffff7f     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6370: b0ffffe0     	adrp	x0, 0x3000
    6374: 910c1800     	add	x0, x0, #0x306
    6378: 97ffff8e     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000637c <__ubsan_handle_negate_overflow_minimal>:
    637c: d503233f     	paciasp
    6380: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6384: d50320ff     	xpaclri
    6388: aa1e03e0     	mov	x0, x30
    638c: 97ffff38     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6390: 36000160     	tbz	w0, #0x0, 0x63bc <__ubsan_handle_negate_overflow_minimal+0x40>
    6394: b0fffff3     	adrp	x19, 0x3000
    6398: 912f7e73     	add	x19, x19, #0xbdf
    639c: aa1303e0     	mov	x0, x19
    63a0: 940014d4     	bl	0xb6f0 <strlen@plt>
    63a4: aa0003e2     	mov	x2, x0
    63a8: 52800040     	mov	w0, #0x2                // =2
    63ac: aa1303e1     	mov	x1, x19
    63b0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    63b4: d50323bf     	autiasp
    63b8: 140014d2     	b	0xb700 <write@plt>
    63bc: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    63c0: d50323bf     	autiasp
    63c4: d65f03c0     	ret

00000000000063c8 <__ubsan_handle_negate_overflow_minimal_abort>:
    63c8: d503233f     	paciasp
    63cc: f81f0ffe     	str	x30, [sp, #-0x10]!
    63d0: b0ffffe0     	adrp	x0, 0x3000
    63d4: 912f7c00     	add	x0, x0, #0xbdf
    63d8: 97ffff64     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    63dc: b0ffffe0     	adrp	x0, 0x3000
    63e0: 91214c00     	add	x0, x0, #0x853
    63e4: 97ffff73     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000063e8 <__ubsan_handle_divrem_overflow_minimal>:
    63e8: d503233f     	paciasp
    63ec: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    63f0: d50320ff     	xpaclri
    63f4: aa1e03e0     	mov	x0, x30
    63f8: 97ffff1d     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    63fc: 36000160     	tbz	w0, #0x0, 0x6428 <__ubsan_handle_divrem_overflow_minimal+0x40>
    6400: b0fffff3     	adrp	x19, 0x3000
    6404: 91232673     	add	x19, x19, #0x8c9
    6408: aa1303e0     	mov	x0, x19
    640c: 940014b9     	bl	0xb6f0 <strlen@plt>
    6410: aa0003e2     	mov	x2, x0
    6414: 52800040     	mov	w0, #0x2                // =2
    6418: aa1303e1     	mov	x1, x19
    641c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6420: d50323bf     	autiasp
    6424: 140014b7     	b	0xb700 <write@plt>
    6428: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    642c: d50323bf     	autiasp
    6430: d65f03c0     	ret

0000000000006434 <__ubsan_handle_divrem_overflow_minimal_abort>:
    6434: d503233f     	paciasp
    6438: f81f0ffe     	str	x30, [sp, #-0x10]!
    643c: b0ffffe0     	adrp	x0, 0x3000
    6440: 91232400     	add	x0, x0, #0x8c9
    6444: 97ffff49     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6448: b0ffffe0     	adrp	x0, 0x3000
    644c: 913a0800     	add	x0, x0, #0xe82
    6450: 97ffff58     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006454 <__ubsan_handle_shift_out_of_bounds_minimal>:
    6454: d503233f     	paciasp
    6458: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    645c: d50320ff     	xpaclri
    6460: aa1e03e0     	mov	x0, x30
    6464: 97ffff02     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6468: 36000160     	tbz	w0, #0x0, 0x6494 <__ubsan_handle_shift_out_of_bounds_minimal+0x40>
    646c: b0fffff3     	adrp	x19, 0x3000
    6470: 913fee73     	add	x19, x19, #0xffb
    6474: aa1303e0     	mov	x0, x19
    6478: 9400149e     	bl	0xb6f0 <strlen@plt>
    647c: aa0003e2     	mov	x2, x0
    6480: 52800040     	mov	w0, #0x2                // =2
    6484: aa1303e1     	mov	x1, x19
    6488: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    648c: d50323bf     	autiasp
    6490: 1400149c     	b	0xb700 <write@plt>
    6494: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6498: d50323bf     	autiasp
    649c: d65f03c0     	ret

00000000000064a0 <__ubsan_handle_shift_out_of_bounds_minimal_abort>:
    64a0: d503233f     	paciasp
    64a4: f81f0ffe     	str	x30, [sp, #-0x10]!
    64a8: b0ffffe0     	adrp	x0, 0x3000
    64ac: 913fec00     	add	x0, x0, #0xffb
    64b0: 97ffff2e     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    64b4: b0ffffe0     	adrp	x0, 0x3000
    64b8: 91315000     	add	x0, x0, #0xc54
    64bc: 97ffff3d     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000064c0 <__ubsan_handle_out_of_bounds_minimal>:
    64c0: d503233f     	paciasp
    64c4: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    64c8: d50320ff     	xpaclri
    64cc: aa1e03e0     	mov	x0, x30
    64d0: 97fffee7     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    64d4: 36000160     	tbz	w0, #0x0, 0x6500 <__ubsan_handle_out_of_bounds_minimal+0x40>
    64d8: b0fffff3     	adrp	x19, 0x3000
    64dc: 91084273     	add	x19, x19, #0x210
    64e0: aa1303e0     	mov	x0, x19
    64e4: 94001483     	bl	0xb6f0 <strlen@plt>
    64e8: aa0003e2     	mov	x2, x0
    64ec: 52800040     	mov	w0, #0x2                // =2
    64f0: aa1303e1     	mov	x1, x19
    64f4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    64f8: d50323bf     	autiasp
    64fc: 14001481     	b	0xb700 <write@plt>
    6500: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6504: d50323bf     	autiasp
    6508: d65f03c0     	ret

000000000000650c <__ubsan_handle_out_of_bounds_minimal_abort>:
    650c: d503233f     	paciasp
    6510: f81f0ffe     	str	x30, [sp, #-0x10]!
    6514: b0ffffe0     	adrp	x0, 0x3000
    6518: 91084000     	add	x0, x0, #0x210
    651c: 97ffff13     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6520: b0ffffe0     	adrp	x0, 0x3000
    6524: 912fdc00     	add	x0, x0, #0xbf7
    6528: 97ffff22     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000652c <__ubsan_handle_builtin_unreachable_minimal>:
    652c: d503233f     	paciasp
    6530: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6534: d50320ff     	xpaclri
    6538: aa1e03e0     	mov	x0, x30
    653c: 97fffecc     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6540: 36000160     	tbz	w0, #0x0, 0x656c <__ubsan_handle_builtin_unreachable_minimal+0x40>
    6544: b0fffff3     	adrp	x19, 0x3000
    6548: 91238673     	add	x19, x19, #0x8e1
    654c: aa1303e0     	mov	x0, x19
    6550: 94001468     	bl	0xb6f0 <strlen@plt>
    6554: aa0003e2     	mov	x2, x0
    6558: 52800040     	mov	w0, #0x2                // =2
    655c: aa1303e1     	mov	x1, x19
    6560: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6564: d50323bf     	autiasp
    6568: 14001466     	b	0xb700 <write@plt>
    656c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6570: d50323bf     	autiasp
    6574: d65f03c0     	ret

0000000000006578 <__ubsan_handle_missing_return_minimal>:
    6578: d503233f     	paciasp
    657c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6580: d50320ff     	xpaclri
    6584: aa1e03e0     	mov	x0, x30
    6588: 97fffeb9     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    658c: 36000160     	tbz	w0, #0x0, 0x65b8 <__ubsan_handle_missing_return_minimal+0x40>
    6590: b0fffff3     	adrp	x19, 0x3000
    6594: 91124a73     	add	x19, x19, #0x492
    6598: aa1303e0     	mov	x0, x19
    659c: 94001455     	bl	0xb6f0 <strlen@plt>
    65a0: aa0003e2     	mov	x2, x0
    65a4: 52800040     	mov	w0, #0x2                // =2
    65a8: aa1303e1     	mov	x1, x19
    65ac: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    65b0: d50323bf     	autiasp
    65b4: 14001453     	b	0xb700 <write@plt>
    65b8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    65bc: d50323bf     	autiasp
    65c0: d65f03c0     	ret

00000000000065c4 <__ubsan_handle_vla_bound_not_positive_minimal>:
    65c4: d503233f     	paciasp
    65c8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    65cc: d50320ff     	xpaclri
    65d0: aa1e03e0     	mov	x0, x30
    65d4: 97fffea6     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    65d8: 36000160     	tbz	w0, #0x0, 0x6604 <__ubsan_handle_vla_bound_not_positive_minimal+0x40>
    65dc: b0fffff3     	adrp	x19, 0x3000
    65e0: 913a6673     	add	x19, x19, #0xe99
    65e4: aa1303e0     	mov	x0, x19
    65e8: 94001442     	bl	0xb6f0 <strlen@plt>
    65ec: aa0003e2     	mov	x2, x0
    65f0: 52800040     	mov	w0, #0x2                // =2
    65f4: aa1303e1     	mov	x1, x19
    65f8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    65fc: d50323bf     	autiasp
    6600: 14001440     	b	0xb700 <write@plt>
    6604: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6608: d50323bf     	autiasp
    660c: d65f03c0     	ret

0000000000006610 <__ubsan_handle_vla_bound_not_positive_minimal_abort>:
    6610: d503233f     	paciasp
    6614: f81f0ffe     	str	x30, [sp, #-0x10]!
    6618: b0ffffe0     	adrp	x0, 0x3000
    661c: 913a6400     	add	x0, x0, #0xe99
    6620: 97fffed2     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6624: b0ffffe0     	adrp	x0, 0x3000
    6628: 91160400     	add	x0, x0, #0x581
    662c: 97fffee1     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006630 <__ubsan_handle_float_cast_overflow_minimal>:
    6630: d503233f     	paciasp
    6634: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6638: d50320ff     	xpaclri
    663c: aa1e03e0     	mov	x0, x30
    6640: 97fffe8b     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6644: 36000160     	tbz	w0, #0x0, 0x6670 <__ubsan_handle_float_cast_overflow_minimal+0x40>
    6648: b0fffff3     	adrp	x19, 0x3000
    664c: 91255673     	add	x19, x19, #0x955
    6650: aa1303e0     	mov	x0, x19
    6654: 94001427     	bl	0xb6f0 <strlen@plt>
    6658: aa0003e2     	mov	x2, x0
    665c: 52800040     	mov	w0, #0x2                // =2
    6660: aa1303e1     	mov	x1, x19
    6664: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6668: d50323bf     	autiasp
    666c: 14001425     	b	0xb700 <write@plt>
    6670: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6674: d50323bf     	autiasp
    6678: d65f03c0     	ret

000000000000667c <__ubsan_handle_float_cast_overflow_minimal_abort>:
    667c: d503233f     	paciasp
    6680: f81f0ffe     	str	x30, [sp, #-0x10]!
    6684: b0ffffe0     	adrp	x0, 0x3000
    6688: 91255400     	add	x0, x0, #0x955
    668c: 97fffeb7     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6690: d0ffffe0     	adrp	x0, 0x4000
    6694: 91005c00     	add	x0, x0, #0x17
    6698: 97fffec6     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000669c <__ubsan_handle_load_invalid_value_minimal>:
    669c: d503233f     	paciasp
    66a0: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    66a4: d50320ff     	xpaclri
    66a8: aa1e03e0     	mov	x0, x30
    66ac: 97fffe70     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    66b0: 36000160     	tbz	w0, #0x0, 0x66dc <__ubsan_handle_load_invalid_value_minimal+0x40>
    66b4: b0fffff3     	adrp	x19, 0x3000
    66b8: 9121aa73     	add	x19, x19, #0x86a
    66bc: aa1303e0     	mov	x0, x19
    66c0: 9400140c     	bl	0xb6f0 <strlen@plt>
    66c4: aa0003e2     	mov	x2, x0
    66c8: 52800040     	mov	w0, #0x2                // =2
    66cc: aa1303e1     	mov	x1, x19
    66d0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    66d4: d50323bf     	autiasp
    66d8: 1400140a     	b	0xb700 <write@plt>
    66dc: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    66e0: d50323bf     	autiasp
    66e4: d65f03c0     	ret

00000000000066e8 <__ubsan_handle_load_invalid_value_minimal_abort>:
    66e8: d503233f     	paciasp
    66ec: f81f0ffe     	str	x30, [sp, #-0x10]!
    66f0: b0ffffe0     	adrp	x0, 0x3000
    66f4: 9121a800     	add	x0, x0, #0x86a
    66f8: 97fffe9c     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    66fc: b0ffffe0     	adrp	x0, 0x3000
    6700: 912a3800     	add	x0, x0, #0xa8e
    6704: 97fffeab     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006708 <__ubsan_handle_invalid_builtin_minimal>:
    6708: d503233f     	paciasp
    670c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6710: d50320ff     	xpaclri
    6714: aa1e03e0     	mov	x0, x30
    6718: 97fffe55     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    671c: 36000160     	tbz	w0, #0x0, 0x6748 <__ubsan_handle_invalid_builtin_minimal+0x40>
    6720: b0fffff3     	adrp	x19, 0x3000
    6724: 91303273     	add	x19, x19, #0xc0c
    6728: aa1303e0     	mov	x0, x19
    672c: 940013f1     	bl	0xb6f0 <strlen@plt>
    6730: aa0003e2     	mov	x2, x0
    6734: 52800040     	mov	w0, #0x2                // =2
    6738: aa1303e1     	mov	x1, x19
    673c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6740: d50323bf     	autiasp
    6744: 140013ef     	b	0xb700 <write@plt>
    6748: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    674c: d50323bf     	autiasp
    6750: d65f03c0     	ret

0000000000006754 <__ubsan_handle_invalid_builtin_minimal_abort>:
    6754: d503233f     	paciasp
    6758: f81f0ffe     	str	x30, [sp, #-0x10]!
    675c: b0ffffe0     	adrp	x0, 0x3000
    6760: 91303000     	add	x0, x0, #0xc0c
    6764: 97fffe81     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6768: b0ffffe0     	adrp	x0, 0x3000
    676c: 91089800     	add	x0, x0, #0x226
    6770: 97fffe90     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006774 <__ubsan_handle_invalid_objc_cast_minimal>:
    6774: d503233f     	paciasp
    6778: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    677c: d50320ff     	xpaclri
    6780: aa1e03e0     	mov	x0, x30
    6784: 97fffe3a     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6788: 36000160     	tbz	w0, #0x0, 0x67b4 <__ubsan_handle_invalid_objc_cast_minimal+0x40>
    678c: b0fffff3     	adrp	x19, 0x3000
    6790: 913ae273     	add	x19, x19, #0xeb8
    6794: aa1303e0     	mov	x0, x19
    6798: 940013d6     	bl	0xb6f0 <strlen@plt>
    679c: aa0003e2     	mov	x2, x0
    67a0: 52800040     	mov	w0, #0x2                // =2
    67a4: aa1303e1     	mov	x1, x19
    67a8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    67ac: d50323bf     	autiasp
    67b0: 140013d4     	b	0xb700 <write@plt>
    67b4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    67b8: d50323bf     	autiasp
    67bc: d65f03c0     	ret

00000000000067c0 <__ubsan_handle_invalid_objc_cast_minimal_abort>:
    67c0: d503233f     	paciasp
    67c4: f81f0ffe     	str	x30, [sp, #-0x10]!
    67c8: b0ffffe0     	adrp	x0, 0x3000
    67cc: 913ae000     	add	x0, x0, #0xeb8
    67d0: 97fffe66     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    67d4: b0ffffe0     	adrp	x0, 0x3000
    67d8: 911c9400     	add	x0, x0, #0x725
    67dc: 97fffe75     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000067e0 <__ubsan_handle_function_type_mismatch_minimal>:
    67e0: d503233f     	paciasp
    67e4: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    67e8: d50320ff     	xpaclri
    67ec: aa1e03e0     	mov	x0, x30
    67f0: 97fffe1f     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    67f4: 36000160     	tbz	w0, #0x0, 0x6820 <__ubsan_handle_function_type_mismatch_minimal+0x40>
    67f8: b0fffff3     	adrp	x19, 0x3000
    67fc: 9119ce73     	add	x19, x19, #0x673
    6800: aa1303e0     	mov	x0, x19
    6804: 940013bb     	bl	0xb6f0 <strlen@plt>
    6808: aa0003e2     	mov	x2, x0
    680c: 52800040     	mov	w0, #0x2                // =2
    6810: aa1303e1     	mov	x1, x19
    6814: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6818: d50323bf     	autiasp
    681c: 140013b9     	b	0xb700 <write@plt>
    6820: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6824: d50323bf     	autiasp
    6828: d65f03c0     	ret

000000000000682c <__ubsan_handle_function_type_mismatch_minimal_abort>:
    682c: d503233f     	paciasp
    6830: f81f0ffe     	str	x30, [sp, #-0x10]!
    6834: b0ffffe0     	adrp	x0, 0x3000
    6838: 9119cc00     	add	x0, x0, #0x673
    683c: 97fffe4b     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6840: b0ffffe0     	adrp	x0, 0x3000
    6844: 911a4800     	add	x0, x0, #0x692
    6848: 97fffe5a     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000684c <__ubsan_handle_implicit_conversion_minimal>:
    684c: d503233f     	paciasp
    6850: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6854: d50320ff     	xpaclri
    6858: aa1e03e0     	mov	x0, x30
    685c: 97fffe04     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6860: 36000160     	tbz	w0, #0x0, 0x688c <__ubsan_handle_implicit_conversion_minimal+0x40>
    6864: b0fffff3     	adrp	x19, 0x3000
    6868: 9108f673     	add	x19, x19, #0x23d
    686c: aa1303e0     	mov	x0, x19
    6870: 940013a0     	bl	0xb6f0 <strlen@plt>
    6874: aa0003e2     	mov	x2, x0
    6878: 52800040     	mov	w0, #0x2                // =2
    687c: aa1303e1     	mov	x1, x19
    6880: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6884: d50323bf     	autiasp
    6888: 1400139e     	b	0xb700 <write@plt>
    688c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6890: d50323bf     	autiasp
    6894: d65f03c0     	ret

0000000000006898 <__ubsan_handle_implicit_conversion_minimal_abort>:
    6898: d503233f     	paciasp
    689c: f81f0ffe     	str	x30, [sp, #-0x10]!
    68a0: b0ffffe0     	adrp	x0, 0x3000
    68a4: 9108f400     	add	x0, x0, #0x23d
    68a8: 97fffe30     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    68ac: b0ffffe0     	adrp	x0, 0x3000
    68b0: 9135b000     	add	x0, x0, #0xd6c
    68b4: 97fffe3f     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000068b8 <__ubsan_handle_nonnull_arg_minimal>:
    68b8: d503233f     	paciasp
    68bc: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    68c0: d50320ff     	xpaclri
    68c4: aa1e03e0     	mov	x0, x30
    68c8: 97fffde9     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    68cc: 36000160     	tbz	w0, #0x0, 0x68f8 <__ubsan_handle_nonnull_arg_minimal+0x40>
    68d0: b0fffff3     	adrp	x19, 0x3000
    68d4: 91285a73     	add	x19, x19, #0xa16
    68d8: aa1303e0     	mov	x0, x19
    68dc: 94001385     	bl	0xb6f0 <strlen@plt>
    68e0: aa0003e2     	mov	x2, x0
    68e4: 52800040     	mov	w0, #0x2                // =2
    68e8: aa1303e1     	mov	x1, x19
    68ec: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    68f0: d50323bf     	autiasp
    68f4: 14001383     	b	0xb700 <write@plt>
    68f8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    68fc: d50323bf     	autiasp
    6900: d65f03c0     	ret

0000000000006904 <__ubsan_handle_nonnull_arg_minimal_abort>:
    6904: d503233f     	paciasp
    6908: f81f0ffe     	str	x30, [sp, #-0x10]!
    690c: b0ffffe0     	adrp	x0, 0x3000
    6910: 91285800     	add	x0, x0, #0xa16
    6914: 97fffe15     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6918: b0ffffe0     	adrp	x0, 0x3000
    691c: 9113f800     	add	x0, x0, #0x4fe
    6920: 97fffe24     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006924 <__ubsan_handle_nonnull_return_minimal>:
    6924: d503233f     	paciasp
    6928: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    692c: d50320ff     	xpaclri
    6930: aa1e03e0     	mov	x0, x30
    6934: 97fffdce     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6938: 36000160     	tbz	w0, #0x0, 0x6964 <__ubsan_handle_nonnull_return_minimal+0x40>
    693c: b0fffff3     	adrp	x19, 0x3000
    6940: 9112a673     	add	x19, x19, #0x4a9
    6944: aa1303e0     	mov	x0, x19
    6948: 9400136a     	bl	0xb6f0 <strlen@plt>
    694c: aa0003e2     	mov	x2, x0
    6950: 52800040     	mov	w0, #0x2                // =2
    6954: aa1303e1     	mov	x1, x19
    6958: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    695c: d50323bf     	autiasp
    6960: 14001368     	b	0xb700 <write@plt>
    6964: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6968: d50323bf     	autiasp
    696c: d65f03c0     	ret

0000000000006970 <__ubsan_handle_nonnull_return_minimal_abort>:
    6970: d503233f     	paciasp
    6974: f81f0ffe     	str	x30, [sp, #-0x10]!
    6978: b0ffffe0     	adrp	x0, 0x3000
    697c: 9112a400     	add	x0, x0, #0x4a9
    6980: 97fffdfa     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6984: b0ffffe0     	adrp	x0, 0x3000
    6988: 91309000     	add	x0, x0, #0xc24
    698c: 97fffe09     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006990 <__ubsan_handle_nullability_arg_minimal>:
    6990: d503233f     	paciasp
    6994: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6998: d50320ff     	xpaclri
    699c: aa1e03e0     	mov	x0, x30
    69a0: 97fffdb3     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    69a4: 36000160     	tbz	w0, #0x0, 0x69d0 <__ubsan_handle_nullability_arg_minimal+0x40>
    69a8: b0fffff3     	adrp	x19, 0x3000
    69ac: 910ee673     	add	x19, x19, #0x3b9
    69b0: aa1303e0     	mov	x0, x19
    69b4: 9400134f     	bl	0xb6f0 <strlen@plt>
    69b8: aa0003e2     	mov	x2, x0
    69bc: 52800040     	mov	w0, #0x2                // =2
    69c0: aa1303e1     	mov	x1, x19
    69c4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    69c8: d50323bf     	autiasp
    69cc: 1400134d     	b	0xb700 <write@plt>
    69d0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    69d4: d50323bf     	autiasp
    69d8: d65f03c0     	ret

00000000000069dc <__ubsan_handle_nullability_arg_minimal_abort>:
    69dc: d503233f     	paciasp
    69e0: f81f0ffe     	str	x30, [sp, #-0x10]!
    69e4: b0ffffe0     	adrp	x0, 0x3000
    69e8: 910ee400     	add	x0, x0, #0x3b9
    69ec: 97fffddf     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    69f0: b0ffffe0     	adrp	x0, 0x3000
    69f4: 91144400     	add	x0, x0, #0x511
    69f8: 97fffdee     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000069fc <__ubsan_handle_nullability_return_minimal>:
    69fc: d503233f     	paciasp
    6a00: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6a04: d50320ff     	xpaclri
    6a08: aa1e03e0     	mov	x0, x30
    6a0c: 97fffd98     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6a10: 36000160     	tbz	w0, #0x0, 0x6a3c <__ubsan_handle_nullability_return_minimal+0x40>
    6a14: b0fffff3     	adrp	x19, 0x3000
    6a18: 91096673     	add	x19, x19, #0x259
    6a1c: aa1303e0     	mov	x0, x19
    6a20: 94001334     	bl	0xb6f0 <strlen@plt>
    6a24: aa0003e2     	mov	x2, x0
    6a28: 52800040     	mov	w0, #0x2                // =2
    6a2c: aa1303e1     	mov	x1, x19
    6a30: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6a34: d50323bf     	autiasp
    6a38: 14001332     	b	0xb700 <write@plt>
    6a3c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6a40: d50323bf     	autiasp
    6a44: d65f03c0     	ret

0000000000006a48 <__ubsan_handle_nullability_return_minimal_abort>:
    6a48: d503233f     	paciasp
    6a4c: f81f0ffe     	str	x30, [sp, #-0x10]!
    6a50: b0ffffe0     	adrp	x0, 0x3000
    6a54: 91096400     	add	x0, x0, #0x259
    6a58: 97fffdc4     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6a5c: b0ffffe0     	adrp	x0, 0x3000
    6a60: 9130e800     	add	x0, x0, #0xc3a
    6a64: 97fffdd3     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006a68 <__ubsan_handle_pointer_overflow_minimal>:
    6a68: d503233f     	paciasp
    6a6c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6a70: d50320ff     	xpaclri
    6a74: aa1e03e0     	mov	x0, x30
    6a78: 97fffd7d     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6a7c: 36000160     	tbz	w0, #0x0, 0x6aa8 <__ubsan_handle_pointer_overflow_minimal+0x40>
    6a80: b0fffff3     	adrp	x19, 0x3000
    6a84: 91378a73     	add	x19, x19, #0xde2
    6a88: aa1303e0     	mov	x0, x19
    6a8c: 94001319     	bl	0xb6f0 <strlen@plt>
    6a90: aa0003e2     	mov	x2, x0
    6a94: 52800040     	mov	w0, #0x2                // =2
    6a98: aa1303e1     	mov	x1, x19
    6a9c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6aa0: d50323bf     	autiasp
    6aa4: 14001317     	b	0xb700 <write@plt>
    6aa8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6aac: d50323bf     	autiasp
    6ab0: d65f03c0     	ret

0000000000006ab4 <__ubsan_handle_pointer_overflow_minimal_abort>:
    6ab4: d503233f     	paciasp
    6ab8: f81f0ffe     	str	x30, [sp, #-0x10]!
    6abc: b0ffffe0     	adrp	x0, 0x3000
    6ac0: 91378800     	add	x0, x0, #0xde2
    6ac4: 97fffda9     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6ac8: b0ffffe0     	adrp	x0, 0x3000
    6acc: 911cf800     	add	x0, x0, #0x73e
    6ad0: 97fffdb8     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000006ad4 <__ubsan_handle_cfi_check_fail_minimal>:
    6ad4: d503233f     	paciasp
    6ad8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    6adc: d50320ff     	xpaclri
    6ae0: aa1e03e0     	mov	x0, x30
    6ae4: 97fffd62     	bl	0x606c <__ubsan_handle_type_mismatch_minimal+0x4c>
    6ae8: 36000160     	tbz	w0, #0x0, 0x6b14 <__ubsan_handle_cfi_check_fail_minimal+0x40>
    6aec: b0fffff3     	adrp	x19, 0x3000
    6af0: 9133b673     	add	x19, x19, #0xced
    6af4: aa1303e0     	mov	x0, x19
    6af8: 940012fe     	bl	0xb6f0 <strlen@plt>
    6afc: aa0003e2     	mov	x2, x0
    6b00: 52800040     	mov	w0, #0x2                // =2
    6b04: aa1303e1     	mov	x1, x19
    6b08: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6b0c: d50323bf     	autiasp
    6b10: 140012fc     	b	0xb700 <write@plt>
    6b14: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    6b18: d50323bf     	autiasp
    6b1c: d65f03c0     	ret

0000000000006b20 <__ubsan_handle_cfi_check_fail_minimal_abort>:
    6b20: d503233f     	paciasp
    6b24: f81f0ffe     	str	x30, [sp, #-0x10]!
    6b28: b0ffffe0     	adrp	x0, 0x3000
    6b2c: 9133b400     	add	x0, x0, #0xced
    6b30: 97fffd8e     	bl	0x6168 <__ubsan_handle_type_mismatch_minimal+0x148>
    6b34: b0ffffe0     	adrp	x0, 0x3000
    6b38: 91341000     	add	x0, x0, #0xd04
    6b3c: 97fffd9d     	bl	0x61b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>
    6b40: d503245f     	bti	c
    6b44: f0000021     	adrp	x1, 0xd000
    6b48: 90000000     	adrp	x0, 0x6000 <.text>
    6b4c: d0000022     	adrp	x2, 0xc000
    6b50: 911f8021     	add	x1, x1, #0x7e0
    6b54: 912f6000     	add	x0, x0, #0xbd8
    6b58: 91000042     	add	x2, x2, #0x0
    6b5c: f900003f     	str	xzr, [x1]
    6b60: 140012f4     	b	0xb730 <__cxa_atexit@plt>
    6b64: d503233f     	paciasp
    6b68: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    6b6c: f9000bf3     	str	x19, [sp, #0x10]
    6b70: 910003fd     	mov	x29, sp
    6b74: d0000020     	adrp	x0, 0xc000
    6b78: f9426400     	ldr	x0, [x0, #0x4c8]
    6b7c: d0000033     	adrp	x19, 0xc000
    6b80: f0000021     	adrp	x1, 0xd000
    6b84: 91000273     	add	x19, x19, #0x0
    6b88: 911fa021     	add	x1, x1, #0x7e8
    6b8c: aa1303e2     	mov	x2, x19
    6b90: 940012e8     	bl	0xb730 <__cxa_atexit@plt>
    6b94: d0000021     	adrp	x1, 0xc000
    6b98: f9426821     	ldr	x1, [x1, #0x4d0]
    6b9c: 90000000     	adrp	x0, 0x6000 <.text>
    6ba0: 912f6000     	add	x0, x0, #0xbd8
    6ba4: aa1303e2     	mov	x2, x19
    6ba8: f900003f     	str	xzr, [x1]
    6bac: 940012e1     	bl	0xb730 <__cxa_atexit@plt>
    6bb0: d0000021     	adrp	x1, 0xc000
    6bb4: f9426c21     	ldr	x1, [x1, #0x4d8]
    6bb8: aa1303e2     	mov	x2, x19
    6bbc: f9400bf3     	ldr	x19, [sp, #0x10]
    6bc0: 90000000     	adrp	x0, 0x6000 <.text>
    6bc4: 912f6000     	add	x0, x0, #0xbd8
    6bc8: f900003f     	str	xzr, [x1]
    6bcc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    6bd0: d50323bf     	autiasp
    6bd4: 140012d7     	b	0xb730 <__cxa_atexit@plt>
    6bd8: d503233f     	paciasp
    6bdc: d10083ff     	sub	sp, sp, #0x20
    6be0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    6be4: 910043fd     	add	x29, sp, #0x10
    6be8: f9400009     	ldr	x9, [x0]
    6bec: b4000209     	cbz	x9, 0x6c2c <__ubsan_handle_cfi_check_fail_minimal_abort+0x10c>
    6bf0: f940012a     	ldr	x10, [x9]
    6bf4: aa0003e8     	mov	x8, x0
    6bf8: f85e814a     	ldur	x10, [x10, #-0x18]
    6bfc: 8b0a0120     	add	x0, x9, x10
    6c00: f9400001     	ldr	x1, [x0]
    6c04: d0000029     	adrp	x9, 0xc000
    6c08: 9104c129     	add	x9, x9, #0x130
    6c0c: 9100e129     	add	x9, x9, #0x38
    6c10: eb09003f     	cmp	x1, x9
    6c14: 54000141     	b.ne	0x6c3c <__ubsan_handle_cfi_check_fail_minimal_abort+0x11c>
    6c18: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6c1c: aa0803e1     	mov	x1, x8
    6c20: 910083ff     	add	sp, sp, #0x20
    6c24: d50323bf     	autiasp
    6c28: 140012c6     	b	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    6c2c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6c30: 910083ff     	add	sp, sp, #0x20
    6c34: d50323bf     	autiasp
    6c38: d65f03c0     	ret
    6c3c: a90003e8     	stp	x8, x0, [sp]
    6c40: d29ef500     	mov	x0, #0xf7a8             // =63400
    6c44: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    6c48: f2ca35e0     	movk	x0, #0x51af, lsl #32
    6c4c: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    6c50: 940012c0     	bl	0xb750 <__cfi_slowpath@plt>
    6c54: a94003e8     	ldp	x8, x0, [sp]
    6c58: 17fffff0     	b	0x6c18 <__ubsan_handle_cfi_check_fail_minimal_abort+0xf8>
    6c5c: d503233f     	paciasp
    6c60: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    6c64: 910003fd     	mov	x29, sp
    6c68: b40000e0     	cbz	x0, 0x6c84 <__ubsan_handle_cfi_check_fail_minimal_abort+0x164>
    6c6c: 39400008     	ldrb	w8, [x0]
    6c70: 7100151f     	cmp	w8, #0x5
    6c74: 54000083     	b.lo	0x6c84 <__ubsan_handle_cfi_check_fail_minimal_abort+0x164>
    6c78: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    6c7c: d50323bf     	autiasp
    6c80: d65f03c0     	ret
    6c84: 52800040     	mov	w0, #0x2                // =2
    6c88: 940012a6     	bl	0xb720 <abort@plt>
    6c8c: d503233f     	paciasp
    6c90: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    6c94: a9016ffc     	stp	x28, x27, [sp, #0x10]
    6c98: a90267fa     	stp	x26, x25, [sp, #0x20]
    6c9c: a9035ff8     	stp	x24, x23, [sp, #0x30]
    6ca0: a90457f6     	stp	x22, x21, [sp, #0x40]
    6ca4: a9054ff4     	stp	x20, x19, [sp, #0x50]
    6ca8: 910003fd     	mov	x29, sp
    6cac: d11b43ff     	sub	sp, sp, #0x6d0
    6cb0: d53bd048     	mrs	x8, TPIDR_EL0
    6cb4: f90007e8     	str	x8, [sp, #0x8]
    6cb8: f9401508     	ldr	x8, [x8, #0x28]
    6cbc: aa0103f3     	mov	x19, x1
    6cc0: aa0003f4     	mov	x20, x0
    6cc4: 6f00e400     	movi	v0.2d, #0000000000000000
    6cc8: 9105c3e0     	add	x0, sp, #0x170
    6ccc: 52808002     	mov	w2, #0x400              // =1024
    6cd0: 2a1f03e1     	mov	w1, wzr
    6cd4: d10243b9     	sub	x25, x29, #0x90
    6cd8: f81e83a8     	stur	x8, [x29, #-0x18]
    6cdc: 3d816fe0     	str	q0, [sp, #0x5b0]
    6ce0: 3d816be0     	str	q0, [sp, #0x5a0]
    6ce4: 3d8167e0     	str	q0, [sp, #0x590]
    6ce8: 3d8163e0     	str	q0, [sp, #0x580]
    6cec: 3d815fe0     	str	q0, [sp, #0x570]
    6cf0: 9400129c     	bl	0xb760 <memset@plt>
    6cf4: 6f00e400     	movi	v0.2d, #0000000000000000
    6cf8: 91002fe8     	add	x8, sp, #0xb
    6cfc: 3c8ff100     	stur	q0, [x8, #0xff]
    6d00: b0ffffe8     	adrp	x8, 0x3000
    6d04: 911d5908     	add	x8, x8, #0x756
    6d08: f9000be8     	str	x8, [sp, #0x10]
    6d0c: 528001c8     	mov	w8, #0xe                // =14
    6d10: a9377fbf     	stp	xzr, xzr, [x29, #-0x90]
    6d14: 381703a8     	sturb	w8, [x29, #-0x90]
    6d18: 528cac88     	mov	w8, #0x6564             // =25956
    6d1c: 72ac2cc8     	movk	w8, #0x6166, lsl #16
    6d20: f81803bf     	stur	xzr, [x29, #-0x80]
    6d24: b8001328     	stur	w8, [x25, #0x1]
    6d28: 528eac28     	mov	w8, #0x7561             // =30049
    6d2c: 72ae8d88     	movk	w8, #0x746c, lsl #16
    6d30: b81743a8     	stur	w8, [x29, #-0x8c]
    6d34: 910063e8     	add	x8, sp, #0x18
    6d38: d10243a0     	sub	x0, x29, #0x90
    6d3c: 2a1f03e1     	mov	w1, wzr
    6d40: ad0a83e0     	stp	q0, q0, [sp, #0x150]
    6d44: ad0983e0     	stp	q0, q0, [sp, #0x130]
    6d48: 3d804be0     	str	q0, [sp, #0x120]
    6d4c: ad0783e0     	stp	q0, q0, [sp, #0xf0]
    6d50: ad0683e0     	stp	q0, q0, [sp, #0xd0]
    6d54: 3d8033e0     	str	q0, [sp, #0xc0]
    6d58: f9005bff     	str	xzr, [sp, #0xb0]
    6d5c: ad0483e0     	stp	q0, q0, [sp, #0x90]
    6d60: ad0383e0     	stp	q0, q0, [sp, #0x70]
    6d64: ad0283e0     	stp	q0, q0, [sp, #0x50]
    6d68: 3d8013e0     	str	q0, [sp, #0x40]
    6d6c: ad3a83a0     	stp	q0, q0, [x29, #-0xb0]
    6d70: ad3983a0     	stp	q0, q0, [x29, #-0xd0]
    6d74: 3d817fe0     	str	q0, [sp, #0x5f0]
    6d78: 3d817be0     	str	q0, [sp, #0x5e0]
    6d7c: 3d8177e0     	str	q0, [sp, #0x5d0]
    6d80: 3d8173e0     	str	q0, [sp, #0x5c0]
    6d84: 381783bf     	sturb	wzr, [x29, #-0x88]
    6d88: 9400127a     	bl	0xb770 <_ZN6vendor6xiaomi8hardware10mtdservice4V1_010IMTService10getServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>
    6d8c: f0000038     	adrp	x24, 0xd000
    6d90: f943f316     	ldr	x22, [x24, #0x7e0]
    6d94: d0000029     	adrp	x9, 0xc000
    6d98: 9104c129     	add	x9, x9, #0x130
    6d9c: b4000196     	cbz	x22, 0x6dcc <__ubsan_handle_cfi_check_fail_minimal_abort+0x2ac>
    6da0: f94002c8     	ldr	x8, [x22]
    6da4: f85e8108     	ldur	x8, [x8, #-0x18]
    6da8: 8b0802d5     	add	x21, x22, x8
    6dac: f94002a1     	ldr	x1, [x21]
    6db0: 9100e128     	add	x8, x9, #0x38
    6db4: eb08003f     	cmp	x1, x8
    6db8: 54003841     	b.ne	0x74c0 <__ubsan_handle_cfi_check_fail_minimal_abort+0x9a0>
    6dbc: f0000021     	adrp	x1, 0xd000
    6dc0: 911f8021     	add	x1, x1, #0x7e0
    6dc4: aa1503e0     	mov	x0, x21
    6dc8: 9400125e     	bl	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    6dcc: f943f308     	ldr	x8, [x24, #0x7e0]
    6dd0: eb0802df     	cmp	x22, x8
    6dd4: 54000040     	b.eq	0x6ddc <__ubsan_handle_cfi_check_fail_minimal_abort+0x2bc>
    6dd8: 9400126a     	bl	0xb780 <_ZN7android14sp_report_raceEv@plt>
    6ddc: f9400ff5     	ldr	x21, [sp, #0x18]
    6de0: 385703a8     	ldurb	w8, [x29, #-0x90]
    6de4: f9000fff     	str	xzr, [sp, #0x18]
    6de8: f903f315     	str	x21, [x24, #0x7e0]
    6dec: 36000088     	tbz	w8, #0x0, 0x6dfc <__ubsan_handle_cfi_check_fail_minimal_abort+0x2dc>
    6df0: f85803a0     	ldur	x0, [x29, #-0x80]
    6df4: 94001267     	bl	0xb790 <_ZdlPv@plt>
    6df8: f943f315     	ldr	x21, [x24, #0x7e0]
    6dfc: b0fffffa     	adrp	x26, 0x3000
    6e00: b0fffffc     	adrp	x28, 0x3000
    6e04: 9138a35a     	add	x26, x26, #0xe28
    6e08: 9113039c     	add	x28, x28, #0x4c0
    6e0c: b40006b5     	cbz	x21, 0x6ee0 <__ubsan_handle_cfi_check_fail_minimal_abort+0x3c0>
    6e10: f94002b6     	ldr	x22, [x21]
    6e14: d28ecbe0     	mov	x0, #0x765f             // =30303
    6e18: f2bb93c0     	movk	x0, #0xdc9e, lsl #16
    6e1c: f2d2e2e0     	movk	x0, #0x9717, lsl #32
    6e20: f2fa99e0     	movk	x0, #0xd4cf, lsl #48
    6e24: aa1603e1     	mov	x1, x22
    6e28: 9400124a     	bl	0xb750 <__cfi_slowpath@plt>
    6e2c: f94002c8     	ldr	x8, [x22]
    6e30: aa1503e0     	mov	x0, x21
    6e34: d63f0100     	blr	x8
    6e38: 7200001f     	tst	w0, #0x1
    6e3c: b0ffffe1     	adrp	x1, 0x3000
    6e40: b0ffffe2     	adrp	x2, 0x3000
    6e44: b0ffffe3     	adrp	x3, 0x3000
    6e48: 9a9a1385     	csel	x5, x28, x26, ne
    6e4c: 91131c21     	add	x1, x1, #0x4c7
    6e50: 9109d042     	add	x2, x2, #0x274
    6e54: 91183863     	add	x3, x3, #0x60e
    6e58: 52800080     	mov	w0, #0x4                // =4
    6e5c: aa1503e4     	mov	x4, x21
    6e60: aa1a03fb     	mov	x27, x26
    6e64: aa1c03f7     	mov	x23, x28
    6e68: 9400124e     	bl	0xb7a0 <__android_log_print@plt>
    6e6c: f943f315     	ldr	x21, [x24, #0x7e0]
    6e70: d0000028     	adrp	x8, 0xc000
    6e74: 91002108     	add	x8, x8, #0x8
    6e78: 910043e9     	add	x9, sp, #0x10
    6e7c: 91004108     	add	x8, x8, #0x10
    6e80: d10243ba     	sub	x26, x29, #0x90
    6e84: a93727a8     	stp	x8, x9, [x29, #-0x90]
    6e88: f81903ba     	stur	x26, [x29, #-0x70]
    6e8c: f94002b6     	ldr	x22, [x21]
    6e90: d28ecbe0     	mov	x0, #0x765f             // =30303
    6e94: f2bb93c0     	movk	x0, #0xdc9e, lsl #16
    6e98: f2d2e2e0     	movk	x0, #0x9717, lsl #32
    6e9c: f2fa99e0     	movk	x0, #0xd4cf, lsl #48
    6ea0: aa1603e1     	mov	x1, x22
    6ea4: 9400122b     	bl	0xb750 <__cfi_slowpath@plt>
    6ea8: f94036c9     	ldr	x9, [x22, #0x68]
    6eac: 910063e8     	add	x8, sp, #0x18
    6eb0: d10243a1     	sub	x1, x29, #0x90
    6eb4: aa1503e0     	mov	x0, x21
    6eb8: d63f0120     	blr	x9
    6ebc: 910063e0     	add	x0, sp, #0x18
    6ec0: 9400123c     	bl	0xb7b0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    6ec4: f85903a0     	ldur	x0, [x29, #-0x70]
    6ec8: eb00035f     	cmp	x26, x0
    6ecc: 540001c0     	b.eq	0x6f04 <__ubsan_handle_cfi_check_fail_minimal_abort+0x3e4>
    6ed0: b4000200     	cbz	x0, 0x6f10 <__ubsan_handle_cfi_check_fail_minimal_abort+0x3f0>
    6ed4: f9400008     	ldr	x8, [x0]
    6ed8: f9401508     	ldr	x8, [x8, #0x28]
    6edc: 1400000c     	b	0x6f0c <__ubsan_handle_cfi_check_fail_minimal_abort+0x3ec>
    6ee0: b0ffffe1     	adrp	x1, 0x3000
    6ee4: b0ffffe2     	adrp	x2, 0x3000
    6ee8: 91131c21     	add	x1, x1, #0x4c7
    6eec: 910fa442     	add	x2, x2, #0x3e9
    6ef0: 528000c0     	mov	w0, #0x6                // =6
    6ef4: aa1c03f7     	mov	x23, x28
    6ef8: aa1a03fb     	mov	x27, x26
    6efc: 94001229     	bl	0xb7a0 <__android_log_print@plt>
    6f00: 1400000e     	b	0x6f38 <__ubsan_handle_cfi_check_fail_minimal_abort+0x418>
    6f04: f9400008     	ldr	x8, [x0]
    6f08: f9401108     	ldr	x8, [x8, #0x20]
    6f0c: d63f0100     	blr	x8
    6f10: f9400be4     	ldr	x4, [sp, #0x10]
    6f14: b0ffffe1     	adrp	x1, 0x3000
    6f18: b0ffffe2     	adrp	x2, 0x3000
    6f1c: b0ffffe3     	adrp	x3, 0x3000
    6f20: 91131c21     	add	x1, x1, #0x4c7
    6f24: 910c6842     	add	x2, x2, #0x31a
    6f28: 91183863     	add	x3, x3, #0x60e
    6f2c: 52800060     	mov	w0, #0x3                // =3
    6f30: 9400121c     	bl	0xb7a0 <__android_log_print@plt>
    6f34: f9400bf5     	ldr	x21, [sp, #0x10]
    6f38: 6f00e400     	movi	v0.2d, #0000000000000000
    6f3c: 91001280     	add	x0, x20, #0x4
    6f40: d10343a2     	sub	x2, x29, #0xd0
    6f44: 52800401     	mov	w1, #0x20               // =32
    6f48: 3c84c320     	stur	q0, [x25, #0x4c]
    6f4c: ad3d03a0     	stp	q0, q0, [x29, #-0x60]
    6f50: ad3c03a0     	stp	q0, q0, [x29, #-0x80]
    6f54: 3c9703a0     	stur	q0, [x29, #-0x90]
    6f58: d10343b6     	sub	x22, x29, #0xd0
    6f5c: 94001219     	bl	0xb7c0 <base64_encode@plt>
    6f60: 91009280     	add	x0, x20, #0x24
    6f64: 911703e2     	add	x2, sp, #0x5c0
    6f68: 52800401     	mov	w1, #0x20               // =32
    6f6c: 94001215     	bl	0xb7c0 <base64_encode@plt>
    6f70: b0ffffe0     	adrp	x0, 0x3000
    6f74: b0ffffe2     	adrp	x2, 0x3000
    6f78: 9123f400     	add	x0, x0, #0x8fd
    6f7c: 913f2c42     	add	x2, x2, #0xfcb
    6f80: d10243a1     	sub	x1, x29, #0x90
    6f84: 94001213     	bl	0xb7d0 <property_get@plt>
    6f88: b0ffffe2     	adrp	x2, 0x3000
    6f8c: b0ffffe3     	adrp	x3, 0x3000
    6f90: b0ffffe5     	adrp	x5, 0x3000
    6f94: 9125c442     	add	x2, x2, #0x971
    6f98: 91372463     	add	x3, x3, #0xdc9
    6f9c: 9137eca5     	add	x5, x5, #0xdfb
    6fa0: 9105c3e0     	add	x0, sp, #0x170
    6fa4: d10243a4     	sub	x4, x29, #0x90
    6fa8: d10343a6     	sub	x6, x29, #0xd0
    6fac: 911703e7     	add	x7, sp, #0x5c0
    6fb0: 52808001     	mov	w1, #0x400              // =1024
    6fb4: f90003f5     	str	x21, [sp]
    6fb8: 9400014f     	bl	0x74f4 <__ubsan_handle_cfi_check_fail_minimal_abort+0x9d4>
    6fbc: b0ffffe1     	adrp	x1, 0x3000
    6fc0: b0ffffe2     	adrp	x2, 0x3000
    6fc4: 91131c21     	add	x1, x1, #0x4c7
    6fc8: 91134c42     	add	x2, x2, #0x4d3
    6fcc: 9105c3e3     	add	x3, sp, #0x170
    6fd0: 52800060     	mov	w0, #0x3                // =3
    6fd4: 940011f3     	bl	0xb7a0 <__android_log_print@plt>
    6fd8: 6f00e400     	movi	v0.2d, #0000000000000000
    6fdc: d10243a0     	sub	x0, x29, #0x90
    6fe0: ad3983a0     	stp	q0, q0, [x29, #-0xd0]
    6fe4: ad3e03a0     	stp	q0, q0, [x29, #-0x40]
    6fe8: ad3d03a0     	stp	q0, q0, [x29, #-0x60]
    6fec: ad3c03a0     	stp	q0, q0, [x29, #-0x80]
    6ff0: 3c9703a0     	stur	q0, [x29, #-0x90]
    6ff4: 940011fb     	bl	0xb7e0 <SHA256_Init@plt>
    6ff8: 9105c3e0     	add	x0, sp, #0x170
    6ffc: 52808001     	mov	w1, #0x400              // =1024
    7000: 940011fc     	bl	0xb7f0 <__strlen_chk@plt>
    7004: aa0003e2     	mov	x2, x0
    7008: d10243a0     	sub	x0, x29, #0x90
    700c: 9105c3e1     	add	x1, sp, #0x170
    7010: 940011fc     	bl	0xb800 <SHA256_Update@plt>
    7014: d10343a0     	sub	x0, x29, #0xd0
    7018: d10243a1     	sub	x1, x29, #0x90
    701c: 940011fd     	bl	0xb810 <SHA256_Final@plt>
    7020: 90fffff5     	adrp	x21, 0x3000
    7024: aa1f03fa     	mov	x26, xzr
    7028: 9115c3f4     	add	x20, sp, #0x570
    702c: 91167eb5     	add	x21, x21, #0x59f
    7030: 387a6ac3     	ldrb	w3, [x22, x26]
    7034: 92800001     	mov	x1, #-0x1               // =-1
    7038: aa1403e0     	mov	x0, x20
    703c: aa1503e2     	mov	x2, x21
    7040: 9400012d     	bl	0x74f4 <__ubsan_handle_cfi_check_fail_minimal_abort+0x9d4>
    7044: 9100075a     	add	x26, x26, #0x1
    7048: f100835f     	cmp	x26, #0x20
    704c: 91000a94     	add	x20, x20, #0x2
    7050: 54ffff01     	b.ne	0x7030 <__ubsan_handle_cfi_check_fail_minimal_abort+0x510>
    7054: 90fffff4     	adrp	x20, 0x3000
    7058: 91131e94     	add	x20, x20, #0x4c7
    705c: 90ffffe2     	adrp	x2, 0x3000
    7060: 912aa042     	add	x2, x2, #0xaa8
    7064: 9115c3e3     	add	x3, sp, #0x570
    7068: 52800060     	mov	w0, #0x3                // =3
    706c: aa1403e1     	mov	x1, x20
    7070: 3916c3ff     	strb	wzr, [sp, #0x5b0]
    7074: 940011cb     	bl	0xb7a0 <__android_log_print@plt>
    7078: 90ffffe8     	adrp	x8, 0x3000
    707c: 90ffffe2     	adrp	x2, 0x3000
    7080: 912e1d08     	add	x8, x8, #0xb87
    7084: 910b2842     	add	x2, x2, #0x2ca
    7088: 9115c3e4     	add	x4, sp, #0x570
    708c: 528000c0     	mov	w0, #0x6                // =6
    7090: aa1403e1     	mov	x1, x20
    7094: 2a1f03e3     	mov	w3, wzr
    7098: f9000fe8     	str	x8, [sp, #0x18]
    709c: 940011c1     	bl	0xb7a0 <__android_log_print@plt>
    70a0: 528001c8     	mov	w8, #0xe                // =14
    70a4: 528cac89     	mov	w9, #0x6564             // =25956
    70a8: 528eac2a     	mov	w10, #0x7561            // =30049
    70ac: a9377fbf     	stp	xzr, xzr, [x29, #-0x90]
    70b0: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    70b4: 72ae8d8a     	movk	w10, #0x746c, lsl #16
    70b8: 381703a8     	sturb	w8, [x29, #-0x90]
    70bc: d10343a8     	sub	x8, x29, #0xd0
    70c0: d10243a0     	sub	x0, x29, #0x90
    70c4: 2a1f03e1     	mov	w1, wzr
    70c8: f81803bf     	stur	xzr, [x29, #-0x80]
    70cc: b8001329     	stur	w9, [x25, #0x1]
    70d0: b81743aa     	stur	w10, [x29, #-0x8c]
    70d4: 381783bf     	sturb	wzr, [x29, #-0x88]
    70d8: 940011a6     	bl	0xb770 <_ZN6vendor6xiaomi8hardware10mtdservice4V1_010IMTService10getServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>
    70dc: f943f315     	ldr	x21, [x24, #0x7e0]
    70e0: b40001d5     	cbz	x21, 0x7118 <__ubsan_handle_cfi_check_fail_minimal_abort+0x5f8>
    70e4: f94002a8     	ldr	x8, [x21]
    70e8: f85e8108     	ldur	x8, [x8, #-0x18]
    70ec: 8b0802b4     	add	x20, x21, x8
    70f0: f9400281     	ldr	x1, [x20]
    70f4: b0000028     	adrp	x8, 0xc000
    70f8: 9104c108     	add	x8, x8, #0x130
    70fc: 9100e108     	add	x8, x8, #0x38
    7100: eb08003f     	cmp	x1, x8
    7104: 54001ea1     	b.ne	0x74d8 <__ubsan_handle_cfi_check_fail_minimal_abort+0x9b8>
    7108: d0000021     	adrp	x1, 0xd000
    710c: 911f8021     	add	x1, x1, #0x7e0
    7110: aa1403e0     	mov	x0, x20
    7114: 9400118b     	bl	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    7118: f943f308     	ldr	x8, [x24, #0x7e0]
    711c: eb0802bf     	cmp	x21, x8
    7120: 54000040     	b.eq	0x7128 <__ubsan_handle_cfi_check_fail_minimal_abort+0x608>
    7124: 94001197     	bl	0xb780 <_ZN7android14sp_report_raceEv@plt>
    7128: f85303b4     	ldur	x20, [x29, #-0xd0]
    712c: 385703a8     	ldurb	w8, [x29, #-0x90]
    7130: f81303bf     	stur	xzr, [x29, #-0xd0]
    7134: f903f314     	str	x20, [x24, #0x7e0]
    7138: 36000088     	tbz	w8, #0x0, 0x7148 <__ubsan_handle_cfi_check_fail_minimal_abort+0x628>
    713c: f85803a0     	ldur	x0, [x29, #-0x80]
    7140: 94001194     	bl	0xb790 <_ZdlPv@plt>
    7144: f943f314     	ldr	x20, [x24, #0x7e0]
    7148: b4000714     	cbz	x20, 0x7228 <__ubsan_handle_cfi_check_fail_minimal_abort+0x708>
    714c: f9400295     	ldr	x21, [x20]
    7150: d28ecbe0     	mov	x0, #0x765f             // =30303
    7154: f2bb93c0     	movk	x0, #0xdc9e, lsl #16
    7158: f2d2e2e0     	movk	x0, #0x9717, lsl #32
    715c: f2fa99e0     	movk	x0, #0xd4cf, lsl #48
    7160: aa1503e1     	mov	x1, x21
    7164: 9400117b     	bl	0xb750 <__cfi_slowpath@plt>
    7168: f94002a8     	ldr	x8, [x21]
    716c: aa1403e0     	mov	x0, x20
    7170: d63f0100     	blr	x8
    7174: 7200001f     	tst	w0, #0x1
    7178: 90ffffe1     	adrp	x1, 0x3000
    717c: 90ffffe2     	adrp	x2, 0x3000
    7180: 90ffffe3     	adrp	x3, 0x3000
    7184: 9a9b12e5     	csel	x5, x23, x27, ne
    7188: 91131c21     	add	x1, x1, #0x4c7
    718c: 9109d042     	add	x2, x2, #0x274
    7190: 91169063     	add	x3, x3, #0x5a4
    7194: 52800080     	mov	w0, #0x4                // =4
    7198: aa1403e4     	mov	x4, x20
    719c: 94001181     	bl	0xb7a0 <__android_log_print@plt>
    71a0: f943f314     	ldr	x20, [x24, #0x7e0]
    71a4: 911703e0     	add	x0, sp, #0x5c0
    71a8: 9115c3e1     	add	x1, sp, #0x570
    71ac: 9400119d     	bl	0xb820 <_ZN7android8hardware11hidl_stringC1EPKc@plt>
    71b0: b0000028     	adrp	x8, 0xc000
    71b4: 9101a108     	add	x8, x8, #0x68
    71b8: 910063e9     	add	x9, sp, #0x18
    71bc: d10243b6     	sub	x22, x29, #0x90
    71c0: 91004108     	add	x8, x8, #0x10
    71c4: a93727a8     	stp	x8, x9, [x29, #-0x90]
    71c8: f81903b6     	stur	x22, [x29, #-0x70]
    71cc: f9400295     	ldr	x21, [x20]
    71d0: d28ecbe0     	mov	x0, #0x765f             // =30303
    71d4: f2bb93c0     	movk	x0, #0xdc9e, lsl #16
    71d8: f2d2e2e0     	movk	x0, #0x9717, lsl #32
    71dc: f2fa99e0     	movk	x0, #0xd4cf, lsl #48
    71e0: aa1503e1     	mov	x1, x21
    71e4: 9400115b     	bl	0xb750 <__cfi_slowpath@plt>
    71e8: f9403aa9     	ldr	x9, [x21, #0x70]
    71ec: d10343a8     	sub	x8, x29, #0xd0
    71f0: 911703e2     	add	x2, sp, #0x5c0
    71f4: d10243a3     	sub	x3, x29, #0x90
    71f8: aa1403e0     	mov	x0, x20
    71fc: 2a1f03e1     	mov	w1, wzr
    7200: d63f0120     	blr	x9
    7204: d10343a0     	sub	x0, x29, #0xd0
    7208: 9400116a     	bl	0xb7b0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    720c: f85903a0     	ldur	x0, [x29, #-0x70]
    7210: eb0002df     	cmp	x22, x0
    7214: 54000180     	b.eq	0x7244 <__ubsan_handle_cfi_check_fail_minimal_abort+0x724>
    7218: b40001c0     	cbz	x0, 0x7250 <__ubsan_handle_cfi_check_fail_minimal_abort+0x730>
    721c: f9400008     	ldr	x8, [x0]
    7220: f9401508     	ldr	x8, [x8, #0x28]
    7224: 1400000a     	b	0x724c <__ubsan_handle_cfi_check_fail_minimal_abort+0x72c>
    7228: 90ffffe1     	adrp	x1, 0x3000
    722c: 90ffffe2     	adrp	x2, 0x3000
    7230: 91131c21     	add	x1, x1, #0x4c7
    7234: 910fa442     	add	x2, x2, #0x3e9
    7238: 528000c0     	mov	w0, #0x6                // =6
    723c: 94001159     	bl	0xb7a0 <__android_log_print@plt>
    7240: 14000007     	b	0x725c <__ubsan_handle_cfi_check_fail_minimal_abort+0x73c>
    7244: f9400008     	ldr	x8, [x0]
    7248: f9401108     	ldr	x8, [x8, #0x20]
    724c: d63f0100     	blr	x8
    7250: 911703e0     	add	x0, sp, #0x5c0
    7254: 94001177     	bl	0xb830 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    7258: f9400ff4     	ldr	x20, [sp, #0x18]
    725c: 90ffffe1     	adrp	x1, 0x3000
    7260: 90ffffe2     	adrp	x2, 0x3000
    7264: 91131c21     	add	x1, x1, #0x4c7
    7268: 911ac042     	add	x2, x2, #0x6b0
    726c: 52800060     	mov	w0, #0x3                // =3
    7270: aa1403e3     	mov	x3, x20
    7274: 9400114b     	bl	0xb7a0 <__android_log_print@plt>
    7278: b40005f4     	cbz	x20, 0x7334 <__ubsan_handle_cfi_check_fail_minimal_abort+0x814>
    727c: aa1403e0     	mov	x0, x20
    7280: 9400111c     	bl	0xb6f0 <strlen@plt>
    7284: aa1f03e8     	mov	x8, xzr
    7288: aa1f03e9     	mov	x9, xzr
    728c: 910483ea     	add	x10, sp, #0x120
    7290: eb09001f     	cmp	x0, x9
    7294: 540004a9     	b.ls	0x7328 <__ubsan_handle_cfi_check_fail_minimal_abort+0x808>
    7298: 38696a8c     	ldrb	w12, [x20, x9]
    729c: 5100c18b     	sub	w11, w12, #0x30
    72a0: 7100297f     	cmp	w11, #0xa
    72a4: 54000143     	b.lo	0x72cc <__ubsan_handle_cfi_check_fail_minimal_abort+0x7ac>
    72a8: 5101058b     	sub	w11, w12, #0x41
    72ac: 7100157f     	cmp	w11, #0x5
    72b0: 54000068     	b.hi	0x72bc <__ubsan_handle_cfi_check_fail_minimal_abort+0x79c>
    72b4: 5100dd8b     	sub	w11, w12, #0x37
    72b8: 14000005     	b	0x72cc <__ubsan_handle_cfi_check_fail_minimal_abort+0x7ac>
    72bc: 5101858b     	sub	w11, w12, #0x61
    72c0: 51015d8c     	sub	w12, w12, #0x57
    72c4: 7100197f     	cmp	w11, #0x6
    72c8: 1a9f318b     	csel	w11, w12, wzr, lo
    72cc: 8b09028c     	add	x12, x20, x9
    72d0: 3940058d     	ldrb	w13, [x12, #0x1]
    72d4: 5100c1ac     	sub	w12, w13, #0x30
    72d8: 7100299f     	cmp	w12, #0xa
    72dc: 54000143     	b.lo	0x7304 <__ubsan_handle_cfi_check_fail_minimal_abort+0x7e4>
    72e0: 510105ac     	sub	w12, w13, #0x41
    72e4: 7100159f     	cmp	w12, #0x5
    72e8: 54000068     	b.hi	0x72f4 <__ubsan_handle_cfi_check_fail_minimal_abort+0x7d4>
    72ec: 5100ddac     	sub	w12, w13, #0x37
    72f0: 14000005     	b	0x7304 <__ubsan_handle_cfi_check_fail_minimal_abort+0x7e4>
    72f4: 510185ac     	sub	w12, w13, #0x61
    72f8: 51015dad     	sub	w13, w13, #0x57
    72fc: 7100199f     	cmp	w12, #0x6
    7300: 1a9f31ac     	csel	w12, w13, wzr, lo
    7304: 3100051f     	cmn	w8, #0x1
    7308: 540000e6     	b.vs	0x7324 <__ubsan_handle_cfi_check_fail_minimal_abort+0x804>
    730c: 531c6d6b     	lsl	w11, w11, #4
    7310: 2a0b018b     	orr	w11, w12, w11
    7314: 91000929     	add	x9, x9, #0x2
    7318: 3828694b     	strb	w11, [x10, x8]
    731c: 91000508     	add	x8, x8, #0x1
    7320: 35fffb89     	cbnz	w9, 0x7290 <__ubsan_handle_cfi_check_fail_minimal_abort+0x770>
    7324: 94001147     	bl	0xb840 <__ubsan_handle_add_overflow_minimal_abort@plt>
    7328: 910483e9     	add	x9, sp, #0x120
    732c: 3828693f     	strb	wzr, [x9, x8]
    7330: 14000002     	b	0x7338 <__ubsan_handle_cfi_check_fail_minimal_abort+0x818>
    7334: 2a1f03e8     	mov	w8, wzr
    7338: 53017d16     	lsr	w22, w8, #1
    733c: 6b160115     	subs	w21, w8, w22
    7340: 54000be3     	b.lo	0x74bc <__ubsan_handle_cfi_check_fail_minimal_abort+0x99c>
    7344: 394483e8     	ldrb	w8, [sp, #0x120]
    7348: 2a1603e2     	mov	w2, w22
    734c: 910483e9     	add	x9, sp, #0x120
    7350: 710002df     	cmp	w22, #0x0
    7354: 0b481ec8     	add	w8, w22, w8, lsr #7
    7358: 8b020134     	add	x20, x9, x2
    735c: 1a8803e8     	csel	w8, wzr, w8, eq
    7360: 340000f5     	cbz	w21, 0x737c <__ubsan_handle_cfi_check_fail_minimal_abort+0x85c>
    7364: 39c00289     	ldrsb	w9, [x20]
    7368: 2a1503f8     	mov	w24, w21
    736c: 36f800a9     	tbz	w9, #0x1f, 0x7380 <__ubsan_handle_cfi_check_fail_minimal_abort+0x860>
    7370: 310006b8     	adds	w24, w21, #0x1
    7374: 54000063     	b.lo	0x7380 <__ubsan_handle_cfi_check_fail_minimal_abort+0x860>
    7378: 17ffffeb     	b	0x7324 <__ubsan_handle_cfi_check_fail_minimal_abort+0x804>
    737c: 2a1f03f8     	mov	w24, wzr
    7380: 5280060a     	mov	w10, #0x30              // =48
    7384: 31000b09     	adds	w9, w24, #0x2
    7388: 390303ea     	strb	w10, [sp, #0xc0]
    738c: 54fffcc2     	b.hs	0x7324 <__ubsan_handle_cfi_check_fail_minimal_abort+0x804>
    7390: 1100090a     	add	w10, w8, #0x2
    7394: 2b090149     	adds	w9, w10, w9
    7398: 54fffc62     	b.hs	0x7324 <__ubsan_handle_cfi_check_fail_minimal_abort+0x804>
    739c: 52800059     	mov	w25, #0x2               // =2
    73a0: 6b16011f     	cmp	w8, w22
    73a4: 390307e9     	strb	w9, [sp, #0xc1]
    73a8: 39030bf9     	strb	w25, [sp, #0xc2]
    73ac: 39030fe8     	strb	w8, [sp, #0xc3]
    73b0: 54000089     	b.ls	0x73c0 <__ubsan_handle_cfi_check_fail_minimal_abort+0x8a0>
    73b4: 528000a8     	mov	w8, #0x5                // =5
    73b8: 390313ff     	strb	wzr, [sp, #0xc4]
    73bc: 14000002     	b	0x73c4 <__ubsan_handle_cfi_check_fail_minimal_abort+0x8a4>
    73c0: 52800088     	mov	w8, #0x4                // =4
    73c4: 2a0803fb     	mov	w27, w8
    73c8: 910303fa     	add	x26, sp, #0xc0
    73cc: aa1b0340     	orr	x0, x26, x27
    73d0: 910483e1     	add	x1, sp, #0x120
    73d4: 9400111f     	bl	0xb850 <memcpy@plt>
    73d8: 8b364368     	add	x8, x27, w22, uxtw
    73dc: 6b15031f     	cmp	w24, w21
    73e0: 8b1a0109     	add	x9, x8, x26
    73e4: 91000916     	add	x22, x8, #0x2
    73e8: 39000139     	strb	w25, [x9]
    73ec: 39000538     	strb	w24, [x9, #0x1]
    73f0: 54000089     	b.ls	0x7400 <__ubsan_handle_cfi_check_fail_minimal_abort+0x8e0>
    73f4: 11000d08     	add	w8, w8, #0x3
    73f8: 38366b5f     	strb	wzr, [x26, x22]
    73fc: 2a0803f6     	mov	w22, w8
    7400: 8b364340     	add	x0, x26, w22, uxtw
    7404: 2a1503e2     	mov	w2, w21
    7408: aa1403e1     	mov	x1, x20
    740c: 94001111     	bl	0xb850 <memcpy@plt>
    7410: 2b1502c8     	adds	w8, w22, w21
    7414: 54fff882     	b.hs	0x7324 <__ubsan_handle_cfi_check_fail_minimal_abort+0x804>
    7418: 2a0803e1     	mov	w1, w8
    741c: 910303e0     	add	x0, sp, #0xc0
    7420: 910103e2     	add	x2, sp, #0x40
    7424: 940010e7     	bl	0xb7c0 <base64_encode@plt>
    7428: 90fffff4     	adrp	x20, 0x3000
    742c: 91131e94     	add	x20, x20, #0x4c7
    7430: 90ffffe2     	adrp	x2, 0x3000
    7434: 913f4842     	add	x2, x2, #0xfd2
    7438: 910103e3     	add	x3, sp, #0x40
    743c: 52800060     	mov	w0, #0x3                // =3
    7440: aa1403e1     	mov	x1, x20
    7444: 940010d7     	bl	0xb7a0 <__android_log_print@plt>
    7448: 90ffffe2     	adrp	x2, 0x3000
    744c: 90ffffe3     	adrp	x3, 0x3000
    7450: 912d0442     	add	x2, x2, #0xb41
    7454: 912ad063     	add	x3, x3, #0xab4
    7458: 9105c3e4     	add	x4, sp, #0x170
    745c: 910103e5     	add	x5, sp, #0x40
    7460: 92800001     	mov	x1, #-0x1               // =-1
    7464: aa1303e0     	mov	x0, x19
    7468: 94000023     	bl	0x74f4 <__ubsan_handle_cfi_check_fail_minimal_abort+0x9d4>
    746c: 90ffffe2     	adrp	x2, 0x3000
    7470: 91243c42     	add	x2, x2, #0x90f
    7474: 52800060     	mov	w0, #0x3                // =3
    7478: aa1403e1     	mov	x1, x20
    747c: aa1303e3     	mov	x3, x19
    7480: 940010c8     	bl	0xb7a0 <__android_log_print@plt>
    7484: f94007e8     	ldr	x8, [sp, #0x8]
    7488: f9401508     	ldr	x8, [x8, #0x28]
    748c: f85e83a9     	ldur	x9, [x29, #-0x18]
    7490: eb09011f     	cmp	x8, x9
    7494: 540002e1     	b.ne	0x74f0 <__ubsan_handle_cfi_check_fail_minimal_abort+0x9d0>
    7498: 911b43ff     	add	sp, sp, #0x6d0
    749c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    74a0: a94457f6     	ldp	x22, x21, [sp, #0x40]
    74a4: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    74a8: a94267fa     	ldp	x26, x25, [sp, #0x20]
    74ac: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    74b0: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    74b4: d50323bf     	autiasp
    74b8: d65f03c0     	ret
    74bc: 940010e9     	bl	0xb860 <__ubsan_handle_sub_overflow_minimal_abort@plt>
    74c0: d29ef500     	mov	x0, #0xf7a8             // =63400
    74c4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    74c8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    74cc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    74d0: 940010a0     	bl	0xb750 <__cfi_slowpath@plt>
    74d4: 17fffe3a     	b	0x6dbc <__ubsan_handle_cfi_check_fail_minimal_abort+0x29c>
    74d8: d29ef500     	mov	x0, #0xf7a8             // =63400
    74dc: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    74e0: f2ca35e0     	movk	x0, #0x51af, lsl #32
    74e4: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    74e8: 9400109a     	bl	0xb750 <__cfi_slowpath@plt>
    74ec: 17ffff07     	b	0x7108 <__ubsan_handle_cfi_check_fail_minimal_abort+0x5e8>
    74f0: 940010e0     	bl	0xb870 <__stack_chk_fail@plt>
    74f4: d503233f     	paciasp
    74f8: d10483ff     	sub	sp, sp, #0x120
    74fc: a9107bfd     	stp	x29, x30, [sp, #0x100]
    7500: a9114ffc     	stp	x28, x19, [sp, #0x110]
    7504: 910403fd     	add	x29, sp, #0x100
    7508: a93893a3     	stp	x3, x4, [x29, #-0x78]
    750c: a9399ba5     	stp	x5, x6, [x29, #-0x68]
    7510: f81a83a7     	stur	x7, [x29, #-0x58]
    7514: ad0007e0     	stp	q0, q1, [sp]
    7518: ad010fe2     	stp	q2, q3, [sp, #0x20]
    751c: ad0217e4     	stp	q4, q5, [sp, #0x40]
    7520: ad031fe6     	stp	q6, q7, [sp, #0x60]
    7524: d53bd053     	mrs	x19, TPIDR_EL0
    7528: f9401669     	ldr	x9, [x19, #0x28]
    752c: d101e3ab     	sub	x11, x29, #0x78
    7530: 910003ec     	mov	x12, sp
    7534: 6f00e400     	movi	v0.2d, #0000000000000000
    7538: f81f83a9     	stur	x9, [x29, #-0x8]
    753c: 928004e9     	mov	x9, #-0x28              // =-40
    7540: 910083aa     	add	x10, x29, #0x20
    7544: f2dff009     	movk	x9, #0xff80, lsl #32
    7548: 9100a16b     	add	x11, x11, #0x28
    754c: 9102018c     	add	x12, x12, #0x80
    7550: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    7554: a93d2faa     	stp	x10, x11, [x29, #-0x30]
    7558: a93e27ac     	stp	x12, x9, [x29, #-0x20]
    755c: ad7e87a0     	ldp	q0, q1, [x29, #-0x30]
    7560: aa0203e8     	mov	x8, x2
    7564: aa0103e2     	mov	x2, x1
    7568: d10143a4     	sub	x4, x29, #0x50
    756c: 2a1f03e1     	mov	w1, wzr
    7570: aa0803e3     	mov	x3, x8
    7574: ad3d87a0     	stp	q0, q1, [x29, #-0x50]
    7578: 940010c2     	bl	0xb880 <__vsprintf_chk@plt>
    757c: f9401668     	ldr	x8, [x19, #0x28]
    7580: f85f83a9     	ldur	x9, [x29, #-0x8]
    7584: eb09011f     	cmp	x8, x9
    7588: 540000c1     	b.ne	0x75a0 <__ubsan_handle_cfi_check_fail_minimal_abort+0xa80>
    758c: a9514ffc     	ldp	x28, x19, [sp, #0x110]
    7590: a9507bfd     	ldp	x29, x30, [sp, #0x100]
    7594: 910483ff     	add	sp, sp, #0x120
    7598: d50323bf     	autiasp
    759c: d65f03c0     	ret
    75a0: 940010b4     	bl	0xb870 <__stack_chk_fail@plt>
    75a4: d503245f     	bti	c
    75a8: d65f03c0     	ret
    75ac: d503245f     	bti	c
    75b0: 14001078     	b	0xb790 <_ZdlPv@plt>
    75b4: d503233f     	paciasp
    75b8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    75bc: f9000bf3     	str	x19, [sp, #0x10]
    75c0: 910003fd     	mov	x29, sp
    75c4: aa0003f3     	mov	x19, x0
    75c8: 52800200     	mov	w0, #0x10               // =16
    75cc: 940010b1     	bl	0xb890 <_Znwm@plt>
    75d0: b0000028     	adrp	x8, 0xc000
    75d4: 9101a108     	add	x8, x8, #0x68
    75d8: 91004109     	add	x9, x8, #0x10
    75dc: f9400668     	ldr	x8, [x19, #0x8]
    75e0: f9400bf3     	ldr	x19, [sp, #0x10]
    75e4: a9002009     	stp	x9, x8, [x0]
    75e8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    75ec: d50323bf     	autiasp
    75f0: d65f03c0     	ret
    75f4: d503245f     	bti	c
    75f8: b0000028     	adrp	x8, 0xc000
    75fc: 9101a108     	add	x8, x8, #0x68
    7600: 91004108     	add	x8, x8, #0x10
    7604: f9000028     	str	x8, [x1]
    7608: f9400408     	ldr	x8, [x0, #0x8]
    760c: f9000428     	str	x8, [x1, #0x8]
    7610: d65f03c0     	ret
    7614: d503233f     	paciasp
    7618: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    761c: f9000bf3     	str	x19, [sp, #0x10]
    7620: 910003fd     	mov	x29, sp
    7624: aa0003f3     	mov	x19, x0
    7628: aa0103e0     	mov	x0, x1
    762c: 9400109d     	bl	0xb8a0 <_ZNK7android8hardware11hidl_string5c_strEv@plt>
    7630: f9400668     	ldr	x8, [x19, #0x8]
    7634: f9400bf3     	ldr	x19, [sp, #0x10]
    7638: f9000100     	str	x0, [x8]
    763c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7640: d50323bf     	autiasp
    7644: d65f03c0     	ret
    7648: d503233f     	paciasp
    764c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    7650: f9000bf3     	str	x19, [sp, #0x10]
    7654: 910003fd     	mov	x29, sp
    7658: aa0003f3     	mov	x19, x0
    765c: 52800200     	mov	w0, #0x10               // =16
    7660: 9400108c     	bl	0xb890 <_Znwm@plt>
    7664: b0000028     	adrp	x8, 0xc000
    7668: 91002108     	add	x8, x8, #0x8
    766c: 91004109     	add	x9, x8, #0x10
    7670: f9400668     	ldr	x8, [x19, #0x8]
    7674: f9400bf3     	ldr	x19, [sp, #0x10]
    7678: a9002009     	stp	x9, x8, [x0]
    767c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7680: d50323bf     	autiasp
    7684: d65f03c0     	ret
    7688: d503245f     	bti	c
    768c: b0000028     	adrp	x8, 0xc000
    7690: 91002108     	add	x8, x8, #0x8
    7694: 91004108     	add	x8, x8, #0x10
    7698: f9000028     	str	x8, [x1]
    769c: f9400408     	ldr	x8, [x0, #0x8]
    76a0: f9000428     	str	x8, [x1, #0x8]
    76a4: d65f03c0     	ret
		...

0000000000008000 <__cfi_check>:
    8000: d503245f     	bti	c
    8004: d2848888     	mov	x8, #0x2444             // =9284
    8008: f2a52488     	movk	x8, #0x2924, lsl #16
    800c: f2d487c8     	movk	x8, #0xa43e, lsl #32
    8010: f2e05668     	movk	x8, #0x2b3, lsl #48
    8014: eb08001f     	cmp	x0, x8
    8018: 5400044d     	b.le	0x80a0 <__cfi_check+0xa0>
    801c: d28e0b08     	mov	x8, #0x7058             // =28760
    8020: f2bddc48     	movk	x8, #0xeee2, lsl #16
    8024: f2c2bdc8     	movk	x8, #0x15ee, lsl #32
    8028: f2eb7d08     	movk	x8, #0x5be8, lsl #48
    802c: eb08001f     	cmp	x0, x8
    8030: 540008ec     	b.gt	0x814c <__cfi_check+0x14c>
    8034: d2882148     	mov	x8, #0x410a             // =16650
    8038: f2bb46a8     	movk	x8, #0xda35, lsl #16
    803c: f2c5a168     	movk	x8, #0x2d0b, lsl #32
    8040: f2e35828     	movk	x8, #0x1ac1, lsl #48
    8044: eb08001f     	cmp	x0, x8
    8048: 54000f6d     	b.le	0x8234 <__cfi_check+0x234>
    804c: d285e2c8     	mov	x8, #0x2f16             // =12054
    8050: f2a45948     	movk	x8, #0x22ca, lsl #16
    8054: f2cb9528     	movk	x8, #0x5ca9, lsl #32
    8058: f2e75628     	movk	x8, #0x3ab1, lsl #48
    805c: eb08001f     	cmp	x0, x8
    8060: 5400192c     	b.gt	0x8384 <__cfi_check+0x384>
    8064: d2882168     	mov	x8, #0x410b             // =16651
    8068: f2bb46a8     	movk	x8, #0xda35, lsl #16
    806c: f2c5a168     	movk	x8, #0x2d0b, lsl #32
    8070: f2e35828     	movk	x8, #0x1ac1, lsl #48
    8074: eb08001f     	cmp	x0, x8
    8078: 54001f00     	b.eq	0x8458 <__cfi_check+0x458>
    807c: d2881b68     	mov	x8, #0x40db             // =16603
    8080: f2a5c2c8     	movk	x8, #0x2e16, lsl #16
    8084: f2c2ae88     	movk	x8, #0x1574, lsl #32
    8088: f2e4abe8     	movk	x8, #0x255f, lsl #48
    808c: eb08001f     	cmp	x0, x8
    8090: 54002081     	b.ne	0x84a0 <__cfi_check+0x4a0>
    8094: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8098: 9118a108     	add	x8, x8, #0x628
    809c: 1400011a     	b	0x8504 <__cfi_check+0x504>
    80a0: d2914e68     	mov	x8, #0x8a73             // =35443
    80a4: f2b4a748     	movk	x8, #0xa53a, lsl #16
    80a8: f2ca0e08     	movk	x8, #0x5070, lsl #32
    80ac: f2fd0a68     	movk	x8, #0xe853, lsl #48
    80b0: eb08001f     	cmp	x0, x8
    80b4: 540008ad     	b.le	0x81c8 <__cfi_check+0x1c8>
    80b8: d2938148     	mov	x8, #0x9c0a             // =39946
    80bc: f2b3fba8     	movk	x8, #0x9fdd, lsl #16
    80c0: f2d68868     	movk	x8, #0xb443, lsl #32
    80c4: f2fe91e8     	movk	x8, #0xf48f, lsl #48
    80c8: eb08001f     	cmp	x0, x8
    80cc: 54000ded     	b.le	0x8288 <__cfi_check+0x288>
    80d0: d286ee48     	mov	x8, #0x3772             // =14194
    80d4: f2be3a88     	movk	x8, #0xf1d4, lsl #16
    80d8: f2c47508     	movk	x8, #0x23a8, lsl #32
    80dc: f2fff0a8     	movk	x8, #0xff85, lsl #48
    80e0: eb08001f     	cmp	x0, x8
    80e4: 540016ec     	b.gt	0x83c0 <__cfi_check+0x3c0>
    80e8: d2938168     	mov	x8, #0x9c0b             // =39947
    80ec: f2b3fba8     	movk	x8, #0x9fdd, lsl #16
    80f0: f2d68868     	movk	x8, #0xb443, lsl #32
    80f4: f2fe91e8     	movk	x8, #0xf48f, lsl #48
    80f8: eb08001f     	cmp	x0, x8
    80fc: 540019e0     	b.eq	0x8438 <__cfi_check+0x438>
    8100: d28e1ea8     	mov	x8, #0x70f5             // =28917
    8104: f2a20fa8     	movk	x8, #0x107d, lsl #16
    8108: f2d82548     	movk	x8, #0xc12a, lsl #32
    810c: f2fef988     	movk	x8, #0xf7cc, lsl #48
    8110: eb08001f     	cmp	x0, x8
    8114: 54001c61     	b.ne	0x84a0 <__cfi_check+0x4a0>
    8118: 90000028     	adrp	x8, 0xc000
    811c: 91002108     	add	x8, x8, #0x8
    8120: cb080028     	sub	x8, x1, x8
    8124: d1004108     	sub	x8, x8, #0x10
    8128: 93c81508     	ror	x8, x8, #0x5
    812c: f1000d1f     	cmp	x8, #0x3
    8130: 54001b88     	b.hi	0x84a0 <__cfi_check+0x4a0>
    8134: 52800029     	mov	w9, #0x1                // =1
    8138: 5280012a     	mov	w10, #0x9               // =9
    813c: 1ac82128     	lsl	w8, w9, w8
    8140: 6a0a011f     	tst	w8, w10
    8144: 54001e41     	b.ne	0x850c <__cfi_check+0x50c>
    8148: 140000d6     	b	0x84a0 <__cfi_check+0x4a0>
    814c: d2901bc8     	mov	x8, #0x80de             // =32990
    8150: f2b54dc8     	movk	x8, #0xaa6e, lsl #16
    8154: f2c2ffc8     	movk	x8, #0x17fe, lsl #32
    8158: f2ec47a8     	movk	x8, #0x623d, lsl #48
    815c: eb08001f     	cmp	x0, x8
    8160: 54000bed     	b.le	0x82dc <__cfi_check+0x2dc>
    8164: d288f608     	mov	x8, #0x47b0             // =18352
    8168: f2aae9a8     	movk	x8, #0x574d, lsl #16
    816c: f2d2cd88     	movk	x8, #0x966c, lsl #32
    8170: f2ee8368     	movk	x8, #0x741b, lsl #48
    8174: eb08001f     	cmp	x0, x8
    8178: 5400142c     	b.gt	0x83fc <__cfi_check+0x3fc>
    817c: d2901be8     	mov	x8, #0x80df             // =32991
    8180: f2b54dc8     	movk	x8, #0xaa6e, lsl #16
    8184: f2c2ffc8     	movk	x8, #0x17fe, lsl #32
    8188: f2ec47a8     	movk	x8, #0x623d, lsl #48
    818c: eb08001f     	cmp	x0, x8
    8190: 540016a0     	b.eq	0x8464 <__cfi_check+0x464>
    8194: d29f0bc8     	mov	x8, #0xf85e             // =63582
    8198: f2aaa8c8     	movk	x8, #0x5546, lsl #16
    819c: f2c21708     	movk	x8, #0x10b8, lsl #32
    81a0: f2edd308     	movk	x8, #0x6e98, lsl #48
    81a4: eb08001f     	cmp	x0, x8
    81a8: 540017c1     	b.ne	0x84a0 <__cfi_check+0x4a0>
    81ac: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    81b0: 9117c108     	add	x8, x8, #0x5f0
    81b4: cb080028     	sub	x8, x1, x8
    81b8: 93c80d08     	ror	x8, x8, #0x3
    81bc: f100091f     	cmp	x8, #0x2
    81c0: 54001a63     	b.lo	0x850c <__cfi_check+0x50c>
    81c4: 140000b7     	b	0x84a0 <__cfi_check+0x4a0>
    81c8: d2818c48     	mov	x8, #0xc62              // =3170
    81cc: f2ba20e8     	movk	x8, #0xd107, lsl #16
    81d0: f2c9bce8     	movk	x8, #0x4de7, lsl #32
    81d4: f2f53248     	movk	x8, #0xa992, lsl #48
    81d8: eb08001f     	cmp	x0, x8
    81dc: 54000aac     	b.gt	0x8330 <__cfi_check+0x330>
    81e0: d28becc8     	mov	x8, #0x5f66             // =24422
    81e4: f2b79b08     	movk	x8, #0xbcd8, lsl #16
    81e8: f2c3b408     	movk	x8, #0x1da0, lsl #32
    81ec: f2f01888     	movk	x8, #0x80c4, lsl #48
    81f0: eb08001f     	cmp	x0, x8
    81f4: 540013e0     	b.eq	0x8470 <__cfi_check+0x470>
    81f8: d28dd188     	mov	x8, #0x6e8c             // =28300
    81fc: f2bfd868     	movk	x8, #0xfec3, lsl #16
    8200: f2c10948     	movk	x8, #0x84a, lsl #32
    8204: f2f1ebc8     	movk	x8, #0x8f5e, lsl #48
    8208: eb08001f     	cmp	x0, x8
    820c: 54001380     	b.eq	0x847c <__cfi_check+0x47c>
    8210: d2959248     	mov	x8, #0xac92             // =44178
    8214: f2abf448     	movk	x8, #0x5fa2, lsl #16
    8218: f2cce7c8     	movk	x8, #0x673e, lsl #32
    821c: f2f2e468     	movk	x8, #0x9723, lsl #48
    8220: eb08001f     	cmp	x0, x8
    8224: 540013e1     	b.ne	0x84a0 <__cfi_check+0x4a0>
    8228: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    822c: 9118c108     	add	x8, x8, #0x630
    8230: 140000b5     	b	0x8504 <__cfi_check+0x504>
    8234: d28488a8     	mov	x8, #0x2445             // =9285
    8238: f2a52488     	movk	x8, #0x2924, lsl #16
    823c: f2d487c8     	movk	x8, #0xa43e, lsl #32
    8240: f2e05668     	movk	x8, #0x2b3, lsl #48
    8244: eb08001f     	cmp	x0, x8
    8248: 54001200     	b.eq	0x8488 <__cfi_check+0x488>
    824c: d2898b68     	mov	x8, #0x4c5b             // =19547
    8250: f2a598c8     	movk	x8, #0x2cc6, lsl #16
    8254: f2c5ad28     	movk	x8, #0x2d69, lsl #32
    8258: f2e06e08     	movk	x8, #0x370, lsl #48
    825c: eb08001f     	cmp	x0, x8
    8260: 54000ec0     	b.eq	0x8438 <__cfi_check+0x438>
    8264: d2889768     	mov	x8, #0x44bb             // =17595
    8268: f2bc0328     	movk	x8, #0xe019, lsl #16
    826c: f2dfe468     	movk	x8, #0xff23, lsl #32
    8270: f2e1eb48     	movk	x8, #0xf5a, lsl #48
    8274: eb08001f     	cmp	x0, x8
    8278: 54001141     	b.ne	0x84a0 <__cfi_check+0x4a0>
    827c: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8280: 911a6108     	add	x8, x8, #0x698
    8284: 140000a0     	b	0x8504 <__cfi_check+0x504>
    8288: d2914e88     	mov	x8, #0x8a74             // =35444
    828c: f2b4a748     	movk	x8, #0xa53a, lsl #16
    8290: f2ca0e08     	movk	x8, #0x5070, lsl #32
    8294: f2fd0a68     	movk	x8, #0xe853, lsl #48
    8298: eb08001f     	cmp	x0, x8
    829c: 54000d60     	b.eq	0x8448 <__cfi_check+0x448>
    82a0: d28b06a8     	mov	x8, #0x5835             // =22581
    82a4: f2a455e8     	movk	x8, #0x22af, lsl #16
    82a8: f2ce8808     	movk	x8, #0x7440, lsl #32
    82ac: f2fd36a8     	movk	x8, #0xe9b5, lsl #48
    82b0: eb08001f     	cmp	x0, x8
    82b4: 54000ca0     	b.eq	0x8448 <__cfi_check+0x448>
    82b8: d29f7408     	mov	x8, #0xfba0             // =64416
    82bc: f2bf5708     	movk	x8, #0xfab8, lsl #16
    82c0: f2dac408     	movk	x8, #0xd620, lsl #32
    82c4: f2fd5748     	movk	x8, #0xeaba, lsl #48
    82c8: eb08001f     	cmp	x0, x8
    82cc: 54000ea1     	b.ne	0x84a0 <__cfi_check+0x4a0>
    82d0: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    82d4: 91180108     	add	x8, x8, #0x600
    82d8: 1400008b     	b	0x8504 <__cfi_check+0x504>
    82dc: d28e0b28     	mov	x8, #0x7059             // =28761
    82e0: f2bddc48     	movk	x8, #0xeee2, lsl #16
    82e4: f2c2bdc8     	movk	x8, #0x15ee, lsl #32
    82e8: f2eb7d08     	movk	x8, #0x5be8, lsl #48
    82ec: eb08001f     	cmp	x0, x8
    82f0: 54000e60     	b.eq	0x84bc <__cfi_check+0x4bc>
    82f4: d28d12c8     	mov	x8, #0x6896             // =26774
    82f8: f2bc0ec8     	movk	x8, #0xe076, lsl #16
    82fc: f2c705a8     	movk	x8, #0x382d, lsl #32
    8300: f2ec2e68     	movk	x8, #0x6173, lsl #48
    8304: eb08001f     	cmp	x0, x8
    8308: 54000e00     	b.eq	0x84c8 <__cfi_check+0x4c8>
    830c: d28822c8     	mov	x8, #0x4116             // =16662
    8310: f2be2aa8     	movk	x8, #0xf155, lsl #16
    8314: f2dda808     	movk	x8, #0xed40, lsl #32
    8318: f2ec34a8     	movk	x8, #0x61a5, lsl #48
    831c: eb08001f     	cmp	x0, x8
    8320: 54000c01     	b.ne	0x84a0 <__cfi_check+0x4a0>
    8324: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8328: 91198108     	add	x8, x8, #0x660
    832c: 14000076     	b	0x8504 <__cfi_check+0x504>
    8330: d2818c68     	mov	x8, #0xc63              // =3171
    8334: f2ba20e8     	movk	x8, #0xd107, lsl #16
    8338: f2c9bce8     	movk	x8, #0x4de7, lsl #32
    833c: f2f53248     	movk	x8, #0xa992, lsl #48
    8340: eb08001f     	cmp	x0, x8
    8344: 54000c80     	b.eq	0x84d4 <__cfi_check+0x4d4>
    8348: d29ef508     	mov	x8, #0xf7a8             // =63400
    834c: f2a59b88     	movk	x8, #0x2cdc, lsl #16
    8350: f2ca35e8     	movk	x8, #0x51af, lsl #32
    8354: f2f7e5a8     	movk	x8, #0xbf2d, lsl #48
    8358: eb08001f     	cmp	x0, x8
    835c: 54000c20     	b.eq	0x84e0 <__cfi_check+0x4e0>
    8360: d28e9d68     	mov	x8, #0x74eb             // =29931
    8364: f2aa9b08     	movk	x8, #0x54d8, lsl #16
    8368: f2c71108     	movk	x8, #0x3888, lsl #32
    836c: f2fb4ec8     	movk	x8, #0xda76, lsl #48
    8370: eb08001f     	cmp	x0, x8
    8374: 54000961     	b.ne	0x84a0 <__cfi_check+0x4a0>
    8378: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    837c: 91186108     	add	x8, x8, #0x618
    8380: 14000061     	b	0x8504 <__cfi_check+0x504>
    8384: d285e2e8     	mov	x8, #0x2f17             // =12055
    8388: f2a45948     	movk	x8, #0x22ca, lsl #16
    838c: f2cb9528     	movk	x8, #0x5ca9, lsl #32
    8390: f2e75628     	movk	x8, #0x3ab1, lsl #48
    8394: eb08001f     	cmp	x0, x8
    8398: 54000ac0     	b.eq	0x84f0 <__cfi_check+0x4f0>
    839c: d295aac8     	mov	x8, #0xad56             // =44374
    83a0: f2bdc608     	movk	x8, #0xee30, lsl #16
    83a4: f2c87c68     	movk	x8, #0x43e3, lsl #32
    83a8: f2ea6048     	movk	x8, #0x5302, lsl #48
    83ac: eb08001f     	cmp	x0, x8
    83b0: 54000781     	b.ne	0x84a0 <__cfi_check+0x4a0>
    83b4: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    83b8: 91184108     	add	x8, x8, #0x610
    83bc: 14000052     	b	0x8504 <__cfi_check+0x504>
    83c0: d286ee68     	mov	x8, #0x3773             // =14195
    83c4: f2be3a88     	movk	x8, #0xf1d4, lsl #16
    83c8: f2c47508     	movk	x8, #0x23a8, lsl #32
    83cc: f2fff0a8     	movk	x8, #0xff85, lsl #48
    83d0: eb08001f     	cmp	x0, x8
    83d4: 54000940     	b.eq	0x84fc <__cfi_check+0x4fc>
    83d8: d28df8a8     	mov	x8, #0x6fc5             // =28613
    83dc: f2aeb848     	movk	x8, #0x75c2, lsl #16
    83e0: f2c2c068     	movk	x8, #0x1603, lsl #32
    83e4: f2e002c8     	movk	x8, #0x16, lsl #48
    83e8: eb08001f     	cmp	x0, x8
    83ec: 540005a1     	b.ne	0x84a0 <__cfi_check+0x4a0>
    83f0: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    83f4: 911a8108     	add	x8, x8, #0x6a0
    83f8: 14000043     	b	0x8504 <__cfi_check+0x504>
    83fc: d288f628     	mov	x8, #0x47b1             // =18353
    8400: f2aae9a8     	movk	x8, #0x574d, lsl #16
    8404: f2d2cd88     	movk	x8, #0x966c, lsl #32
    8408: f2ee8368     	movk	x8, #0x741b, lsl #48
    840c: eb08001f     	cmp	x0, x8
    8410: 54000800     	b.eq	0x8510 <__cfi_check+0x510>
    8414: d28f54a8     	mov	x8, #0x7aa5             // =31397
    8418: f2a6fca8     	movk	x8, #0x37e5, lsl #16
    841c: f2c19708     	movk	x8, #0xcb8, lsl #32
    8420: f2eef868     	movk	x8, #0x77c3, lsl #48
    8424: eb08001f     	cmp	x0, x8
    8428: 540003c1     	b.ne	0x84a0 <__cfi_check+0x4a0>
    842c: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8430: 91174108     	add	x8, x8, #0x5d0
    8434: 14000034     	b	0x8504 <__cfi_check+0x504>
    8438: 90000028     	adrp	x8, 0xc000
    843c: 91066108     	add	x8, x8, #0x198
    8440: 91004108     	add	x8, x8, #0x10
    8444: 14000030     	b	0x8504 <__cfi_check+0x504>
    8448: 90000028     	adrp	x8, 0xc000
    844c: 9102c108     	add	x8, x8, #0xb0
    8450: 91006108     	add	x8, x8, #0x18
    8454: 1400002c     	b	0x8504 <__cfi_check+0x504>
    8458: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    845c: 91188108     	add	x8, x8, #0x620
    8460: 14000029     	b	0x8504 <__cfi_check+0x504>
    8464: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8468: 91176108     	add	x8, x8, #0x5d8
    846c: 14000026     	b	0x8504 <__cfi_check+0x504>
    8470: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8474: 91196108     	add	x8, x8, #0x658
    8478: 14000023     	b	0x8504 <__cfi_check+0x504>
    847c: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8480: 9117a108     	add	x8, x8, #0x5e8
    8484: 14000020     	b	0x8504 <__cfi_check+0x504>
    8488: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    848c: 9119a108     	add	x8, x8, #0x668
    8490: cb080028     	sub	x8, x1, x8
    8494: 93c80d08     	ror	x8, x8, #0x3
    8498: f100191f     	cmp	x8, #0x6
    849c: 54000383     	b.lo	0x850c <__cfi_check+0x50c>
    84a0: d503233f     	paciasp
    84a4: f81f0ffe     	str	x30, [sp, #-0x10]!
    84a8: aa0203e0     	mov	x0, x2
    84ac: 97fff9ec     	bl	0x6c5c <__ubsan_handle_cfi_check_fail_minimal_abort+0x13c>
    84b0: f84107fe     	ldr	x30, [sp], #0x10
    84b4: d50323bf     	autiasp
    84b8: d65f03c0     	ret
    84bc: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    84c0: 91172108     	add	x8, x8, #0x5c8
    84c4: 14000010     	b	0x8504 <__cfi_check+0x504>
    84c8: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    84cc: 91178108     	add	x8, x8, #0x5e0
    84d0: 1400000d     	b	0x8504 <__cfi_check+0x504>
    84d4: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    84d8: 911aa108     	add	x8, x8, #0x6a8
    84dc: 1400000a     	b	0x8504 <__cfi_check+0x504>
    84e0: 90000028     	adrp	x8, 0xc000
    84e4: 9104c108     	add	x8, x8, #0x130
    84e8: 9100e108     	add	x8, x8, #0x38
    84ec: 14000006     	b	0x8504 <__cfi_check+0x504>
    84f0: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    84f4: 91182108     	add	x8, x8, #0x608
    84f8: 14000003     	b	0x8504 <__cfi_check+0x504>
    84fc: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8500: 911ac108     	add	x8, x8, #0x6b0
    8504: eb08003f     	cmp	x1, x8
    8508: 54fffcc1     	b.ne	0x84a0 <__cfi_check+0x4a0>
    850c: d65f03c0     	ret
    8510: f0000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    8514: 9118e108     	add	x8, x8, #0x638
    8518: cb080028     	sub	x8, x1, x8
    851c: 93c80d08     	ror	x8, x8, #0x3
    8520: f100111f     	cmp	x8, #0x4
    8524: 54ffff43     	b.lo	0x850c <__cfi_check+0x50c>
    8528: 17ffffde     	b	0x84a0 <__cfi_check+0x4a0>
    852c: d503245f     	bti	c
    8530: b0000028     	adrp	x8, 0xd000
    8534: 39608108     	ldrb	w8, [x8, #0x820]
    8538: 7100051f     	cmp	w8, #0x1
    853c: 54000101     	b.ne	0x855c <__cfi_check+0x55c>
    8540: b0000028     	adrp	x8, 0xd000
    8544: b0000029     	adrp	x9, 0xd000
    8548: 39609108     	ldrb	w8, [x8, #0x824]
    854c: 3960a129     	ldrb	w9, [x9, #0x828]
    8550: 0a090108     	and	w8, w8, w9
    8554: 12000100     	and	w0, w8, #0x1
    8558: d65f03c0     	ret
    855c: 2a1f03e0     	mov	w0, wzr
    8560: d65f03c0     	ret
    8564: d503233f     	paciasp
    8568: d101c3ff     	sub	sp, sp, #0x70
    856c: a9037bfd     	stp	x29, x30, [sp, #0x30]
    8570: f90023f7     	str	x23, [sp, #0x40]
    8574: a90557f6     	stp	x22, x21, [sp, #0x50]
    8578: a9064ff4     	stp	x20, x19, [sp, #0x60]
    857c: 9100c3fd     	add	x29, sp, #0x30
    8580: d53bd055     	mrs	x21, TPIDR_EL0
    8584: f94016a8     	ldr	x8, [x21, #0x28]
    8588: f81f83a8     	stur	x8, [x29, #-0x8]
    858c: 90000028     	adrp	x8, 0xc000
    8590: f9426908     	ldr	x8, [x8, #0x4d0]
    8594: f9400108     	ldr	x8, [x8]
    8598: b4000068     	cbz	x8, 0x85a4 <__cfi_check+0x5a4>
    859c: 52800020     	mov	w0, #0x1                // =1
    85a0: 1400007c     	b	0x8790 <__cfi_check+0x790>
    85a4: f0ffffc1     	adrp	x1, 0x3000
    85a8: f0ffffc2     	adrp	x2, 0x3000
    85ac: 913fc021     	add	x1, x1, #0xff0
    85b0: 912ae442     	add	x2, x2, #0xab9
    85b4: 52800060     	mov	w0, #0x3                // =3
    85b8: 94000c7a     	bl	0xb7a0 <__android_log_print@plt>
    85bc: 528001c8     	mov	w8, #0xe                // =14
    85c0: 528cac89     	mov	w9, #0x6564             // =25956
    85c4: 528eac2a     	mov	w10, #0x7561            // =30049
    85c8: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    85cc: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    85d0: 72ae8d8a     	movk	w10, #0x746c, lsl #16
    85d4: 390023e8     	strb	w8, [sp, #0x8]
    85d8: d10043a8     	sub	x8, x29, #0x10
    85dc: 910023e0     	add	x0, sp, #0x8
    85e0: 2a1f03e1     	mov	w1, wzr
    85e4: f9000fff     	str	xzr, [sp, #0x18]
    85e8: b80093e9     	stur	w9, [sp, #0x9]
    85ec: b9000fea     	str	w10, [sp, #0xc]
    85f0: 390043ff     	strb	wzr, [sp, #0x10]
    85f4: 94000caf     	bl	0xb8b0 <_ZN6vendor3qti15esepowermanager4V1_116IEsePowerManager13tryGetServiceERKNSt3__112basic_stringIcNS4_11char_traitsIcEENS4_9allocatorIcEEEEb@plt>
    85f8: 90000034     	adrp	x20, 0xc000
    85fc: f9426e94     	ldr	x20, [x20, #0x4d8]
    8600: 90000036     	adrp	x22, 0xc000
    8604: 9104c2d6     	add	x22, x22, #0x130
    8608: f9400297     	ldr	x23, [x20]
    860c: b4000197     	cbz	x23, 0x863c <__cfi_check+0x63c>
    8610: f94002e8     	ldr	x8, [x23]
    8614: f85e8108     	ldur	x8, [x8, #-0x18]
    8618: 8b0802f3     	add	x19, x23, x8
    861c: f9400261     	ldr	x1, [x19]
    8620: 9100e2c8     	add	x8, x22, #0x38
    8624: eb08003f     	cmp	x1, x8
    8628: 54000ca1     	b.ne	0x87bc <__cfi_check+0x7bc>
    862c: 90000021     	adrp	x1, 0xc000
    8630: f9426c21     	ldr	x1, [x1, #0x4d8]
    8634: aa1303e0     	mov	x0, x19
    8638: 94000c42     	bl	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    863c: f9400288     	ldr	x8, [x20]
    8640: eb0802ff     	cmp	x23, x8
    8644: 54000040     	b.eq	0x864c <__cfi_check+0x64c>
    8648: 94000c4e     	bl	0xb780 <_ZN7android14sp_report_raceEv@plt>
    864c: f85f03a8     	ldur	x8, [x29, #-0x10]
    8650: f81f03bf     	stur	xzr, [x29, #-0x10]
    8654: 90000033     	adrp	x19, 0xc000
    8658: aa1403e1     	mov	x1, x20
    865c: f9000288     	str	x8, [x20]
    8660: f9426a73     	ldr	x19, [x19, #0x4d0]
    8664: aa1303e0     	mov	x0, x19
    8668: 94000c96     	bl	0xb8c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE@plt>
    866c: f85f03a8     	ldur	x8, [x29, #-0x10]
    8670: b4000148     	cbz	x8, 0x8698 <__cfi_check+0x698>
    8674: f9400109     	ldr	x9, [x8]
    8678: f85e8129     	ldur	x9, [x9, #-0x18]
    867c: 8b090100     	add	x0, x8, x9
    8680: f9400001     	ldr	x1, [x0]
    8684: 9100e2c8     	add	x8, x22, #0x38
    8688: eb08003f     	cmp	x1, x8
    868c: 54000a41     	b.ne	0x87d4 <__cfi_check+0x7d4>
    8690: d10043a1     	sub	x1, x29, #0x10
    8694: 94000c2b     	bl	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    8698: 394023e8     	ldrb	w8, [sp, #0x8]
    869c: 36000068     	tbz	w8, #0x0, 0x86a8 <__cfi_check+0x6a8>
    86a0: f9400fe0     	ldr	x0, [sp, #0x18]
    86a4: 94000c3b     	bl	0xb790 <_ZdlPv@plt>
    86a8: f9400288     	ldr	x8, [x20]
    86ac: b50006c8     	cbnz	x8, 0x8784 <__cfi_check+0x784>
    86b0: f0ffffc1     	adrp	x1, 0x3000
    86b4: 90ffffe2     	adrp	x2, 0x4000
    86b8: 913fc021     	add	x1, x1, #0xff0
    86bc: 9100c842     	add	x2, x2, #0x32
    86c0: 528000c0     	mov	w0, #0x6                // =6
    86c4: 94000c37     	bl	0xb7a0 <__android_log_print@plt>
    86c8: 528001c8     	mov	w8, #0xe                // =14
    86cc: 528cac89     	mov	w9, #0x6564             // =25956
    86d0: 528eac2a     	mov	w10, #0x7561            // =30049
    86d4: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    86d8: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    86dc: 72ae8d8a     	movk	w10, #0x746c, lsl #16
    86e0: 390023e8     	strb	w8, [sp, #0x8]
    86e4: d10043a8     	sub	x8, x29, #0x10
    86e8: 910023e0     	add	x0, sp, #0x8
    86ec: 2a1f03e1     	mov	w1, wzr
    86f0: f9000fff     	str	xzr, [sp, #0x18]
    86f4: b80093e9     	stur	w9, [sp, #0x9]
    86f8: b9000fea     	str	w10, [sp, #0xc]
    86fc: 390043ff     	strb	wzr, [sp, #0x10]
    8700: 94000c74     	bl	0xb8d0 <_ZN6vendor3qti15esepowermanager4V1_016IEsePowerManager13tryGetServiceERKNSt3__112basic_stringIcNS4_11char_traitsIcEENS4_9allocatorIcEEEEb@plt>
    8704: f9400277     	ldr	x23, [x19]
    8708: b4000197     	cbz	x23, 0x8738 <__cfi_check+0x738>
    870c: f94002e8     	ldr	x8, [x23]
    8710: f85e8108     	ldur	x8, [x8, #-0x18]
    8714: 8b0802f4     	add	x20, x23, x8
    8718: f9400281     	ldr	x1, [x20]
    871c: 9100e2c8     	add	x8, x22, #0x38
    8720: eb08003f     	cmp	x1, x8
    8724: 54000681     	b.ne	0x87f4 <__cfi_check+0x7f4>
    8728: 90000021     	adrp	x1, 0xc000
    872c: f9426821     	ldr	x1, [x1, #0x4d0]
    8730: aa1403e0     	mov	x0, x20
    8734: 94000c03     	bl	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    8738: f9400268     	ldr	x8, [x19]
    873c: eb0802ff     	cmp	x23, x8
    8740: 54000040     	b.eq	0x8748 <__cfi_check+0x748>
    8744: 94000c0f     	bl	0xb780 <_ZN7android14sp_report_raceEv@plt>
    8748: f85f03a8     	ldur	x8, [x29, #-0x10]
    874c: 394023e9     	ldrb	w9, [sp, #0x8]
    8750: f81f03bf     	stur	xzr, [x29, #-0x10]
    8754: f9000268     	str	x8, [x19]
    8758: 36000089     	tbz	w9, #0x0, 0x8768 <__cfi_check+0x768>
    875c: f9400fe0     	ldr	x0, [sp, #0x18]
    8760: 94000c0c     	bl	0xb790 <_ZdlPv@plt>
    8764: f9400268     	ldr	x8, [x19]
    8768: b50000e8     	cbnz	x8, 0x8784 <__cfi_check+0x784>
    876c: f0ffffc1     	adrp	x1, 0x3000
    8770: f0ffffc2     	adrp	x2, 0x3000
    8774: 913fc021     	add	x1, x1, #0xff0
    8778: 911d6842     	add	x2, x2, #0x75a
    877c: 528000c0     	mov	w0, #0x6                // =6
    8780: 94000c08     	bl	0xb7a0 <__android_log_print@plt>
    8784: f9400268     	ldr	x8, [x19]
    8788: f100011f     	cmp	x8, #0x0
    878c: 1a9f07e0     	cset	w0, ne
    8790: f94016a8     	ldr	x8, [x21, #0x28]
    8794: f85f83a9     	ldur	x9, [x29, #-0x8]
    8798: eb09011f     	cmp	x8, x9
    879c: 54000381     	b.ne	0x880c <__cfi_check+0x80c>
    87a0: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    87a4: a94557f6     	ldp	x22, x21, [sp, #0x50]
    87a8: f94023f7     	ldr	x23, [sp, #0x40]
    87ac: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    87b0: 9101c3ff     	add	sp, sp, #0x70
    87b4: d50323bf     	autiasp
    87b8: d65f03c0     	ret
    87bc: d29ef500     	mov	x0, #0xf7a8             // =63400
    87c0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    87c4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    87c8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    87cc: 94000be1     	bl	0xb750 <__cfi_slowpath@plt>
    87d0: 17ffff97     	b	0x862c <__cfi_check+0x62c>
    87d4: aa0003f7     	mov	x23, x0
    87d8: d29ef500     	mov	x0, #0xf7a8             // =63400
    87dc: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    87e0: f2ca35e0     	movk	x0, #0x51af, lsl #32
    87e4: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    87e8: 94000bda     	bl	0xb750 <__cfi_slowpath@plt>
    87ec: aa1703e0     	mov	x0, x23
    87f0: 17ffffa8     	b	0x8690 <__cfi_check+0x690>
    87f4: d29ef500     	mov	x0, #0xf7a8             // =63400
    87f8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    87fc: f2ca35e0     	movk	x0, #0x51af, lsl #32
    8800: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    8804: 94000bd3     	bl	0xb750 <__cfi_slowpath@plt>
    8808: 17ffffc8     	b	0x8728 <__cfi_check+0x728>
    880c: 94000c19     	bl	0xb870 <__stack_chk_fail@plt>

0000000000008810 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE>:
    8810: d503233f     	paciasp
    8814: d10103ff     	sub	sp, sp, #0x40
    8818: a9017bfd     	stp	x29, x30, [sp, #0x10]
    881c: a90257f6     	stp	x22, x21, [sp, #0x20]
    8820: a9034ff4     	stp	x20, x19, [sp, #0x30]
    8824: 910043fd     	add	x29, sp, #0x10
    8828: f9400015     	ldr	x21, [x0]
    882c: f9400034     	ldr	x20, [x1]
    8830: 90000036     	adrp	x22, 0xc000
    8834: aa0003f3     	mov	x19, x0
    8838: 9104c2d6     	add	x22, x22, #0x130
    883c: b4000154     	cbz	x20, 0x8864 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x54>
    8840: f9400288     	ldr	x8, [x20]
    8844: f85e8108     	ldur	x8, [x8, #-0x18]
    8848: 8b080280     	add	x0, x20, x8
    884c: f9400001     	ldr	x1, [x0]
    8850: 9100e2c8     	add	x8, x22, #0x38
    8854: eb08003f     	cmp	x1, x8
    8858: 54000321     	b.ne	0x88bc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xac>
    885c: aa1303e1     	mov	x1, x19
    8860: 94000c20     	bl	0xb8e0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    8864: b4000155     	cbz	x21, 0x888c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x7c>
    8868: f94002a8     	ldr	x8, [x21]
    886c: f85e8108     	ldur	x8, [x8, #-0x18]
    8870: 8b0802a0     	add	x0, x21, x8
    8874: f9400001     	ldr	x1, [x0]
    8878: 9100e2c8     	add	x8, x22, #0x38
    887c: eb08003f     	cmp	x1, x8
    8880: 540002e1     	b.ne	0x88dc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xcc>
    8884: aa1303e1     	mov	x1, x19
    8888: 94000bae     	bl	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    888c: f9400268     	ldr	x8, [x19]
    8890: eb0802bf     	cmp	x21, x8
    8894: 54000040     	b.eq	0x889c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x8c>
    8898: 94000bba     	bl	0xb780 <_ZN7android14sp_report_raceEv@plt>
    889c: f9000274     	str	x20, [x19]
    88a0: aa1303e0     	mov	x0, x19
    88a4: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    88a8: a94257f6     	ldp	x22, x21, [sp, #0x20]
    88ac: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    88b0: 910103ff     	add	sp, sp, #0x40
    88b4: d50323bf     	autiasp
    88b8: d65f03c0     	ret
    88bc: f90007e0     	str	x0, [sp, #0x8]
    88c0: d29ef500     	mov	x0, #0xf7a8             // =63400
    88c4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    88c8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    88cc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    88d0: 94000ba0     	bl	0xb750 <__cfi_slowpath@plt>
    88d4: f94007e0     	ldr	x0, [sp, #0x8]
    88d8: 17ffffe1     	b	0x885c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x4c>
    88dc: aa0003f6     	mov	x22, x0
    88e0: d29ef500     	mov	x0, #0xf7a8             // =63400
    88e4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    88e8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    88ec: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    88f0: 94000b98     	bl	0xb750 <__cfi_slowpath@plt>
    88f4: aa1603e0     	mov	x0, x22
    88f8: 17ffffe3     	b	0x8884 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x74>
    88fc: d503233f     	paciasp
    8900: d10183ff     	sub	sp, sp, #0x60
    8904: a9037bfd     	stp	x29, x30, [sp, #0x30]
    8908: f90023f5     	str	x21, [sp, #0x40]
    890c: a9054ff4     	stp	x20, x19, [sp, #0x50]
    8910: 9100c3fd     	add	x29, sp, #0x30
    8914: d53bd055     	mrs	x21, TPIDR_EL0
    8918: f94016a8     	ldr	x8, [x21, #0x28]
    891c: f81f83a8     	stur	x8, [x29, #-0x8]
    8920: 94000bf4     	bl	0xb8f0 <_Z9esepmInitv@plt>
    8924: 360002a0     	tbz	w0, #0x0, 0x8978 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x168>
    8928: 90000028     	adrp	x8, 0xc000
    892c: f9426908     	ldr	x8, [x8, #0x4d0]
    8930: d294ff20     	mov	x0, #0xa7f9             // =43001
    8934: f2b4b080     	movk	x0, #0xa584, lsl #16
    8938: f2da43c0     	movk	x0, #0xd21e, lsl #32
    893c: f9400113     	ldr	x19, [x8]
    8940: f2f4a3a0     	movk	x0, #0xa51d, lsl #48
    8944: f9400274     	ldr	x20, [x19]
    8948: aa1403e1     	mov	x1, x20
    894c: 94000b81     	bl	0xb750 <__cfi_slowpath@plt>
    8950: f9403e89     	ldr	x9, [x20, #0x78]
    8954: 910003e8     	mov	x8, sp
    8958: aa1303e0     	mov	x0, x19
    895c: d63f0120     	blr	x9
    8960: 910003e0     	mov	x0, sp
    8964: 94000be7     	bl	0xb900 <_ZNK7android8hardware7details13return_status16onValueRetrievalEv@plt>
    8968: b94027f3     	ldr	w19, [sp, #0x24]
    896c: 910003e0     	mov	x0, sp
    8970: 94000b90     	bl	0xb7b0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    8974: 14000008     	b	0x8994 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x184>
    8978: f0ffffc1     	adrp	x1, 0x3000
    897c: 90ffffe2     	adrp	x2, 0x4000
    8980: 913fc021     	add	x1, x1, #0xff0
    8984: 91020c42     	add	x2, x2, #0x83
    8988: 528000c0     	mov	w0, #0x6                // =6
    898c: 94000b85     	bl	0xb7a0 <__android_log_print@plt>
    8990: 12800013     	mov	w19, #-0x1              // =-1
    8994: f94016a8     	ldr	x8, [x21, #0x28]
    8998: f85f83a9     	ldur	x9, [x29, #-0x8]
    899c: eb09011f     	cmp	x8, x9
    89a0: 54000101     	b.ne	0x89c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b0>
    89a4: 2a1303e0     	mov	w0, w19
    89a8: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    89ac: f94023f5     	ldr	x21, [sp, #0x40]
    89b0: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    89b4: 910183ff     	add	sp, sp, #0x60
    89b8: d50323bf     	autiasp
    89bc: d65f03c0     	ret
    89c0: 94000bac     	bl	0xb870 <__stack_chk_fail@plt>
    89c4: d503233f     	paciasp
    89c8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    89cc: f9000bf3     	str	x19, [sp, #0x10]
    89d0: 910003fd     	mov	x29, sp
    89d4: 2a0003f3     	mov	w19, w0
    89d8: b0000020     	adrp	x0, 0xd000
    89dc: 911fa000     	add	x0, x0, #0x7e8
    89e0: 94000bcc     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    89e4: b0000028     	adrp	x8, 0xd000
    89e8: 39608108     	ldrb	w8, [x8, #0x820]
    89ec: 37000108     	tbnz	w8, #0x0, 0x8a0c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1fc>
    89f0: b0000028     	adrp	x8, 0xd000
    89f4: 39609108     	ldrb	w8, [x8, #0x824]
    89f8: 370000a8     	tbnz	w8, #0x0, 0x8a0c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1fc>
    89fc: b0000028     	adrp	x8, 0xd000
    8a00: 3960a108     	ldrb	w8, [x8, #0x828]
    8a04: 7100051f     	cmp	w8, #0x1
    8a08: 54000181     	b.ne	0x8a38 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x228>
    8a0c: 2a1303e0     	mov	w0, w19
    8a10: 94000012     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    8a14: 2a0003f3     	mov	w19, w0
    8a18: b0000020     	adrp	x0, 0xd000
    8a1c: 911fa000     	add	x0, x0, #0x7e8
    8a20: 94000bc0     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    8a24: 2a1303e0     	mov	w0, w19
    8a28: f9400bf3     	ldr	x19, [sp, #0x10]
    8a2c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8a30: d50323bf     	autiasp
    8a34: d65f03c0     	ret
    8a38: f0ffffc1     	adrp	x1, 0x3000
    8a3c: f0ffffc2     	adrp	x2, 0x3000
    8a40: 913fc021     	add	x1, x1, #0xff0
    8a44: 91068042     	add	x2, x2, #0x1a0
    8a48: 528000c0     	mov	w0, #0x6                // =6
    8a4c: 94000b55     	bl	0xb7a0 <__android_log_print@plt>
    8a50: 2a1f03f3     	mov	w19, wzr
    8a54: 17fffff1     	b	0x8a18 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x208>
    8a58: d503233f     	paciasp
    8a5c: d101c3ff     	sub	sp, sp, #0x70
    8a60: a9037bfd     	stp	x29, x30, [sp, #0x30]
    8a64: a9045ff8     	stp	x24, x23, [sp, #0x40]
    8a68: a90557f6     	stp	x22, x21, [sp, #0x50]
    8a6c: a9064ff4     	stp	x20, x19, [sp, #0x60]
    8a70: 9100c3fd     	add	x29, sp, #0x30
    8a74: d53bd056     	mrs	x22, TPIDR_EL0
    8a78: f94016c8     	ldr	x8, [x22, #0x28]
    8a7c: f0ffffc1     	adrp	x1, 0x3000
    8a80: f0ffffc2     	adrp	x2, 0x3000
    8a84: f0ffffc3     	adrp	x3, 0x3000
    8a88: 2a0003f4     	mov	w20, w0
    8a8c: 913fc021     	add	x1, x1, #0xff0
    8a90: 91366842     	add	x2, x2, #0xd9a
    8a94: 913f9c63     	add	x3, x3, #0xfe7
    8a98: 528000c0     	mov	w0, #0x6                // =6
    8a9c: f81f83a8     	stur	x8, [x29, #-0x8]
    8aa0: 94000b40     	bl	0xb7a0 <__android_log_print@plt>
    8aa4: 340004b4     	cbz	w20, 0x8b38 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x328>
    8aa8: f0ffffd3     	adrp	x19, 0x3000
    8aac: 913fc273     	add	x19, x19, #0xff0
    8ab0: f0ffffc2     	adrp	x2, 0x3000
    8ab4: 911b0442     	add	x2, x2, #0x6c1
    8ab8: 528000c0     	mov	w0, #0x6                // =6
    8abc: aa1303e1     	mov	x1, x19
    8ac0: 2a1403e3     	mov	w3, w20
    8ac4: 94000b37     	bl	0xb7a0 <__android_log_print@plt>
    8ac8: f0ffffc2     	adrp	x2, 0x3000
    8acc: f0ffffc3     	adrp	x3, 0x3000
    8ad0: 9131bc42     	add	x2, x2, #0xc6f
    8ad4: 913f9c63     	add	x3, x3, #0xfe7
    8ad8: 528000c0     	mov	w0, #0x6                // =6
    8adc: aa1303e1     	mov	x1, x19
    8ae0: 94000b30     	bl	0xb7a0 <__android_log_print@plt>
    8ae4: 52860028     	mov	w8, #0x3001             // =12289
    8ae8: 72b00008     	movk	w8, #0x8000, lsl #16
    8aec: 6b08029f     	cmp	w20, w8
    8af0: 54000341     	b.ne	0x8b58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x348>
    8af4: f0ffffc1     	adrp	x1, 0x3000
    8af8: f0ffffc2     	adrp	x2, 0x3000
    8afc: f0ffffc3     	adrp	x3, 0x3000
    8b00: 913fc021     	add	x1, x1, #0xff0
    8b04: 9126a042     	add	x2, x2, #0x9a8
    8b08: 913f9c63     	add	x3, x3, #0xfe7
    8b0c: 528000c0     	mov	w0, #0x6                // =6
    8b10: 94000b24     	bl	0xb7a0 <__android_log_print@plt>
    8b14: 94000b87     	bl	0xb930 <_Z14ese_cold_resetv@plt>
    8b18: 34000200     	cbz	w0, 0x8b58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x348>
    8b1c: f0ffffc1     	adrp	x1, 0x3000
    8b20: f0ffffc2     	adrp	x2, 0x3000
    8b24: 913fc021     	add	x1, x1, #0xff0
    8b28: 911bd442     	add	x2, x2, #0x6f5
    8b2c: 528000c0     	mov	w0, #0x6                // =6
    8b30: 94000b1c     	bl	0xb7a0 <__android_log_print@plt>
    8b34: 14000009     	b	0x8b58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x348>
    8b38: f0ffffc1     	adrp	x1, 0x3000
    8b3c: f0ffffc2     	adrp	x2, 0x3000
    8b40: f0ffffc3     	adrp	x3, 0x3000
    8b44: 913fc021     	add	x1, x1, #0xff0
    8b48: 9131bc42     	add	x2, x2, #0xc6f
    8b4c: 913f9c63     	add	x3, x3, #0xfe7
    8b50: 528000c0     	mov	w0, #0x6                // =6
    8b54: 94000b13     	bl	0xb7a0 <__android_log_print@plt>
    8b58: b0000022     	adrp	x2, 0xd000
    8b5c: b0000020     	adrp	x0, 0xd000
    8b60: b0000023     	adrp	x3, 0xd000
    8b64: 52800041     	mov	w1, #0x2                // =2
    8b68: 9120c042     	add	x2, x2, #0x830
    8b6c: 91228000     	add	x0, x0, #0x8a0
    8b70: 9122a063     	add	x3, x3, #0x8a8
    8b74: 72a20001     	movk	w1, #0x1000, lsl #16
    8b78: b900045f     	str	wzr, [x2, #0x4]
    8b7c: 94000b71     	bl	0xb940 <TEEC_InvokeCommand@plt>
    8b80: 2a0003f3     	mov	w19, w0
    8b84: 35000134     	cbnz	w20, 0x8ba8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x398>
    8b88: 34000113     	cbz	w19, 0x8ba8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x398>
    8b8c: f0ffffc1     	adrp	x1, 0x3000
    8b90: f0ffffc2     	adrp	x2, 0x3000
    8b94: 913fc021     	add	x1, x1, #0xff0
    8b98: 910a8842     	add	x2, x2, #0x2a2
    8b9c: 528000c0     	mov	w0, #0x6                // =6
    8ba0: 2a1303e3     	mov	w3, w19
    8ba4: 94000aff     	bl	0xb7a0 <__android_log_print@plt>
    8ba8: b0000037     	adrp	x23, 0xd000
    8bac: 396092e8     	ldrb	w8, [x23, #0x824]
    8bb0: 7100051f     	cmp	w8, #0x1
    8bb4: 54000181     	b.ne	0x8be4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x3d4>
    8bb8: f0ffffc1     	adrp	x1, 0x3000
    8bbc: f0ffffc2     	adrp	x2, 0x3000
    8bc0: f0ffffc3     	adrp	x3, 0x3000
    8bc4: 913fc021     	add	x1, x1, #0xff0
    8bc8: 912e3042     	add	x2, x2, #0xb8c
    8bcc: 913f9c63     	add	x3, x3, #0xfe7
    8bd0: 52800060     	mov	w0, #0x3                // =3
    8bd4: 94000af3     	bl	0xb7a0 <__android_log_print@plt>
    8bd8: b0000020     	adrp	x0, 0xd000
    8bdc: 91228000     	add	x0, x0, #0x8a0
    8be0: 94000b5c     	bl	0xb950 <TEEC_CloseSession@plt>
    8be4: b0000038     	adrp	x24, 0xd000
    8be8: 39608308     	ldrb	w8, [x24, #0x820]
    8bec: 7100051f     	cmp	w8, #0x1
    8bf0: 54000181     	b.ne	0x8c20 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x410>
    8bf4: f0ffffc1     	adrp	x1, 0x3000
    8bf8: f0ffffc2     	adrp	x2, 0x3000
    8bfc: f0ffffc3     	adrp	x3, 0x3000
    8c00: 913fc021     	add	x1, x1, #0xff0
    8c04: 9114a042     	add	x2, x2, #0x528
    8c08: 913f9c63     	add	x3, x3, #0xfe7
    8c0c: 52800060     	mov	w0, #0x3                // =3
    8c10: 94000ae4     	bl	0xb7a0 <__android_log_print@plt>
    8c14: b0000020     	adrp	x0, 0xd000
    8c18: 9122c000     	add	x0, x0, #0x8b0
    8c1c: 94000b51     	bl	0xb960 <TEEC_FinalizeContext@plt>
    8c20: f0ffffc1     	adrp	x1, 0x3000
    8c24: f0ffffc2     	adrp	x2, 0x3000
    8c28: 913fc021     	add	x1, x1, #0xff0
    8c2c: 9138b842     	add	x2, x2, #0xe2e
    8c30: 52800060     	mov	w0, #0x3                // =3
    8c34: 94000adb     	bl	0xb7a0 <__android_log_print@plt>
    8c38: 94000b2e     	bl	0xb8f0 <_Z9esepmInitv@plt>
    8c3c: 36000380     	tbz	w0, #0x0, 0x8cac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x49c>
    8c40: 90000028     	adrp	x8, 0xc000
    8c44: f9426908     	ldr	x8, [x8, #0x4d0]
    8c48: d294ff20     	mov	x0, #0xa7f9             // =43001
    8c4c: f2b4b080     	movk	x0, #0xa584, lsl #16
    8c50: f2da43c0     	movk	x0, #0xd21e, lsl #32
    8c54: f9400114     	ldr	x20, [x8]
    8c58: f2f4a3a0     	movk	x0, #0xa51d, lsl #48
    8c5c: f9400295     	ldr	x21, [x20]
    8c60: aa1503e1     	mov	x1, x21
    8c64: 94000abb     	bl	0xb750 <__cfi_slowpath@plt>
    8c68: f9403aa9     	ldr	x9, [x21, #0x70]
    8c6c: 910003e8     	mov	x8, sp
    8c70: aa1403e0     	mov	x0, x20
    8c74: d63f0120     	blr	x9
    8c78: 910003e0     	mov	x0, sp
    8c7c: 94000b21     	bl	0xb900 <_ZNK7android8hardware7details13return_status16onValueRetrievalEv@plt>
    8c80: b94027f4     	ldr	w20, [sp, #0x24]
    8c84: 910003e0     	mov	x0, sp
    8c88: 94000aca     	bl	0xb7b0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    8c8c: 340001d4     	cbz	w20, 0x8cc4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x4b4>
    8c90: f0ffffc1     	adrp	x1, 0x3000
    8c94: f0ffffc2     	adrp	x2, 0x3000
    8c98: 913fc021     	add	x1, x1, #0xff0
    8c9c: 91278042     	add	x2, x2, #0x9e0
    8ca0: 528000c0     	mov	w0, #0x6                // =6
    8ca4: 94000abf     	bl	0xb7a0 <__android_log_print@plt>
    8ca8: 14000009     	b	0x8ccc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x4bc>
    8cac: f0ffffc1     	adrp	x1, 0x3000
    8cb0: 90ffffe2     	adrp	x2, 0x4000
    8cb4: 913fc021     	add	x1, x1, #0xff0
    8cb8: 91020c42     	add	x2, x2, #0x83
    8cbc: 528000c0     	mov	w0, #0x6                // =6
    8cc0: 94000ab8     	bl	0xb7a0 <__android_log_print@plt>
    8cc4: b0000028     	adrp	x8, 0xd000
    8cc8: 3922e11f     	strb	wzr, [x8, #0x8b8]
    8ccc: f0ffffc1     	adrp	x1, 0x3000
    8cd0: f0ffffc2     	adrp	x2, 0x3000
    8cd4: f0ffffc3     	adrp	x3, 0x3000
    8cd8: b0000028     	adrp	x8, 0xd000
    8cdc: 913fc021     	add	x1, x1, #0xff0
    8ce0: 91324042     	add	x2, x2, #0xc90
    8ce4: 913f9c63     	add	x3, x3, #0xfe7
    8ce8: 528000c0     	mov	w0, #0x6                // =6
    8cec: 392092ff     	strb	wzr, [x23, #0x824]
    8cf0: 3920a11f     	strb	wzr, [x8, #0x828]
    8cf4: 3920831f     	strb	wzr, [x24, #0x820]
    8cf8: 94000aaa     	bl	0xb7a0 <__android_log_print@plt>
    8cfc: f94016c8     	ldr	x8, [x22, #0x28]
    8d00: f85f83a9     	ldur	x9, [x29, #-0x8]
    8d04: eb09011f     	cmp	x8, x9
    8d08: 54000121     	b.ne	0x8d2c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x51c>
    8d0c: 2a1303e0     	mov	w0, w19
    8d10: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    8d14: a94557f6     	ldp	x22, x21, [sp, #0x50]
    8d18: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    8d1c: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    8d20: 9101c3ff     	add	sp, sp, #0x70
    8d24: d50323bf     	autiasp
    8d28: d65f03c0     	ret
    8d2c: 94000ad1     	bl	0xb870 <__stack_chk_fail@plt>
    8d30: d503233f     	paciasp
    8d34: d101c3ff     	sub	sp, sp, #0x70
    8d38: a9047bfd     	stp	x29, x30, [sp, #0x40]
    8d3c: a90557f6     	stp	x22, x21, [sp, #0x50]
    8d40: a9064ff4     	stp	x20, x19, [sp, #0x60]
    8d44: 910103fd     	add	x29, sp, #0x40
    8d48: d53bd055     	mrs	x21, TPIDR_EL0
    8d4c: f94016a8     	ldr	x8, [x21, #0x28]
    8d50: b0000020     	adrp	x0, 0xd000
    8d54: 911fa000     	add	x0, x0, #0x7e8
    8d58: f81f83a8     	stur	x8, [x29, #-0x8]
    8d5c: 94000aed     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    8d60: f0ffffc1     	adrp	x1, 0x3000
    8d64: f0ffffc2     	adrp	x2, 0x3000
    8d68: f0ffffc3     	adrp	x3, 0x3000
    8d6c: 913fc021     	add	x1, x1, #0xff0
    8d70: 91366842     	add	x2, x2, #0xd9a
    8d74: 91073463     	add	x3, x3, #0x1cd
    8d78: 528000c0     	mov	w0, #0x6                // =6
    8d7c: 94000a89     	bl	0xb7a0 <__android_log_print@plt>
    8d80: b0000033     	adrp	x19, 0xd000
    8d84: 39608268     	ldrb	w8, [x19, #0x820]
    8d88: 7100051f     	cmp	w8, #0x1
    8d8c: 54000141     	b.ne	0x8db4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x5a4>
    8d90: b0000028     	adrp	x8, 0xd000
    8d94: 39609108     	ldrb	w8, [x8, #0x824]
    8d98: 7100051f     	cmp	w8, #0x1
    8d9c: 54000441     	b.ne	0x8e24 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x614>
    8da0: b0000028     	adrp	x8, 0xd000
    8da4: 3960a108     	ldrb	w8, [x8, #0x828]
    8da8: 360003e8     	tbz	w8, #0x0, 0x8e24 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x614>
    8dac: 2a1f03f3     	mov	w19, wzr
    8db0: 140000f5     	b	0x9184 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x974>
    8db4: f0ffffc1     	adrp	x1, 0x3000
    8db8: f0ffffc2     	adrp	x2, 0x3000
    8dbc: f0ffffc3     	adrp	x3, 0x3000
    8dc0: 913fc021     	add	x1, x1, #0xff0
    8dc4: 91101c42     	add	x2, x2, #0x407
    8dc8: 91073463     	add	x3, x3, #0x1cd
    8dcc: 52800060     	mov	w0, #0x3                // =3
    8dd0: 94000a74     	bl	0xb7a0 <__android_log_print@plt>
    8dd4: b0000021     	adrp	x1, 0xd000
    8dd8: 9122c021     	add	x1, x1, #0x8b0
    8ddc: aa1f03e0     	mov	x0, xzr
    8de0: 94000ae4     	bl	0xb970 <TEEC_InitializeContext@plt>
    8de4: b0000034     	adrp	x20, 0xd000
    8de8: b908be80     	str	w0, [x20, #0x8bc]
    8dec: 34000180     	cbz	w0, 0x8e1c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x60c>
    8df0: f0ffffc1     	adrp	x1, 0x3000
    8df4: f0ffffc2     	adrp	x2, 0x3000
    8df8: f0ffffc3     	adrp	x3, 0x3000
    8dfc: 2a0003e4     	mov	w4, w0
    8e00: 913fc021     	add	x1, x1, #0xff0
    8e04: 911e4442     	add	x2, x2, #0x791
    8e08: 91073463     	add	x3, x3, #0x1cd
    8e0c: 528000c0     	mov	w0, #0x6                // =6
    8e10: 94000a64     	bl	0xb7a0 <__android_log_print@plt>
    8e14: b948be93     	ldr	w19, [x20, #0x8bc]
    8e18: 140000db     	b	0x9184 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x974>
    8e1c: 52800028     	mov	w8, #0x1                // =1
    8e20: 39208268     	strb	w8, [x19, #0x820]
    8e24: f0ffffc1     	adrp	x1, 0x3000
    8e28: f0ffffc2     	adrp	x2, 0x3000
    8e2c: 913fc021     	add	x1, x1, #0xff0
    8e30: 91185442     	add	x2, x2, #0x615
    8e34: 52800060     	mov	w0, #0x3                // =3
    8e38: 94000a5a     	bl	0xb7a0 <__android_log_print@plt>
    8e3c: 52800300     	mov	w0, #0x18               // =24
    8e40: 94000a94     	bl	0xb890 <_Znwm@plt>
    8e44: aa0003f4     	mov	x20, x0
    8e48: f8008e9f     	str	xzr, [x20, #0x8]!
    8e4c: aa0003f3     	mov	x19, x0
    8e50: f900001f     	str	xzr, [x0]
    8e54: f900081f     	str	xzr, [x0, #0x10]
    8e58: aa1403e0     	mov	x0, x20
    8e5c: 94000ac9     	bl	0xb980 <_ZN7android7RefBaseC2Ev@plt>
    8e60: 90000028     	adrp	x8, 0xc000
    8e64: 90000029     	adrp	x9, 0xc000
    8e68: 9102c108     	add	x8, x8, #0xb0
    8e6c: 9104c129     	add	x9, x9, #0x130
    8e70: ca1303aa     	eor	x10, x29, x19
    8e74: 91006108     	add	x8, x8, #0x18
    8e78: 9100e129     	add	x9, x9, #0x38
    8e7c: f13ffd5f     	cmp	x10, #0xfff
    8e80: f9000268     	str	x8, [x19]
    8e84: f9000289     	str	x9, [x20]
    8e88: f81f03b3     	stur	x19, [x29, #-0x10]
    8e8c: 54000068     	b.hi	0x8e98 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x688>
    8e90: 94000ac0     	bl	0xb990 <_ZN7android23sp_report_stack_pointerEv@plt>
    8e94: f9400268     	ldr	x8, [x19]
    8e98: f85e8108     	ldur	x8, [x8, #-0x18]
    8e9c: 90000036     	adrp	x22, 0xc000
    8ea0: 9104c2d6     	add	x22, x22, #0x130
    8ea4: 8b080273     	add	x19, x19, x8
    8ea8: f9400261     	ldr	x1, [x19]
    8eac: 9100e2c8     	add	x8, x22, #0x38
    8eb0: eb08003f     	cmp	x1, x8
    8eb4: 54001841     	b.ne	0x91bc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x9ac>
    8eb8: d10043a1     	sub	x1, x29, #0x10
    8ebc: aa1303e0     	mov	x0, x19
    8ec0: 94000a88     	bl	0xb8e0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    8ec4: f85f03a8     	ldur	x8, [x29, #-0x10]
    8ec8: b4000608     	cbz	x8, 0x8f88 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x778>
    8ecc: 94000a89     	bl	0xb8f0 <_Z9esepmInitv@plt>
    8ed0: 36000660     	tbz	w0, #0x0, 0x8f9c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x78c>
    8ed4: 90000029     	adrp	x9, 0xc000
    8ed8: f9426929     	ldr	x9, [x9, #0x4d0]
    8edc: f85f03a8     	ldur	x8, [x29, #-0x10]
    8ee0: f9400133     	ldr	x19, [x9]
    8ee4: f90003e8     	str	x8, [sp]
    8ee8: b4000148     	cbz	x8, 0x8f10 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x700>
    8eec: f9400109     	ldr	x9, [x8]
    8ef0: f85e8129     	ldur	x9, [x9, #-0x18]
    8ef4: 8b090100     	add	x0, x8, x9
    8ef8: f9400001     	ldr	x1, [x0]
    8efc: 9100e2c8     	add	x8, x22, #0x38
    8f00: eb08003f     	cmp	x1, x8
    8f04: 54001741     	b.ne	0x91ec <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x9dc>
    8f08: 910003e1     	mov	x1, sp
    8f0c: 94000a75     	bl	0xb8e0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    8f10: f9400274     	ldr	x20, [x19]
    8f14: d294ff20     	mov	x0, #0xa7f9             // =43001
    8f18: f2b4b080     	movk	x0, #0xa584, lsl #16
    8f1c: f2da43c0     	movk	x0, #0xd21e, lsl #32
    8f20: f2f4a3a0     	movk	x0, #0xa51d, lsl #48
    8f24: aa1403e1     	mov	x1, x20
    8f28: 94000a0a     	bl	0xb750 <__cfi_slowpath@plt>
    8f2c: f9403689     	ldr	x9, [x20, #0x68]
    8f30: 910023e8     	add	x8, sp, #0x8
    8f34: 910003e1     	mov	x1, sp
    8f38: aa1303e0     	mov	x0, x19
    8f3c: d63f0120     	blr	x9
    8f40: 910023e0     	add	x0, sp, #0x8
    8f44: 94000a6f     	bl	0xb900 <_ZNK7android8hardware7details13return_status16onValueRetrievalEv@plt>
    8f48: b9402ff4     	ldr	w20, [sp, #0x2c]
    8f4c: 910023e0     	add	x0, sp, #0x8
    8f50: 94000a18     	bl	0xb7b0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    8f54: f94003e8     	ldr	x8, [sp]
    8f58: b4000308     	cbz	x8, 0x8fb8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x7a8>
    8f5c: f9400109     	ldr	x9, [x8]
    8f60: f85e8129     	ldur	x9, [x9, #-0x18]
    8f64: 8b090113     	add	x19, x8, x9
    8f68: f9400261     	ldr	x1, [x19]
    8f6c: 9100e2c8     	add	x8, x22, #0x38
    8f70: eb08003f     	cmp	x1, x8
    8f74: 540014c1     	b.ne	0x920c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x9fc>
    8f78: 910003e1     	mov	x1, sp
    8f7c: aa1303e0     	mov	x0, x19
    8f80: 940009f0     	bl	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    8f84: 1400000d     	b	0x8fb8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x7a8>
    8f88: f0ffffc1     	adrp	x1, 0x3000
    8f8c: f0ffffc2     	adrp	x2, 0x3000
    8f90: 913fc021     	add	x1, x1, #0xff0
    8f94: 910af042     	add	x2, x2, #0x2bc
    8f98: 14000005     	b	0x8fac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x79c>
    8f9c: f0ffffc1     	adrp	x1, 0x3000
    8fa0: 90ffffe2     	adrp	x2, 0x4000
    8fa4: 913fc021     	add	x1, x1, #0xff0
    8fa8: 91020c42     	add	x2, x2, #0x83
    8fac: 528000c0     	mov	w0, #0x6                // =6
    8fb0: 940009fc     	bl	0xb7a0 <__android_log_print@plt>
    8fb4: 12800014     	mov	w20, #-0x1              // =-1
    8fb8: f85f03a8     	ldur	x8, [x29, #-0x10]
    8fbc: b4000168     	cbz	x8, 0x8fe8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x7d8>
    8fc0: f9400109     	ldr	x9, [x8]
    8fc4: f85e8129     	ldur	x9, [x9, #-0x18]
    8fc8: 8b090113     	add	x19, x8, x9
    8fcc: f9400261     	ldr	x1, [x19]
    8fd0: 9100e2c8     	add	x8, x22, #0x38
    8fd4: eb08003f     	cmp	x1, x8
    8fd8: 54000fe1     	b.ne	0x91d4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x9c4>
    8fdc: d10043a1     	sub	x1, x29, #0x10
    8fe0: aa1303e0     	mov	x0, x19
    8fe4: 940009d7     	bl	0xb740 <_ZNK7android7RefBase9decStrongEPKv@plt>
    8fe8: 340004f4     	cbz	w20, 0x9084 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x874>
    8fec: b0000033     	adrp	x19, 0xd000
    8ff0: 39609268     	ldrb	w8, [x19, #0x824]
    8ff4: b0000029     	adrp	x9, 0xd000
    8ff8: 5280002a     	mov	w10, #0x1               // =1
    8ffc: 3922e12a     	strb	w10, [x9, #0x8b8]
    9000: 370005a8     	tbnz	w8, #0x0, 0x90b4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x8a4>
    9004: d0ffffc1     	adrp	x1, 0x3000
    9008: d0ffffc2     	adrp	x2, 0x3000
    900c: d0ffffc3     	adrp	x3, 0x3000
    9010: 913fc021     	add	x1, x1, #0xff0
    9014: 91326442     	add	x2, x2, #0xc99
    9018: 91073463     	add	x3, x3, #0x1cd
    901c: 52800060     	mov	w0, #0x3                // =3
    9020: 940009e0     	bl	0xb7a0 <__android_log_print@plt>
    9024: 90000025     	adrp	x5, 0xd000
    9028: 90000020     	adrp	x0, 0xd000
    902c: 90000021     	adrp	x1, 0xd000
    9030: f0ffffc2     	adrp	x2, 0x4000
    9034: 90000026     	adrp	x6, 0xd000
    9038: 9120c0a5     	add	x5, x5, #0x830
    903c: 9122c000     	add	x0, x0, #0x8b0
    9040: 91228021     	add	x1, x1, #0x8a0
    9044: 91039042     	add	x2, x2, #0xe4
    9048: 9122a0c6     	add	x6, x6, #0x8a8
    904c: 52800023     	mov	w3, #0x1                // =1
    9050: aa1f03e4     	mov	x4, xzr
    9054: b90004bf     	str	wzr, [x5, #0x4]
    9058: 52800036     	mov	w22, #0x1               // =1
    905c: 94000a51     	bl	0xb9a0 <TEEC_OpenSession@plt>
    9060: 90000034     	adrp	x20, 0xd000
    9064: b908be80     	str	w0, [x20, #0x8bc]
    9068: 34000240     	cbz	w0, 0x90b0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x8a0>
    906c: d0ffffc1     	adrp	x1, 0x3000
    9070: f0ffffc2     	adrp	x2, 0x4000
    9074: 2a0003e3     	mov	w3, w0
    9078: 913fc021     	add	x1, x1, #0xff0
    907c: 91024042     	add	x2, x2, #0x90
    9080: 1400002e     	b	0x9138 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x928>
    9084: d0ffffc1     	adrp	x1, 0x3000
    9088: d0ffffc2     	adrp	x2, 0x3000
    908c: 913fc021     	add	x1, x1, #0xff0
    9090: 9118ec42     	add	x2, x2, #0x63b
    9094: 528000c0     	mov	w0, #0x6                // =6
    9098: 940009c2     	bl	0xb7a0 <__android_log_print@plt>
    909c: 90000028     	adrp	x8, 0xd000
    90a0: b948bd13     	ldr	w19, [x8, #0x8bc]
    90a4: 90000028     	adrp	x8, 0xd000
    90a8: 3922e11f     	strb	wzr, [x8, #0x8b8]
    90ac: 14000036     	b	0x9184 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x974>
    90b0: 39209276     	strb	w22, [x19, #0x824]
    90b4: 90000033     	adrp	x19, 0xd000
    90b8: 3960a268     	ldrb	w8, [x19, #0x828]
    90bc: 7100051f     	cmp	w8, #0x1
    90c0: 54000081     	b.ne	0x90d0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x8c0>
    90c4: 90000028     	adrp	x8, 0xd000
    90c8: b948bd04     	ldr	w4, [x8, #0x8bc]
    90cc: 14000024     	b	0x915c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x94c>
    90d0: d0ffffc1     	adrp	x1, 0x3000
    90d4: d0ffffc2     	adrp	x2, 0x3000
    90d8: d0ffffc3     	adrp	x3, 0x3000
    90dc: 913fc021     	add	x1, x1, #0xff0
    90e0: 9128a842     	add	x2, x2, #0xa2a
    90e4: 91073463     	add	x3, x3, #0x1cd
    90e8: 528000c0     	mov	w0, #0x6                // =6
    90ec: 940009ad     	bl	0xb7a0 <__android_log_print@plt>
    90f0: 90000022     	adrp	x2, 0xd000
    90f4: 90000020     	adrp	x0, 0xd000
    90f8: 90000023     	adrp	x3, 0xd000
    90fc: 52800021     	mov	w1, #0x1                // =1
    9100: 9120c042     	add	x2, x2, #0x830
    9104: 91228000     	add	x0, x0, #0x8a0
    9108: 9122a063     	add	x3, x3, #0x8a8
    910c: 72a20001     	movk	w1, #0x1000, lsl #16
    9110: b900045f     	str	wzr, [x2, #0x4]
    9114: 94000a0b     	bl	0xb940 <TEEC_InvokeCommand@plt>
    9118: 90000034     	adrp	x20, 0xd000
    911c: b908be80     	str	w0, [x20, #0x8bc]
    9120: 34000180     	cbz	w0, 0x9150 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x940>
    9124: d0ffffc1     	adrp	x1, 0x3000
    9128: d0ffffc2     	adrp	x2, 0x3000
    912c: 2a0003e3     	mov	w3, w0
    9130: 913fc021     	add	x1, x1, #0xff0
    9134: 91382042     	add	x2, x2, #0xe08
    9138: 528000c0     	mov	w0, #0x6                // =6
    913c: 94000999     	bl	0xb7a0 <__android_log_print@plt>
    9140: b948be80     	ldr	w0, [x20, #0x8bc]
    9144: 97fffe45     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    9148: 2a0003f3     	mov	w19, w0
    914c: 1400000e     	b	0x9184 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x974>
    9150: 2a1f03e4     	mov	w4, wzr
    9154: 52800028     	mov	w8, #0x1                // =1
    9158: 3920a268     	strb	w8, [x19, #0x828]
    915c: d0ffffc1     	adrp	x1, 0x3000
    9160: d0ffffc2     	adrp	x2, 0x3000
    9164: d0ffffc3     	adrp	x3, 0x3000
    9168: 913fc021     	add	x1, x1, #0xff0
    916c: 91390042     	add	x2, x2, #0xe40
    9170: 91073463     	add	x3, x3, #0x1cd
    9174: 528000c0     	mov	w0, #0x6                // =6
    9178: 9400098a     	bl	0xb7a0 <__android_log_print@plt>
    917c: 90000028     	adrp	x8, 0xd000
    9180: b948bd13     	ldr	w19, [x8, #0x8bc]
    9184: 90000020     	adrp	x0, 0xd000
    9188: 911fa000     	add	x0, x0, #0x7e8
    918c: 940009e5     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    9190: f94016a8     	ldr	x8, [x21, #0x28]
    9194: f85f83a9     	ldur	x9, [x29, #-0x8]
    9198: eb09011f     	cmp	x8, x9
    919c: 54000441     	b.ne	0x9224 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xa14>
    91a0: 2a1303e0     	mov	w0, w19
    91a4: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    91a8: a94557f6     	ldp	x22, x21, [sp, #0x50]
    91ac: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    91b0: 9101c3ff     	add	sp, sp, #0x70
    91b4: d50323bf     	autiasp
    91b8: d65f03c0     	ret
    91bc: d29ef500     	mov	x0, #0xf7a8             // =63400
    91c0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    91c4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    91c8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    91cc: 94000961     	bl	0xb750 <__cfi_slowpath@plt>
    91d0: 17ffff3a     	b	0x8eb8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x6a8>
    91d4: d29ef500     	mov	x0, #0xf7a8             // =63400
    91d8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    91dc: f2ca35e0     	movk	x0, #0x51af, lsl #32
    91e0: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    91e4: 9400095b     	bl	0xb750 <__cfi_slowpath@plt>
    91e8: 17ffff7d     	b	0x8fdc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x7cc>
    91ec: aa0003f4     	mov	x20, x0
    91f0: d29ef500     	mov	x0, #0xf7a8             // =63400
    91f4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    91f8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    91fc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    9200: 94000954     	bl	0xb750 <__cfi_slowpath@plt>
    9204: aa1403e0     	mov	x0, x20
    9208: 17ffff40     	b	0x8f08 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x6f8>
    920c: d29ef500     	mov	x0, #0xf7a8             // =63400
    9210: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    9214: f2ca35e0     	movk	x0, #0x51af, lsl #32
    9218: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    921c: 9400094d     	bl	0xb750 <__cfi_slowpath@plt>
    9220: 17ffff56     	b	0x8f78 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x768>
    9224: 94000993     	bl	0xb870 <__stack_chk_fail@plt>
    9228: d503245f     	bti	c
    922c: 2a1f03e0     	mov	w0, wzr
    9230: d65f03c0     	ret
    9234: d503245f     	bti	c
    9238: 91002000     	add	x0, x0, #0x8
    923c: 140009dd     	b	0xb9b0 <_ZN7android7RefBaseD2Ev@plt>
    9240: d503233f     	paciasp
    9244: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9248: f9000bf3     	str	x19, [sp, #0x10]
    924c: 910003fd     	mov	x29, sp
    9250: aa0003f3     	mov	x19, x0
    9254: 91002000     	add	x0, x0, #0x8
    9258: 940009d6     	bl	0xb9b0 <_ZN7android7RefBaseD2Ev@plt>
    925c: aa1303e0     	mov	x0, x19
    9260: f9400bf3     	ldr	x19, [sp, #0x10]
    9264: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9268: d50323bf     	autiasp
    926c: 14000949     	b	0xb790 <_ZdlPv@plt>
    9270: d503245f     	bti	c
    9274: f9400008     	ldr	x8, [x0]
    9278: f85e8108     	ldur	x8, [x8, #-0x18]
    927c: 8b080008     	add	x8, x0, x8
    9280: 91002100     	add	x0, x8, #0x8
    9284: 140009cb     	b	0xb9b0 <_ZN7android7RefBaseD2Ev@plt>
    9288: d503233f     	paciasp
    928c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9290: f9000bf3     	str	x19, [sp, #0x10]
    9294: 910003fd     	mov	x29, sp
    9298: f9400008     	ldr	x8, [x0]
    929c: f85e8108     	ldur	x8, [x8, #-0x18]
    92a0: 8b080013     	add	x19, x0, x8
    92a4: 91002260     	add	x0, x19, #0x8
    92a8: 940009c2     	bl	0xb9b0 <_ZN7android7RefBaseD2Ev@plt>
    92ac: aa1303e0     	mov	x0, x19
    92b0: f9400bf3     	ldr	x19, [sp, #0x10]
    92b4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    92b8: d50323bf     	autiasp
    92bc: 14000935     	b	0xb790 <_ZdlPv@plt>
    92c0: d503233f     	paciasp
    92c4: d10243ff     	sub	sp, sp, #0x90
    92c8: a9047bfd     	stp	x29, x30, [sp, #0x40]
    92cc: a90567fa     	stp	x26, x25, [sp, #0x50]
    92d0: a9065ff8     	stp	x24, x23, [sp, #0x60]
    92d4: a90757f6     	stp	x22, x21, [sp, #0x70]
    92d8: a9084ff4     	stp	x20, x19, [sp, #0x80]
    92dc: 910103fd     	add	x29, sp, #0x40
    92e0: d53bd059     	mrs	x25, TPIDR_EL0
    92e4: f9401728     	ldr	x8, [x25, #0x28]
    92e8: aa0003f5     	mov	x21, x0
    92ec: 90000020     	adrp	x0, 0xd000
    92f0: 911fa000     	add	x0, x0, #0x7e8
    92f4: aa0203f3     	mov	x19, x2
    92f8: aa0103f4     	mov	x20, x1
    92fc: f81f83a8     	stur	x8, [x29, #-0x8]
    9300: 94000984     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    9304: d0ffffc1     	adrp	x1, 0x3000
    9308: d0ffffc2     	adrp	x2, 0x3000
    930c: d0ffffc3     	adrp	x3, 0x3000
    9310: 913fc021     	add	x1, x1, #0xff0
    9314: 91366842     	add	x2, x2, #0xd9a
    9318: 91346863     	add	x3, x3, #0xd1a
    931c: 52800060     	mov	w0, #0x3                // =3
    9320: 94000920     	bl	0xb7a0 <__android_log_print@plt>
    9324: b4000275     	cbz	x21, 0x9370 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xb60>
    9328: b40002f4     	cbz	x20, 0x9384 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xb74>
    932c: b4000373     	cbz	x19, 0x9398 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xb88>
    9330: b94012a4     	ldr	w4, [x21, #0x10]
    9334: 52800148     	mov	w8, #0xa                // =10
    9338: 72a00028     	movk	w8, #0x1, lsl #16
    933c: 6b08009f     	cmp	w4, w8
    9340: 540005e9     	b.ls	0x93fc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xbec>
    9344: d0ffffc1     	adrp	x1, 0x3000
    9348: d0ffffc2     	adrp	x2, 0x3000
    934c: d0ffffc3     	adrp	x3, 0x3000
    9350: 52800145     	mov	w5, #0xa                // =10
    9354: 913fc021     	add	x1, x1, #0xff0
    9358: 913b4842     	add	x2, x2, #0xed2
    935c: 91346863     	add	x3, x3, #0xd1a
    9360: 528000c0     	mov	w0, #0x6                // =6
    9364: 72a00025     	movk	w5, #0x1, lsl #16
    9368: 9400090e     	bl	0xb7a0 <__android_log_print@plt>
    936c: 14000013     	b	0x93b8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xba8>
    9370: d0ffffc1     	adrp	x1, 0x3000
    9374: f0ffffc2     	adrp	x2, 0x4000
    9378: 913fc021     	add	x1, x1, #0xff0
    937c: 9102cc42     	add	x2, x2, #0xb3
    9380: 1400000a     	b	0x93a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xb98>
    9384: d0ffffc1     	adrp	x1, 0x3000
    9388: d0ffffc2     	adrp	x2, 0x3000
    938c: 913fc021     	add	x1, x1, #0xff0
    9390: 91150c42     	add	x2, x2, #0x543
    9394: 14000005     	b	0x93a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xb98>
    9398: d0ffffc1     	adrp	x1, 0x3000
    939c: d0ffffc2     	adrp	x2, 0x3000
    93a0: 913fc021     	add	x1, x1, #0xff0
    93a4: 91361c42     	add	x2, x2, #0xd87
    93a8: d0ffffc3     	adrp	x3, 0x3000
    93ac: 91346863     	add	x3, x3, #0xd1a
    93b0: 528000c0     	mov	w0, #0x6                // =6
    93b4: 940008fb     	bl	0xb7a0 <__android_log_print@plt>
    93b8: 12800013     	mov	w19, #-0x1              // =-1
    93bc: 90000020     	adrp	x0, 0xd000
    93c0: 911fa000     	add	x0, x0, #0x7e8
    93c4: 94000957     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    93c8: f9401728     	ldr	x8, [x25, #0x28]
    93cc: f85f83a9     	ldur	x9, [x29, #-0x8]
    93d0: eb09011f     	cmp	x8, x9
    93d4: 54001b01     	b.ne	0x9734 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xf24>
    93d8: 2a1303e0     	mov	w0, w19
    93dc: a9484ff4     	ldp	x20, x19, [sp, #0x80]
    93e0: a94757f6     	ldp	x22, x21, [sp, #0x70]
    93e4: a9465ff8     	ldp	x24, x23, [sp, #0x60]
    93e8: a94567fa     	ldp	x26, x25, [sp, #0x50]
    93ec: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    93f0: 910243ff     	add	sp, sp, #0x90
    93f4: d50323bf     	autiasp
    93f8: d65f03c0     	ret
    93fc: 90000028     	adrp	x8, 0xd000
    9400: 39608103     	ldrb	w3, [x8, #0x820]
    9404: 90000028     	adrp	x8, 0xd000
    9408: 39609108     	ldrb	w8, [x8, #0x824]
    940c: 90000029     	adrp	x9, 0xd000
    9410: 9000002a     	adrp	x10, 0xd000
    9414: 360004c3     	tbz	w3, #0x0, 0x94ac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xc9c>
    9418: 340004a8     	cbz	w8, 0x94ac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xc9c>
    941c: 3960a128     	ldrb	w8, [x9, #0x828]
    9420: 7100051f     	cmp	w8, #0x1
    9424: 54000421     	b.ne	0x94a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xc98>
    9428: 3962e148     	ldrb	w8, [x10, #0x8b8]
    942c: 360003e8     	tbz	w8, #0x0, 0x94a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xc98>
    9430: d0ffffc9     	adrp	x9, 0x3000
    9434: 913bcd29     	add	x9, x9, #0xef3
    9438: 3dc00120     	ldr	q0, [x9]
    943c: 52800488     	mov	w8, #0x24               // =36
    9440: 52874409     	mov	w9, #0x3a20             // =14880
    9444: a902ffff     	stp	xzr, xzr, [sp, #0x28]
    9448: f90013ff     	str	xzr, [sp, #0x20]
    944c: 390083e8     	strb	w8, [sp, #0x20]
    9450: 780313e9     	sturh	w9, [sp, #0x31]
    9454: 3c8213e0     	stur	q0, [sp, #0x21]
    9458: 3900cfff     	strb	wzr, [sp, #0x33]
    945c: f94002a1     	ldr	x1, [x21]
    9460: 910083e0     	add	x0, sp, #0x20
    9464: 2a0403e2     	mov	w2, w4
    9468: 94000956     	bl	0xb9c0 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi@plt>
    946c: 394083e8     	ldrb	w8, [sp, #0x20]
    9470: 36000068     	tbz	w8, #0x0, 0x947c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xc6c>
    9474: f9401be0     	ldr	x0, [sp, #0x30]
    9478: 940008c6     	bl	0xb790 <_ZdlPv@plt>
    947c: 394022a8     	ldrb	w8, [x21, #0x8]
    9480: 90000036     	adrp	x22, 0xd000
    9484: 9120c2d6     	add	x22, x22, #0x830
    9488: 34000268     	cbz	w8, 0x94d4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xcc4>
    948c: 52803da8     	mov	w8, #0x1ed              // =493
    9490: b90006c8     	str	w8, [x22, #0x4]
    9494: b9400ea8     	ldr	w8, [x21, #0xc]
    9498: 52800077     	mov	w23, #0x3               // =3
    949c: 72a20017     	movk	w23, #0x1000, lsl #16
    94a0: b9003ac8     	str	w8, [x22, #0x38]
    94a4: 1400000f     	b	0x94e0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xcd0>
    94a8: 52800028     	mov	w8, #0x1                // =1
    94ac: 3960a125     	ldrb	w5, [x9, #0x828]
    94b0: 3962e146     	ldrb	w6, [x10, #0x8b8]
    94b4: d0ffffc1     	adrp	x1, 0x3000
    94b8: d0ffffc2     	adrp	x2, 0x3000
    94bc: 913fc021     	add	x1, x1, #0xff0
    94c0: 913d5042     	add	x2, x2, #0xf54
    94c4: 528000c0     	mov	w0, #0x6                // =6
    94c8: 2a0803e4     	mov	w4, w8
    94cc: 940008b5     	bl	0xb7a0 <__android_log_print@plt>
    94d0: 17ffffba     	b	0x93b8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xba8>
    94d4: 52801da8     	mov	w8, #0xed               // =237
    94d8: 52a20017     	mov	w23, #0x10000000        // =268435456
    94dc: b90006c8     	str	w8, [x22, #0x4]
    94e0: b94012a8     	ldr	w8, [x21, #0x10]
    94e4: 90000038     	adrp	x24, 0xd000
    94e8: 91230318     	add	x24, x24, #0x8c0
    94ec: 90000020     	adrp	x0, 0xd000
    94f0: 5280007a     	mov	w26, #0x3               // =3
    94f4: 9122c000     	add	x0, x0, #0x8b0
    94f8: aa1803e1     	mov	x1, x24
    94fc: f9000708     	str	x8, [x24, #0x8]
    9500: b900131a     	str	w26, [x24, #0x10]
    9504: 94000933     	bl	0xb9d0 <TEEC_AllocateSharedMemory@plt>
    9508: b9000260     	str	w0, [x19]
    950c: 34000120     	cbz	w0, 0x9530 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xd20>
    9510: d0ffffc1     	adrp	x1, 0x3000
    9514: d0ffffc2     	adrp	x2, 0x3000
    9518: 2a0003e3     	mov	w3, w0
    951c: 913fc021     	add	x1, x1, #0xff0
    9520: 9116b042     	add	x2, x2, #0x5ac
    9524: 528000c0     	mov	w0, #0x6                // =6
    9528: 9400089e     	bl	0xb7a0 <__android_log_print@plt>
    952c: 14000020     	b	0x95ac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xd9c>
    9530: a9402300     	ldp	x0, x8, [x24]
    9534: b94012a9     	ldr	w9, [x21, #0x10]
    9538: f94002a1     	ldr	x1, [x21]
    953c: eb09011f     	cmp	x8, x9
    9540: 9a893102     	csel	x2, x8, x9, lo
    9544: 940008c3     	bl	0xb850 <memcpy@plt>
    9548: f9000edf     	str	xzr, [x22, #0x18]
    954c: b94012a8     	ldr	w8, [x21, #0x10]
    9550: 90000035     	adrp	x21, 0xd000
    9554: 912382b5     	add	x21, x21, #0x8e0
    9558: 52800069     	mov	w9, #0x3                // =3
    955c: 90000020     	adrp	x0, 0xd000
    9560: 72a00029     	movk	w9, #0x1, lsl #16
    9564: 9122c000     	add	x0, x0, #0x8b0
    9568: aa1503e1     	mov	x1, x21
    956c: f90006a9     	str	x9, [x21, #0x8]
    9570: a900a2d8     	stp	x24, x8, [x22, #0x8]
    9574: b90012ba     	str	w26, [x21, #0x10]
    9578: 94000916     	bl	0xb9d0 <TEEC_AllocateSharedMemory@plt>
    957c: b9000260     	str	w0, [x19]
    9580: 340002a0     	cbz	w0, 0x95d4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xdc4>
    9584: d0ffffc1     	adrp	x1, 0x3000
    9588: d0ffffc2     	adrp	x2, 0x3000
    958c: 2a0003e3     	mov	w3, w0
    9590: 913fc021     	add	x1, x1, #0xff0
    9594: 9116b042     	add	x2, x2, #0x5ac
    9598: 528000c0     	mov	w0, #0x6                // =6
    959c: 94000881     	bl	0xb7a0 <__android_log_print@plt>
    95a0: 90000020     	adrp	x0, 0xd000
    95a4: 91230000     	add	x0, x0, #0x8c0
    95a8: 9400090e     	bl	0xb9e0 <TEEC_ReleaseSharedMemory@plt>
    95ac: b9400260     	ldr	w0, [x19]
    95b0: 97fffd2a     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    95b4: 34fff020     	cbz	w0, 0x93b8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xba8>
    95b8: d0ffffc1     	adrp	x1, 0x3000
    95bc: d0ffffc2     	adrp	x2, 0x3000
    95c0: 913fc021     	add	x1, x1, #0xff0
    95c4: 912d6c42     	add	x2, x2, #0xb5b
    95c8: 528000c0     	mov	w0, #0x6                // =6
    95cc: 94000875     	bl	0xb7a0 <__android_log_print@plt>
    95d0: 17ffff7a     	b	0x93b8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xba8>
    95d4: d0ffffc1     	adrp	x1, 0x3000
    95d8: d0ffffc2     	adrp	x2, 0x3000
    95dc: d0ffffc3     	adrp	x3, 0x3000
    95e0: 913fc021     	add	x1, x1, #0xff0
    95e4: 912b8442     	add	x2, x2, #0xae1
    95e8: 91346863     	add	x3, x3, #0xd1a
    95ec: 52800060     	mov	w0, #0x3                // =3
    95f0: 9400086c     	bl	0xb7a0 <__android_log_print@plt>
    95f4: a9400aa0     	ldp	x0, x2, [x21]
    95f8: 2a1f03e1     	mov	w1, wzr
    95fc: 94000859     	bl	0xb760 <memset@plt>
    9600: f94006a8     	ldr	x8, [x21, #0x8]
    9604: 90000020     	adrp	x0, 0xd000
    9608: 90000023     	adrp	x3, 0xd000
    960c: 91228000     	add	x0, x0, #0x8a0
    9610: 9122a063     	add	x3, x3, #0x8a8
    9614: 2a1703e1     	mov	w1, w23
    9618: aa1603e2     	mov	x2, x22
    961c: a902fec8     	stp	x8, xzr, [x22, #0x28]
    9620: f90012d5     	str	x21, [x22, #0x20]
    9624: 940008c7     	bl	0xb940 <TEEC_InvokeCommand@plt>
    9628: b9000260     	str	w0, [x19]
    962c: 34000320     	cbz	w0, 0x9690 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xe80>
    9630: d0ffffc1     	adrp	x1, 0x3000
    9634: d0ffffc2     	adrp	x2, 0x3000
    9638: 2a0003e3     	mov	w3, w0
    963c: 913fc021     	add	x1, x1, #0xff0
    9640: 910b8842     	add	x2, x2, #0x2e2
    9644: 528000c0     	mov	w0, #0x6                // =6
    9648: 94000856     	bl	0xb7a0 <__android_log_print@plt>
    964c: 90000020     	adrp	x0, 0xd000
    9650: 91230000     	add	x0, x0, #0x8c0
    9654: 940008e3     	bl	0xb9e0 <TEEC_ReleaseSharedMemory@plt>
    9658: 90000020     	adrp	x0, 0xd000
    965c: 91238000     	add	x0, x0, #0x8e0
    9660: 940008e0     	bl	0xb9e0 <TEEC_ReleaseSharedMemory@plt>
    9664: b9400260     	ldr	w0, [x19]
    9668: 1299fb68     	mov	w8, #-0xcfdc            // =-53212
    966c: 6b08001f     	cmp	w0, w8
    9670: 540000a0     	b.eq	0x9684 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xe74>
    9674: 52860028     	mov	w8, #0x3001             // =12289
    9678: 72b00008     	movk	w8, #0x8000, lsl #16
    967c: 6b08001f     	cmp	w0, w8
    9680: 54ffe9c1     	b.ne	0x93b8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xba8>
    9684: 97fffcf5     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    9688: 35fff980     	cbnz	w0, 0x95b8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xda8>
    968c: 17ffff4b     	b	0x93b8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xba8>
    9690: f94016d3     	ldr	x19, [x22, #0x28]
    9694: b9401288     	ldr	w8, [x20, #0x10]
    9698: 90000029     	adrp	x9, 0xd000
    969c: f9400280     	ldr	x0, [x20]
    96a0: f9447121     	ldr	x1, [x9, #0x8e0]
    96a4: 92407e69     	and	x9, x19, #0xffffffff
    96a8: eb08013f     	cmp	x9, x8
    96ac: 9a898102     	csel	x2, x8, x9, hi
    96b0: 94000868     	bl	0xb850 <memcpy@plt>
    96b4: d0ffffc8     	adrp	x8, 0x3000
    96b8: 91395108     	add	x8, x8, #0xe54
    96bc: 3dc00100     	ldr	q0, [x8]
    96c0: 52800408     	mov	w8, #0x20               // =32
    96c4: a9017fff     	stp	xzr, xzr, [sp, #0x10]
    96c8: f90007ff     	str	xzr, [sp, #0x8]
    96cc: 390023e8     	strb	w8, [sp, #0x8]
    96d0: 3c8093e0     	stur	q0, [sp, #0x9]
    96d4: 390067ff     	strb	wzr, [sp, #0x19]
    96d8: f9400281     	ldr	x1, [x20]
    96dc: 910023e0     	add	x0, sp, #0x8
    96e0: 2a1303e2     	mov	w2, w19
    96e4: 940008b7     	bl	0xb9c0 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi@plt>
    96e8: 394023e8     	ldrb	w8, [sp, #0x8]
    96ec: 36000068     	tbz	w8, #0x0, 0x96f8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xee8>
    96f0: f9400fe0     	ldr	x0, [sp, #0x18]
    96f4: 94000827     	bl	0xb790 <_ZdlPv@plt>
    96f8: 90000020     	adrp	x0, 0xd000
    96fc: 91230000     	add	x0, x0, #0x8c0
    9700: 940008b8     	bl	0xb9e0 <TEEC_ReleaseSharedMemory@plt>
    9704: 90000020     	adrp	x0, 0xd000
    9708: 91238000     	add	x0, x0, #0x8e0
    970c: 940008b5     	bl	0xb9e0 <TEEC_ReleaseSharedMemory@plt>
    9710: d0ffffc1     	adrp	x1, 0x3000
    9714: d0ffffc2     	adrp	x2, 0x3000
    9718: d0ffffc3     	adrp	x3, 0x3000
    971c: 913fc021     	add	x1, x1, #0xff0
    9720: 91324042     	add	x2, x2, #0xc90
    9724: 91346863     	add	x3, x3, #0xd1a
    9728: 52800060     	mov	w0, #0x3                // =3
    972c: 9400081d     	bl	0xb7a0 <__android_log_print@plt>
    9730: 17ffff23     	b	0x93bc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xbac>
    9734: 9400084f     	bl	0xb870 <__stack_chk_fail@plt>
    9738: d503233f     	paciasp
    973c: d101c3ff     	sub	sp, sp, #0x70
    9740: a9027bfd     	stp	x29, x30, [sp, #0x20]
    9744: a90367fa     	stp	x26, x25, [sp, #0x30]
    9748: a9045ff8     	stp	x24, x23, [sp, #0x40]
    974c: a90557f6     	stp	x22, x21, [sp, #0x50]
    9750: a9064ff4     	stp	x20, x19, [sp, #0x60]
    9754: 910083fd     	add	x29, sp, #0x20
    9758: d53bd059     	mrs	x25, TPIDR_EL0
    975c: f9401728     	ldr	x8, [x25, #0x28]
    9760: 2a0003f7     	mov	w23, w0
    9764: 90000020     	adrp	x0, 0xd000
    9768: 911fa000     	add	x0, x0, #0x7e8
    976c: aa0303f4     	mov	x20, x3
    9770: aa0203f3     	mov	x19, x2
    9774: 2a0103f6     	mov	w22, w1
    9778: f81f83a8     	stur	x8, [x29, #-0x8]
    977c: 94000865     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    9780: d0ffffc1     	adrp	x1, 0x3000
    9784: d0ffffc2     	adrp	x2, 0x3000
    9788: d0ffffc3     	adrp	x3, 0x3000
    978c: 913fc021     	add	x1, x1, #0xff0
    9790: 91366842     	add	x2, x2, #0xd9a
    9794: 91135863     	add	x3, x3, #0x4d6
    9798: 52800060     	mov	w0, #0x3                // =3
    979c: 5280007a     	mov	w26, #0x3               // =3
    97a0: 94000800     	bl	0xb7a0 <__android_log_print@plt>
    97a4: 710016ff     	cmp	w23, #0x5
    97a8: 54000342     	b.hs	0x9810 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1000>
    97ac: 90000038     	adrp	x24, 0xd000
    97b0: 90000035     	adrp	x21, 0xd000
    97b4: 91238318     	add	x24, x24, #0x8e0
    97b8: 52800069     	mov	w9, #0x3                // =3
    97bc: 90000020     	adrp	x0, 0xd000
    97c0: 9120c2b5     	add	x21, x21, #0x830
    97c4: 52801c28     	mov	w8, #0xe1               // =225
    97c8: 72a00029     	movk	w9, #0x1, lsl #16
    97cc: 9122c000     	add	x0, x0, #0x8b0
    97d0: aa1803e1     	mov	x1, x24
    97d4: 2900dea8     	stp	w8, w23, [x21, #0x4]
    97d8: b9000eb6     	str	w22, [x21, #0xc]
    97dc: f9000709     	str	x9, [x24, #0x8]
    97e0: b900131a     	str	w26, [x24, #0x10]
    97e4: 9400087b     	bl	0xb9d0 <TEEC_AllocateSharedMemory@plt>
    97e8: b9000280     	str	w0, [x20]
    97ec: 34000400     	cbz	w0, 0x986c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x105c>
    97f0: d0ffffc1     	adrp	x1, 0x3000
    97f4: d0ffffc2     	adrp	x2, 0x3000
    97f8: 2a0003e3     	mov	w3, w0
    97fc: 913fc021     	add	x1, x1, #0xff0
    9800: 9116b042     	add	x2, x2, #0x5ac
    9804: 528000c0     	mov	w0, #0x6                // =6
    9808: 940007e6     	bl	0xb7a0 <__android_log_print@plt>
    980c: 14000007     	b	0x9828 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1018>
    9810: d0ffffc1     	adrp	x1, 0x3000
    9814: d0ffffc2     	adrp	x2, 0x3000
    9818: 913fc021     	add	x1, x1, #0xff0
    981c: 91247c42     	add	x2, x2, #0x91f
    9820: 528000c0     	mov	w0, #0x6                // =6
    9824: 940007df     	bl	0xb7a0 <__android_log_print@plt>
    9828: 12800014     	mov	w20, #-0x1              // =-1
    982c: 90000020     	adrp	x0, 0xd000
    9830: 911fa000     	add	x0, x0, #0x7e8
    9834: 9400083b     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    9838: f9401728     	ldr	x8, [x25, #0x28]
    983c: f85f83a9     	ldur	x9, [x29, #-0x8]
    9840: eb09011f     	cmp	x8, x9
    9844: 54000941     	b.ne	0x996c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x115c>
    9848: 2a1403e0     	mov	w0, w20
    984c: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    9850: a94557f6     	ldp	x22, x21, [sp, #0x50]
    9854: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    9858: a94367fa     	ldp	x26, x25, [sp, #0x30]
    985c: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    9860: 9101c3ff     	add	sp, sp, #0x70
    9864: d50323bf     	autiasp
    9868: d65f03c0     	ret
    986c: a9400b00     	ldp	x0, x2, [x24]
    9870: 2a1f03e1     	mov	w1, wzr
    9874: 940007bb     	bl	0xb760 <memset@plt>
    9878: f9400708     	ldr	x8, [x24, #0x8]
    987c: 90000020     	adrp	x0, 0xd000
    9880: 90000023     	adrp	x3, 0xd000
    9884: 91228000     	add	x0, x0, #0x8a0
    9888: 9122a063     	add	x3, x3, #0x8a8
    988c: 52a40001     	mov	w1, #0x20000000         // =536870912
    9890: aa1503e2     	mov	x2, x21
    9894: a902fea8     	stp	x8, xzr, [x21, #0x28]
    9898: f90012b8     	str	x24, [x21, #0x20]
    989c: 94000829     	bl	0xb940 <TEEC_InvokeCommand@plt>
    98a0: b9000280     	str	w0, [x20]
    98a4: 34000180     	cbz	w0, 0x98d4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x10c4>
    98a8: d0ffffc1     	adrp	x1, 0x3000
    98ac: d0ffffc2     	adrp	x2, 0x3000
    98b0: 2a0003e3     	mov	w3, w0
    98b4: 913fc021     	add	x1, x1, #0xff0
    98b8: 910b8842     	add	x2, x2, #0x2e2
    98bc: 528000c0     	mov	w0, #0x6                // =6
    98c0: 940007b8     	bl	0xb7a0 <__android_log_print@plt>
    98c4: 90000020     	adrp	x0, 0xd000
    98c8: 91238000     	add	x0, x0, #0x8e0
    98cc: 94000845     	bl	0xb9e0 <TEEC_ReleaseSharedMemory@plt>
    98d0: 17ffffd6     	b	0x9828 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1018>
    98d4: f94016b4     	ldr	x20, [x21, #0x28]
    98d8: b9401268     	ldr	w8, [x19, #0x10]
    98dc: 90000029     	adrp	x9, 0xd000
    98e0: f9400260     	ldr	x0, [x19]
    98e4: f9447121     	ldr	x1, [x9, #0x8e0]
    98e8: 92407e89     	and	x9, x20, #0xffffffff
    98ec: eb08013f     	cmp	x9, x8
    98f0: 9a898102     	csel	x2, x8, x9, hi
    98f4: 940007d7     	bl	0xb850 <memcpy@plt>
    98f8: d0ffffc8     	adrp	x8, 0x3000
    98fc: 91395108     	add	x8, x8, #0xe54
    9900: 3dc00100     	ldr	q0, [x8]
    9904: 52800408     	mov	w8, #0x20               // =32
    9908: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    990c: f90003ff     	str	xzr, [sp]
    9910: 390003e8     	strb	w8, [sp]
    9914: 3c8013e0     	stur	q0, [sp, #0x1]
    9918: 390047ff     	strb	wzr, [sp, #0x11]
    991c: f9400261     	ldr	x1, [x19]
    9920: 910003e0     	mov	x0, sp
    9924: 2a1403e2     	mov	w2, w20
    9928: 94000826     	bl	0xb9c0 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi@plt>
    992c: 394003e8     	ldrb	w8, [sp]
    9930: 36000068     	tbz	w8, #0x0, 0x993c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x112c>
    9934: f9400be0     	ldr	x0, [sp, #0x10]
    9938: 94000796     	bl	0xb790 <_ZdlPv@plt>
    993c: 90000020     	adrp	x0, 0xd000
    9940: 91238000     	add	x0, x0, #0x8e0
    9944: 94000827     	bl	0xb9e0 <TEEC_ReleaseSharedMemory@plt>
    9948: d0ffffc1     	adrp	x1, 0x3000
    994c: d0ffffc2     	adrp	x2, 0x3000
    9950: d0ffffc3     	adrp	x3, 0x3000
    9954: 913fc021     	add	x1, x1, #0xff0
    9958: 91324042     	add	x2, x2, #0xc90
    995c: 91135863     	add	x3, x3, #0x4d6
    9960: 52800060     	mov	w0, #0x3                // =3
    9964: 9400078f     	bl	0xb7a0 <__android_log_print@plt>
    9968: 17ffffb1     	b	0x982c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x101c>
    996c: 940007c1     	bl	0xb870 <__stack_chk_fail@plt>
    9970: d503233f     	paciasp
    9974: d10103ff     	sub	sp, sp, #0x40
    9978: a9017bfd     	stp	x29, x30, [sp, #0x10]
    997c: a90257f6     	stp	x22, x21, [sp, #0x20]
    9980: a9034ff4     	stp	x20, x19, [sp, #0x30]
    9984: 910043fd     	add	x29, sp, #0x10
    9988: d53bd056     	mrs	x22, TPIDR_EL0
    998c: f94016c8     	ldr	x8, [x22, #0x28]
    9990: aa0103f5     	mov	x21, x1
    9994: d0ffffc1     	adrp	x1, 0x3000
    9998: d0ffffc2     	adrp	x2, 0x3000
    999c: d0ffffc3     	adrp	x3, 0x3000
    99a0: aa0003f4     	mov	x20, x0
    99a4: 52bfffe9     	mov	w9, #-0x10000           // =-65536
    99a8: 913fc021     	add	x1, x1, #0xff0
    99ac: 91366842     	add	x2, x2, #0xd9a
    99b0: 913c1863     	add	x3, x3, #0xf06
    99b4: 52800060     	mov	w0, #0x3                // =3
    99b8: f90007e8     	str	x8, [sp, #0x8]
    99bc: b90007e9     	str	w9, [sp, #0x4]
    99c0: 94000778     	bl	0xb7a0 <__android_log_print@plt>
    99c4: f0000002     	adrp	x2, 0xc000
    99c8: f9427042     	ldr	x2, [x2, #0x4e0]
    99cc: 910013e3     	add	x3, sp, #0x4
    99d0: 2a1f03e0     	mov	w0, wzr
    99d4: 2a1f03e1     	mov	w1, wzr
    99d8: 94000806     	bl	0xb9f0 <_Z14gpqese_generic22GPQESE_Cmd_Generic_TagjP11EseSgBufferPj@plt>
    99dc: b94007f3     	ldr	w19, [sp, #0x4]
    99e0: 37f802a0     	tbnz	w0, #0x1f, 0x9a34 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1224>
    99e4: 35000293     	cbnz	w19, 0x9a34 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1224>
    99e8: b90002a0     	str	w0, [x21]
    99ec: f0000001     	adrp	x1, 0xc000
    99f0: 52800069     	mov	w9, #0x3                // =3
    99f4: f9427421     	ldr	x1, [x1, #0x4e8]
    99f8: 72a00029     	movk	w9, #0x1, lsl #16
    99fc: 2a0003e8     	mov	w8, w0
    9a00: 6b09001f     	cmp	w0, w9
    9a04: 9a893102     	csel	x2, x8, x9, lo
    9a08: aa1403e0     	mov	x0, x20
    9a0c: 94000791     	bl	0xb850 <memcpy@plt>
    9a10: d0ffffc1     	adrp	x1, 0x3000
    9a14: d0ffffc2     	adrp	x2, 0x3000
    9a18: d0ffffc3     	adrp	x3, 0x3000
    9a1c: 913fc021     	add	x1, x1, #0xff0
    9a20: 91324042     	add	x2, x2, #0xc90
    9a24: 913c1863     	add	x3, x3, #0xf06
    9a28: 52800060     	mov	w0, #0x3                // =3
    9a2c: 9400075d     	bl	0xb7a0 <__android_log_print@plt>
    9a30: 14000007     	b	0x9a4c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x123c>
    9a34: d0ffffc1     	adrp	x1, 0x3000
    9a38: d0ffffc2     	adrp	x2, 0x3000
    9a3c: 913fc021     	add	x1, x1, #0xff0
    9a40: 9107b842     	add	x2, x2, #0x1ee
    9a44: 528000c0     	mov	w0, #0x6                // =6
    9a48: 94000756     	bl	0xb7a0 <__android_log_print@plt>
    9a4c: f94016c8     	ldr	x8, [x22, #0x28]
    9a50: f94007e9     	ldr	x9, [sp, #0x8]
    9a54: eb09011f     	cmp	x8, x9
    9a58: 54000101     	b.ne	0x9a78 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1268>
    9a5c: 2a1303e0     	mov	w0, w19
    9a60: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    9a64: a94257f6     	ldp	x22, x21, [sp, #0x20]
    9a68: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    9a6c: 910103ff     	add	sp, sp, #0x40
    9a70: d50323bf     	autiasp
    9a74: d65f03c0     	ret
    9a78: 9400077e     	bl	0xb870 <__stack_chk_fail@plt>
    9a7c: d503233f     	paciasp
    9a80: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9a84: f9000bf3     	str	x19, [sp, #0x10]
    9a88: 910003fd     	mov	x29, sp
    9a8c: 90000028     	adrp	x8, 0xd000
    9a90: b946f908     	ldr	w8, [x8, #0x6f8]
    9a94: 7100051f     	cmp	w8, #0x1
    9a98: 5400020b     	b.lt	0x9ad8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x12c8>
    9a9c: 90000029     	adrp	x9, 0xd000
    9aa0: aa1f03e3     	mov	x3, xzr
    9aa4: 52800033     	mov	w19, #0x1               // =1
    9aa8: 91240129     	add	x9, x9, #0x900
    9aac: f100147f     	cmp	x3, #0x5
    9ab0: 54000300     	b.eq	0x9b10 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1300>
    9ab4: 3940012a     	ldrb	w10, [x9]
    9ab8: 3500014a     	cbnz	w10, 0x9ae0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x12d0>
    9abc: 91000463     	add	x3, x3, #0x1
    9ac0: eb08007f     	cmp	x3, x8
    9ac4: 1a9f27f3     	cset	w19, lo
    9ac8: eb03011f     	cmp	x8, x3
    9acc: 91004529     	add	x9, x9, #0x11
    9ad0: 54fffee1     	b.ne	0x9aac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x129c>
    9ad4: 14000009     	b	0x9af8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x12e8>
    9ad8: 2a1f03f3     	mov	w19, wzr
    9adc: 14000007     	b	0x9af8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x12e8>
    9ae0: d0ffffc1     	adrp	x1, 0x3000
    9ae4: d0ffffc2     	adrp	x2, 0x3000
    9ae8: 913fc021     	add	x1, x1, #0xff0
    9aec: 91221442     	add	x2, x2, #0x885
    9af0: 52800060     	mov	w0, #0x3                // =3
    9af4: 9400072b     	bl	0xb7a0 <__android_log_print@plt>
    9af8: 2a3303e8     	mvn	w8, w19
    9afc: f9400bf3     	ldr	x19, [sp, #0x10]
    9b00: 12000100     	and	w0, w8, #0x1
    9b04: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9b08: d50323bf     	autiasp
    9b0c: d65f03c0     	ret
    9b10: 52800240     	mov	w0, #0x12               // =18
    9b14: 94000703     	bl	0xb720 <abort@plt>
    9b18: d503233f     	paciasp
    9b1c: d10103ff     	sub	sp, sp, #0x40
    9b20: a9017bfd     	stp	x29, x30, [sp, #0x10]
    9b24: f90013f5     	str	x21, [sp, #0x20]
    9b28: a9034ff4     	stp	x20, x19, [sp, #0x30]
    9b2c: 910043fd     	add	x29, sp, #0x10
    9b30: d53bd055     	mrs	x21, TPIDR_EL0
    9b34: f94016a8     	ldr	x8, [x21, #0x28]
    9b38: f90007e8     	str	x8, [sp, #0x8]
    9b3c: 90000028     	adrp	x8, 0xd000
    9b40: 39608108     	ldrb	w8, [x8, #0x820]
    9b44: 7100051f     	cmp	w8, #0x1
    9b48: 54000141     	b.ne	0x9b70 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1360>
    9b4c: 90000028     	adrp	x8, 0xd000
    9b50: 39609108     	ldrb	w8, [x8, #0x824]
    9b54: 7100051f     	cmp	w8, #0x1
    9b58: 540000c1     	b.ne	0x9b70 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1360>
    9b5c: 90000028     	adrp	x8, 0xd000
    9b60: 3960a108     	ldrb	w8, [x8, #0x828]
    9b64: 36000068     	tbz	w8, #0x0, 0x9b70 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1360>
    9b68: 2a1f03f3     	mov	w19, wzr
    9b6c: 14000027     	b	0x9c08 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x13f8>
    9b70: 940007a4     	bl	0xba00 <_Z11gpqese_openv@plt>
    9b74: b90007e0     	str	w0, [sp, #0x4]
    9b78: 340000e0     	cbz	w0, 0x9b94 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1384>
    9b7c: d0ffffc1     	adrp	x1, 0x3000
    9b80: d0ffffc2     	adrp	x2, 0x3000
    9b84: 2a0003f3     	mov	w19, w0
    9b88: 913fc021     	add	x1, x1, #0xff0
    9b8c: 91198042     	add	x2, x2, #0x660
    9b90: 1400001c     	b	0x9c00 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x13f0>
    9b94: f0000014     	adrp	x20, 0xc000
    9b98: f9427294     	ldr	x20, [x20, #0x4e0]
    9b9c: 910013e3     	add	x3, sp, #0x4
    9ba0: 52800020     	mov	w0, #0x1                // =1
    9ba4: 2a1f03e1     	mov	w1, wzr
    9ba8: aa1403e2     	mov	x2, x20
    9bac: 94000791     	bl	0xb9f0 <_Z14gpqese_generic22GPQESE_Cmd_Generic_TagjP11EseSgBufferPj@plt>
    9bb0: b94007f3     	ldr	w19, [sp, #0x4]
    9bb4: 37f801e0     	tbnz	w0, #0x1f, 0x9bf0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x13e0>
    9bb8: 350001d3     	cbnz	w19, 0x9bf0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x13e0>
    9bbc: f9400288     	ldr	x8, [x20]
    9bc0: 9000002a     	adrp	x10, 0xd000
    9bc4: 7100541f     	cmp	w0, #0x15
    9bc8: 39401109     	ldrb	w9, [x8, #0x4]
    9bcc: 391cc149     	strb	w9, [x10, #0x730]
    9bd0: 540001cb     	b.lt	0x9c08 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x13f8>
    9bd4: 7100453f     	cmp	w9, #0x11
    9bd8: 54000183     	b.lo	0x9c08 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x13f8>
    9bdc: 39405108     	ldrb	w8, [x8, #0x14]
    9be0: 2a1f03f3     	mov	w19, wzr
    9be4: 900000a9     	adrp	x9, 0x1d000 <rApdu+0xf6ab>
    9be8: 39256128     	strb	w8, [x9, #0x958]
    9bec: 14000007     	b	0x9c08 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x13f8>
    9bf0: d0ffffc1     	adrp	x1, 0x3000
    9bf4: d0ffffc2     	adrp	x2, 0x3000
    9bf8: 913fc021     	add	x1, x1, #0xff0
    9bfc: 91228842     	add	x2, x2, #0x8a2
    9c00: 528000c0     	mov	w0, #0x6                // =6
    9c04: 940006e7     	bl	0xb7a0 <__android_log_print@plt>
    9c08: f94016a8     	ldr	x8, [x21, #0x28]
    9c0c: f94007e9     	ldr	x9, [sp, #0x8]
    9c10: eb09011f     	cmp	x8, x9
    9c14: 54000101     	b.ne	0x9c34 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1424>
    9c18: 2a1303e0     	mov	w0, w19
    9c1c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    9c20: f94013f5     	ldr	x21, [sp, #0x20]
    9c24: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    9c28: 910103ff     	add	sp, sp, #0x40
    9c2c: d50323bf     	autiasp
    9c30: d65f03c0     	ret
    9c34: 9400070f     	bl	0xb870 <__stack_chk_fail@plt>
    9c38: d503233f     	paciasp
    9c3c: d101c3ff     	sub	sp, sp, #0x70
    9c40: a9017bfd     	stp	x29, x30, [sp, #0x10]
    9c44: a9026ffc     	stp	x28, x27, [sp, #0x20]
    9c48: a90367fa     	stp	x26, x25, [sp, #0x30]
    9c4c: a9045ff8     	stp	x24, x23, [sp, #0x40]
    9c50: a90557f6     	stp	x22, x21, [sp, #0x50]
    9c54: a9064ff4     	stp	x20, x19, [sp, #0x60]
    9c58: 910043fd     	add	x29, sp, #0x10
    9c5c: d53bd05b     	mrs	x27, TPIDR_EL0
    9c60: f9401768     	ldr	x8, [x27, #0x28]
    9c64: aa0303f6     	mov	x22, x3
    9c68: aa0203f4     	mov	x20, x2
    9c6c: 2a0103f7     	mov	w23, w1
    9c70: d0ffffc1     	adrp	x1, 0x3000
    9c74: f0ffffc2     	adrp	x2, 0x4000
    9c78: d0ffffc3     	adrp	x3, 0x3000
    9c7c: aa0403f5     	mov	x21, x4
    9c80: aa0003f3     	mov	x19, x0
    9c84: 120000a4     	and	w4, w5, #0x1
    9c88: 913fc021     	add	x1, x1, #0xff0
    9c8c: 91032442     	add	x2, x2, #0xc9
    9c90: 9134b063     	add	x3, x3, #0xd2c
    9c94: 52800060     	mov	w0, #0x3                // =3
    9c98: 2a0503f8     	mov	w24, w5
    9c9c: f90007e8     	str	x8, [sp, #0x8]
    9ca0: 940006c0     	bl	0xb7a0 <__android_log_print@plt>
    9ca4: b4000e35     	cbz	x21, 0x9e68 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1658>
    9ca8: b4000eb6     	cbz	x22, 0x9e7c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x166c>
    9cac: b4000f34     	cbz	x20, 0x9e90 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1680>
    9cb0: 36000fb8     	tbz	w24, #0x0, 0x9ea4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1694>
    9cb4: 94000753     	bl	0xba00 <_Z11gpqese_openv@plt>
    9cb8: b90007e0     	str	w0, [sp, #0x4]
    9cbc: 35001800     	cbnz	w0, 0x9fbc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17ac>
    9cc0: b9400a68     	ldr	w8, [x19, #0x8]
    9cc4: f0000001     	adrp	x1, 0xc000
    9cc8: f9427821     	ldr	x1, [x1, #0x4f0]
    9ccc: 7100011f     	cmp	w8, #0x0
    9cd0: 1a880508     	cinc	w8, w8, ne
    9cd4: 1100151c     	add	w28, w8, #0x5
    9cd8: 93407f9a     	sxtw	x26, w28
    9cdc: aa1a03e0     	mov	x0, x26
    9ce0: 9400074c     	bl	0xba10 <_ZnamRKSt9nothrow_t@plt>
    9ce4: b4001860     	cbz	x0, 0x9ff0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17e0>
    9ce8: f100175f     	cmp	x26, #0x5
    9cec: 528000a8     	mov	w8, #0x5                // =5
    9cf0: f0ffffc1     	adrp	x1, 0x4000
    9cf4: 9a883342     	csel	x2, x26, x8, lo
    9cf8: 9103e421     	add	x1, x1, #0xf9
    9cfc: aa0003f9     	mov	x25, x0
    9d00: 940006d4     	bl	0xb850 <memcpy@plt>
    9d04: f0000008     	adrp	x8, 0xc000
    9d08: f9427508     	ldr	x8, [x8, #0x4e8]
    9d0c: 7200031f     	tst	w24, #0x1
    9d10: 39000f37     	strb	w23, [x25, #0x3]
    9d14: 39400108     	ldrb	w8, [x8]
    9d18: 1a8813e8     	csel	w8, wzr, w8, ne
    9d1c: 39000328     	strb	w8, [x25]
    9d20: b9400a68     	ldr	w8, [x19, #0x8]
    9d24: 71001789     	subs	w9, w28, #0x5
    9d28: 39001328     	strb	w8, [x25, #0x4]
    9d2c: 54002706     	b.vs	0xa20c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19fc>
    9d30: f9400261     	ldr	x1, [x19]
    9d34: 93407d29     	sxtw	x9, w9
    9d38: eb08013f     	cmp	x9, x8
    9d3c: 91001720     	add	x0, x25, #0x5
    9d40: 9a883122     	csel	x2, x9, x8, lo
    9d44: 940006c3     	bl	0xb850 <memcpy@plt>
    9d48: 8b3cc328     	add	x8, x25, w28, sxtw
    9d4c: 90000029     	adrp	x9, 0xd000
    9d50: 381ff11f     	sturb	wzr, [x8, #-0x1]
    9d54: 39400323     	ldrb	w3, [x25]
    9d58: b946f928     	ldr	w8, [x9, #0x6f8]
    9d5c: f0000009     	adrp	x9, 0xc000
    9d60: f9427d29     	ldr	x9, [x9, #0x4f8]
    9d64: 6b03011f     	cmp	w8, w3
    9d68: f9000139     	str	x25, [x9]
    9d6c: b900113c     	str	w28, [x9, #0x10]
    9d70: 5400150d     	b.le	0xa010 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1800>
    9d74: 51001068     	sub	w8, w3, #0x4
    9d78: 71003d1f     	cmp	w8, #0xf
    9d7c: b9000283     	str	w3, [x20]
    9d80: 54000068     	b.hi	0x9d8c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x157c>
    9d84: 321a0108     	orr	w8, w8, #0x40
    9d88: 39000328     	strb	w8, [x25]
    9d8c: 7100107f     	cmp	w3, #0x4
    9d90: 540023a8     	b.hi	0xa204 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19f4>
    9d94: 2a0303e8     	mov	w8, w3
    9d98: 90000038     	adrp	x24, 0xd000
    9d9c: 91240318     	add	x24, x24, #0x900
    9da0: 8b235108     	add	x8, x8, w3, uxtw #4
    9da4: 52800029     	mov	w9, #0x1                // =1
    9da8: 38286b09     	strb	w9, [x24, x8]
    9dac: f0000000     	adrp	x0, 0xc000
    9db0: f0000001     	adrp	x1, 0xc000
    9db4: f9427c00     	ldr	x0, [x0, #0x4f8]
    9db8: f9427021     	ldr	x1, [x1, #0x4e0]
    9dbc: 910013e2     	add	x2, sp, #0x4
    9dc0: 94000718     	bl	0xba20 <_Z17gpqese_transceiveP11EseSgBufferS0_Pj@plt>
    9dc4: 2a0003f7     	mov	w23, w0
    9dc8: b90002a0     	str	w0, [x21]
    9dcc: aa1903e0     	mov	x0, x25
    9dd0: 94000718     	bl	0xba30 <_ZdaPv@plt>
    9dd4: b94007e8     	ldr	w8, [sp, #0x4]
    9dd8: 71000aff     	cmp	w23, #0x2
    9ddc: 540018ab     	b.lt	0xa0f0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x18e0>
    9de0: 35001888     	cbnz	w8, 0xa0f0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x18e0>
    9de4: 52800079     	mov	w25, #0x3               // =3
    9de8: 72a00039     	movk	w25, #0x1, lsl #16
    9dec: 2a1703e8     	mov	w8, w23
    9df0: 6b1902ff     	cmp	w23, w25
    9df4: f0000017     	adrp	x23, 0xc000
    9df8: f94276f7     	ldr	x23, [x23, #0x4e8]
    9dfc: 9a993102     	csel	x2, x8, x25, lo
    9e00: aa1603e0     	mov	x0, x22
    9e04: aa1703e1     	mov	x1, x23
    9e08: 94000692     	bl	0xb850 <memcpy@plt>
    9e0c: b94002a8     	ldr	w8, [x21]
    9e10: 71000909     	subs	w9, w8, #0x2
    9e14: 54001fc6     	b.vs	0xa20c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19fc>
    9e18: 6b19013f     	cmp	w9, w25
    9e1c: 54001f42     	b.hs	0xa204 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19f4>
    9e20: 38694ae9     	ldrb	w9, [x23, w9, uxtw]
    9e24: 7101a93f     	cmp	w9, #0x6a
    9e28: 54001a40     	b.eq	0xa170 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1960>
    9e2c: 7101a53f     	cmp	w9, #0x69
    9e30: 54001bc1     	b.ne	0xa1a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1998>
    9e34: 51000508     	sub	w8, w8, #0x1
    9e38: 6b19011f     	cmp	w8, w25
    9e3c: 54001e42     	b.hs	0xa204 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19f4>
    9e40: 38684ae8     	ldrb	w8, [x23, w8, uxtw]
    9e44: 7102651f     	cmp	w8, #0x99
    9e48: 54001a00     	b.eq	0xa188 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1978>
    9e4c: 7102151f     	cmp	w8, #0x85
    9e50: 54001ac1     	b.ne	0xa1a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1998>
    9e54: d0ffffc1     	adrp	x1, 0x3000
    9e58: d0ffffc2     	adrp	x2, 0x3000
    9e5c: 913fc021     	add	x1, x1, #0xff0
    9e60: 91176842     	add	x2, x2, #0x5da
    9e64: 140000cd     	b	0xa198 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1988>
    9e68: d0ffffc1     	adrp	x1, 0x3000
    9e6c: d0ffffc2     	adrp	x2, 0x3000
    9e70: 913fc021     	add	x1, x1, #0xff0
    9e74: 91156442     	add	x2, x2, #0x559
    9e78: 1400004e     	b	0x9fb0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17a0>
    9e7c: d0ffffc1     	adrp	x1, 0x3000
    9e80: d0ffffc2     	adrp	x2, 0x3000
    9e84: 913fc021     	add	x1, x1, #0xff0
    9e88: 911f1042     	add	x2, x2, #0x7c4
    9e8c: 14000049     	b	0x9fb0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17a0>
    9e90: d0ffffc1     	adrp	x1, 0x3000
    9e94: d0ffffc2     	adrp	x2, 0x3000
    9e98: 913fc021     	add	x1, x1, #0xff0
    9e9c: 910c9c42     	add	x2, x2, #0x327
    9ea0: 14000044     	b	0x9fb0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17a0>
    9ea4: 90000028     	adrp	x8, 0xd000
    9ea8: 395cc108     	ldrb	w8, [x8, #0x730]
    9eac: 52800089     	mov	w9, #0x4                // =4
    9eb0: d0ffffc1     	adrp	x1, 0x3000
    9eb4: d0ffffc2     	adrp	x2, 0x3000
    9eb8: 51008108     	sub	w8, w8, #0x20
    9ebc: 12001d08     	and	w8, w8, #0xff
    9ec0: 71037d1f     	cmp	w8, #0xdf
    9ec4: 1a892523     	cinc	w3, w9, lo
    9ec8: 90000039     	adrp	x25, 0xd000
    9ecc: 913fc021     	add	x1, x1, #0xff0
    9ed0: 913c5042     	add	x2, x2, #0xf14
    9ed4: 52800060     	mov	w0, #0x3                // =3
    9ed8: b906fb23     	str	w3, [x25, #0x6f8]
    9edc: 94000631     	bl	0xb7a0 <__android_log_print@plt>
    9ee0: b946fb28     	ldr	w8, [x25, #0x6f8]
    9ee4: 7100091f     	cmp	w8, #0x2
    9ee8: 540001eb     	b.lt	0x9f24 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1714>
    9eec: 9000002a     	adrp	x10, 0xd000
    9ef0: 9124014a     	add	x10, x10, #0x900
    9ef4: 2a1f03e9     	mov	w9, wzr
    9ef8: 9100454a     	add	x10, x10, #0x11
    9efc: 5100050b     	sub	w11, w8, #0x1
    9f00: 7100113f     	cmp	w9, #0x4
    9f04: 54001800     	b.eq	0xa204 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19f4>
    9f08: 3940014c     	ldrb	w12, [x10]
    9f0c: 340000ec     	cbz	w12, 0x9f28 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1718>
    9f10: 11000529     	add	w9, w9, #0x1
    9f14: 6b09017f     	cmp	w11, w9
    9f18: 9100454a     	add	x10, x10, #0x11
    9f1c: 54ffff21     	b.ne	0x9f00 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x16f0>
    9f20: 14000002     	b	0x9f28 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1718>
    9f24: 2a1f03e9     	mov	w9, wzr
    9f28: 71000508     	subs	w8, w8, #0x1
    9f2c: 54001706     	b.vs	0xa20c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19fc>
    9f30: 6b08013f     	cmp	w9, w8
    9f34: 5400036a     	b.ge	0x9fa0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1790>
    9f38: 940006b2     	bl	0xba00 <_Z11gpqese_openv@plt>
    9f3c: b90007e0     	str	w0, [sp, #0x4]
    9f40: 350003e0     	cbnz	w0, 0x9fbc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17ac>
    9f44: f0000000     	adrp	x0, 0xc000
    9f48: f9427c00     	ldr	x0, [x0, #0x4f8]
    9f4c: f0ffffc8     	adrp	x8, 0x4000
    9f50: 9103d108     	add	x8, x8, #0xf4
    9f54: 528000a9     	mov	w9, #0x5                // =5
    9f58: f9000008     	str	x8, [x0]
    9f5c: b9001009     	str	w9, [x0, #0x10]
    9f60: f0000001     	adrp	x1, 0xc000
    9f64: f9427021     	ldr	x1, [x1, #0x4e0]
    9f68: 910013e2     	add	x2, sp, #0x4
    9f6c: 940006ad     	bl	0xba20 <_Z17gpqese_transceiveP11EseSgBufferS0_Pj@plt>
    9f70: b90002a0     	str	w0, [x21]
    9f74: b94007e8     	ldr	w8, [sp, #0x4]
    9f78: 34000868     	cbz	w8, 0xa084 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1874>
    9f7c: d0ffffc1     	adrp	x1, 0x3000
    9f80: d0ffffc2     	adrp	x2, 0x3000
    9f84: d0ffffc3     	adrp	x3, 0x3000
    9f88: 913fc021     	add	x1, x1, #0xff0
    9f8c: 911c3442     	add	x2, x2, #0x70d
    9f90: 9134b063     	add	x3, x3, #0xd2c
    9f94: 528000c0     	mov	w0, #0x6                // =6
    9f98: 94000602     	bl	0xb7a0 <__android_log_print@plt>
    9f9c: 14000025     	b	0xa030 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1820>
    9fa0: d0ffffc1     	adrp	x1, 0x3000
    9fa4: d0ffffc2     	adrp	x2, 0x3000
    9fa8: 913fc021     	add	x1, x1, #0xff0
    9fac: 91292842     	add	x2, x2, #0xa4a
    9fb0: 528000c0     	mov	w0, #0x6                // =6
    9fb4: 940005fb     	bl	0xb7a0 <__android_log_print@plt>
    9fb8: 52bfffe0     	mov	w0, #-0x10000           // =-65536
    9fbc: f9401768     	ldr	x8, [x27, #0x28]
    9fc0: f94007e9     	ldr	x9, [sp, #0x8]
    9fc4: eb09011f     	cmp	x8, x9
    9fc8: 54001241     	b.ne	0xa210 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1a00>
    9fcc: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    9fd0: a94557f6     	ldp	x22, x21, [sp, #0x50]
    9fd4: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    9fd8: a94367fa     	ldp	x26, x25, [sp, #0x30]
    9fdc: a9426ffc     	ldp	x28, x27, [sp, #0x20]
    9fe0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    9fe4: 9101c3ff     	add	sp, sp, #0x70
    9fe8: d50323bf     	autiasp
    9fec: d65f03c0     	ret
    9ff0: d0ffffc1     	adrp	x1, 0x3000
    9ff4: d0ffffc2     	adrp	x2, 0x3000
    9ff8: 913fc021     	add	x1, x1, #0xff0
    9ffc: 9134e042     	add	x2, x2, #0xd38
    a000: 528000c0     	mov	w0, #0x6                // =6
    a004: 940005e7     	bl	0xb7a0 <__android_log_print@plt>
    a008: 129ffe68     	mov	w8, #-0xfff4            // =-65524
    a00c: 14000008     	b	0xa02c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x181c>
    a010: b0ffffc1     	adrp	x1, 0x3000
    a014: b0ffffc2     	adrp	x2, 0x3000
    a018: 913fc021     	add	x1, x1, #0xff0
    a01c: 91399442     	add	x2, x2, #0xe65
    a020: 528000c0     	mov	w0, #0x6                // =6
    a024: 940005df     	bl	0xb7a0 <__android_log_print@plt>
    a028: 52bfffe8     	mov	w8, #-0x10000           // =-65536
    a02c: b90007e8     	str	w8, [sp, #0x4]
    a030: b94007f3     	ldr	w19, [sp, #0x4]
    a034: f0000000     	adrp	x0, 0xd000
    a038: 911fa000     	add	x0, x0, #0x7e8
    a03c: 94000635     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    a040: f0000008     	adrp	x8, 0xd000
    a044: 39608108     	ldrb	w8, [x8, #0x820]
    a048: 37000108     	tbnz	w8, #0x0, 0xa068 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1858>
    a04c: f0000008     	adrp	x8, 0xd000
    a050: 39609108     	ldrb	w8, [x8, #0x824]
    a054: 370000a8     	tbnz	w8, #0x0, 0xa068 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1858>
    a058: f0000008     	adrp	x8, 0xd000
    a05c: 3960a108     	ldrb	w8, [x8, #0x828]
    a060: 7100051f     	cmp	w8, #0x1
    a064: 54000381     	b.ne	0xa0d4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x18c4>
    a068: 2a1303e0     	mov	w0, w19
    a06c: 97fffa7b     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    a070: f0000000     	adrp	x0, 0xd000
    a074: 911fa000     	add	x0, x0, #0x7e8
    a078: 9400062a     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    a07c: b94007e0     	ldr	w0, [sp, #0x4]
    a080: 17ffffcf     	b	0x9fbc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17ac>
    a084: d0000008     	adrp	x8, 0xc000
    a088: f9427508     	ldr	x8, [x8, #0x4e8]
    a08c: 2a0003e3     	mov	w3, w0
    a090: 71000c1f     	cmp	w0, #0x3
    a094: 540003e1     	b.ne	0xa110 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1900>
    a098: 39400505     	ldrb	w5, [x8, #0x1]
    a09c: 39400906     	ldrb	w6, [x8, #0x2]
    a0a0: 710240bf     	cmp	w5, #0x90
    a0a4: 54000041     	b.ne	0xa0ac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x189c>
    a0a8: 34ffe0c6     	cbz	w6, 0x9cc0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x14b0>
    a0ac: 39400104     	ldrb	w4, [x8]
    a0b0: b0ffffc1     	adrp	x1, 0x3000
    a0b4: b0ffffc2     	adrp	x2, 0x3000
    a0b8: b0ffffc3     	adrp	x3, 0x3000
    a0bc: 913fc021     	add	x1, x1, #0xff0
    a0c0: 911f5442     	add	x2, x2, #0x7d5
    a0c4: 9134b063     	add	x3, x3, #0xd2c
    a0c8: 528000c0     	mov	w0, #0x6                // =6
    a0cc: 940005b5     	bl	0xb7a0 <__android_log_print@plt>
    a0d0: 17ffffd6     	b	0xa028 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1818>
    a0d4: b0ffffc1     	adrp	x1, 0x3000
    a0d8: b0ffffc2     	adrp	x2, 0x3000
    a0dc: 913fc021     	add	x1, x1, #0xff0
    a0e0: 91068042     	add	x2, x2, #0x1a0
    a0e4: 528000c0     	mov	w0, #0x6                // =6
    a0e8: 940005ae     	bl	0xb7a0 <__android_log_print@plt>
    a0ec: 17ffffe1     	b	0xa070 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1860>
    a0f0: b0ffffc1     	adrp	x1, 0x3000
    a0f4: 913fc021     	add	x1, x1, #0xff0
    a0f8: 340002e8     	cbz	w8, 0xa154 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1944>
    a0fc: b0ffffc2     	adrp	x2, 0x3000
    a100: 9129f042     	add	x2, x2, #0xa7c
    a104: 528000c0     	mov	w0, #0x6                // =6
    a108: 940005a6     	bl	0xb7a0 <__android_log_print@plt>
    a10c: 17ffffc9     	b	0xa030 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1820>
    a110: 7100087f     	cmp	w3, #0x2
    a114: 54000661     	b.ne	0xa1e0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19d0>
    a118: 39400109     	ldrb	w9, [x8]
    a11c: 7101a93f     	cmp	w9, #0x6a
    a120: 54000601     	b.ne	0xa1e0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19d0>
    a124: 39400508     	ldrb	w8, [x8, #0x1]
    a128: 7102051f     	cmp	w8, #0x81
    a12c: 540005a1     	b.ne	0xa1e0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19d0>
    a130: b0ffffc1     	adrp	x1, 0x3000
    a134: b0ffffc2     	adrp	x2, 0x3000
    a138: b0ffffc3     	adrp	x3, 0x3000
    a13c: 913fc021     	add	x1, x1, #0xff0
    a140: 91353c42     	add	x2, x2, #0xd4f
    a144: 9134b063     	add	x3, x3, #0xd2c
    a148: 528000c0     	mov	w0, #0x6                // =6
    a14c: 94000595     	bl	0xb7a0 <__android_log_print@plt>
    a150: 17ffffae     	b	0xa008 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17f8>
    a154: b0ffffc2     	adrp	x2, 0x3000
    a158: b0ffffc3     	adrp	x3, 0x3000
    a15c: 910cdc42     	add	x2, x2, #0x337
    a160: 9134b063     	add	x3, x3, #0xd2c
    a164: 528000c0     	mov	w0, #0x6                // =6
    a168: 9400058e     	bl	0xb7a0 <__android_log_print@plt>
    a16c: 17ffffaf     	b	0xa028 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1818>
    a170: 51000508     	sub	w8, w8, #0x1
    a174: 6b19011f     	cmp	w8, w25
    a178: 54000462     	b.hs	0xa204 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19f4>
    a17c: 38684ae8     	ldrb	w8, [x23, w8, uxtw]
    a180: 7102091f     	cmp	w8, #0x82
    a184: 54000121     	b.ne	0xa1a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1998>
    a188: b0ffffc1     	adrp	x1, 0x3000
    a18c: b0ffffc2     	adrp	x2, 0x3000
    a190: 913fc021     	add	x1, x1, #0xff0
    a194: 9127f442     	add	x2, x2, #0x9fd
    a198: 528000c0     	mov	w0, #0x6                // =6
    a19c: 94000581     	bl	0xb7a0 <__android_log_print@plt>
    a1a0: 129ffee0     	mov	w0, #-0xfff8            // =-65528
    a1a4: 17ffff86     	b	0x9fbc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17ac>
    a1a8: b9400288     	ldr	w8, [x20]
    a1ac: 7100111f     	cmp	w8, #0x4
    a1b0: 540002a8     	b.hi	0xa204 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x19f4>
    a1b4: b9400a69     	ldr	w9, [x19, #0x8]
    a1b8: 8b081108     	add	x8, x8, x8, lsl #4
    a1bc: f9400261     	ldr	x1, [x19]
    a1c0: 8b080308     	add	x8, x24, x8
    a1c4: 91000500     	add	x0, x8, #0x1
    a1c8: 7100413f     	cmp	w9, #0x10
    a1cc: 52800208     	mov	w8, #0x10               // =16
    a1d0: 9a883122     	csel	x2, x9, x8, lo
    a1d4: 9400059f     	bl	0xb850 <memcpy@plt>
    a1d8: 2a1f03e0     	mov	w0, wzr
    a1dc: 17ffff78     	b	0x9fbc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x17ac>
    a1e0: b0ffffc1     	adrp	x1, 0x3000
    a1e4: b0ffffc2     	adrp	x2, 0x3000
    a1e8: 52bfffe8     	mov	w8, #-0x10000           // =-65536
    a1ec: 913fc021     	add	x1, x1, #0xff0
    a1f0: 91108842     	add	x2, x2, #0x422
    a1f4: 528000c0     	mov	w0, #0x6                // =6
    a1f8: b90007e8     	str	w8, [sp, #0x4]
    a1fc: 94000569     	bl	0xb7a0 <__android_log_print@plt>
    a200: 17ffff8c     	b	0xa030 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1820>
    a204: 52800240     	mov	w0, #0x12               // =18
    a208: 94000546     	bl	0xb720 <abort@plt>
    a20c: 94000595     	bl	0xb860 <__ubsan_handle_sub_overflow_minimal_abort@plt>
    a210: 94000598     	bl	0xb870 <__stack_chk_fail@plt>
    a214: d503233f     	paciasp
    a218: d10183ff     	sub	sp, sp, #0x60
    a21c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    a220: f90013f9     	str	x25, [sp, #0x20]
    a224: a9035ff8     	stp	x24, x23, [sp, #0x30]
    a228: a90457f6     	stp	x22, x21, [sp, #0x40]
    a22c: a9054ff4     	stp	x20, x19, [sp, #0x50]
    a230: 910043fd     	add	x29, sp, #0x10
    a234: d53bd059     	mrs	x25, TPIDR_EL0
    a238: f9401728     	ldr	x8, [x25, #0x28]
    a23c: aa0303f3     	mov	x19, x3
    a240: 2a0203f6     	mov	w22, w2
    a244: 2a0103f8     	mov	w24, w1
    a248: b0ffffc1     	adrp	x1, 0x3000
    a24c: b0ffffc2     	adrp	x2, 0x3000
    a250: b0ffffc3     	adrp	x3, 0x3000
    a254: aa0003f7     	mov	x23, x0
    a258: 913fc021     	add	x1, x1, #0xff0
    a25c: 91366842     	add	x2, x2, #0xd9a
    a260: 912c1863     	add	x3, x3, #0xb06
    a264: 52800060     	mov	w0, #0x3                // =3
    a268: aa0403f4     	mov	x20, x4
    a26c: f90007e8     	str	x8, [sp, #0x8]
    a270: 9400054c     	bl	0xb7a0 <__android_log_print@plt>
    a274: b4000633     	cbz	x19, 0xa338 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b28>
    a278: b40006b4     	cbz	x20, 0xa34c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b3c>
    a27c: 940005e1     	bl	0xba00 <_Z11gpqese_openv@plt>
    a280: 2a0003f5     	mov	w21, w0
    a284: b90007e0     	str	w0, [sp, #0x4]
    a288: 35000700     	cbnz	w0, 0xa368 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b58>
    a28c: d0000015     	adrp	x21, 0xc000
    a290: f94002e8     	ldr	x8, [x23]
    a294: f9427eb5     	ldr	x21, [x21, #0x4f8]
    a298: 12000309     	and	w9, w24, #0x1
    a29c: d0000001     	adrp	x1, 0xc000
    a2a0: 910013e2     	add	x2, sp, #0x4
    a2a4: 390022a9     	strb	w9, [x21, #0x8]
    a2a8: f90002a8     	str	x8, [x21]
    a2ac: b9000eb6     	str	w22, [x21, #0xc]
    a2b0: b9400ae8     	ldr	w8, [x23, #0x8]
    a2b4: aa1503e0     	mov	x0, x21
    a2b8: b90012a8     	str	w8, [x21, #0x10]
    a2bc: f9427021     	ldr	x1, [x1, #0x4e0]
    a2c0: 940005d8     	bl	0xba20 <_Z17gpqese_transceiveP11EseSgBufferS0_Pj@plt>
    a2c4: b9000280     	str	w0, [x20]
    a2c8: b94007e8     	ldr	w8, [sp, #0x4]
    a2cc: 34000688     	cbz	w8, 0xa39c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b8c>
    a2d0: b0ffffc1     	adrp	x1, 0x3000
    a2d4: b0ffffc2     	adrp	x2, 0x3000
    a2d8: 913fc021     	add	x1, x1, #0xff0
    a2dc: 91193842     	add	x2, x2, #0x64e
    a2e0: 528000c0     	mov	w0, #0x6                // =6
    a2e4: 9400052f     	bl	0xb7a0 <__android_log_print@plt>
    a2e8: b94007f3     	ldr	w19, [sp, #0x4]
    a2ec: f0000000     	adrp	x0, 0xd000
    a2f0: 911fa000     	add	x0, x0, #0x7e8
    a2f4: 94000587     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    a2f8: f0000008     	adrp	x8, 0xd000
    a2fc: 39608108     	ldrb	w8, [x8, #0x820]
    a300: 37000108     	tbnz	w8, #0x0, 0xa320 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b10>
    a304: f0000008     	adrp	x8, 0xd000
    a308: 39609108     	ldrb	w8, [x8, #0x824]
    a30c: 370000a8     	tbnz	w8, #0x0, 0xa320 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b10>
    a310: f0000008     	adrp	x8, 0xd000
    a314: 3960a108     	ldrb	w8, [x8, #0x828]
    a318: 7100051f     	cmp	w8, #0x1
    a31c: 54000de1     	b.ne	0xa4d8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1cc8>
    a320: 2a1303e0     	mov	w0, w19
    a324: 97fff9cd     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    a328: f0000000     	adrp	x0, 0xd000
    a32c: 911fa000     	add	x0, x0, #0x7e8
    a330: 9400057c     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    a334: 14000067     	b	0xa4d0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1cc0>
    a338: b0ffffc1     	adrp	x1, 0x3000
    a33c: b0ffffc2     	adrp	x2, 0x3000
    a340: 913fc021     	add	x1, x1, #0xff0
    a344: 911f1042     	add	x2, x2, #0x7c4
    a348: 14000005     	b	0xa35c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b4c>
    a34c: b0ffffc1     	adrp	x1, 0x3000
    a350: b0ffffc2     	adrp	x2, 0x3000
    a354: 913fc021     	add	x1, x1, #0xff0
    a358: 91156442     	add	x2, x2, #0x559
    a35c: 528000c0     	mov	w0, #0x6                // =6
    a360: 94000510     	bl	0xb7a0 <__android_log_print@plt>
    a364: 52bffff5     	mov	w21, #-0x10000          // =-65536
    a368: f9401728     	ldr	x8, [x25, #0x28]
    a36c: f94007e9     	ldr	x9, [sp, #0x8]
    a370: eb09011f     	cmp	x8, x9
    a374: 54000e21     	b.ne	0xa538 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1d28>
    a378: 2a1503e0     	mov	w0, w21
    a37c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    a380: a94457f6     	ldp	x22, x21, [sp, #0x40]
    a384: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    a388: f94013f9     	ldr	x25, [sp, #0x20]
    a38c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    a390: 910183ff     	add	sp, sp, #0x60
    a394: d50323bf     	autiasp
    a398: d65f03c0     	ret
    a39c: 7100081f     	cmp	w0, #0x2
    a3a0: 5400084b     	b.lt	0xa4a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1c98>
    a3a4: d0000001     	adrp	x1, 0xc000
    a3a8: 52800069     	mov	w9, #0x3                // =3
    a3ac: f9427421     	ldr	x1, [x1, #0x4e8]
    a3b0: 72a00029     	movk	w9, #0x1, lsl #16
    a3b4: 2a0003e8     	mov	w8, w0
    a3b8: 6b09001f     	cmp	w0, w9
    a3bc: 9a893102     	csel	x2, x8, x9, lo
    a3c0: aa1303e0     	mov	x0, x19
    a3c4: 94000523     	bl	0xb850 <memcpy@plt>
    a3c8: f94002a8     	ldr	x8, [x21]
    a3cc: b4000828     	cbz	x8, 0xa4d0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1cc0>
    a3d0: b94012a9     	ldr	w9, [x21, #0x10]
    a3d4: 7100153f     	cmp	w9, #0x5
    a3d8: 540007c1     	b.ne	0xa4d0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1cc0>
    a3dc: b9400109     	ldr	w9, [x8]
    a3e0: 39401108     	ldrb	w8, [x8, #0x4]
    a3e4: 5294800a     	mov	w10, #0xa400            // =41984
    a3e8: 72a0008a     	movk	w10, #0x4, lsl #16
    a3ec: 4a0a0129     	eor	w9, w9, w10
    a3f0: 2a080128     	orr	w8, w9, w8
    a3f4: 350006e8     	cbnz	w8, 0xa4d0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1cc0>
    a3f8: b0ffffc1     	adrp	x1, 0x3000
    a3fc: b0ffffc2     	adrp	x2, 0x3000
    a400: 913fc021     	add	x1, x1, #0xff0
    a404: 910d6042     	add	x2, x2, #0x358
    a408: 52800060     	mov	w0, #0x3                // =3
    a40c: 940004e5     	bl	0xb7a0 <__android_log_print@plt>
    a410: f0000008     	adrp	x8, 0xd000
    a414: b946f908     	ldr	w8, [x8, #0x6f8]
    a418: f0000009     	adrp	x9, 0xd000
    a41c: 3924013f     	strb	wzr, [x9, #0x900]
    a420: 7100051f     	cmp	w8, #0x1
    a424: 5400018b     	b.lt	0xa454 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1c44>
    a428: f0000009     	adrp	x9, 0xd000
    a42c: aa1f03e3     	mov	x3, xzr
    a430: 91240129     	add	x9, x9, #0x900
    a434: f100147f     	cmp	x3, #0x5
    a438: 540007c0     	b.eq	0xa530 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1d20>
    a43c: 3940012a     	ldrb	w10, [x9]
    a440: 350005aa     	cbnz	w10, 0xa4f4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1ce4>
    a444: 91000463     	add	x3, x3, #0x1
    a448: eb03011f     	cmp	x8, x3
    a44c: 91004529     	add	x9, x9, #0x11
    a450: 54ffff21     	b.ne	0xa434 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1c24>
    a454: b94007f3     	ldr	w19, [sp, #0x4]
    a458: f0000000     	adrp	x0, 0xd000
    a45c: 911fa000     	add	x0, x0, #0x7e8
    a460: 9400052c     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    a464: f0000008     	adrp	x8, 0xd000
    a468: 39608108     	ldrb	w8, [x8, #0x820]
    a46c: 37000108     	tbnz	w8, #0x0, 0xa48c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1c7c>
    a470: f0000008     	adrp	x8, 0xd000
    a474: 39609108     	ldrb	w8, [x8, #0x824]
    a478: 370000a8     	tbnz	w8, #0x0, 0xa48c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1c7c>
    a47c: f0000008     	adrp	x8, 0xd000
    a480: 3960a108     	ldrb	w8, [x8, #0x828]
    a484: 7100051f     	cmp	w8, #0x1
    a488: 54000441     	b.ne	0xa510 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1d00>
    a48c: 2a1303e0     	mov	w0, w19
    a490: 97fff972     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    a494: 2a0003f5     	mov	w21, w0
    a498: f0000000     	adrp	x0, 0xd000
    a49c: 911fa000     	add	x0, x0, #0x7e8
    a4a0: 94000520     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    a4a4: 17ffffb1     	b	0xa368 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b58>
    a4a8: b0ffffc1     	adrp	x1, 0x3000
    a4ac: b0ffffc2     	adrp	x2, 0x3000
    a4b0: b0ffffc3     	adrp	x3, 0x3000
    a4b4: 52bfffe8     	mov	w8, #-0x10000           // =-65536
    a4b8: 913fc021     	add	x1, x1, #0xff0
    a4bc: 912e9042     	add	x2, x2, #0xba4
    a4c0: 912c1863     	add	x3, x3, #0xb06
    a4c4: 528000c0     	mov	w0, #0x6                // =6
    a4c8: b90007e8     	str	w8, [sp, #0x4]
    a4cc: 940004b5     	bl	0xb7a0 <__android_log_print@plt>
    a4d0: b94007f5     	ldr	w21, [sp, #0x4]
    a4d4: 17ffffa5     	b	0xa368 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b58>
    a4d8: b0ffffc1     	adrp	x1, 0x3000
    a4dc: b0ffffc2     	adrp	x2, 0x3000
    a4e0: 913fc021     	add	x1, x1, #0xff0
    a4e4: 91068042     	add	x2, x2, #0x1a0
    a4e8: 528000c0     	mov	w0, #0x6                // =6
    a4ec: 940004ad     	bl	0xb7a0 <__android_log_print@plt>
    a4f0: 17ffff8e     	b	0xa328 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b18>
    a4f4: b0ffffc1     	adrp	x1, 0x3000
    a4f8: b0ffffc2     	adrp	x2, 0x3000
    a4fc: 913fc021     	add	x1, x1, #0xff0
    a500: 91221442     	add	x2, x2, #0x885
    a504: 52800060     	mov	w0, #0x3                // =3
    a508: 940004a6     	bl	0xb7a0 <__android_log_print@plt>
    a50c: 17fffff1     	b	0xa4d0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1cc0>
    a510: b0ffffc1     	adrp	x1, 0x3000
    a514: b0ffffc2     	adrp	x2, 0x3000
    a518: 913fc021     	add	x1, x1, #0xff0
    a51c: 91068042     	add	x2, x2, #0x1a0
    a520: 528000c0     	mov	w0, #0x6                // =6
    a524: 9400049f     	bl	0xb7a0 <__android_log_print@plt>
    a528: 2a1f03f5     	mov	w21, wzr
    a52c: 17ffffdb     	b	0xa498 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1c88>
    a530: 52800240     	mov	w0, #0x12               // =18
    a534: 9400047b     	bl	0xb720 <abort@plt>
    a538: 940004ce     	bl	0xb870 <__stack_chk_fail@plt>
    a53c: d503233f     	paciasp
    a540: d10143ff     	sub	sp, sp, #0x50
    a544: a9017bfd     	stp	x29, x30, [sp, #0x10]
    a548: f90013f7     	str	x23, [sp, #0x20]
    a54c: a90357f6     	stp	x22, x21, [sp, #0x30]
    a550: a9044ff4     	stp	x20, x19, [sp, #0x40]
    a554: 910043fd     	add	x29, sp, #0x10
    a558: d53bd055     	mrs	x21, TPIDR_EL0
    a55c: f94016a8     	ldr	x8, [x21, #0x28]
    a560: 12001c14     	and	w20, w0, #0xff
    a564: b0ffffc1     	adrp	x1, 0x3000
    a568: b0ffffc2     	adrp	x2, 0x3000
    a56c: b0ffffc3     	adrp	x3, 0x3000
    a570: 2a0003f3     	mov	w19, w0
    a574: 52bfffe9     	mov	w9, #-0x10000           // =-65536
    a578: 913fc021     	add	x1, x1, #0xff0
    a57c: 91159842     	add	x2, x2, #0x566
    a580: 91369063     	add	x3, x3, #0xda4
    a584: 52800060     	mov	w0, #0x3                // =3
    a588: 2a1403e4     	mov	w4, w20
    a58c: f90007e8     	str	x8, [sp, #0x8]
    a590: b90007e9     	str	w9, [sp, #0x4]
    a594: 94000483     	bl	0xb7a0 <__android_log_print@plt>
    a598: f0000016     	adrp	x22, 0xd000
    a59c: b946fac8     	ldr	w8, [x22, #0x6f8]
    a5a0: 6b14011f     	cmp	w8, w20
    a5a4: 540003cd     	b.le	0xa61c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1e0c>
    a5a8: 7100169f     	cmp	w20, #0x5
    a5ac: 540016e2     	b.hs	0xa888 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2078>
    a5b0: 92401e68     	and	x8, x19, #0xff
    a5b4: f0000009     	adrp	x9, 0xd000
    a5b8: 8b331108     	add	x8, x8, w19, uxtb #4
    a5bc: 91240129     	add	x9, x9, #0x900
    a5c0: 8b080137     	add	x23, x9, x8
    a5c4: 394002e8     	ldrb	w8, [x23]
    a5c8: 340003c8     	cbz	w8, 0xa640 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1e30>
    a5cc: d0000001     	adrp	x1, 0xc000
    a5d0: f9427821     	ldr	x1, [x1, #0x4f0]
    a5d4: 72001e7f     	tst	w19, #0xff
    a5d8: 54000480     	b.eq	0xa668 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1e58>
    a5dc: 52800080     	mov	w0, #0x4                // =4
    a5e0: 9400050c     	bl	0xba10 <_ZnamRKSt9nothrow_t@plt>
    a5e4: b40009c0     	cbz	x0, 0xa71c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f0c>
    a5e8: 528e0028     	mov	w8, #0x7001             // =28673
    a5ec: 72a03008     	movk	w8, #0x180, lsl #16
    a5f0: 51001269     	sub	w9, w19, #0x4
    a5f4: b9000008     	str	w8, [x0]
    a5f8: 12001d28     	and	w8, w9, #0xff
    a5fc: 321a0129     	orr	w9, w9, #0x40
    a600: 7100411f     	cmp	w8, #0x10
    a604: 1a933128     	csel	w8, w9, w19, lo
    a608: aa0003f4     	mov	x20, x0
    a60c: 39000008     	strb	w8, [x0]
    a610: 52800088     	mov	w8, #0x4                // =4
    a614: 39000c13     	strb	w19, [x0, #0x3]
    a618: 1400001d     	b	0xa68c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1e7c>
    a61c: b0ffffc1     	adrp	x1, 0x3000
    a620: b0ffffc2     	adrp	x2, 0x3000
    a624: 913fc021     	add	x1, x1, #0xff0
    a628: 913cc442     	add	x2, x2, #0xf31
    a62c: 528000c0     	mov	w0, #0x6                // =6
    a630: 2a1403e3     	mov	w3, w20
    a634: 9400045b     	bl	0xb7a0 <__android_log_print@plt>
    a638: 52bfffe0     	mov	w0, #-0x10000           // =-65536
    a63c: 1400005a     	b	0xa7a4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f94>
    a640: b0ffffc1     	adrp	x1, 0x3000
    a644: b0ffffc2     	adrp	x2, 0x3000
    a648: b0ffffc3     	adrp	x3, 0x3000
    a64c: 913fc021     	add	x1, x1, #0xff0
    a650: 910dd442     	add	x2, x2, #0x375
    a654: 91369063     	add	x3, x3, #0xda4
    a658: 528000c0     	mov	w0, #0x6                // =6
    a65c: 94000451     	bl	0xb7a0 <__android_log_print@plt>
    a660: 52bfffe0     	mov	w0, #-0x10000           // =-65536
    a664: 14000050     	b	0xa7a4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f94>
    a668: 528000a0     	mov	w0, #0x5                // =5
    a66c: 940004e9     	bl	0xba10 <_ZnamRKSt9nothrow_t@plt>
    a670: b4000560     	cbz	x0, 0xa71c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f0c>
    a674: 52948008     	mov	w8, #0xa400             // =41984
    a678: 72a00088     	movk	w8, #0x4, lsl #16
    a67c: aa0003f4     	mov	x20, x0
    a680: 3900101f     	strb	wzr, [x0, #0x4]
    a684: b9000008     	str	w8, [x0]
    a688: 528000a8     	mov	w8, #0x5                // =5
    a68c: d0000000     	adrp	x0, 0xc000
    a690: f9427c00     	ldr	x0, [x0, #0x4f8]
    a694: d0000001     	adrp	x1, 0xc000
    a698: 910013e2     	add	x2, sp, #0x4
    a69c: f9000014     	str	x20, [x0]
    a6a0: b9001008     	str	w8, [x0, #0x10]
    a6a4: f9427021     	ldr	x1, [x1, #0x4e0]
    a6a8: 940004de     	bl	0xba20 <_Z17gpqese_transceiveP11EseSgBufferS0_Pj@plt>
    a6ac: 2a0003f3     	mov	w19, w0
    a6b0: aa1403e0     	mov	x0, x20
    a6b4: 940004df     	bl	0xba30 <_ZdaPv@plt>
    a6b8: 71000668     	subs	w8, w19, #0x1
    a6bc: 5400040b     	b.lt	0xa73c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f2c>
    a6c0: b94007e9     	ldr	w9, [sp, #0x4]
    a6c4: 350003c9     	cbnz	w9, 0xa73c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f2c>
    a6c8: 52800069     	mov	w9, #0x3                // =3
    a6cc: 72a00029     	movk	w9, #0x1, lsl #16
    a6d0: 51000a6b     	sub	w11, w19, #0x2
    a6d4: 6b09017f     	cmp	w11, w9
    a6d8: 54000d82     	b.hs	0xa888 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2078>
    a6dc: d000000a     	adrp	x10, 0xc000
    a6e0: f942754a     	ldr	x10, [x10, #0x4e8]
    a6e4: 386b494b     	ldrb	w11, [x10, w11, uxtw]
    a6e8: 7102417f     	cmp	w11, #0x90
    a6ec: 540000a1     	b.ne	0xa700 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1ef0>
    a6f0: 6b09011f     	cmp	w8, w9
    a6f4: 54000ca2     	b.hs	0xa888 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2078>
    a6f8: 38684948     	ldrb	w8, [x10, w8, uxtw]
    a6fc: 340006a8     	cbz	w8, 0xa7d0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1fc0>
    a700: b0ffffc1     	adrp	x1, 0x3000
    a704: b0ffffc2     	adrp	x2, 0x3000
    a708: 913fc021     	add	x1, x1, #0xff0
    a70c: 91076442     	add	x2, x2, #0x1d9
    a710: 528000c0     	mov	w0, #0x6                // =6
    a714: 94000423     	bl	0xb7a0 <__android_log_print@plt>
    a718: 14000022     	b	0xa7a0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f90>
    a71c: b0ffffc1     	adrp	x1, 0x3000
    a720: b0ffffc2     	adrp	x2, 0x3000
    a724: 913fc021     	add	x1, x1, #0xff0
    a728: 9134e042     	add	x2, x2, #0xd38
    a72c: 528000c0     	mov	w0, #0x6                // =6
    a730: 9400041c     	bl	0xb7a0 <__android_log_print@plt>
    a734: 129ffe60     	mov	w0, #-0xfff4            // =-65524
    a738: 1400001b     	b	0xa7a4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f94>
    a73c: b0ffffc1     	adrp	x1, 0x3000
    a740: b0ffffc2     	adrp	x2, 0x3000
    a744: 913fc021     	add	x1, x1, #0xff0
    a748: 913ed442     	add	x2, x2, #0xfb5
    a74c: 528000c0     	mov	w0, #0x6                // =6
    a750: 94000414     	bl	0xb7a0 <__android_log_print@plt>
    a754: b94007f3     	ldr	w19, [sp, #0x4]
    a758: f0000000     	adrp	x0, 0xd000
    a75c: 911fa000     	add	x0, x0, #0x7e8
    a760: 9400046c     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    a764: f0000008     	adrp	x8, 0xd000
    a768: 39608108     	ldrb	w8, [x8, #0x820]
    a76c: 37000108     	tbnz	w8, #0x0, 0xa78c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f7c>
    a770: f0000008     	adrp	x8, 0xd000
    a774: 39609108     	ldrb	w8, [x8, #0x824]
    a778: 370000a8     	tbnz	w8, #0x0, 0xa78c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f7c>
    a77c: f0000008     	adrp	x8, 0xd000
    a780: 3960a108     	ldrb	w8, [x8, #0x828]
    a784: 7100051f     	cmp	w8, #0x1
    a788: 54000641     	b.ne	0xa850 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2040>
    a78c: 2a1303e0     	mov	w0, w19
    a790: 97fff8b2     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    a794: f0000000     	adrp	x0, 0xd000
    a798: 911fa000     	add	x0, x0, #0x7e8
    a79c: 94000461     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    a7a0: b94007e0     	ldr	w0, [sp, #0x4]
    a7a4: f94016a8     	ldr	x8, [x21, #0x28]
    a7a8: f94007e9     	ldr	x9, [sp, #0x8]
    a7ac: eb09011f     	cmp	x8, x9
    a7b0: 54000701     	b.ne	0xa890 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2080>
    a7b4: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    a7b8: a94357f6     	ldp	x22, x21, [sp, #0x30]
    a7bc: f94013f7     	ldr	x23, [sp, #0x20]
    a7c0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    a7c4: 910143ff     	add	sp, sp, #0x50
    a7c8: d50323bf     	autiasp
    a7cc: d65f03c0     	ret
    a7d0: b946fac8     	ldr	w8, [x22, #0x6f8]
    a7d4: 390002ff     	strb	wzr, [x23]
    a7d8: 7100051f     	cmp	w8, #0x1
    a7dc: 5400018b     	b.lt	0xa80c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1ffc>
    a7e0: f0000009     	adrp	x9, 0xd000
    a7e4: aa1f03e3     	mov	x3, xzr
    a7e8: 91240129     	add	x9, x9, #0x900
    a7ec: f100147f     	cmp	x3, #0x5
    a7f0: 540004c0     	b.eq	0xa888 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2078>
    a7f4: 3940012a     	ldrb	w10, [x9]
    a7f8: 350003aa     	cbnz	w10, 0xa86c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x205c>
    a7fc: 91000463     	add	x3, x3, #0x1
    a800: eb03011f     	cmp	x8, x3
    a804: 91004529     	add	x9, x9, #0x11
    a808: 54ffff21     	b.ne	0xa7ec <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1fdc>
    a80c: f0000000     	adrp	x0, 0xd000
    a810: 911fa000     	add	x0, x0, #0x7e8
    a814: 9400043f     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    a818: f0000008     	adrp	x8, 0xd000
    a81c: 39608108     	ldrb	w8, [x8, #0x820]
    a820: 37000108     	tbnz	w8, #0x0, 0xa840 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2030>
    a824: f0000008     	adrp	x8, 0xd000
    a828: 39609108     	ldrb	w8, [x8, #0x824]
    a82c: 370000a8     	tbnz	w8, #0x0, 0xa840 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2030>
    a830: f0000008     	adrp	x8, 0xd000
    a834: 3960a108     	ldrb	w8, [x8, #0x828]
    a838: 7100051f     	cmp	w8, #0x1
    a83c: 540000a1     	b.ne	0xa850 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2040>
    a840: 2a1f03e0     	mov	w0, wzr
    a844: 97fff885     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    a848: 2a0003f3     	mov	w19, w0
    a84c: 17ffffd2     	b	0xa794 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f84>
    a850: b0ffffc1     	adrp	x1, 0x3000
    a854: b0ffffc2     	adrp	x2, 0x3000
    a858: 913fc021     	add	x1, x1, #0xff0
    a85c: 91068042     	add	x2, x2, #0x1a0
    a860: 528000c0     	mov	w0, #0x6                // =6
    a864: 940003cf     	bl	0xb7a0 <__android_log_print@plt>
    a868: 17ffffcb     	b	0xa794 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f84>
    a86c: b0ffffc1     	adrp	x1, 0x3000
    a870: b0ffffc2     	adrp	x2, 0x3000
    a874: 913fc021     	add	x1, x1, #0xff0
    a878: 91221442     	add	x2, x2, #0x885
    a87c: 52800060     	mov	w0, #0x3                // =3
    a880: 940003c8     	bl	0xb7a0 <__android_log_print@plt>
    a884: 17ffffc7     	b	0xa7a0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1f90>
    a888: 52800240     	mov	w0, #0x12               // =18
    a88c: 940003a5     	bl	0xb720 <abort@plt>
    a890: 940003f8     	bl	0xb870 <__stack_chk_fail@plt>
    a894: d503245f     	bti	c
    a898: b4000200     	cbz	x0, 0xa8d8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x20c8>
    a89c: b40001e2     	cbz	x2, 0xa8d8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x20c8>
    a8a0: aa0103e8     	mov	x8, x1
    a8a4: eb03003f     	cmp	x1, x3
    a8a8: 540001e1     	b.ne	0xa8e4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x20d4>
    a8ac: d503233f     	paciasp
    a8b0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a8b4: 910003fd     	mov	x29, sp
    a8b8: aa0203e1     	mov	x1, x2
    a8bc: aa0803e2     	mov	x2, x8
    a8c0: 94000460     	bl	0xba40 <memcmp@plt>
    a8c4: 7100001f     	cmp	w0, #0x0
    a8c8: 1a9f17e0     	cset	w0, eq
    a8cc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    a8d0: d50323bf     	autiasp
    a8d4: d65f03c0     	ret
    a8d8: eb02001f     	cmp	x0, x2
    a8dc: 1a9f17e0     	cset	w0, eq
    a8e0: d65f03c0     	ret
    a8e4: 2a1f03e0     	mov	w0, wzr
    a8e8: d65f03c0     	ret
    a8ec: d503233f     	paciasp
    a8f0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a8f4: f9000bf3     	str	x19, [sp, #0x10]
    a8f8: 910003fd     	mov	x29, sp
    a8fc: eb03003f     	cmp	x1, x3
    a900: 9a833033     	csel	x19, x1, x3, lo
    a904: aa0203e1     	mov	x1, x2
    a908: aa1303e2     	mov	x2, x19
    a90c: 940003d1     	bl	0xb850 <memcpy@plt>
    a910: aa1303e0     	mov	x0, x19
    a914: f9400bf3     	ldr	x19, [sp, #0x10]
    a918: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a91c: d50323bf     	autiasp
    a920: d65f03c0     	ret
    a924: d503233f     	paciasp
    a928: d10203ff     	sub	sp, sp, #0x80
    a92c: a9047bfd     	stp	x29, x30, [sp, #0x40]
    a930: a9055ff8     	stp	x24, x23, [sp, #0x50]
    a934: a90657f6     	stp	x22, x21, [sp, #0x60]
    a938: a9074ff4     	stp	x20, x19, [sp, #0x70]
    a93c: 910103fd     	add	x29, sp, #0x40
    a940: d0ffffc8     	adrp	x8, 0x4000
    a944: d53bd055     	mrs	x21, TPIDR_EL0
    a948: 9103f908     	add	x8, x8, #0xfe
    a94c: f94016a9     	ldr	x9, [x21, #0x28]
    a950: 3dc00100     	ldr	q0, [x8]
    a954: aa0003f3     	mov	x19, x0
    a958: 7100045f     	cmp	w2, #0x1
    a95c: f81f83a9     	stur	x9, [x29, #-0x8]
    a960: 3d800be0     	str	q0, [sp, #0x20]
    a964: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    a968: f9000fff     	str	xzr, [sp, #0x18]
    a96c: 5400020b     	b.lt	0xa9ac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x219c>
    a970: aa0103f4     	mov	x20, x1
    a974: 2a0203f6     	mov	w22, w2
    a978: 910083f7     	add	x23, sp, #0x20
    a97c: 38401698     	ldrb	w24, [x20], #0x1
    a980: 910023e0     	add	x0, sp, #0x8
    a984: 52800022     	mov	w2, #0x1                // =1
    a988: aa5812e1     	orr	x1, x23, x24, lsr #4
    a98c: 94000431     	bl	0xba50 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm@plt>
    a990: 910083e1     	add	x1, sp, #0x20
    a994: b3400f01     	bfxil	x1, x24, #0, #4
    a998: 910023e0     	add	x0, sp, #0x8
    a99c: 52800022     	mov	w2, #0x1                // =1
    a9a0: 9400042c     	bl	0xba50 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm@plt>
    a9a4: f10006d6     	subs	x22, x22, #0x1
    a9a8: 54fffea1     	b.ne	0xa97c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x216c>
    a9ac: 39400268     	ldrb	w8, [x19]
    a9b0: 37000068     	tbnz	w8, #0x0, 0xa9bc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x21ac>
    a9b4: 91000663     	add	x3, x19, #0x1
    a9b8: 14000002     	b	0xa9c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x21b0>
    a9bc: f9400a63     	ldr	x3, [x19, #0x10]
    a9c0: 394023e8     	ldrb	w8, [sp, #0x8]
    a9c4: f9400fe9     	ldr	x9, [sp, #0x18]
    a9c8: 910023ea     	add	x10, sp, #0x8
    a9cc: b240014a     	orr	x10, x10, #0x1
    a9d0: 7200011f     	tst	w8, #0x1
    a9d4: b0ffffc1     	adrp	x1, 0x3000
    a9d8: b0ffffc2     	adrp	x2, 0x3000
    a9dc: 9a890144     	csel	x4, x10, x9, eq
    a9e0: 913fc021     	add	x1, x1, #0xff0
    a9e4: 911ff042     	add	x2, x2, #0x7fc
    a9e8: 52800060     	mov	w0, #0x3                // =3
    a9ec: 9400036d     	bl	0xb7a0 <__android_log_print@plt>
    a9f0: 394023e8     	ldrb	w8, [sp, #0x8]
    a9f4: 36000068     	tbz	w8, #0x0, 0xaa00 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x21f0>
    a9f8: f9400fe0     	ldr	x0, [sp, #0x18]
    a9fc: 94000365     	bl	0xb790 <_ZdlPv@plt>
    aa00: f94016a8     	ldr	x8, [x21, #0x28]
    aa04: f85f83a9     	ldur	x9, [x29, #-0x8]
    aa08: eb09011f     	cmp	x8, x9
    aa0c: 54000101     	b.ne	0xaa2c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x221c>
    aa10: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    aa14: a94657f6     	ldp	x22, x21, [sp, #0x60]
    aa18: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    aa1c: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    aa20: 910203ff     	add	sp, sp, #0x80
    aa24: d50323bf     	autiasp
    aa28: d65f03c0     	ret
    aa2c: 94000391     	bl	0xb870 <__stack_chk_fail@plt>
    aa30: d503245f     	bti	c
    aa34: f0000008     	adrp	x8, 0xd000
    aa38: 395cc108     	ldrb	w8, [x8, #0x730]
    aa3c: 51008108     	sub	w8, w8, #0x20
    aa40: 12001d08     	and	w8, w8, #0xff
    aa44: 71037d1f     	cmp	w8, #0xdf
    aa48: 52800088     	mov	w8, #0x4                // =4
    aa4c: 1a882500     	cinc	w0, w8, lo
    aa50: d65f03c0     	ret
    aa54: d503245f     	bti	c
    aa58: 39401008     	ldrb	w8, [x0, #0x4]
    aa5c: f0000009     	adrp	x9, 0xd000
    aa60: 7100543f     	cmp	w1, #0x15
    aa64: 391cc128     	strb	w8, [x9, #0x730]
    aa68: 540000cb     	b.lt	0xaa80 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2270>
    aa6c: 7100451f     	cmp	w8, #0x11
    aa70: 54000083     	b.lo	0xaa80 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2270>
    aa74: 39405008     	ldrb	w8, [x0, #0x14]
    aa78: f0000089     	adrp	x9, 0x1d000 <rApdu+0xf6ab>
    aa7c: 39256128     	strb	w8, [x9, #0x958]
    aa80: d65f03c0     	ret
    aa84: d503233f     	paciasp
    aa88: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    aa8c: f9000bf3     	str	x19, [sp, #0x10]
    aa90: 910003fd     	mov	x29, sp
    aa94: f0000093     	adrp	x19, 0x1d000 <rApdu+0xf6ab>
    aa98: 39656264     	ldrb	w4, [x19, #0x958]
    aa9c: b0ffffc1     	adrp	x1, 0x3000
    aaa0: b0ffffc2     	adrp	x2, 0x3000
    aaa4: b0ffffc3     	adrp	x3, 0x3000
    aaa8: 913fc021     	add	x1, x1, #0xff0
    aaac: 91139442     	add	x2, x2, #0x4e5
    aab0: 912f0463     	add	x3, x3, #0xbc1
    aab4: 52800060     	mov	w0, #0x3                // =3
    aab8: 9400033a     	bl	0xb7a0 <__android_log_print@plt>
    aabc: 39656268     	ldrb	w8, [x19, #0x958]
    aac0: f9400bf3     	ldr	x19, [sp, #0x10]
    aac4: 7100091f     	cmp	w8, #0x2
    aac8: 1a9f17e0     	cset	w0, eq
    aacc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    aad0: d50323bf     	autiasp
    aad4: d65f03c0     	ret
    aad8: d503233f     	paciasp
    aadc: d100c3ff     	sub	sp, sp, #0x30
    aae0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    aae4: f90013f3     	str	x19, [sp, #0x20]
    aae8: 910043fd     	add	x29, sp, #0x10
    aaec: d53bd053     	mrs	x19, TPIDR_EL0
    aaf0: f9401668     	ldr	x8, [x19, #0x28]
    aaf4: 52bfffe9     	mov	w9, #-0x10000           // =-65536
    aaf8: d0000002     	adrp	x2, 0xc000
    aafc: 2a0003e1     	mov	w1, w0
    ab00: f90007e8     	str	x8, [sp, #0x8]
    ab04: b90007e9     	str	w9, [sp, #0x4]
    ab08: f9427042     	ldr	x2, [x2, #0x4e0]
    ab0c: 910013e3     	add	x3, sp, #0x4
    ab10: 52800080     	mov	w0, #0x4                // =4
    ab14: 940003b7     	bl	0xb9f0 <_Z14gpqese_generic22GPQESE_Cmd_Generic_TagjP11EseSgBufferPj@plt>
    ab18: 37f800a0     	tbnz	w0, #0x1f, 0xab2c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x231c>
    ab1c: b94007e8     	ldr	w8, [sp, #0x4]
    ab20: 35000068     	cbnz	w8, 0xab2c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x231c>
    ab24: 2a1f03e0     	mov	w0, wzr
    ab28: 14000008     	b	0xab48 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2338>
    ab2c: b0ffffc1     	adrp	x1, 0x3000
    ab30: b0ffffc2     	adrp	x2, 0x3000
    ab34: 913fc021     	add	x1, x1, #0xff0
    ab38: 9132d842     	add	x2, x2, #0xcb6
    ab3c: 528000c0     	mov	w0, #0x6                // =6
    ab40: 94000318     	bl	0xb7a0 <__android_log_print@plt>
    ab44: 52800020     	mov	w0, #0x1                // =1
    ab48: f9401668     	ldr	x8, [x19, #0x28]
    ab4c: f94007e9     	ldr	x9, [sp, #0x8]
    ab50: eb09011f     	cmp	x8, x9
    ab54: 540000c1     	b.ne	0xab6c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x235c>
    ab58: f94013f3     	ldr	x19, [sp, #0x20]
    ab5c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    ab60: 9100c3ff     	add	sp, sp, #0x30
    ab64: d50323bf     	autiasp
    ab68: d65f03c0     	ret
    ab6c: 94000341     	bl	0xb870 <__stack_chk_fail@plt>
    ab70: d503233f     	paciasp
    ab74: d100c3ff     	sub	sp, sp, #0x30
    ab78: a9017bfd     	stp	x29, x30, [sp, #0x10]
    ab7c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    ab80: 910043fd     	add	x29, sp, #0x10
    ab84: d53bd054     	mrs	x20, TPIDR_EL0
    ab88: f9401688     	ldr	x8, [x20, #0x28]
    ab8c: 52bfffe9     	mov	w9, #-0x10000           // =-65536
    ab90: d0000002     	adrp	x2, 0xc000
    ab94: 910013e3     	add	x3, sp, #0x4
    ab98: f90007e8     	str	x8, [sp, #0x8]
    ab9c: b90007e9     	str	w9, [sp, #0x4]
    aba0: f9427042     	ldr	x2, [x2, #0x4e0]
    aba4: 52800040     	mov	w0, #0x2                // =2
    aba8: 2a1f03e1     	mov	w1, wzr
    abac: 94000391     	bl	0xb9f0 <_Z14gpqese_generic22GPQESE_Cmd_Generic_TagjP11EseSgBufferPj@plt>
    abb0: b0ffffc2     	adrp	x2, 0x3000
    abb4: 91250c42     	add	x2, x2, #0x943
    abb8: 37f804c0     	tbnz	w0, #0x1f, 0xac50 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2440>
    abbc: b94007e8     	ldr	w8, [sp, #0x4]
    abc0: 35000488     	cbnz	w8, 0xac50 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2440>
    abc4: d0000013     	adrp	x19, 0xc000
    abc8: f9427273     	ldr	x19, [x19, #0x4e0]
    abcc: 910013e3     	add	x3, sp, #0x4
    abd0: 2a1f03e0     	mov	w0, wzr
    abd4: 2a1f03e1     	mov	w1, wzr
    abd8: aa1303e2     	mov	x2, x19
    abdc: 94000385     	bl	0xb9f0 <_Z14gpqese_generic22GPQESE_Cmd_Generic_TagjP11EseSgBufferPj@plt>
    abe0: b0ffffc2     	adrp	x2, 0x3000
    abe4: 9107b842     	add	x2, x2, #0x1ee
    abe8: 37f80340     	tbnz	w0, #0x1f, 0xac50 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2440>
    abec: b94007e8     	ldr	w8, [sp, #0x4]
    abf0: 35000308     	cbnz	w8, 0xac50 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2440>
    abf4: f9400268     	ldr	x8, [x19]
    abf8: f000000a     	adrp	x10, 0xd000
    abfc: 7100541f     	cmp	w0, #0x15
    ac00: 39401109     	ldrb	w9, [x8, #0x4]
    ac04: 391cc149     	strb	w9, [x10, #0x730]
    ac08: 540000cb     	b.lt	0xac20 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2410>
    ac0c: 7100453f     	cmp	w9, #0x11
    ac10: 54000083     	b.lo	0xac20 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2410>
    ac14: 39405108     	ldrb	w8, [x8, #0x14]
    ac18: f0000089     	adrp	x9, 0x1d000 <rApdu+0xf6ab>
    ac1c: 39256128     	strb	w8, [x9, #0x958]
    ac20: d0000002     	adrp	x2, 0xc000
    ac24: f9427042     	ldr	x2, [x2, #0x4e0]
    ac28: 910013e3     	add	x3, sp, #0x4
    ac2c: 52800060     	mov	w0, #0x3                // =3
    ac30: 2a1f03e1     	mov	w1, wzr
    ac34: 9400036f     	bl	0xb9f0 <_Z14gpqese_generic22GPQESE_Cmd_Generic_TagjP11EseSgBufferPj@plt>
    ac38: b0ffffc2     	adrp	x2, 0x3000
    ac3c: 91374c42     	add	x2, x2, #0xdd3
    ac40: 37f80080     	tbnz	w0, #0x1f, 0xac50 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2440>
    ac44: b94007e8     	ldr	w8, [sp, #0x4]
    ac48: 2a1f03e0     	mov	w0, wzr
    ac4c: 340000c8     	cbz	w8, 0xac64 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2454>
    ac50: b0ffffc1     	adrp	x1, 0x3000
    ac54: 913fc021     	add	x1, x1, #0xff0
    ac58: 528000c0     	mov	w0, #0x6                // =6
    ac5c: 940002d1     	bl	0xb7a0 <__android_log_print@plt>
    ac60: 52800020     	mov	w0, #0x1                // =1
    ac64: f9401688     	ldr	x8, [x20, #0x28]
    ac68: f94007e9     	ldr	x9, [sp, #0x8]
    ac6c: eb09011f     	cmp	x8, x9
    ac70: 540000c1     	b.ne	0xac88 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2478>
    ac74: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    ac78: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    ac7c: 9100c3ff     	add	sp, sp, #0x30
    ac80: d50323bf     	autiasp
    ac84: d65f03c0     	ret
    ac88: 940002fa     	bl	0xb870 <__stack_chk_fail@plt>
    ac8c: d503233f     	paciasp
    ac90: d10103ff     	sub	sp, sp, #0x40
    ac94: a9027bfd     	stp	x29, x30, [sp, #0x20]
    ac98: a9034ff4     	stp	x20, x19, [sp, #0x30]
    ac9c: 910083fd     	add	x29, sp, #0x20
    aca0: d53bd054     	mrs	x20, TPIDR_EL0
    aca4: f9401688     	ldr	x8, [x20, #0x28]
    aca8: f81f83a8     	stur	x8, [x29, #-0x8]
    acac: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    acb0: f90003ff     	str	xzr, [sp]
    acb4: 94000353     	bl	0xba00 <_Z11gpqese_openv@plt>
    acb8: 34000220     	cbz	w0, 0xacfc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x24ec>
    acbc: b0ffffc1     	adrp	x1, 0x3000
    acc0: b0ffffc2     	adrp	x2, 0x3000
    acc4: 913fc021     	add	x1, x1, #0xff0
    acc8: 91198042     	add	x2, x2, #0x660
    accc: 528000c0     	mov	w0, #0x6                // =6
    acd0: 940002b4     	bl	0xb7a0 <__android_log_print@plt>
    acd4: 52800020     	mov	w0, #0x1                // =1
    acd8: f9401688     	ldr	x8, [x20, #0x28]
    acdc: f85f83a9     	ldur	x9, [x29, #-0x8]
    ace0: eb09011f     	cmp	x8, x9
    ace4: 54000721     	b.ne	0xadc8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x25b8>
    ace8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    acec: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    acf0: 910103ff     	add	sp, sp, #0x40
    acf4: d50323bf     	autiasp
    acf8: d65f03c0     	ret
    acfc: d0000003     	adrp	x3, 0xc000
    ad00: f9427463     	ldr	x3, [x3, #0x4e8]
    ad04: 910023e0     	add	x0, sp, #0x8
    ad08: 910003e2     	mov	x2, sp
    ad0c: 910013e4     	add	x4, sp, #0x4
    ad10: 52800025     	mov	w5, #0x1                // =1
    ad14: 2a1f03e1     	mov	w1, wzr
    ad18: 94000352     	bl	0xba60 <_Z11openChannelRKN7android8hardware8hidl_vecIhEEhPiPhS5_b@plt>
    ad1c: 34fffde0     	cbz	w0, 0xacd8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x24c8>
    ad20: b0ffffc1     	adrp	x1, 0x3000
    ad24: b0ffffc2     	adrp	x2, 0x3000
    ad28: 2a0003f3     	mov	w19, w0
    ad2c: 913fc021     	add	x1, x1, #0xff0
    ad30: 91201042     	add	x2, x2, #0x804
    ad34: 528000c0     	mov	w0, #0x6                // =6
    ad38: 9400029a     	bl	0xb7a0 <__android_log_print@plt>
    ad3c: f0000000     	adrp	x0, 0xd000
    ad40: 911fa000     	add	x0, x0, #0x7e8
    ad44: 940002f3     	bl	0xb910 <_ZNSt3__15mutex4lockEv@plt>
    ad48: f0000008     	adrp	x8, 0xd000
    ad4c: 39608108     	ldrb	w8, [x8, #0x820]
    ad50: 37000108     	tbnz	w8, #0x0, 0xad70 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2560>
    ad54: f0000008     	adrp	x8, 0xd000
    ad58: 39609108     	ldrb	w8, [x8, #0x824]
    ad5c: 370000a8     	tbnz	w8, #0x0, 0xad70 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2560>
    ad60: f0000008     	adrp	x8, 0xd000
    ad64: 3960a108     	ldrb	w8, [x8, #0x828]
    ad68: 7100051f     	cmp	w8, #0x1
    ad6c: 540001a1     	b.ne	0xada0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2590>
    ad70: 2a1303e0     	mov	w0, w19
    ad74: 97fff739     	bl	0x8a58 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x248>
    ad78: 2a0003f3     	mov	w19, w0
    ad7c: f0000000     	adrp	x0, 0xd000
    ad80: 911fa000     	add	x0, x0, #0x7e8
    ad84: 940002e7     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    ad88: 34fffa73     	cbz	w19, 0xacd4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x24c4>
    ad8c: b0ffffc1     	adrp	x1, 0x3000
    ad90: b0ffffc2     	adrp	x2, 0x3000
    ad94: 913fc021     	add	x1, x1, #0xff0
    ad98: 910e4042     	add	x2, x2, #0x390
    ad9c: 17ffffcc     	b	0xaccc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x24bc>
    ada0: b0ffffc1     	adrp	x1, 0x3000
    ada4: b0ffffc2     	adrp	x2, 0x3000
    ada8: 913fc021     	add	x1, x1, #0xff0
    adac: 91068042     	add	x2, x2, #0x1a0
    adb0: 528000c0     	mov	w0, #0x6                // =6
    adb4: 9400027b     	bl	0xb7a0 <__android_log_print@plt>
    adb8: f0000000     	adrp	x0, 0xd000
    adbc: 911fa000     	add	x0, x0, #0x7e8
    adc0: 940002d8     	bl	0xb920 <_ZNSt3__15mutex6unlockEv@plt>
    adc4: 17ffffc4     	b	0xacd4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x24c4>
    adc8: 940002aa     	bl	0xb870 <__stack_chk_fail@plt>
    adcc: d503233f     	paciasp
    add0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    add4: 910003fd     	mov	x29, sp
    add8: 2a1f03e0     	mov	w0, wzr
    addc: 94000325     	bl	0xba70 <_Z14closeGPChannelh@plt>
    ade0: 34000100     	cbz	w0, 0xae00 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x25f0>
    ade4: b0ffffc1     	adrp	x1, 0x3000
    ade8: b0ffffc2     	adrp	x2, 0x3000
    adec: 913fc021     	add	x1, x1, #0xff0
    adf0: 912db442     	add	x2, x2, #0xb6d
    adf4: 528000c0     	mov	w0, #0x6                // =6
    adf8: 9400026a     	bl	0xb7a0 <__android_log_print@plt>
    adfc: 52800020     	mov	w0, #0x1                // =1
    ae00: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    ae04: d50323bf     	autiasp
    ae08: d65f03c0     	ret
    ae0c: d503233f     	paciasp
    ae10: d10103ff     	sub	sp, sp, #0x40
    ae14: a9017bfd     	stp	x29, x30, [sp, #0x10]
    ae18: a90257f6     	stp	x22, x21, [sp, #0x20]
    ae1c: a9034ff4     	stp	x20, x19, [sp, #0x30]
    ae20: 910043fd     	add	x29, sp, #0x10
    ae24: d53bd056     	mrs	x22, TPIDR_EL0
    ae28: f94016c8     	ldr	x8, [x22, #0x28]
    ae2c: 52bfffe9     	mov	w9, #-0x10000           // =-65536
    ae30: f90007e8     	str	x8, [sp, #0x8]
    ae34: b90007e9     	str	w9, [sp, #0x4]
    ae38: b40003e0     	cbz	x0, 0xaeb4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x26a4>
    ae3c: aa0203f3     	mov	x19, x2
    ae40: b40003a2     	cbz	x2, 0xaeb4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x26a4>
    ae44: 52800088     	mov	w8, #0x4                // =4
    ae48: 72a00028     	movk	w8, #0x1, lsl #16
    ae4c: 2a0303f4     	mov	w20, w3
    ae50: 6b08007f     	cmp	w3, w8
    ae54: 5400030a     	b.ge	0xaeb4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x26a4>
    ae58: d0000008     	adrp	x8, 0xc000
    ae5c: f9427d08     	ldr	x8, [x8, #0x4f8]
    ae60: 72000089     	ands	w9, w4, #0x1
    ae64: 52801fea     	mov	w10, #0xff              // =255
    ae68: 910013e2     	add	x2, sp, #0x4
    ae6c: 39002109     	strb	w9, [x8, #0x8]
    ae70: 1a8a13e9     	csel	w9, wzr, w10, ne
    ae74: f9000100     	str	x0, [x8]
    ae78: 29018509     	stp	w9, w1, [x8, #0xc]
    ae7c: d0000001     	adrp	x1, 0xc000
    ae80: f9427021     	ldr	x1, [x1, #0x4e0]
    ae84: aa0803e0     	mov	x0, x8
    ae88: aa0503f5     	mov	x21, x5
    ae8c: 940002e5     	bl	0xba20 <_Z17gpqese_transceiveP11EseSgBufferS0_Pj@plt>
    ae90: 7100081f     	cmp	w0, #0x2
    ae94: b90002a0     	str	w0, [x21]
    ae98: 540002eb     	b.lt	0xaef4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x26e4>
    ae9c: b94007e8     	ldr	w8, [sp, #0x4]
    aea0: 350002a8     	cbnz	w8, 0xaef4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x26e4>
    aea4: 6b14001f     	cmp	w0, w20
    aea8: 5400014a     	b.ge	0xaed0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x26c0>
    aeac: 2a0003e2     	mov	w2, w0
    aeb0: 1400000d     	b	0xaee4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x26d4>
    aeb4: b0ffffc1     	adrp	x1, 0x3000
    aeb8: b0ffffc2     	adrp	x2, 0x3000
    aebc: 913fc021     	add	x1, x1, #0xff0
    aec0: 9122e442     	add	x2, x2, #0x8b9
    aec4: 528000c0     	mov	w0, #0x6                // =6
    aec8: 94000236     	bl	0xb7a0 <__android_log_print@plt>
    aecc: 1400000a     	b	0xaef4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x26e4>
    aed0: 52800069     	mov	w9, #0x3                // =3
    aed4: 93407e88     	sxtw	x8, w20
    aed8: 72a00029     	movk	w9, #0x1, lsl #16
    aedc: eb09011f     	cmp	x8, x9
    aee0: 9a893102     	csel	x2, x8, x9, lo
    aee4: d0000001     	adrp	x1, 0xc000
    aee8: f9427421     	ldr	x1, [x1, #0x4e8]
    aeec: aa1303e0     	mov	x0, x19
    aef0: 94000258     	bl	0xb850 <memcpy@plt>
    aef4: f94016c8     	ldr	x8, [x22, #0x28]
    aef8: f94007e9     	ldr	x9, [sp, #0x8]
    aefc: eb09011f     	cmp	x8, x9
    af00: 540000e1     	b.ne	0xaf1c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x270c>
    af04: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    af08: a94257f6     	ldp	x22, x21, [sp, #0x20]
    af0c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    af10: 910103ff     	add	sp, sp, #0x40
    af14: d50323bf     	autiasp
    af18: d65f03c0     	ret
    af1c: 94000255     	bl	0xb870 <__stack_chk_fail@plt>
    af20: d503233f     	paciasp
    af24: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    af28: f9000bfc     	str	x28, [sp, #0x10]
    af2c: a90257f6     	stp	x22, x21, [sp, #0x20]
    af30: a9034ff4     	stp	x20, x19, [sp, #0x30]
    af34: 910003fd     	mov	x29, sp
    af38: d10a03ff     	sub	sp, sp, #0x280
    af3c: d53bd055     	mrs	x21, TPIDR_EL0
    af40: f94016a8     	ldr	x8, [x21, #0x28]
    af44: 910183e0     	add	x0, sp, #0x60
    af48: 52804302     	mov	w2, #0x218              // =536
    af4c: 2a1f03e1     	mov	w1, wzr
    af50: f81f83a8     	stur	x8, [x29, #-0x8]
    af54: 94000203     	bl	0xb760 <memset@plt>
    af58: 94000266     	bl	0xb8f0 <_Z9esepmInitv@plt>
    af5c: 36000480     	tbz	w0, #0x0, 0xafec <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27dc>
    af60: d0000008     	adrp	x8, 0xc000
    af64: f9426d08     	ldr	x8, [x8, #0x4d8]
    af68: d0000009     	adrp	x9, 0xc000
    af6c: 91066129     	add	x9, x9, #0x198
    af70: b000000a     	adrp	x10, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    af74: f9400113     	ldr	x19, [x8]
    af78: 911a614a     	add	x10, x10, #0x698
    af7c: 91004128     	add	x8, x9, #0x10
    af80: 9100c3f6     	add	x22, sp, #0x30
    af84: a9032be8     	stp	x8, x10, [sp, #0x30]
    af88: f9002bf6     	str	x22, [sp, #0x50]
    af8c: f9400274     	ldr	x20, [x19]
    af90: d28942e0     	mov	x0, #0x4a17             // =18967
    af94: f2b158e0     	movk	x0, #0x8ac7, lsl #16
    af98: f2cb96c0     	movk	x0, #0x5cb6, lsl #32
    af9c: f2fa90a0     	movk	x0, #0xd485, lsl #48
    afa0: aa1403e1     	mov	x1, x20
    afa4: 940001eb     	bl	0xb750 <__cfi_slowpath@plt>
    afa8: f9404a89     	ldr	x9, [x20, #0x90]
    afac: 529d2101     	mov	w1, #0xe908             // =59656
    afb0: 910023e8     	add	x8, sp, #0x8
    afb4: 910183e2     	add	x2, sp, #0x60
    afb8: 9100c3e3     	add	x3, sp, #0x30
    afbc: 72b80201     	movk	w1, #0xc010, lsl #16
    afc0: aa1303e0     	mov	x0, x19
    afc4: d63f0120     	blr	x9
    afc8: 910023e0     	add	x0, sp, #0x8
    afcc: 940001f9     	bl	0xb7b0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    afd0: f9402be0     	ldr	x0, [sp, #0x50]
    afd4: eb0002df     	cmp	x22, x0
    afd8: 540001a0     	b.eq	0xb00c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27fc>
    afdc: b40001e0     	cbz	x0, 0xb018 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2808>
    afe0: f9400008     	ldr	x8, [x0]
    afe4: f9401508     	ldr	x8, [x8, #0x28]
    afe8: 1400000b     	b	0xb014 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2804>
    afec: b0ffffc1     	adrp	x1, 0x3000
    aff0: b0ffffc2     	adrp	x2, 0x3000
    aff4: 913fc021     	add	x1, x1, #0xff0
    aff8: 912c4c42     	add	x2, x2, #0xb13
    affc: 528000c0     	mov	w0, #0x6                // =6
    b000: 940001e8     	bl	0xb7a0 <__android_log_print@plt>
    b004: 12800000     	mov	w0, #-0x1               // =-1
    b008: 1400000e     	b	0xb040 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2830>
    b00c: f9400008     	ldr	x8, [x0]
    b010: f9401108     	ldr	x8, [x8, #0x20]
    b014: d63f0100     	blr	x8
    b018: b0000013     	adrp	x19, 0xc000
    b01c: f9428273     	ldr	x19, [x19, #0x500]
    b020: 90ffffc1     	adrp	x1, 0x3000
    b024: 90ffffc2     	adrp	x2, 0x3000
    b028: 913fc021     	add	x1, x1, #0xff0
    b02c: b9400263     	ldr	w3, [x19]
    b030: 91207842     	add	x2, x2, #0x81e
    b034: 52800060     	mov	w0, #0x3                // =3
    b038: 940001da     	bl	0xb7a0 <__android_log_print@plt>
    b03c: b9400260     	ldr	w0, [x19]
    b040: f94016a8     	ldr	x8, [x21, #0x28]
    b044: f85f83a9     	ldur	x9, [x29, #-0x8]
    b048: eb09011f     	cmp	x8, x9
    b04c: 54000101     	b.ne	0xb06c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x285c>
    b050: 910a03ff     	add	sp, sp, #0x280
    b054: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    b058: a94257f6     	ldp	x22, x21, [sp, #0x20]
    b05c: f9400bfc     	ldr	x28, [sp, #0x10]
    b060: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    b064: d50323bf     	autiasp
    b068: d65f03c0     	ret
    b06c: 94000201     	bl	0xb870 <__stack_chk_fail@plt>
    b070: d503245f     	bti	c
    b074: b0000008     	adrp	x8, 0xc000
    b078: f9428108     	ldr	x8, [x8, #0x500]
    b07c: 52804302     	mov	w2, #0x218              // =536
    b080: aa0003e1     	mov	x1, x0
    b084: aa0803e0     	mov	x0, x8
    b088: 140001f2     	b	0xb850 <memcpy@plt>
    b08c: d503233f     	paciasp
    b090: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    b094: f9000bf3     	str	x19, [sp, #0x10]
    b098: 910003fd     	mov	x29, sp
    b09c: aa0003f3     	mov	x19, x0
    b0a0: 52800200     	mov	w0, #0x10               // =16
    b0a4: 940001fb     	bl	0xb890 <_Znwm@plt>
    b0a8: b0000008     	adrp	x8, 0xc000
    b0ac: 91066108     	add	x8, x8, #0x198
    b0b0: 91004109     	add	x9, x8, #0x10
    b0b4: f9400668     	ldr	x8, [x19, #0x8]
    b0b8: f9400bf3     	ldr	x19, [sp, #0x10]
    b0bc: a9002009     	stp	x9, x8, [x0]
    b0c0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    b0c4: d50323bf     	autiasp
    b0c8: d65f03c0     	ret
    b0cc: d503245f     	bti	c
    b0d0: b0000008     	adrp	x8, 0xc000
    b0d4: 91066108     	add	x8, x8, #0x198
    b0d8: 91004108     	add	x8, x8, #0x10
    b0dc: f9000028     	str	x8, [x1]
    b0e0: f9400408     	ldr	x8, [x0, #0x8]
    b0e4: f9000428     	str	x8, [x1, #0x8]
    b0e8: d65f03c0     	ret
    b0ec: d503233f     	paciasp
    b0f0: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    b0f4: f9000bfc     	str	x28, [sp, #0x10]
    b0f8: a9024ff4     	stp	x20, x19, [sp, #0x20]
    b0fc: 910003fd     	mov	x29, sp
    b100: d108c3ff     	sub	sp, sp, #0x230
    b104: d53bd054     	mrs	x20, TPIDR_EL0
    b108: f9401688     	ldr	x8, [x20, #0x28]
    b10c: f81f83a8     	stur	x8, [x29, #-0x8]
    b110: f9400413     	ldr	x19, [x0, #0x8]
    b114: 90000008     	adrp	x8, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    b118: 911a6108     	add	x8, x8, #0x698
    b11c: eb08027f     	cmp	x19, x8
    b120: 54000201     	b.ne	0xb160 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2950>
    b124: 910043e0     	add	x0, sp, #0x10
    b128: 52804302     	mov	w2, #0x218              // =536
    b12c: 940001c9     	bl	0xb850 <memcpy@plt>
    b130: 910043e0     	add	x0, sp, #0x10
    b134: d63f0260     	blr	x19
    b138: f9401688     	ldr	x8, [x20, #0x28]
    b13c: f85f83a9     	ldur	x9, [x29, #-0x8]
    b140: eb09011f     	cmp	x8, x9
    b144: 54000201     	b.ne	0xb184 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2974>
    b148: 9108c3ff     	add	sp, sp, #0x230
    b14c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    b150: f9400bfc     	ldr	x28, [sp, #0x10]
    b154: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    b158: d50323bf     	autiasp
    b15c: d65f03c0     	ret
    b160: d2889760     	mov	x0, #0x44bb             // =17595
    b164: f2bc0320     	movk	x0, #0xe019, lsl #16
    b168: f2dfe460     	movk	x0, #0xff23, lsl #32
    b16c: f2e1eb40     	movk	x0, #0xf5a, lsl #48
    b170: f90007e1     	str	x1, [sp, #0x8]
    b174: aa1303e1     	mov	x1, x19
    b178: 94000176     	bl	0xb750 <__cfi_slowpath@plt>
    b17c: f94007e1     	ldr	x1, [sp, #0x8]
    b180: 17ffffe9     	b	0xb124 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2914>
    b184: 940001bb     	bl	0xb870 <__stack_chk_fail@plt>
    b188: d503233f     	paciasp
    b18c: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    b190: f9000bfc     	str	x28, [sp, #0x10]
    b194: a90257f6     	stp	x22, x21, [sp, #0x20]
    b198: a9034ff4     	stp	x20, x19, [sp, #0x30]
    b19c: 910003fd     	mov	x29, sp
    b1a0: d10a03ff     	sub	sp, sp, #0x280
    b1a4: d53bd055     	mrs	x21, TPIDR_EL0
    b1a8: f94016a8     	ldr	x8, [x21, #0x28]
    b1ac: 910183ea     	add	x10, sp, #0x60
    b1b0: 7200001f     	tst	w0, #0x1
    b1b4: 52800029     	mov	w9, #0x1                // =1
    b1b8: b27e0140     	orr	x0, x10, #0x4
    b1bc: 52804282     	mov	w2, #0x214              // =532
    b1c0: 2a1f03e1     	mov	w1, wzr
    b1c4: 1a891533     	cinc	w19, w9, eq
    b1c8: f81f83a8     	stur	x8, [x29, #-0x8]
    b1cc: 94000165     	bl	0xb760 <memset@plt>
    b1d0: b90063f3     	str	w19, [sp, #0x60]
    b1d4: 940001c7     	bl	0xb8f0 <_Z9esepmInitv@plt>
    b1d8: 36000480     	tbz	w0, #0x0, 0xb268 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2a58>
    b1dc: b0000008     	adrp	x8, 0xc000
    b1e0: f9426d08     	ldr	x8, [x8, #0x4d8]
    b1e4: b0000009     	adrp	x9, 0xc000
    b1e8: 91066129     	add	x9, x9, #0x198
    b1ec: 9000000a     	adrp	x10, 0xb000 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x27f0>
    b1f0: f9400113     	ldr	x19, [x8]
    b1f4: 911a614a     	add	x10, x10, #0x698
    b1f8: 91004128     	add	x8, x9, #0x10
    b1fc: 9100c3f6     	add	x22, sp, #0x30
    b200: a9032be8     	stp	x8, x10, [sp, #0x30]
    b204: f9002bf6     	str	x22, [sp, #0x50]
    b208: f9400274     	ldr	x20, [x19]
    b20c: d28942e0     	mov	x0, #0x4a17             // =18967
    b210: f2b158e0     	movk	x0, #0x8ac7, lsl #16
    b214: f2cb96c0     	movk	x0, #0x5cb6, lsl #32
    b218: f2fa90a0     	movk	x0, #0xd485, lsl #48
    b21c: aa1403e1     	mov	x1, x20
    b220: 9400014c     	bl	0xb750 <__cfi_slowpath@plt>
    b224: f9404a89     	ldr	x9, [x20, #0x90]
    b228: 529d2101     	mov	w1, #0xe908             // =59656
    b22c: 910023e8     	add	x8, sp, #0x8
    b230: 910183e2     	add	x2, sp, #0x60
    b234: 9100c3e3     	add	x3, sp, #0x30
    b238: 72b80201     	movk	w1, #0xc010, lsl #16
    b23c: aa1303e0     	mov	x0, x19
    b240: d63f0120     	blr	x9
    b244: 910023e0     	add	x0, sp, #0x8
    b248: 9400015a     	bl	0xb7b0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    b24c: f9402be0     	ldr	x0, [sp, #0x50]
    b250: eb0002df     	cmp	x22, x0
    b254: 540001a0     	b.eq	0xb288 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2a78>
    b258: b40001e0     	cbz	x0, 0xb294 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2a84>
    b25c: f9400008     	ldr	x8, [x0]
    b260: f9401508     	ldr	x8, [x8, #0x28]
    b264: 1400000b     	b	0xb290 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2a80>
    b268: 90ffffc1     	adrp	x1, 0x3000
    b26c: 90ffffc2     	adrp	x2, 0x3000
    b270: 913fc021     	add	x1, x1, #0xff0
    b274: 912c4c42     	add	x2, x2, #0xb13
    b278: 528000c0     	mov	w0, #0x6                // =6
    b27c: 94000149     	bl	0xb7a0 <__android_log_print@plt>
    b280: 12800000     	mov	w0, #-0x1               // =-1
    b284: 1400000e     	b	0xb2bc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2aac>
    b288: f9400008     	ldr	x8, [x0]
    b28c: f9401108     	ldr	x8, [x8, #0x20]
    b290: d63f0100     	blr	x8
    b294: b0000013     	adrp	x19, 0xc000
    b298: f9428273     	ldr	x19, [x19, #0x500]
    b29c: 90ffffc1     	adrp	x1, 0x3000
    b2a0: 90ffffc2     	adrp	x2, 0x3000
    b2a4: 913fc021     	add	x1, x1, #0xff0
    b2a8: b9400263     	ldr	w3, [x19]
    b2ac: 91207842     	add	x2, x2, #0x81e
    b2b0: 52800060     	mov	w0, #0x3                // =3
    b2b4: 9400013b     	bl	0xb7a0 <__android_log_print@plt>
    b2b8: b9400260     	ldr	w0, [x19]
    b2bc: f94016a8     	ldr	x8, [x21, #0x28]
    b2c0: f85f83a9     	ldur	x9, [x29, #-0x8]
    b2c4: eb09011f     	cmp	x8, x9
    b2c8: 54000101     	b.ne	0xb2e8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2ad8>
    b2cc: 910a03ff     	add	sp, sp, #0x280
    b2d0: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    b2d4: a94257f6     	ldp	x22, x21, [sp, #0x20]
    b2d8: f9400bfc     	ldr	x28, [sp, #0x10]
    b2dc: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    b2e0: d50323bf     	autiasp
    b2e4: d65f03c0     	ret
    b2e8: 94000162     	bl	0xb870 <__stack_chk_fail@plt>
    b2ec: d503233f     	paciasp
    b2f0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    b2f4: 910003fd     	mov	x29, sp
    b2f8: b1000829     	adds	x9, x1, #0x2
    b2fc: 54000562     	b.hs	0xb3a8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2b98>
    b300: b201f3e8     	mov	x8, #-0x5555555555555556 // =-6148914691236517206
    b304: f2955568     	movk	x8, #0xaaab
    b308: 9bc87d29     	umulh	x9, x9, x8
    b30c: d37ffd29     	lsr	x9, x9, #63
    b310: b5000949     	cbnz	x9, 0xb438 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c28>
    b314: 9bc87c28     	umulh	x8, x1, x8
    b318: d341fd08     	lsr	x8, x8, #1
    b31c: 90ffffc9     	adrp	x9, 0x3000
    b320: aa1f03ea     	mov	x10, xzr
    b324: 9100080b     	add	x11, x0, #0x2
    b328: 8b08050c     	add	x12, x8, x8, lsl #1
    b32c: 91114529     	add	x9, x9, #0x451
    b330: aa0203e8     	mov	x8, x2
    b334: eb0c015f     	cmp	x10, x12
    b338: 540003a2     	b.hs	0xb3ac <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2b9c>
    b33c: 8b0a016d     	add	x13, x11, x10
    b340: 385fe1ae     	ldurb	w14, [x13, #-0x2]
    b344: b1000d5f     	cmn	x10, #0x3
    b348: 91000d4a     	add	x10, x10, #0x3
    b34c: d342fdce     	lsr	x14, x14, #2
    b350: 386e692e     	ldrb	w14, [x9, x14]
    b354: 3900010e     	strb	w14, [x8]
    b358: 385fe1ae     	ldurb	w14, [x13, #-0x2]
    b35c: 385ff1af     	ldurb	w15, [x13, #-0x1]
    b360: 531c6dce     	lsl	w14, w14, #4
    b364: 927c05ce     	and	x14, x14, #0x30
    b368: aa4f11ce     	orr	x14, x14, x15, lsr #4
    b36c: 386e692e     	ldrb	w14, [x9, x14]
    b370: 3900050e     	strb	w14, [x8, #0x1]
    b374: 385ff1ae     	ldurb	w14, [x13, #-0x1]
    b378: 394001af     	ldrb	w15, [x13]
    b37c: 531e75ce     	lsl	w14, w14, #2
    b380: 927e0dce     	and	x14, x14, #0x3c
    b384: aa4f19ce     	orr	x14, x14, x15, lsr #6
    b388: 386e692e     	ldrb	w14, [x9, x14]
    b38c: 3900090e     	strb	w14, [x8, #0x2]
    b390: 394001ad     	ldrb	w13, [x13]
    b394: 924015ad     	and	x13, x13, #0x3f
    b398: 386d692d     	ldrb	w13, [x9, x13]
    b39c: 39000d0d     	strb	w13, [x8, #0x3]
    b3a0: 91001108     	add	x8, x8, #0x4
    b3a4: 54fffc83     	b.lo	0xb334 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2b24>
    b3a8: 94000126     	bl	0xb840 <__ubsan_handle_add_overflow_minimal_abort@plt>
    b3ac: eb01015f     	cmp	x10, x1
    b3b0: 540003a2     	b.hs	0xb424 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c14>
    b3b4: 386a680c     	ldrb	w12, [x0, x10]
    b3b8: 9100054b     	add	x11, x10, #0x1
    b3bc: eb01017f     	cmp	x11, x1
    b3c0: 54000082     	b.hs	0xb3d0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2bc0>
    b3c4: 8b0a000a     	add	x10, x0, x10
    b3c8: 3940054a     	ldrb	w10, [x10, #0x1]
    b3cc: 14000002     	b	0xb3d4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2bc4>
    b3d0: 2a1f03ea     	mov	w10, wzr
    b3d4: d342fd8d     	lsr	x13, x12, #2
    b3d8: 531c6d8c     	lsl	w12, w12, #4
    b3dc: 2a0a03ee     	mov	w14, w10
    b3e0: 927c058c     	and	x12, x12, #0x30
    b3e4: aa4e118c     	orr	x12, x12, x14, lsr #4
    b3e8: 386d692d     	ldrb	w13, [x9, x13]
    b3ec: 386c692e     	ldrb	w14, [x9, x12]
    b3f0: 528007ac     	mov	w12, #0x3d              // =61
    b3f4: eb01017f     	cmp	x11, x1
    b3f8: 528007ab     	mov	w11, #0x3d              // =61
    b3fc: 3900010d     	strb	w13, [x8]
    b400: 3900050e     	strb	w14, [x8, #0x1]
    b404: 54000082     	b.hs	0xb414 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c04>
    b408: 531e754a     	lsl	w10, w10, #2
    b40c: 927e0d4a     	and	x10, x10, #0x3c
    b410: 386a692b     	ldrb	w11, [x9, x10]
    b414: 91001109     	add	x9, x8, #0x4
    b418: 3900090b     	strb	w11, [x8, #0x2]
    b41c: 39000d0c     	strb	w12, [x8, #0x3]
    b420: aa0903e8     	mov	x8, x9
    b424: 4b020100     	sub	w0, w8, w2
    b428: 3900011f     	strb	wzr, [x8]
    b42c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    b430: d50323bf     	autiasp
    b434: d65f03c0     	ret
    b438: 94000192     	bl	0xba80 <__ubsan_handle_mul_overflow_minimal_abort@plt>
    b43c: d503233f     	paciasp
    b440: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    b444: 910003fd     	mov	x29, sp
    b448: b0ffffca     	adrp	x10, 0x4000
    b44c: aa0003e8     	mov	x8, x0
    b450: aa1f03eb     	mov	x11, xzr
    b454: aa1f03e0     	mov	x0, xzr
    b458: 52800069     	mov	w9, #0x3                // =3
    b45c: 9104394a     	add	x10, x10, #0x10e
    b460: 386b690e     	ldrb	w14, [x8, x11]
    b464: b4000a8e     	cbz	x14, 0xb5b4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2da4>
    b468: b100056c     	adds	x12, x11, #0x1
    b46c: 54000aa2     	b.hs	0xb5c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db0>
    b470: 386e694d     	ldrb	w13, [x10, x14]
    b474: 9100056b     	add	x11, x11, #0x1
    b478: 7103f5bf     	cmp	w13, #0xfd
    b47c: 54ffff20     	b.eq	0xb460 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c50>
    b480: 7103fdbf     	cmp	w13, #0xff
    b484: 54000960     	b.eq	0xb5b0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2da0>
    b488: 7100f5df     	cmp	w14, #0x3d
    b48c: 54000081     	b.ne	0xb49c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c8c>
    b490: 71000529     	subs	w9, w9, #0x1
    b494: 54000986     	b.vs	0xb5c4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db4>
    b498: 2a1f03ed     	mov	w13, wzr
    b49c: 2a0d03ed     	mov	w13, w13
    b4a0: aa0c03eb     	mov	x11, x12
    b4a4: 386b690e     	ldrb	w14, [x8, x11]
    b4a8: b400086e     	cbz	x14, 0xb5b4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2da4>
    b4ac: b100056b     	adds	x11, x11, #0x1
    b4b0: 54000882     	b.hs	0xb5c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db0>
    b4b4: 386e694c     	ldrb	w12, [x10, x14]
    b4b8: 7103f59f     	cmp	w12, #0xfd
    b4bc: 54ffff40     	b.eq	0xb4a4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c94>
    b4c0: 7103fd9f     	cmp	w12, #0xff
    b4c4: 54000760     	b.eq	0xb5b0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2da0>
    b4c8: 7100f5df     	cmp	w14, #0x3d
    b4cc: 54000081     	b.ne	0xb4dc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2ccc>
    b4d0: 71000529     	subs	w9, w9, #0x1
    b4d4: 54000786     	b.vs	0xb5c4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db4>
    b4d8: 2a1f03ec     	mov	w12, wzr
    b4dc: 2a0c03ee     	mov	w14, w12
    b4e0: 386b690f     	ldrb	w15, [x8, x11]
    b4e4: b400068f     	cbz	x15, 0xb5b4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2da4>
    b4e8: b100056b     	adds	x11, x11, #0x1
    b4ec: 540006a2     	b.hs	0xb5c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db0>
    b4f0: 386f694c     	ldrb	w12, [x10, x15]
    b4f4: 7103f59f     	cmp	w12, #0xfd
    b4f8: 54ffff40     	b.eq	0xb4e0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2cd0>
    b4fc: 7103fd9f     	cmp	w12, #0xff
    b500: 54000580     	b.eq	0xb5b0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2da0>
    b504: 7100f5ff     	cmp	w15, #0x3d
    b508: 54000081     	b.ne	0xb518 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2d08>
    b50c: 71000529     	subs	w9, w9, #0x1
    b510: 540005a6     	b.vs	0xb5c4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db4>
    b514: 2a1f03ec     	mov	w12, wzr
    b518: d37ae5ce     	lsl	x14, x14, #6
    b51c: 2a0c03f0     	mov	w16, w12
    b520: aa0d31cf     	orr	x15, x14, x13, lsl #12
    b524: aa1001cd     	orr	x13, x14, x16
    b528: 386b6910     	ldrb	w16, [x8, x11]
    b52c: b4000450     	cbz	x16, 0xb5b4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2da4>
    b530: b100056b     	adds	x11, x11, #0x1
    b534: 54000462     	b.hs	0xb5c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db0>
    b538: 3870694e     	ldrb	w14, [x10, x16]
    b53c: 7103f5df     	cmp	w14, #0xfd
    b540: 54ffff40     	b.eq	0xb528 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2d18>
    b544: 7103fddf     	cmp	w14, #0xff
    b548: 54000340     	b.eq	0xb5b0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2da0>
    b54c: 7100f61f     	cmp	w16, #0x3d
    b550: 54000081     	b.ne	0xb560 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2d50>
    b554: 71000529     	subs	w9, w9, #0x1
    b558: 54000366     	b.vs	0xb5c4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db4>
    b55c: 2a1f03ee     	mov	w14, wzr
    b560: b1000410     	adds	x16, x0, #0x1
    b564: 540002e2     	b.hs	0xb5c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db0>
    b568: d34afdef     	lsr	x15, x15, #10
    b56c: 7100093f     	cmp	w9, #0x2
    b570: 3820682f     	strb	w15, [x1, x0]
    b574: aa1003e0     	mov	x0, x16
    b578: 54fff74b     	b.lt	0xb460 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c50>
    b57c: b1000600     	adds	x0, x16, #0x1
    b580: 54000202     	b.hs	0xb5c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db0>
    b584: d342fdad     	lsr	x13, x13, #2
    b588: 71000d3f     	cmp	w9, #0x3
    b58c: 3830682d     	strb	w13, [x1, x16]
    b590: 54fff68b     	b.lt	0xb460 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c50>
    b594: b100040d     	adds	x13, x0, #0x1
    b598: 54000142     	b.hs	0xb5c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2db0>
    b59c: 531a658c     	lsl	w12, w12, #6
    b5a0: 2a0e018c     	orr	w12, w12, w14
    b5a4: 3820682c     	strb	w12, [x1, x0]
    b5a8: aa0d03e0     	mov	x0, x13
    b5ac: 17ffffad     	b	0xb460 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c50>
    b5b0: 12800000     	mov	w0, #-0x1               // =-1
    b5b4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    b5b8: d50323bf     	autiasp
    b5bc: d65f03c0     	ret
    b5c0: 940000a0     	bl	0xb840 <__ubsan_handle_add_overflow_minimal_abort@plt>
    b5c4: 940000a7     	bl	0xb860 <__ubsan_handle_sub_overflow_minimal_abort@plt>

000000000000b5c8 <_Z20ecc_sign_pubkey_cplcP17qpay_ecc_pubkey_tPc>:
    b5c8: d503245f     	bti	c
    b5cc: 17ffedb0     	b	0x6c8c <__ubsan_handle_cfi_check_fail_minimal_abort+0x16c>

000000000000b5d0 <_Z12gpqese_closej>:
    b5d0: d503245f     	bti	c
    b5d4: 17fff4fc     	b	0x89c4 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1b4>

000000000000b5d8 <_Z17gpqese_transceiveP11EseSgBufferS0_Pj>:
    b5d8: d503245f     	bti	c
    b5dc: 17fff739     	b	0x92c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xab0>

000000000000b5e0 <_Z14gpqese_generic22GPQESE_Cmd_Generic_TagjP11EseSgBufferPj>:
    b5e0: d503245f     	bti	c
    b5e4: 17fff855     	b	0x9738 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xf28>

000000000000b5e8 <_Z13gpqese_getATRPhPj>:
    b5e8: d503245f     	bti	c
    b5ec: 17fff8e1     	b	0x9970 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1160>

000000000000b5f0 <_Z11gpqese_openv>:
    b5f0: d503245f     	bti	c
    b5f4: 17fff5cf     	b	0x8d30 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x520>

000000000000b5f8 <_Z8ese_initv>:
    b5f8: d503245f     	bti	c
    b5fc: 17fff947     	b	0x9b18 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1308>

000000000000b600 <_Z11openChannelRKN7android8hardware8hidl_vecIhEEhPiPhS5_b>:
    b600: d503245f     	bti	c
    b604: 17fff98d     	b	0x9c38 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1428>

000000000000b608 <_Z12transmitApduRKN7android8hardware8hidl_vecIhEEbjPhPi>:
    b608: d503245f     	bti	c
    b60c: 17fffb02     	b	0xa214 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1a04>

000000000000b610 <_Z14closeGPChannelh>:
    b610: d503245f     	bti	c
    b614: 17fffbca     	b	0xa53c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x1d2c>

000000000000b618 <_Z11memsApducmpPKhmS0_m>:
    b618: d503245f     	bti	c
    b61c: 17fffc9e     	b	0xa894 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2084>

000000000000b620 <_Z7memscpyPvmPKvm>:
    b620: d503245f     	bti	c
    b624: 17fffcb2     	b	0xa8ec <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x20dc>

000000000000b628 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi>:
    b628: d503245f     	bti	c
    b62c: 17fffcbe     	b	0xa924 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2114>

000000000000b630 <_Z12updateOsModePhi>:
    b630: d503245f     	bti	c
    b634: 17fffd08     	b	0xaa54 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2244>

000000000000b638 <_Z14isSELinkActivev>:
    b638: d503245f     	bti	c
    b63c: 17fff3bc     	b	0x852c <__cfi_check+0x52c>

000000000000b640 <_Z9esepmInitv>:
    b640: d503245f     	bti	c
    b644: 17fff3c8     	b	0x8564 <__cfi_check+0x564>

000000000000b648 <_Z17allChannelsClosedv>:
    b648: d503245f     	bti	c
    b64c: 17fff90c     	b	0x9a7c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x126c>

000000000000b650 <_Z16isJcopUpdateModev>:
    b650: d503245f     	bti	c
    b654: 17fffd0c     	b	0xaa84 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2274>

000000000000b658 <_Z14updateOSUState10OsuState_t>:
    b658: d503245f     	bti	c
    b65c: 17fffd1f     	b	0xaad8 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x22c8>

000000000000b660 <_Z25prepare_and_do_transceivePKhiPhibPi>:
    b660: d503245f     	bti	c
    b664: 17fffdea     	b	0xae0c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x25fc>

000000000000b668 <_Z17nativeeSEGetStatev>:
    b668: d503245f     	bti	c
    b66c: 17fff4a4     	b	0x88fc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0xec>

000000000000b670 <_Z23getMaxSupportedChannelsv>:
    b670: d503245f     	bti	c
    b674: 17fffcef     	b	0xaa30 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2220>

000000000000b678 <_Z15resetJcopUpdatev>:
    b678: d503245f     	bti	c
    b67c: 17fffd3d     	b	0xab70 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2360>

000000000000b680 <_Z8ese_openv>:
    b680: d503245f     	bti	c
    b684: 17fffd82     	b	0xac8c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x247c>

000000000000b688 <_Z9ese_closev>:
    b688: d503245f     	bti	c
    b68c: 17fffdd0     	b	0xadcc <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x25bc>

000000000000b690 <_Z14ese_cold_resetv>:
    b690: d503245f     	bti	c
    b694: 17fffe23     	b	0xaf20 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2710>
    b698: d503245f     	bti	c
    b69c: 17fffe75     	b	0xb070 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2860>

000000000000b6a0 <_Z24do_cold_reset_protectionb>:
    b6a0: d503245f     	bti	c
    b6a4: 17fffeb9     	b	0xb188 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2978>

000000000000b6a8 <base64_encode>:
    b6a8: d503245f     	bti	c
    b6ac: 17ffff10     	b	0xb2ec <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2adc>

000000000000b6b0 <base64_decode>:
    b6b0: d503245f     	bti	c
    b6b4: 17ffff62     	b	0xb43c <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE+0x2c2c>

Disassembly of section .plt:

000000000000b6c0 <.plt>:
    b6c0: d503245f     	bti	c
    b6c4: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    b6c8: b0000010     	adrp	x16, 0xc000
    b6cc: f9428e11     	ldr	x17, [x16, #0x518]
    b6d0: 91146210     	add	x16, x16, #0x518
    b6d4: d61f0220     	br	x17
    b6d8: d503201f     	nop
    b6dc: d503201f     	nop

000000000000b6e0 <__cxa_finalize@plt>:
    b6e0: b0000010     	adrp	x16, 0xc000
    b6e4: f9429211     	ldr	x17, [x16, #0x520]
    b6e8: 91148210     	add	x16, x16, #0x520
    b6ec: d61f0220     	br	x17

000000000000b6f0 <strlen@plt>:
    b6f0: b0000010     	adrp	x16, 0xc000
    b6f4: f9429611     	ldr	x17, [x16, #0x528]
    b6f8: 9114a210     	add	x16, x16, #0x528
    b6fc: d61f0220     	br	x17

000000000000b700 <write@plt>:
    b700: b0000010     	adrp	x16, 0xc000
    b704: f9429a11     	ldr	x17, [x16, #0x530]
    b708: 9114c210     	add	x16, x16, #0x530
    b70c: d61f0220     	br	x17

000000000000b710 <android_set_abort_message@plt>:
    b710: b0000010     	adrp	x16, 0xc000
    b714: f9429e11     	ldr	x17, [x16, #0x538]
    b718: 9114e210     	add	x16, x16, #0x538
    b71c: d61f0220     	br	x17

000000000000b720 <abort@plt>:
    b720: b0000010     	adrp	x16, 0xc000
    b724: f942a211     	ldr	x17, [x16, #0x540]
    b728: 91150210     	add	x16, x16, #0x540
    b72c: d61f0220     	br	x17

000000000000b730 <__cxa_atexit@plt>:
    b730: b0000010     	adrp	x16, 0xc000
    b734: f942a611     	ldr	x17, [x16, #0x548]
    b738: 91152210     	add	x16, x16, #0x548
    b73c: d61f0220     	br	x17

000000000000b740 <_ZNK7android7RefBase9decStrongEPKv@plt>:
    b740: b0000010     	adrp	x16, 0xc000
    b744: f942aa11     	ldr	x17, [x16, #0x550]
    b748: 91154210     	add	x16, x16, #0x550
    b74c: d61f0220     	br	x17

000000000000b750 <__cfi_slowpath@plt>:
    b750: b0000010     	adrp	x16, 0xc000
    b754: f942ae11     	ldr	x17, [x16, #0x558]
    b758: 91156210     	add	x16, x16, #0x558
    b75c: d61f0220     	br	x17

000000000000b760 <memset@plt>:
    b760: b0000010     	adrp	x16, 0xc000
    b764: f942b211     	ldr	x17, [x16, #0x560]
    b768: 91158210     	add	x16, x16, #0x560
    b76c: d61f0220     	br	x17

000000000000b770 <_ZN6vendor6xiaomi8hardware10mtdservice4V1_010IMTService10getServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>:
    b770: b0000010     	adrp	x16, 0xc000
    b774: f942b611     	ldr	x17, [x16, #0x568]
    b778: 9115a210     	add	x16, x16, #0x568
    b77c: d61f0220     	br	x17

000000000000b780 <_ZN7android14sp_report_raceEv@plt>:
    b780: b0000010     	adrp	x16, 0xc000
    b784: f942ba11     	ldr	x17, [x16, #0x570]
    b788: 9115c210     	add	x16, x16, #0x570
    b78c: d61f0220     	br	x17

000000000000b790 <_ZdlPv@plt>:
    b790: b0000010     	adrp	x16, 0xc000
    b794: f942be11     	ldr	x17, [x16, #0x578]
    b798: 9115e210     	add	x16, x16, #0x578
    b79c: d61f0220     	br	x17

000000000000b7a0 <__android_log_print@plt>:
    b7a0: b0000010     	adrp	x16, 0xc000
    b7a4: f942c211     	ldr	x17, [x16, #0x580]
    b7a8: 91160210     	add	x16, x16, #0x580
    b7ac: d61f0220     	br	x17

000000000000b7b0 <_ZN7android8hardware7details13return_statusD2Ev@plt>:
    b7b0: b0000010     	adrp	x16, 0xc000
    b7b4: f942c611     	ldr	x17, [x16, #0x588]
    b7b8: 91162210     	add	x16, x16, #0x588
    b7bc: d61f0220     	br	x17

000000000000b7c0 <base64_encode@plt>:
    b7c0: b0000010     	adrp	x16, 0xc000
    b7c4: f942ca11     	ldr	x17, [x16, #0x590]
    b7c8: 91164210     	add	x16, x16, #0x590
    b7cc: d61f0220     	br	x17

000000000000b7d0 <property_get@plt>:
    b7d0: b0000010     	adrp	x16, 0xc000
    b7d4: f942ce11     	ldr	x17, [x16, #0x598]
    b7d8: 91166210     	add	x16, x16, #0x598
    b7dc: d61f0220     	br	x17

000000000000b7e0 <SHA256_Init@plt>:
    b7e0: b0000010     	adrp	x16, 0xc000
    b7e4: f942d211     	ldr	x17, [x16, #0x5a0]
    b7e8: 91168210     	add	x16, x16, #0x5a0
    b7ec: d61f0220     	br	x17

000000000000b7f0 <__strlen_chk@plt>:
    b7f0: b0000010     	adrp	x16, 0xc000
    b7f4: f942d611     	ldr	x17, [x16, #0x5a8]
    b7f8: 9116a210     	add	x16, x16, #0x5a8
    b7fc: d61f0220     	br	x17

000000000000b800 <SHA256_Update@plt>:
    b800: b0000010     	adrp	x16, 0xc000
    b804: f942da11     	ldr	x17, [x16, #0x5b0]
    b808: 9116c210     	add	x16, x16, #0x5b0
    b80c: d61f0220     	br	x17

000000000000b810 <SHA256_Final@plt>:
    b810: b0000010     	adrp	x16, 0xc000
    b814: f942de11     	ldr	x17, [x16, #0x5b8]
    b818: 9116e210     	add	x16, x16, #0x5b8
    b81c: d61f0220     	br	x17

000000000000b820 <_ZN7android8hardware11hidl_stringC1EPKc@plt>:
    b820: b0000010     	adrp	x16, 0xc000
    b824: f942e211     	ldr	x17, [x16, #0x5c0]
    b828: 91170210     	add	x16, x16, #0x5c0
    b82c: d61f0220     	br	x17

000000000000b830 <_ZN7android8hardware11hidl_stringD1Ev@plt>:
    b830: b0000010     	adrp	x16, 0xc000
    b834: f942e611     	ldr	x17, [x16, #0x5c8]
    b838: 91172210     	add	x16, x16, #0x5c8
    b83c: d61f0220     	br	x17

000000000000b840 <__ubsan_handle_add_overflow_minimal_abort@plt>:
    b840: b0000010     	adrp	x16, 0xc000
    b844: f942ea11     	ldr	x17, [x16, #0x5d0]
    b848: 91174210     	add	x16, x16, #0x5d0
    b84c: d61f0220     	br	x17

000000000000b850 <memcpy@plt>:
    b850: b0000010     	adrp	x16, 0xc000
    b854: f942ee11     	ldr	x17, [x16, #0x5d8]
    b858: 91176210     	add	x16, x16, #0x5d8
    b85c: d61f0220     	br	x17

000000000000b860 <__ubsan_handle_sub_overflow_minimal_abort@plt>:
    b860: b0000010     	adrp	x16, 0xc000
    b864: f942f211     	ldr	x17, [x16, #0x5e0]
    b868: 91178210     	add	x16, x16, #0x5e0
    b86c: d61f0220     	br	x17

000000000000b870 <__stack_chk_fail@plt>:
    b870: b0000010     	adrp	x16, 0xc000
    b874: f942f611     	ldr	x17, [x16, #0x5e8]
    b878: 9117a210     	add	x16, x16, #0x5e8
    b87c: d61f0220     	br	x17

000000000000b880 <__vsprintf_chk@plt>:
    b880: b0000010     	adrp	x16, 0xc000
    b884: f942fa11     	ldr	x17, [x16, #0x5f0]
    b888: 9117c210     	add	x16, x16, #0x5f0
    b88c: d61f0220     	br	x17

000000000000b890 <_Znwm@plt>:
    b890: b0000010     	adrp	x16, 0xc000
    b894: f942fe11     	ldr	x17, [x16, #0x5f8]
    b898: 9117e210     	add	x16, x16, #0x5f8
    b89c: d61f0220     	br	x17

000000000000b8a0 <_ZNK7android8hardware11hidl_string5c_strEv@plt>:
    b8a0: b0000010     	adrp	x16, 0xc000
    b8a4: f9430211     	ldr	x17, [x16, #0x600]
    b8a8: 91180210     	add	x16, x16, #0x600
    b8ac: d61f0220     	br	x17

000000000000b8b0 <_ZN6vendor3qti15esepowermanager4V1_116IEsePowerManager13tryGetServiceERKNSt3__112basic_stringIcNS4_11char_traitsIcEENS4_9allocatorIcEEEEb@plt>:
    b8b0: b0000010     	adrp	x16, 0xc000
    b8b4: f9430611     	ldr	x17, [x16, #0x608]
    b8b8: 91182210     	add	x16, x16, #0x608
    b8bc: d61f0220     	br	x17

000000000000b8c0 <_ZN7android2spIN6vendor3qti15esepowermanager4V1_016IEsePowerManagerEEaSINS3_4V1_116IEsePowerManagerEEERS6_RKNS0_IT_EE@plt>:
    b8c0: b0000010     	adrp	x16, 0xc000
    b8c4: f9430a11     	ldr	x17, [x16, #0x610]
    b8c8: 91184210     	add	x16, x16, #0x610
    b8cc: d61f0220     	br	x17

000000000000b8d0 <_ZN6vendor3qti15esepowermanager4V1_016IEsePowerManager13tryGetServiceERKNSt3__112basic_stringIcNS4_11char_traitsIcEENS4_9allocatorIcEEEEb@plt>:
    b8d0: b0000010     	adrp	x16, 0xc000
    b8d4: f9430e11     	ldr	x17, [x16, #0x618]
    b8d8: 91186210     	add	x16, x16, #0x618
    b8dc: d61f0220     	br	x17

000000000000b8e0 <_ZNK7android7RefBase9incStrongEPKv@plt>:
    b8e0: b0000010     	adrp	x16, 0xc000
    b8e4: f9431211     	ldr	x17, [x16, #0x620]
    b8e8: 91188210     	add	x16, x16, #0x620
    b8ec: d61f0220     	br	x17

000000000000b8f0 <_Z9esepmInitv@plt>:
    b8f0: b0000010     	adrp	x16, 0xc000
    b8f4: f9431611     	ldr	x17, [x16, #0x628]
    b8f8: 9118a210     	add	x16, x16, #0x628
    b8fc: d61f0220     	br	x17

000000000000b900 <_ZNK7android8hardware7details13return_status16onValueRetrievalEv@plt>:
    b900: b0000010     	adrp	x16, 0xc000
    b904: f9431a11     	ldr	x17, [x16, #0x630]
    b908: 9118c210     	add	x16, x16, #0x630
    b90c: d61f0220     	br	x17

000000000000b910 <_ZNSt3__15mutex4lockEv@plt>:
    b910: b0000010     	adrp	x16, 0xc000
    b914: f9431e11     	ldr	x17, [x16, #0x638]
    b918: 9118e210     	add	x16, x16, #0x638
    b91c: d61f0220     	br	x17

000000000000b920 <_ZNSt3__15mutex6unlockEv@plt>:
    b920: b0000010     	adrp	x16, 0xc000
    b924: f9432211     	ldr	x17, [x16, #0x640]
    b928: 91190210     	add	x16, x16, #0x640
    b92c: d61f0220     	br	x17

000000000000b930 <_Z14ese_cold_resetv@plt>:
    b930: b0000010     	adrp	x16, 0xc000
    b934: f9432611     	ldr	x17, [x16, #0x648]
    b938: 91192210     	add	x16, x16, #0x648
    b93c: d61f0220     	br	x17

000000000000b940 <TEEC_InvokeCommand@plt>:
    b940: b0000010     	adrp	x16, 0xc000
    b944: f9432a11     	ldr	x17, [x16, #0x650]
    b948: 91194210     	add	x16, x16, #0x650
    b94c: d61f0220     	br	x17

000000000000b950 <TEEC_CloseSession@plt>:
    b950: b0000010     	adrp	x16, 0xc000
    b954: f9432e11     	ldr	x17, [x16, #0x658]
    b958: 91196210     	add	x16, x16, #0x658
    b95c: d61f0220     	br	x17

000000000000b960 <TEEC_FinalizeContext@plt>:
    b960: b0000010     	adrp	x16, 0xc000
    b964: f9433211     	ldr	x17, [x16, #0x660]
    b968: 91198210     	add	x16, x16, #0x660
    b96c: d61f0220     	br	x17

000000000000b970 <TEEC_InitializeContext@plt>:
    b970: b0000010     	adrp	x16, 0xc000
    b974: f9433611     	ldr	x17, [x16, #0x668]
    b978: 9119a210     	add	x16, x16, #0x668
    b97c: d61f0220     	br	x17

000000000000b980 <_ZN7android7RefBaseC2Ev@plt>:
    b980: b0000010     	adrp	x16, 0xc000
    b984: f9433a11     	ldr	x17, [x16, #0x670]
    b988: 9119c210     	add	x16, x16, #0x670
    b98c: d61f0220     	br	x17

000000000000b990 <_ZN7android23sp_report_stack_pointerEv@plt>:
    b990: b0000010     	adrp	x16, 0xc000
    b994: f9433e11     	ldr	x17, [x16, #0x678]
    b998: 9119e210     	add	x16, x16, #0x678
    b99c: d61f0220     	br	x17

000000000000b9a0 <TEEC_OpenSession@plt>:
    b9a0: b0000010     	adrp	x16, 0xc000
    b9a4: f9434211     	ldr	x17, [x16, #0x680]
    b9a8: 911a0210     	add	x16, x16, #0x680
    b9ac: d61f0220     	br	x17

000000000000b9b0 <_ZN7android7RefBaseD2Ev@plt>:
    b9b0: b0000010     	adrp	x16, 0xc000
    b9b4: f9434611     	ldr	x17, [x16, #0x688]
    b9b8: 911a2210     	add	x16, x16, #0x688
    b9bc: d61f0220     	br	x17

000000000000b9c0 <_Z10print_textNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPKhi@plt>:
    b9c0: b0000010     	adrp	x16, 0xc000
    b9c4: f9434a11     	ldr	x17, [x16, #0x690]
    b9c8: 911a4210     	add	x16, x16, #0x690
    b9cc: d61f0220     	br	x17

000000000000b9d0 <TEEC_AllocateSharedMemory@plt>:
    b9d0: b0000010     	adrp	x16, 0xc000
    b9d4: f9434e11     	ldr	x17, [x16, #0x698]
    b9d8: 911a6210     	add	x16, x16, #0x698
    b9dc: d61f0220     	br	x17

000000000000b9e0 <TEEC_ReleaseSharedMemory@plt>:
    b9e0: b0000010     	adrp	x16, 0xc000
    b9e4: f9435211     	ldr	x17, [x16, #0x6a0]
    b9e8: 911a8210     	add	x16, x16, #0x6a0
    b9ec: d61f0220     	br	x17

000000000000b9f0 <_Z14gpqese_generic22GPQESE_Cmd_Generic_TagjP11EseSgBufferPj@plt>:
    b9f0: b0000010     	adrp	x16, 0xc000
    b9f4: f9435611     	ldr	x17, [x16, #0x6a8]
    b9f8: 911aa210     	add	x16, x16, #0x6a8
    b9fc: d61f0220     	br	x17

000000000000ba00 <_Z11gpqese_openv@plt>:
    ba00: b0000010     	adrp	x16, 0xc000
    ba04: f9435a11     	ldr	x17, [x16, #0x6b0]
    ba08: 911ac210     	add	x16, x16, #0x6b0
    ba0c: d61f0220     	br	x17

000000000000ba10 <_ZnamRKSt9nothrow_t@plt>:
    ba10: b0000010     	adrp	x16, 0xc000
    ba14: f9435e11     	ldr	x17, [x16, #0x6b8]
    ba18: 911ae210     	add	x16, x16, #0x6b8
    ba1c: d61f0220     	br	x17

000000000000ba20 <_Z17gpqese_transceiveP11EseSgBufferS0_Pj@plt>:
    ba20: b0000010     	adrp	x16, 0xc000
    ba24: f9436211     	ldr	x17, [x16, #0x6c0]
    ba28: 911b0210     	add	x16, x16, #0x6c0
    ba2c: d61f0220     	br	x17

000000000000ba30 <_ZdaPv@plt>:
    ba30: b0000010     	adrp	x16, 0xc000
    ba34: f9436611     	ldr	x17, [x16, #0x6c8]
    ba38: 911b2210     	add	x16, x16, #0x6c8
    ba3c: d61f0220     	br	x17

000000000000ba40 <memcmp@plt>:
    ba40: b0000010     	adrp	x16, 0xc000
    ba44: f9436a11     	ldr	x17, [x16, #0x6d0]
    ba48: 911b4210     	add	x16, x16, #0x6d0
    ba4c: d61f0220     	br	x17

000000000000ba50 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm@plt>:
    ba50: b0000010     	adrp	x16, 0xc000
    ba54: f9436e11     	ldr	x17, [x16, #0x6d8]
    ba58: 911b6210     	add	x16, x16, #0x6d8
    ba5c: d61f0220     	br	x17

000000000000ba60 <_Z11openChannelRKN7android8hardware8hidl_vecIhEEhPiPhS5_b@plt>:
    ba60: b0000010     	adrp	x16, 0xc000
    ba64: f9437211     	ldr	x17, [x16, #0x6e0]
    ba68: 911b8210     	add	x16, x16, #0x6e0
    ba6c: d61f0220     	br	x17

000000000000ba70 <_Z14closeGPChannelh@plt>:
    ba70: b0000010     	adrp	x16, 0xc000
    ba74: f9437611     	ldr	x17, [x16, #0x6e8]
    ba78: 911ba210     	add	x16, x16, #0x6e8
    ba7c: d61f0220     	br	x17

000000000000ba80 <__ubsan_handle_mul_overflow_minimal_abort@plt>:
    ba80: b0000010     	adrp	x16, 0xc000
    ba84: f9437a11     	ldr	x17, [x16, #0x6f0]
    ba88: 911bc210     	add	x16, x16, #0x6f0
    ba8c: d61f0220     	br	x17

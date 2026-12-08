
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/lib64/libQTEEConnector_listener.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000007000 <.text>:
    7000: d503245f     	bti	c
    7004: b0000020     	adrp	x0, 0xc000
    7008: 91000000     	add	x0, x0, #0x0
    700c: 14000f65     	b	0xada0 <__cxa_finalize@plt>
    7010: d503245f     	bti	c
    7014: d65f03c0     	ret
    7018: d503245f     	bti	c
    701c: 17fffffd     	b	0x7010 <.text+0x10>

0000000000007020 <__ubsan_handle_type_mismatch_minimal>:
    7020: d503233f     	paciasp
    7024: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7028: d50320ff     	xpaclri
    702c: aa1e03e0     	mov	x0, x30
    7030: 9400000f     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7034: 36000160     	tbz	w0, #0x0, 0x7060 <__ubsan_handle_type_mismatch_minimal+0x40>
    7038: d0fffff3     	adrp	x19, 0x5000
    703c: 9124d673     	add	x19, x19, #0x935
    7040: aa1303e0     	mov	x0, x19
    7044: 94000f5b     	bl	0xadb0 <strlen@plt>
    7048: aa0003e2     	mov	x2, x0
    704c: 52800040     	mov	w0, #0x2                // =2
    7050: aa1303e1     	mov	x1, x19
    7054: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7058: d50323bf     	autiasp
    705c: 14000f59     	b	0xadc0 <write@plt>
    7060: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7064: d50323bf     	autiasp
    7068: d65f03c0     	ret
    706c: d503233f     	paciasp
    7070: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7074: b4000620     	cbz	x0, 0x7138 <__ubsan_handle_type_mismatch_minimal+0x118>
    7078: f000002a     	adrp	x10, 0xe000
    707c: b9437949     	ldr	w9, [x10, #0x378]
    7080: 7100513f     	cmp	w9, #0x14
    7084: 540000c9     	b.ls	0x709c <__ubsan_handle_type_mismatch_minimal+0x7c>
    7088: 2a1f03e8     	mov	w8, wzr
    708c: 2a0803e0     	mov	w0, w8
    7090: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7094: d50323bf     	autiasp
    7098: d65f03c0     	ret
    709c: f000002b     	adrp	x11, 0xe000
    70a0: f000002c     	adrp	x12, 0xe000
    70a4: 910de16b     	add	x11, x11, #0x378
    70a8: 910e018c     	add	x12, x12, #0x380
    70ac: 34000189     	cbz	w9, 0x70dc <__ubsan_handle_type_mismatch_minimal+0xbc>
    70b0: 7100513f     	cmp	w9, #0x14
    70b4: 54000140     	b.eq	0x70dc <__ubsan_handle_type_mismatch_minimal+0xbc>
    70b8: 2a0903e8     	mov	w8, w9
    70bc: aa0c03ed     	mov	x13, x12
    70c0: f94001ae     	ldr	x14, [x13]
    70c4: b40001ce     	cbz	x14, 0x70fc <__ubsan_handle_type_mismatch_minimal+0xdc>
    70c8: eb0001df     	cmp	x14, x0
    70cc: 54000360     	b.eq	0x7138 <__ubsan_handle_type_mismatch_minimal+0x118>
    70d0: f1000508     	subs	x8, x8, #0x1
    70d4: 910021ad     	add	x13, x13, #0x8
    70d8: 54ffff41     	b.ne	0x70c0 <__ubsan_handle_type_mismatch_minimal+0xa0>
    70dc: 11000528     	add	w8, w9, #0x1
    70e0: 885ffd6d     	ldaxr	w13, [x11]
    70e4: 6b0901bf     	cmp	w13, w9
    70e8: 54000081     	b.ne	0x70f8 <__ubsan_handle_type_mismatch_minimal+0xd8>
    70ec: 880dfd68     	stlxr	w13, w8, [x11]
    70f0: 35ffff8d     	cbnz	w13, 0x70e0 <__ubsan_handle_type_mismatch_minimal+0xc0>
    70f4: 14000007     	b	0x7110 <__ubsan_handle_type_mismatch_minimal+0xf0>
    70f8: d5033f5f     	clrex
    70fc: b9437949     	ldr	w9, [x10, #0x378]
    7100: 2a1f03e8     	mov	w8, wzr
    7104: 7100553f     	cmp	w9, #0x15
    7108: 54fffd23     	b.lo	0x70ac <__ubsan_handle_type_mismatch_minimal+0x8c>
    710c: 17ffffe0     	b	0x708c <__ubsan_handle_type_mismatch_minimal+0x6c>
    7110: 7100513f     	cmp	w9, #0x14
    7114: 540001c1     	b.ne	0x714c <__ubsan_handle_type_mismatch_minimal+0x12c>
    7118: d0fffff3     	adrp	x19, 0x5000
    711c: 910c5673     	add	x19, x19, #0x315
    7120: aa1303e0     	mov	x0, x19
    7124: 94000f23     	bl	0xadb0 <strlen@plt>
    7128: aa0003e2     	mov	x2, x0
    712c: 52800040     	mov	w0, #0x2                // =2
    7130: aa1303e1     	mov	x1, x19
    7134: 94000f23     	bl	0xadc0 <write@plt>
    7138: 2a1f03e8     	mov	w8, wzr
    713c: 2a0803e0     	mov	w0, w8
    7140: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7144: d50323bf     	autiasp
    7148: d65f03c0     	ret
    714c: 8b294d68     	add	x8, x11, w9, uxtw #3
    7150: f9000500     	str	x0, [x8, #0x8]
    7154: 52800028     	mov	w8, #0x1                // =1
    7158: 2a0803e0     	mov	w0, w8
    715c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7160: d50323bf     	autiasp
    7164: d65f03c0     	ret
    7168: d503233f     	paciasp
    716c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7170: aa0003f3     	mov	x19, x0
    7174: 94000f0f     	bl	0xadb0 <strlen@plt>
    7178: aa0003e2     	mov	x2, x0
    717c: 52800040     	mov	w0, #0x2                // =2
    7180: aa1303e1     	mov	x1, x19
    7184: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7188: d50323bf     	autiasp
    718c: 14000f0d     	b	0xadc0 <write@plt>

0000000000007190 <__ubsan_handle_type_mismatch_minimal_abort>:
    7190: d503233f     	paciasp
    7194: f81f0ffe     	str	x30, [sp, #-0x10]!
    7198: d0ffffe0     	adrp	x0, 0x5000
    719c: 9124d400     	add	x0, x0, #0x935
    71a0: 97fffff2     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    71a4: d0ffffe0     	adrp	x0, 0x5000
    71a8: 910ba000     	add	x0, x0, #0x2e8
    71ac: 94000001     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>
    71b0: d503233f     	paciasp
    71b4: f81f0ffe     	str	x30, [sp, #-0x10]!
    71b8: b0000028     	adrp	x8, 0xc000
    71bc: f947ed08     	ldr	x8, [x8, #0xfd8]
    71c0: b4000048     	cbz	x8, 0x71c8 <__ubsan_handle_type_mismatch_minimal_abort+0x38>
    71c4: 94000f03     	bl	0xadd0 <android_set_abort_message@plt>
    71c8: 94000f06     	bl	0xade0 <abort@plt>

00000000000071cc <__ubsan_handle_alignment_assumption_minimal>:
    71cc: d503233f     	paciasp
    71d0: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    71d4: d50320ff     	xpaclri
    71d8: aa1e03e0     	mov	x0, x30
    71dc: 97ffffa4     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    71e0: 36000160     	tbz	w0, #0x0, 0x720c <__ubsan_handle_alignment_assumption_minimal+0x40>
    71e4: d0fffff3     	adrp	x19, 0x5000
    71e8: 911c5273     	add	x19, x19, #0x714
    71ec: aa1303e0     	mov	x0, x19
    71f0: 94000ef0     	bl	0xadb0 <strlen@plt>
    71f4: aa0003e2     	mov	x2, x0
    71f8: 52800040     	mov	w0, #0x2                // =2
    71fc: aa1303e1     	mov	x1, x19
    7200: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7204: d50323bf     	autiasp
    7208: 14000eee     	b	0xadc0 <write@plt>
    720c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7210: d50323bf     	autiasp
    7214: d65f03c0     	ret

0000000000007218 <__ubsan_handle_alignment_assumption_minimal_abort>:
    7218: d503233f     	paciasp
    721c: f81f0ffe     	str	x30, [sp, #-0x10]!
    7220: d0ffffe0     	adrp	x0, 0x5000
    7224: 911c5000     	add	x0, x0, #0x714
    7228: 97ffffd0     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    722c: d0ffffe0     	adrp	x0, 0x5000
    7230: 91153400     	add	x0, x0, #0x54d
    7234: 97ffffdf     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007238 <__ubsan_handle_add_overflow_minimal>:
    7238: d503233f     	paciasp
    723c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7240: d50320ff     	xpaclri
    7244: aa1e03e0     	mov	x0, x30
    7248: 97ffff89     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    724c: 36000160     	tbz	w0, #0x0, 0x7278 <__ubsan_handle_add_overflow_minimal+0x40>
    7250: d0fffff3     	adrp	x19, 0x5000
    7254: 9112ba73     	add	x19, x19, #0x4ae
    7258: aa1303e0     	mov	x0, x19
    725c: 94000ed5     	bl	0xadb0 <strlen@plt>
    7260: aa0003e2     	mov	x2, x0
    7264: 52800040     	mov	w0, #0x2                // =2
    7268: aa1303e1     	mov	x1, x19
    726c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7270: d50323bf     	autiasp
    7274: 14000ed3     	b	0xadc0 <write@plt>
    7278: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    727c: d50323bf     	autiasp
    7280: d65f03c0     	ret

0000000000007284 <__ubsan_handle_add_overflow_minimal_abort>:
    7284: d503233f     	paciasp
    7288: f81f0ffe     	str	x30, [sp, #-0x10]!
    728c: d0ffffe0     	adrp	x0, 0x5000
    7290: 9112b800     	add	x0, x0, #0x4ae
    7294: 97ffffb5     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7298: d0ffffe0     	adrp	x0, 0x5000
    729c: 91070c00     	add	x0, x0, #0x1c3
    72a0: 97ffffc4     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000072a4 <__ubsan_handle_sub_overflow_minimal>:
    72a4: d503233f     	paciasp
    72a8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    72ac: d50320ff     	xpaclri
    72b0: aa1e03e0     	mov	x0, x30
    72b4: 97ffff6e     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    72b8: 36000160     	tbz	w0, #0x0, 0x72e4 <__ubsan_handle_sub_overflow_minimal+0x40>
    72bc: d0fffff3     	adrp	x19, 0x5000
    72c0: 91119e73     	add	x19, x19, #0x467
    72c4: aa1303e0     	mov	x0, x19
    72c8: 94000eba     	bl	0xadb0 <strlen@plt>
    72cc: aa0003e2     	mov	x2, x0
    72d0: 52800040     	mov	w0, #0x2                // =2
    72d4: aa1303e1     	mov	x1, x19
    72d8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    72dc: d50323bf     	autiasp
    72e0: 14000eb8     	b	0xadc0 <write@plt>
    72e4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    72e8: d50323bf     	autiasp
    72ec: d65f03c0     	ret

00000000000072f0 <__ubsan_handle_sub_overflow_minimal_abort>:
    72f0: d503233f     	paciasp
    72f4: f81f0ffe     	str	x30, [sp, #-0x10]!
    72f8: d0ffffe0     	adrp	x0, 0x5000
    72fc: 91119c00     	add	x0, x0, #0x467
    7300: 97ffff9a     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7304: d0ffffe0     	adrp	x0, 0x5000
    7308: 911d3000     	add	x0, x0, #0x74c
    730c: 97ffffa9     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007310 <__ubsan_handle_mul_overflow_minimal>:
    7310: d503233f     	paciasp
    7314: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7318: d50320ff     	xpaclri
    731c: aa1e03e0     	mov	x0, x30
    7320: 97ffff53     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7324: 36000160     	tbz	w0, #0x0, 0x7350 <__ubsan_handle_mul_overflow_minimal+0x40>
    7328: d0fffff3     	adrp	x19, 0x5000
    732c: 91219a73     	add	x19, x19, #0x866
    7330: aa1303e0     	mov	x0, x19
    7334: 94000e9f     	bl	0xadb0 <strlen@plt>
    7338: aa0003e2     	mov	x2, x0
    733c: 52800040     	mov	w0, #0x2                // =2
    7340: aa1303e1     	mov	x1, x19
    7344: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7348: d50323bf     	autiasp
    734c: 14000e9d     	b	0xadc0 <write@plt>
    7350: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7354: d50323bf     	autiasp
    7358: d65f03c0     	ret

000000000000735c <__ubsan_handle_mul_overflow_minimal_abort>:
    735c: d503233f     	paciasp
    7360: f81f0ffe     	str	x30, [sp, #-0x10]!
    7364: d0ffffe0     	adrp	x0, 0x5000
    7368: 91219800     	add	x0, x0, #0x866
    736c: 97ffff7f     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7370: d0ffffe0     	adrp	x0, 0x5000
    7374: 9109a800     	add	x0, x0, #0x26a
    7378: 97ffff8e     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000737c <__ubsan_handle_negate_overflow_minimal>:
    737c: d503233f     	paciasp
    7380: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7384: d50320ff     	xpaclri
    7388: aa1e03e0     	mov	x0, x30
    738c: 97ffff38     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7390: 36000160     	tbz	w0, #0x0, 0x73bc <__ubsan_handle_negate_overflow_minimal+0x40>
    7394: d0fffff3     	adrp	x19, 0x5000
    7398: 911d8273     	add	x19, x19, #0x760
    739c: aa1303e0     	mov	x0, x19
    73a0: 94000e84     	bl	0xadb0 <strlen@plt>
    73a4: aa0003e2     	mov	x2, x0
    73a8: 52800040     	mov	w0, #0x2                // =2
    73ac: aa1303e1     	mov	x1, x19
    73b0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    73b4: d50323bf     	autiasp
    73b8: 14000e82     	b	0xadc0 <write@plt>
    73bc: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    73c0: d50323bf     	autiasp
    73c4: d65f03c0     	ret

00000000000073c8 <__ubsan_handle_negate_overflow_minimal_abort>:
    73c8: d503233f     	paciasp
    73cc: f81f0ffe     	str	x30, [sp, #-0x10]!
    73d0: d0ffffe0     	adrp	x0, 0x5000
    73d4: 911d8000     	add	x0, x0, #0x760
    73d8: 97ffff64     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    73dc: d0ffffe0     	adrp	x0, 0x5000
    73e0: 9115a400     	add	x0, x0, #0x569
    73e4: 97ffff73     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000073e8 <__ubsan_handle_divrem_overflow_minimal>:
    73e8: d503233f     	paciasp
    73ec: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    73f0: d50320ff     	xpaclri
    73f4: aa1e03e0     	mov	x0, x30
    73f8: 97ffff1d     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    73fc: 36000160     	tbz	w0, #0x0, 0x7428 <__ubsan_handle_divrem_overflow_minimal+0x40>
    7400: d0fffff3     	adrp	x19, 0x5000
    7404: 91166e73     	add	x19, x19, #0x59b
    7408: aa1303e0     	mov	x0, x19
    740c: 94000e69     	bl	0xadb0 <strlen@plt>
    7410: aa0003e2     	mov	x2, x0
    7414: 52800040     	mov	w0, #0x2                // =2
    7418: aa1303e1     	mov	x1, x19
    741c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7420: d50323bf     	autiasp
    7424: 14000e67     	b	0xadc0 <write@plt>
    7428: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    742c: d50323bf     	autiasp
    7430: d65f03c0     	ret

0000000000007434 <__ubsan_handle_divrem_overflow_minimal_abort>:
    7434: d503233f     	paciasp
    7438: f81f0ffe     	str	x30, [sp, #-0x10]!
    743c: d0ffffe0     	adrp	x0, 0x5000
    7440: 91166c00     	add	x0, x0, #0x59b
    7444: 97ffff49     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7448: d0ffffe0     	adrp	x0, 0x5000
    744c: 91259000     	add	x0, x0, #0x964
    7450: 97ffff58     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007454 <__ubsan_handle_shift_out_of_bounds_minimal>:
    7454: d503233f     	paciasp
    7458: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    745c: d50320ff     	xpaclri
    7460: aa1e03e0     	mov	x0, x30
    7464: 97ffff02     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7468: 36000160     	tbz	w0, #0x0, 0x7494 <__ubsan_handle_shift_out_of_bounds_minimal+0x40>
    746c: d0fffff3     	adrp	x19, 0x5000
    7470: 9129c673     	add	x19, x19, #0xa71
    7474: aa1303e0     	mov	x0, x19
    7478: 94000e4e     	bl	0xadb0 <strlen@plt>
    747c: aa0003e2     	mov	x2, x0
    7480: 52800040     	mov	w0, #0x2                // =2
    7484: aa1303e1     	mov	x1, x19
    7488: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    748c: d50323bf     	autiasp
    7490: 14000e4c     	b	0xadc0 <write@plt>
    7494: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7498: d50323bf     	autiasp
    749c: d65f03c0     	ret

00000000000074a0 <__ubsan_handle_shift_out_of_bounds_minimal_abort>:
    74a0: d503233f     	paciasp
    74a4: f81f0ffe     	str	x30, [sp, #-0x10]!
    74a8: d0ffffe0     	adrp	x0, 0x5000
    74ac: 9129c400     	add	x0, x0, #0xa71
    74b0: 97ffff2e     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    74b4: d0ffffe0     	adrp	x0, 0x5000
    74b8: 911fe400     	add	x0, x0, #0x7f9
    74bc: 97ffff3d     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000074c0 <__ubsan_handle_out_of_bounds_minimal>:
    74c0: d503233f     	paciasp
    74c4: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    74c8: d50320ff     	xpaclri
    74cc: aa1e03e0     	mov	x0, x30
    74d0: 97fffee7     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    74d4: 36000160     	tbz	w0, #0x0, 0x7500 <__ubsan_handle_out_of_bounds_minimal+0x40>
    74d8: d0fffff3     	adrp	x19, 0x5000
    74dc: 91075e73     	add	x19, x19, #0x1d7
    74e0: aa1303e0     	mov	x0, x19
    74e4: 94000e33     	bl	0xadb0 <strlen@plt>
    74e8: aa0003e2     	mov	x2, x0
    74ec: 52800040     	mov	w0, #0x2                // =2
    74f0: aa1303e1     	mov	x1, x19
    74f4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    74f8: d50323bf     	autiasp
    74fc: 14000e31     	b	0xadc0 <write@plt>
    7500: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7504: d50323bf     	autiasp
    7508: d65f03c0     	ret

000000000000750c <__ubsan_handle_out_of_bounds_minimal_abort>:
    750c: d503233f     	paciasp
    7510: f81f0ffe     	str	x30, [sp, #-0x10]!
    7514: d0ffffe0     	adrp	x0, 0x5000
    7518: 91075c00     	add	x0, x0, #0x1d7
    751c: 97ffff13     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7520: d0ffffe0     	adrp	x0, 0x5000
    7524: 911de000     	add	x0, x0, #0x778
    7528: 97ffff22     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000752c <__ubsan_handle_builtin_unreachable_minimal>:
    752c: d503233f     	paciasp
    7530: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7534: d50320ff     	xpaclri
    7538: aa1e03e0     	mov	x0, x30
    753c: 97fffecc     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7540: 36000160     	tbz	w0, #0x0, 0x756c <__ubsan_handle_builtin_unreachable_minimal+0x40>
    7544: d0fffff3     	adrp	x19, 0x5000
    7548: 9116ce73     	add	x19, x19, #0x5b3
    754c: aa1303e0     	mov	x0, x19
    7550: 94000e18     	bl	0xadb0 <strlen@plt>
    7554: aa0003e2     	mov	x2, x0
    7558: 52800040     	mov	w0, #0x2                // =2
    755c: aa1303e1     	mov	x1, x19
    7560: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7564: d50323bf     	autiasp
    7568: 14000e16     	b	0xadc0 <write@plt>
    756c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7570: d50323bf     	autiasp
    7574: d65f03c0     	ret

0000000000007578 <__ubsan_handle_missing_return_minimal>:
    7578: d503233f     	paciasp
    757c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7580: d50320ff     	xpaclri
    7584: aa1e03e0     	mov	x0, x30
    7588: 97fffeb9     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    758c: 36000160     	tbz	w0, #0x0, 0x75b8 <__ubsan_handle_missing_return_minimal+0x40>
    7590: d0fffff3     	adrp	x19, 0x5000
    7594: 910cb673     	add	x19, x19, #0x32d
    7598: aa1303e0     	mov	x0, x19
    759c: 94000e05     	bl	0xadb0 <strlen@plt>
    75a0: aa0003e2     	mov	x2, x0
    75a4: 52800040     	mov	w0, #0x2                // =2
    75a8: aa1303e1     	mov	x1, x19
    75ac: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    75b0: d50323bf     	autiasp
    75b4: 14000e03     	b	0xadc0 <write@plt>
    75b8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    75bc: d50323bf     	autiasp
    75c0: d65f03c0     	ret

00000000000075c4 <__ubsan_handle_vla_bound_not_positive_minimal>:
    75c4: d503233f     	paciasp
    75c8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    75cc: d50320ff     	xpaclri
    75d0: aa1e03e0     	mov	x0, x30
    75d4: 97fffea6     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    75d8: 36000160     	tbz	w0, #0x0, 0x7604 <__ubsan_handle_vla_bound_not_positive_minimal+0x40>
    75dc: d0fffff3     	adrp	x19, 0x5000
    75e0: 9125ee73     	add	x19, x19, #0x97b
    75e4: aa1303e0     	mov	x0, x19
    75e8: 94000df2     	bl	0xadb0 <strlen@plt>
    75ec: aa0003e2     	mov	x2, x0
    75f0: 52800040     	mov	w0, #0x2                // =2
    75f4: aa1303e1     	mov	x1, x19
    75f8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    75fc: d50323bf     	autiasp
    7600: 14000df0     	b	0xadc0 <write@plt>
    7604: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7608: d50323bf     	autiasp
    760c: d65f03c0     	ret

0000000000007610 <__ubsan_handle_vla_bound_not_positive_minimal_abort>:
    7610: d503233f     	paciasp
    7614: f81f0ffe     	str	x30, [sp, #-0x10]!
    7618: d0ffffe0     	adrp	x0, 0x5000
    761c: 9125ec00     	add	x0, x0, #0x97b
    7620: 97fffed2     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7624: d0ffffe0     	adrp	x0, 0x5000
    7628: 91111000     	add	x0, x0, #0x444
    762c: 97fffee1     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007630 <__ubsan_handle_float_cast_overflow_minimal>:
    7630: d503233f     	paciasp
    7634: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7638: d50320ff     	xpaclri
    763c: aa1e03e0     	mov	x0, x30
    7640: 97fffe8b     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7644: 36000160     	tbz	w0, #0x0, 0x7670 <__ubsan_handle_float_cast_overflow_minimal+0x40>
    7648: d0fffff3     	adrp	x19, 0x5000
    764c: 91192673     	add	x19, x19, #0x649
    7650: aa1303e0     	mov	x0, x19
    7654: 94000dd7     	bl	0xadb0 <strlen@plt>
    7658: aa0003e2     	mov	x2, x0
    765c: 52800040     	mov	w0, #0x2                // =2
    7660: aa1303e1     	mov	x1, x19
    7664: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7668: d50323bf     	autiasp
    766c: 14000dd5     	b	0xadc0 <write@plt>
    7670: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7674: d50323bf     	autiasp
    7678: d65f03c0     	ret

000000000000767c <__ubsan_handle_float_cast_overflow_minimal_abort>:
    767c: d503233f     	paciasp
    7680: f81f0ffe     	str	x30, [sp, #-0x10]!
    7684: d0ffffe0     	adrp	x0, 0x5000
    7688: 91192400     	add	x0, x0, #0x649
    768c: 97fffeb7     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7690: d0ffffe0     	adrp	x0, 0x5000
    7694: 912a3400     	add	x0, x0, #0xa8d
    7698: 97fffec6     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000769c <__ubsan_handle_load_invalid_value_minimal>:
    769c: d503233f     	paciasp
    76a0: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    76a4: d50320ff     	xpaclri
    76a8: aa1e03e0     	mov	x0, x30
    76ac: 97fffe70     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    76b0: 36000160     	tbz	w0, #0x0, 0x76dc <__ubsan_handle_load_invalid_value_minimal+0x40>
    76b4: d0fffff3     	adrp	x19, 0x5000
    76b8: 91160273     	add	x19, x19, #0x580
    76bc: aa1303e0     	mov	x0, x19
    76c0: 94000dbc     	bl	0xadb0 <strlen@plt>
    76c4: aa0003e2     	mov	x2, x0
    76c8: 52800040     	mov	w0, #0x2                // =2
    76cc: aa1303e1     	mov	x1, x19
    76d0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    76d4: d50323bf     	autiasp
    76d8: 14000dba     	b	0xadc0 <write@plt>
    76dc: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    76e0: d50323bf     	autiasp
    76e4: d65f03c0     	ret

00000000000076e8 <__ubsan_handle_load_invalid_value_minimal_abort>:
    76e8: d503233f     	paciasp
    76ec: f81f0ffe     	str	x30, [sp, #-0x10]!
    76f0: d0ffffe0     	adrp	x0, 0x5000
    76f4: 91160000     	add	x0, x0, #0x580
    76f8: 97fffe9c     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    76fc: d0ffffe0     	adrp	x0, 0x5000
    7700: 911be800     	add	x0, x0, #0x6fa
    7704: 97fffeab     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007708 <__ubsan_handle_invalid_builtin_minimal>:
    7708: d503233f     	paciasp
    770c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7710: d50320ff     	xpaclri
    7714: aa1e03e0     	mov	x0, x30
    7718: 97fffe55     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    771c: 36000160     	tbz	w0, #0x0, 0x7748 <__ubsan_handle_invalid_builtin_minimal+0x40>
    7720: d0fffff3     	adrp	x19, 0x5000
    7724: 911e3673     	add	x19, x19, #0x78d
    7728: aa1303e0     	mov	x0, x19
    772c: 94000da1     	bl	0xadb0 <strlen@plt>
    7730: aa0003e2     	mov	x2, x0
    7734: 52800040     	mov	w0, #0x2                // =2
    7738: aa1303e1     	mov	x1, x19
    773c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7740: d50323bf     	autiasp
    7744: 14000d9f     	b	0xadc0 <write@plt>
    7748: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    774c: d50323bf     	autiasp
    7750: d65f03c0     	ret

0000000000007754 <__ubsan_handle_invalid_builtin_minimal_abort>:
    7754: d503233f     	paciasp
    7758: f81f0ffe     	str	x30, [sp, #-0x10]!
    775c: d0ffffe0     	adrp	x0, 0x5000
    7760: 911e3400     	add	x0, x0, #0x78d
    7764: 97fffe81     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7768: d0ffffe0     	adrp	x0, 0x5000
    776c: 9107b400     	add	x0, x0, #0x1ed
    7770: 97fffe90     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007774 <__ubsan_handle_invalid_objc_cast_minimal>:
    7774: d503233f     	paciasp
    7778: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    777c: d50320ff     	xpaclri
    7780: aa1e03e0     	mov	x0, x30
    7784: 97fffe3a     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7788: 36000160     	tbz	w0, #0x0, 0x77b4 <__ubsan_handle_invalid_objc_cast_minimal+0x40>
    778c: d0fffff3     	adrp	x19, 0x5000
    7790: 91266a73     	add	x19, x19, #0x99a
    7794: aa1303e0     	mov	x0, x19
    7798: 94000d86     	bl	0xadb0 <strlen@plt>
    779c: aa0003e2     	mov	x2, x0
    77a0: 52800040     	mov	w0, #0x2                // =2
    77a4: aa1303e1     	mov	x1, x19
    77a8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    77ac: d50323bf     	autiasp
    77b0: 14000d84     	b	0xadc0 <write@plt>
    77b4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    77b8: d50323bf     	autiasp
    77bc: d65f03c0     	ret

00000000000077c0 <__ubsan_handle_invalid_objc_cast_minimal_abort>:
    77c0: d503233f     	paciasp
    77c4: f81f0ffe     	str	x30, [sp, #-0x10]!
    77c8: d0ffffe0     	adrp	x0, 0x5000
    77cc: 91266800     	add	x0, x0, #0x99a
    77d0: 97fffe66     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    77d4: d0ffffe0     	adrp	x0, 0x5000
    77d8: 91140000     	add	x0, x0, #0x500
    77dc: 97fffe75     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000077e0 <__ubsan_handle_function_type_mismatch_minimal>:
    77e0: d503233f     	paciasp
    77e4: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    77e8: d50320ff     	xpaclri
    77ec: aa1e03e0     	mov	x0, x30
    77f0: 97fffe1f     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    77f4: 36000160     	tbz	w0, #0x0, 0x7820 <__ubsan_handle_function_type_mismatch_minimal+0x40>
    77f8: d0fffff3     	adrp	x19, 0x5000
    77fc: 91130e73     	add	x19, x19, #0x4c3
    7800: aa1303e0     	mov	x0, x19
    7804: 94000d6b     	bl	0xadb0 <strlen@plt>
    7808: aa0003e2     	mov	x2, x0
    780c: 52800040     	mov	w0, #0x2                // =2
    7810: aa1303e1     	mov	x1, x19
    7814: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7818: d50323bf     	autiasp
    781c: 14000d69     	b	0xadc0 <write@plt>
    7820: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7824: d50323bf     	autiasp
    7828: d65f03c0     	ret

000000000000782c <__ubsan_handle_function_type_mismatch_minimal_abort>:
    782c: d503233f     	paciasp
    7830: f81f0ffe     	str	x30, [sp, #-0x10]!
    7834: d0ffffe0     	adrp	x0, 0x5000
    7838: 91130c00     	add	x0, x0, #0x4c3
    783c: 97fffe4b     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7840: d0ffffe0     	adrp	x0, 0x5000
    7844: 91138800     	add	x0, x0, #0x4e2
    7848: 97fffe5a     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

000000000000784c <__ubsan_handle_implicit_conversion_minimal>:
    784c: d503233f     	paciasp
    7850: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7854: d50320ff     	xpaclri
    7858: aa1e03e0     	mov	x0, x30
    785c: 97fffe04     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7860: 36000160     	tbz	w0, #0x0, 0x788c <__ubsan_handle_implicit_conversion_minimal+0x40>
    7864: d0fffff3     	adrp	x19, 0x5000
    7868: 91081273     	add	x19, x19, #0x204
    786c: aa1303e0     	mov	x0, x19
    7870: 94000d50     	bl	0xadb0 <strlen@plt>
    7874: aa0003e2     	mov	x2, x0
    7878: 52800040     	mov	w0, #0x2                // =2
    787c: aa1303e1     	mov	x1, x19
    7880: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7884: d50323bf     	autiasp
    7888: 14000d4e     	b	0xadc0 <write@plt>
    788c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7890: d50323bf     	autiasp
    7894: d65f03c0     	ret

0000000000007898 <__ubsan_handle_implicit_conversion_minimal_abort>:
    7898: d503233f     	paciasp
    789c: f81f0ffe     	str	x30, [sp, #-0x10]!
    78a0: d0ffffe0     	adrp	x0, 0x5000
    78a4: 91081000     	add	x0, x0, #0x204
    78a8: 97fffe30     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    78ac: d0ffffe0     	adrp	x0, 0x5000
    78b0: 9123c800     	add	x0, x0, #0x8f2
    78b4: 97fffe3f     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000078b8 <__ubsan_handle_nonnull_arg_minimal>:
    78b8: d503233f     	paciasp
    78bc: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    78c0: d50320ff     	xpaclri
    78c4: aa1e03e0     	mov	x0, x30
    78c8: 97fffde9     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    78cc: 36000160     	tbz	w0, #0x0, 0x78f8 <__ubsan_handle_nonnull_arg_minimal+0x40>
    78d0: d0fffff3     	adrp	x19, 0x5000
    78d4: 911a6a73     	add	x19, x19, #0x69a
    78d8: aa1303e0     	mov	x0, x19
    78dc: 94000d35     	bl	0xadb0 <strlen@plt>
    78e0: aa0003e2     	mov	x2, x0
    78e4: 52800040     	mov	w0, #0x2                // =2
    78e8: aa1303e1     	mov	x1, x19
    78ec: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    78f0: d50323bf     	autiasp
    78f4: 14000d33     	b	0xadc0 <write@plt>
    78f8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    78fc: d50323bf     	autiasp
    7900: d65f03c0     	ret

0000000000007904 <__ubsan_handle_nonnull_arg_minimal_abort>:
    7904: d503233f     	paciasp
    7908: f81f0ffe     	str	x30, [sp, #-0x10]!
    790c: d0ffffe0     	adrp	x0, 0x5000
    7910: 911a6800     	add	x0, x0, #0x69a
    7914: 97fffe15     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7918: d0ffffe0     	adrp	x0, 0x5000
    791c: 91101c00     	add	x0, x0, #0x407
    7920: 97fffe24     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007924 <__ubsan_handle_nonnull_return_minimal>:
    7924: d503233f     	paciasp
    7928: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    792c: d50320ff     	xpaclri
    7930: aa1e03e0     	mov	x0, x30
    7934: 97fffdce     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7938: 36000160     	tbz	w0, #0x0, 0x7964 <__ubsan_handle_nonnull_return_minimal+0x40>
    793c: d0fffff3     	adrp	x19, 0x5000
    7940: 910d1273     	add	x19, x19, #0x344
    7944: aa1303e0     	mov	x0, x19
    7948: 94000d1a     	bl	0xadb0 <strlen@plt>
    794c: aa0003e2     	mov	x2, x0
    7950: 52800040     	mov	w0, #0x2                // =2
    7954: aa1303e1     	mov	x1, x19
    7958: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    795c: d50323bf     	autiasp
    7960: 14000d18     	b	0xadc0 <write@plt>
    7964: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7968: d50323bf     	autiasp
    796c: d65f03c0     	ret

0000000000007970 <__ubsan_handle_nonnull_return_minimal_abort>:
    7970: d503233f     	paciasp
    7974: f81f0ffe     	str	x30, [sp, #-0x10]!
    7978: d0ffffe0     	adrp	x0, 0x5000
    797c: 910d1000     	add	x0, x0, #0x344
    7980: 97fffdfa     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7984: d0ffffe0     	adrp	x0, 0x5000
    7988: 911e9400     	add	x0, x0, #0x7a5
    798c: 97fffe09     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007990 <__ubsan_handle_nullability_arg_minimal>:
    7990: d503233f     	paciasp
    7994: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7998: d50320ff     	xpaclri
    799c: aa1e03e0     	mov	x0, x30
    79a0: 97fffdb3     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    79a4: 36000160     	tbz	w0, #0x0, 0x79d0 <__ubsan_handle_nullability_arg_minimal+0x40>
    79a8: d0fffff3     	adrp	x19, 0x5000
    79ac: 910bf673     	add	x19, x19, #0x2fd
    79b0: aa1303e0     	mov	x0, x19
    79b4: 94000cff     	bl	0xadb0 <strlen@plt>
    79b8: aa0003e2     	mov	x2, x0
    79bc: 52800040     	mov	w0, #0x2                // =2
    79c0: aa1303e1     	mov	x1, x19
    79c4: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    79c8: d50323bf     	autiasp
    79cc: 14000cfd     	b	0xadc0 <write@plt>
    79d0: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    79d4: d50323bf     	autiasp
    79d8: d65f03c0     	ret

00000000000079dc <__ubsan_handle_nullability_arg_minimal_abort>:
    79dc: d503233f     	paciasp
    79e0: f81f0ffe     	str	x30, [sp, #-0x10]!
    79e4: d0ffffe0     	adrp	x0, 0x5000
    79e8: 910bf400     	add	x0, x0, #0x2fd
    79ec: 97fffddf     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    79f0: d0ffffe0     	adrp	x0, 0x5000
    79f4: 91106800     	add	x0, x0, #0x41a
    79f8: 97fffdee     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

00000000000079fc <__ubsan_handle_nullability_return_minimal>:
    79fc: d503233f     	paciasp
    7a00: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7a04: d50320ff     	xpaclri
    7a08: aa1e03e0     	mov	x0, x30
    7a0c: 97fffd98     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7a10: 36000160     	tbz	w0, #0x0, 0x7a3c <__ubsan_handle_nullability_return_minimal+0x40>
    7a14: d0fffff3     	adrp	x19, 0x5000
    7a18: 91088273     	add	x19, x19, #0x220
    7a1c: aa1303e0     	mov	x0, x19
    7a20: 94000ce4     	bl	0xadb0 <strlen@plt>
    7a24: aa0003e2     	mov	x2, x0
    7a28: 52800040     	mov	w0, #0x2                // =2
    7a2c: aa1303e1     	mov	x1, x19
    7a30: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7a34: d50323bf     	autiasp
    7a38: 14000ce2     	b	0xadc0 <write@plt>
    7a3c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7a40: d50323bf     	autiasp
    7a44: d65f03c0     	ret

0000000000007a48 <__ubsan_handle_nullability_return_minimal_abort>:
    7a48: d503233f     	paciasp
    7a4c: f81f0ffe     	str	x30, [sp, #-0x10]!
    7a50: d0ffffe0     	adrp	x0, 0x5000
    7a54: 91088000     	add	x0, x0, #0x220
    7a58: 97fffdc4     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7a5c: d0ffffe0     	adrp	x0, 0x5000
    7a60: 911eec00     	add	x0, x0, #0x7bb
    7a64: 97fffdd3     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007a68 <__ubsan_handle_pointer_overflow_minimal>:
    7a68: d503233f     	paciasp
    7a6c: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7a70: d50320ff     	xpaclri
    7a74: aa1e03e0     	mov	x0, x30
    7a78: 97fffd7d     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7a7c: 36000160     	tbz	w0, #0x0, 0x7aa8 <__ubsan_handle_pointer_overflow_minimal+0x40>
    7a80: d0fffff3     	adrp	x19, 0x5000
    7a84: 91252e73     	add	x19, x19, #0x94b
    7a88: aa1303e0     	mov	x0, x19
    7a8c: 94000cc9     	bl	0xadb0 <strlen@plt>
    7a90: aa0003e2     	mov	x2, x0
    7a94: 52800040     	mov	w0, #0x2                // =2
    7a98: aa1303e1     	mov	x1, x19
    7a9c: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7aa0: d50323bf     	autiasp
    7aa4: 14000cc7     	b	0xadc0 <write@plt>
    7aa8: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7aac: d50323bf     	autiasp
    7ab0: d65f03c0     	ret

0000000000007ab4 <__ubsan_handle_pointer_overflow_minimal_abort>:
    7ab4: d503233f     	paciasp
    7ab8: f81f0ffe     	str	x30, [sp, #-0x10]!
    7abc: d0ffffe0     	adrp	x0, 0x5000
    7ac0: 91252c00     	add	x0, x0, #0x94b
    7ac4: 97fffda9     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7ac8: d0ffffe0     	adrp	x0, 0x5000
    7acc: 91146400     	add	x0, x0, #0x519
    7ad0: 97fffdb8     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>

0000000000007ad4 <__ubsan_handle_cfi_check_fail_minimal>:
    7ad4: d503233f     	paciasp
    7ad8: a9bf4ffe     	stp	x30, x19, [sp, #-0x10]!
    7adc: d50320ff     	xpaclri
    7ae0: aa1e03e0     	mov	x0, x30
    7ae4: 97fffd62     	bl	0x706c <__ubsan_handle_type_mismatch_minimal+0x4c>
    7ae8: 36000160     	tbz	w0, #0x0, 0x7b14 <__ubsan_handle_cfi_check_fail_minimal+0x40>
    7aec: d0fffff3     	adrp	x19, 0x5000
    7af0: 9121ee73     	add	x19, x19, #0x87b
    7af4: aa1303e0     	mov	x0, x19
    7af8: 94000cae     	bl	0xadb0 <strlen@plt>
    7afc: aa0003e2     	mov	x2, x0
    7b00: 52800040     	mov	w0, #0x2                // =2
    7b04: aa1303e1     	mov	x1, x19
    7b08: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7b0c: d50323bf     	autiasp
    7b10: 14000cac     	b	0xadc0 <write@plt>
    7b14: a8c14ffe     	ldp	x30, x19, [sp], #0x10
    7b18: d50323bf     	autiasp
    7b1c: d65f03c0     	ret

0000000000007b20 <__ubsan_handle_cfi_check_fail_minimal_abort>:
    7b20: d503233f     	paciasp
    7b24: f81f0ffe     	str	x30, [sp, #-0x10]!
    7b28: d0ffffe0     	adrp	x0, 0x5000
    7b2c: 9121ec00     	add	x0, x0, #0x87b
    7b30: 97fffd8e     	bl	0x7168 <__ubsan_handle_type_mismatch_minimal+0x148>
    7b34: d0ffffe0     	adrp	x0, 0x5000
    7b38: 91224800     	add	x0, x0, #0x892
    7b3c: 97fffd9d     	bl	0x71b0 <__ubsan_handle_type_mismatch_minimal_abort+0x20>
    7b40: d503233f     	paciasp
    7b44: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    7b48: 910003fd     	mov	x29, sp
    7b4c: b40000e0     	cbz	x0, 0x7b68 <__ubsan_handle_cfi_check_fail_minimal_abort+0x48>
    7b50: 39400008     	ldrb	w8, [x0]
    7b54: 7100151f     	cmp	w8, #0x5
    7b58: 54000083     	b.lo	0x7b68 <__ubsan_handle_cfi_check_fail_minimal_abort+0x48>
    7b5c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    7b60: d50323bf     	autiasp
    7b64: d65f03c0     	ret
    7b68: 52800040     	mov	w0, #0x2                // =2
    7b6c: 94000c9d     	bl	0xade0 <abort@plt>

0000000000007b70 <_ZN17UIDLookupListenerC2Ei>:
    7b70: d503233f     	paciasp
    7b74: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    7b78: a9014ff4     	stp	x20, x19, [sp, #0x10]
    7b7c: 910003fd     	mov	x29, sp
    7b80: b0000028     	adrp	x8, 0xc000
    7b84: f947f108     	ldr	x8, [x8, #0xfe0]
    7b88: aa0003f4     	mov	x20, x0
    7b8c: 2a0103f3     	mov	w19, w1
    7b90: 91004108     	add	x8, x8, #0x10
    7b94: f9000008     	str	x8, [x0]
    7b98: 52800d00     	mov	w0, #0x68               // =104
    7b9c: 94000c95     	bl	0xadf0 <_Znwm@plt>
    7ba0: b0000028     	adrp	x8, 0xc000
    7ba4: 91336108     	add	x8, x8, #0xcd8
    7ba8: 6f00e400     	movi	v0.2d, #0000000000000000
    7bac: aa0003e9     	mov	x9, x0
    7bb0: 91004108     	add	x8, x8, #0x10
    7bb4: f9000008     	str	x8, [x0]
    7bb8: 52800028     	mov	w8, #0x1                // =1
    7bbc: 3c808000     	stur	q0, [x0, #0x8]
    7bc0: 3c818d20     	str	q0, [x9, #0x18]!
    7bc4: 3c828000     	stur	q0, [x0, #0x28]
    7bc8: 3c838000     	stur	q0, [x0, #0x38]
    7bcc: 3c848000     	stur	q0, [x0, #0x48]
    7bd0: 39008008     	strb	w8, [x0, #0x20]
    7bd4: 3c858000     	stur	q0, [x0, #0x58]
    7bd8: a9008289     	stp	x9, x0, [x20, #0x8]
    7bdc: b9001a93     	str	w19, [x20, #0x18]
    7be0: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    7be4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7be8: d50323bf     	autiasp
    7bec: d65f03c0     	ret
    7bf0: d503233f     	paciasp
    7bf4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    7bf8: a9014ff4     	stp	x20, x19, [sp, #0x10]
    7bfc: 910003fd     	mov	x29, sp
    7c00: f9403014     	ldr	x20, [x0, #0x60]
    7c04: b0000028     	adrp	x8, 0xc000
    7c08: 91336108     	add	x8, x8, #0xcd8
    7c0c: aa0003f3     	mov	x19, x0
    7c10: 91004108     	add	x8, x8, #0x10
    7c14: f9000008     	str	x8, [x0]
    7c18: b40001b4     	cbz	x20, 0x7c4c <_ZN17UIDLookupListenerC2Ei+0xdc>
    7c1c: 91002288     	add	x8, x20, #0x8
    7c20: c85ffd09     	ldaxr	x9, [x8]
    7c24: d100052a     	sub	x10, x9, #0x1
    7c28: c80bfd0a     	stlxr	w11, x10, [x8]
    7c2c: 35ffffab     	cbnz	w11, 0x7c20 <_ZN17UIDLookupListenerC2Ei+0xb0>
    7c30: b50000e9     	cbnz	x9, 0x7c4c <_ZN17UIDLookupListenerC2Ei+0xdc>
    7c34: f9400288     	ldr	x8, [x20]
    7c38: aa1403e0     	mov	x0, x20
    7c3c: f9400908     	ldr	x8, [x8, #0x10]
    7c40: d63f0100     	blr	x8
    7c44: aa1403e0     	mov	x0, x20
    7c48: 94000c6e     	bl	0xae00 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    7c4c: aa1303e0     	mov	x0, x19
    7c50: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    7c54: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7c58: d50323bf     	autiasp
    7c5c: 14000c6d     	b	0xae10 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    7c60: d503233f     	paciasp
    7c64: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    7c68: a9014ff4     	stp	x20, x19, [sp, #0x10]
    7c6c: 910003fd     	mov	x29, sp
    7c70: f9403014     	ldr	x20, [x0, #0x60]
    7c74: b0000028     	adrp	x8, 0xc000
    7c78: 91336108     	add	x8, x8, #0xcd8
    7c7c: aa0003f3     	mov	x19, x0
    7c80: 91004108     	add	x8, x8, #0x10
    7c84: f9000008     	str	x8, [x0]
    7c88: b40001b4     	cbz	x20, 0x7cbc <_ZN17UIDLookupListenerC2Ei+0x14c>
    7c8c: 91002288     	add	x8, x20, #0x8
    7c90: c85ffd09     	ldaxr	x9, [x8]
    7c94: d100052a     	sub	x10, x9, #0x1
    7c98: c80bfd0a     	stlxr	w11, x10, [x8]
    7c9c: 35ffffab     	cbnz	w11, 0x7c90 <_ZN17UIDLookupListenerC2Ei+0x120>
    7ca0: b50000e9     	cbnz	x9, 0x7cbc <_ZN17UIDLookupListenerC2Ei+0x14c>
    7ca4: f9400288     	ldr	x8, [x20]
    7ca8: aa1403e0     	mov	x0, x20
    7cac: f9400908     	ldr	x8, [x8, #0x10]
    7cb0: d63f0100     	blr	x8
    7cb4: aa1403e0     	mov	x0, x20
    7cb8: 94000c52     	bl	0xae00 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    7cbc: aa1303e0     	mov	x0, x19
    7cc0: 94000c54     	bl	0xae10 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    7cc4: aa1303e0     	mov	x0, x19
    7cc8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    7ccc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7cd0: d50323bf     	autiasp
    7cd4: 14000c53     	b	0xae20 <_ZdlPv@plt>
    7cd8: d503233f     	paciasp
    7cdc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    7ce0: f9000bf3     	str	x19, [sp, #0x10]
    7ce4: 910003fd     	mov	x29, sp
    7ce8: f9403013     	ldr	x19, [x0, #0x60]
    7cec: b40000f3     	cbz	x19, 0x7d08 <_ZN17UIDLookupListenerC2Ei+0x198>
    7cf0: 91002268     	add	x8, x19, #0x8
    7cf4: c85ffd09     	ldaxr	x9, [x8]
    7cf8: d100052a     	sub	x10, x9, #0x1
    7cfc: c80bfd0a     	stlxr	w11, x10, [x8]
    7d00: 35ffffab     	cbnz	w11, 0x7cf4 <_ZN17UIDLookupListenerC2Ei+0x184>
    7d04: b40000a9     	cbz	x9, 0x7d18 <_ZN17UIDLookupListenerC2Ei+0x1a8>
    7d08: f9400bf3     	ldr	x19, [sp, #0x10]
    7d0c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7d10: d50323bf     	autiasp
    7d14: d65f03c0     	ret
    7d18: f9400268     	ldr	x8, [x19]
    7d1c: aa1303e0     	mov	x0, x19
    7d20: f9400908     	ldr	x8, [x8, #0x10]
    7d24: d63f0100     	blr	x8
    7d28: aa1303e0     	mov	x0, x19
    7d2c: f9400bf3     	ldr	x19, [sp, #0x10]
    7d30: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7d34: d50323bf     	autiasp
    7d38: 14000c32     	b	0xae00 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    7d3c: d503245f     	bti	c
    7d40: 14000c38     	b	0xae20 <_ZdlPv@plt>

0000000000007d44 <_ZN17UIDLookupListenerD0Ev>:
    7d44: d503233f     	paciasp
    7d48: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    7d4c: f9000bf3     	str	x19, [sp, #0x10]
    7d50: 910003fd     	mov	x29, sp
    7d54: aa0003f3     	mov	x19, x0
    7d58: 94000c36     	bl	0xae30 <_ZN17UIDLookupListenerD2Ev@plt>
    7d5c: aa1303e0     	mov	x0, x19
    7d60: f9400bf3     	ldr	x19, [sp, #0x10]
    7d64: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7d68: d50323bf     	autiasp
    7d6c: 14000c2d     	b	0xae20 <_ZdlPv@plt>

0000000000007d70 <_ZN17UIDLookupListener5startEv>:
    7d70: d503245f     	bti	c
    7d74: aa0003e8     	mov	x8, x0
    7d78: f9400400     	ldr	x0, [x0, #0x8]
    7d7c: b4000060     	cbz	x0, 0x7d88 <_ZN17UIDLookupListener5startEv+0x18>
    7d80: b9401901     	ldr	w1, [x8, #0x18]
    7d84: 14000c2f     	b	0xae40 <_ZN17UIDLookupListener4Impl5startEi@plt>
    7d88: 52bfffe0     	mov	w0, #-0x10000           // =-65536
    7d8c: d65f03c0     	ret

0000000000007d90 <_ZN17UIDLookupListener4Impl5startEi>:
    7d90: d503233f     	paciasp
    7d94: d10143ff     	sub	sp, sp, #0x50
    7d98: a9017bfd     	stp	x29, x30, [sp, #0x10]
    7d9c: f90013f7     	str	x23, [sp, #0x20]
    7da0: a90357f6     	stp	x22, x21, [sp, #0x30]
    7da4: a9044ff4     	stp	x20, x19, [sp, #0x40]
    7da8: 910043fd     	add	x29, sp, #0x10
    7dac: d53bd057     	mrs	x23, TPIDR_EL0
    7db0: f94016e8     	ldr	x8, [x23, #0x28]
    7db4: 2a0103f4     	mov	w20, w1
    7db8: d0ffffe1     	adrp	x1, 0x5000
    7dbc: d0ffffe2     	adrp	x2, 0x5000
    7dc0: d0ffffe3     	adrp	x3, 0x5000
    7dc4: aa0003f3     	mov	x19, x0
    7dc8: 9109f821     	add	x1, x1, #0x27e
    7dcc: 910d6c42     	add	x2, x2, #0x35b
    7dd0: 912aa063     	add	x3, x3, #0xaa8
    7dd4: 52800060     	mov	w0, #0x3                // =3
    7dd8: f90007e8     	str	x8, [sp, #0x8]
    7ddc: f90003ff     	str	xzr, [sp]
    7de0: 94000c1c     	bl	0xae50 <__android_log_print@plt>
    7de4: f9400268     	ldr	x8, [x19]
    7de8: b40002c8     	cbz	x8, 0x7e40 <_ZN17UIDLookupListener4Impl5startEi+0xb0>
    7dec: d0ffffe1     	adrp	x1, 0x5000
    7df0: d0ffffe2     	adrp	x2, 0x5000
    7df4: d0ffffe3     	adrp	x3, 0x5000
    7df8: 9109f821     	add	x1, x1, #0x27e
    7dfc: 91173c42     	add	x2, x2, #0x5cf
    7e00: 912aa063     	add	x3, x3, #0xaa8
    7e04: 52800060     	mov	w0, #0x3                // =3
    7e08: 94000c12     	bl	0xae50 <__android_log_print@plt>
    7e0c: 52bffff4     	mov	w20, #-0x10000          // =-65536
    7e10: f94016e8     	ldr	x8, [x23, #0x28]
    7e14: f94007e9     	ldr	x9, [sp, #0x8]
    7e18: eb09011f     	cmp	x8, x9
    7e1c: 540010a1     	b.ne	0x8030 <_ZN17UIDLookupListener4Impl5startEi+0x2a0>
    7e20: 2a1403e0     	mov	w0, w20
    7e24: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    7e28: a94357f6     	ldp	x22, x21, [sp, #0x30]
    7e2c: f94013f7     	ldr	x23, [sp, #0x20]
    7e30: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    7e34: 910143ff     	add	sp, sp, #0x50
    7e38: d50323bf     	autiasp
    7e3c: d65f03c0     	ret
    7e40: f9402268     	ldr	x8, [x19, #0x40]
    7e44: b4000148     	cbz	x8, 0x7e6c <_ZN17UIDLookupListener4Impl5startEi+0xdc>
    7e48: d0ffffe1     	adrp	x1, 0x5000
    7e4c: d0ffffe2     	adrp	x2, 0x5000
    7e50: d0ffffe3     	adrp	x3, 0x5000
    7e54: 9109f821     	add	x1, x1, #0x27e
    7e58: 91243442     	add	x2, x2, #0x90d
    7e5c: 912aa063     	add	x3, x3, #0xaa8
    7e60: 52800060     	mov	w0, #0x3                // =3
    7e64: 94000bfb     	bl	0xae50 <__android_log_print@plt>
    7e68: 14000027     	b	0x7f04 <_ZN17UIDLookupListener4Impl5startEi+0x174>
    7e6c: 52800100     	mov	w0, #0x8                // =8
    7e70: 94000be0     	bl	0xadf0 <_Znwm@plt>
    7e74: aa0003f6     	mov	x22, x0
    7e78: f900001f     	str	xzr, [x0]
    7e7c: 52800400     	mov	w0, #0x20               // =32
    7e80: 94000bdc     	bl	0xadf0 <_Znwm@plt>
    7e84: b0000028     	adrp	x8, 0xc000
    7e88: 91346108     	add	x8, x8, #0xd18
    7e8c: 91004108     	add	x8, x8, #0x10
    7e90: a9007c08     	stp	x8, xzr, [x0]
    7e94: a901581f     	stp	xzr, x22, [x0, #0x10]
    7e98: f9402675     	ldr	x21, [x19, #0x48]
    7e9c: a9040276     	stp	x22, x0, [x19, #0x40]
    7ea0: b40001b5     	cbz	x21, 0x7ed4 <_ZN17UIDLookupListener4Impl5startEi+0x144>
    7ea4: 910022a8     	add	x8, x21, #0x8
    7ea8: c85ffd09     	ldaxr	x9, [x8]
    7eac: d100052a     	sub	x10, x9, #0x1
    7eb0: c80bfd0a     	stlxr	w11, x10, [x8]
    7eb4: 35ffffab     	cbnz	w11, 0x7ea8 <_ZN17UIDLookupListener4Impl5startEi+0x118>
    7eb8: b50000e9     	cbnz	x9, 0x7ed4 <_ZN17UIDLookupListener4Impl5startEi+0x144>
    7ebc: f94002a8     	ldr	x8, [x21]
    7ec0: aa1503e0     	mov	x0, x21
    7ec4: f9400908     	ldr	x8, [x8, #0x10]
    7ec8: d63f0100     	blr	x8
    7ecc: aa1503e0     	mov	x0, x21
    7ed0: 94000bcc     	bl	0xae00 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    7ed4: f9402268     	ldr	x8, [x19, #0x40]
    7ed8: f9400108     	ldr	x8, [x8]
    7edc: b4000148     	cbz	x8, 0x7f04 <_ZN17UIDLookupListener4Impl5startEi+0x174>
    7ee0: d0ffffe1     	adrp	x1, 0x5000
    7ee4: d0ffffe2     	adrp	x2, 0x5000
    7ee8: d0ffffe3     	adrp	x3, 0x5000
    7eec: 9109f821     	add	x1, x1, #0x27e
    7ef0: 911ab842     	add	x2, x2, #0x6ae
    7ef4: 912aa063     	add	x3, x3, #0xaa8
    7ef8: 528000c0     	mov	w0, #0x6                // =6
    7efc: 52800024     	mov	w4, #0x1                // =1
    7f00: 94000bd4     	bl	0xae50 <__android_log_print@plt>
    7f04: 52800282     	mov	w2, #0x14               // =20
    7f08: aa1303e0     	mov	x0, x19
    7f0c: 2a1403e1     	mov	w1, w20
    7f10: 2a1f03e3     	mov	w3, wzr
    7f14: 94000bd3     	bl	0xae60 <QSEECom_register_listener@plt>
    7f18: 3100041f     	cmn	w0, #0x1
    7f1c: 54000160     	b.eq	0x7f48 <_ZN17UIDLookupListener4Impl5startEi+0x1b8>
    7f20: 3100081f     	cmn	w0, #0x2
    7f24: 54000221     	b.ne	0x7f68 <_ZN17UIDLookupListener4Impl5startEi+0x1d8>
    7f28: d0ffffe1     	adrp	x1, 0x5000
    7f2c: d0ffffe2     	adrp	x2, 0x5000
    7f30: d0ffffe3     	adrp	x3, 0x5000
    7f34: 9109f821     	add	x1, x1, #0x27e
    7f38: 912ab842     	add	x2, x2, #0xaae
    7f3c: 912aa063     	add	x3, x3, #0xaa8
    7f40: 528000c0     	mov	w0, #0x6                // =6
    7f44: 17ffffb1     	b	0x7e08 <_ZN17UIDLookupListener4Impl5startEi+0x78>
    7f48: d0ffffe1     	adrp	x1, 0x5000
    7f4c: d0ffffe2     	adrp	x2, 0x5000
    7f50: 9109f821     	add	x1, x1, #0x27e
    7f54: 91278442     	add	x2, x2, #0x9e1
    7f58: 528000c0     	mov	w0, #0x6                // =6
    7f5c: 12800003     	mov	w3, #-0x1               // =-1
    7f60: 94000bbc     	bl	0xae50 <__android_log_print@plt>
    7f64: 17ffffaa     	b	0x7e0c <_ZN17UIDLookupListener4Impl5startEi+0x7c>
    7f68: d0fffff4     	adrp	x20, 0x5000
    7f6c: 9109fa94     	add	x20, x20, #0x27e
    7f70: d0ffffe2     	adrp	x2, 0x5000
    7f74: 91281c42     	add	x2, x2, #0xa07
    7f78: 52800060     	mov	w0, #0x3                // =3
    7f7c: aa1403e1     	mov	x1, x20
    7f80: 94000bb4     	bl	0xae50 <__android_log_print@plt>
    7f84: 910003e0     	mov	x0, sp
    7f88: 94000bba     	bl	0xae70 <pthread_mutexattr_init@plt>
    7f8c: 910003e0     	mov	x0, sp
    7f90: 52800021     	mov	w1, #0x1                // =1
    7f94: 52800035     	mov	w21, #0x1               // =1
    7f98: 94000bba     	bl	0xae80 <pthread_mutexattr_settype@plt>
    7f9c: 91006260     	add	x0, x19, #0x18
    7fa0: 910003e1     	mov	x1, sp
    7fa4: 94000bbb     	bl	0xae90 <pthread_mutex_init@plt>
    7fa8: 910003e0     	mov	x0, sp
    7fac: 94000bbd     	bl	0xaea0 <pthread_mutexattr_destroy@plt>
    7fb0: d0ffffe2     	adrp	x2, 0x5000
    7fb4: 9122a042     	add	x2, x2, #0x8a8
    7fb8: 52800060     	mov	w0, #0x3                // =3
    7fbc: aa1403e1     	mov	x1, x20
    7fc0: 94000ba4     	bl	0xae50 <__android_log_print@plt>
    7fc4: f0000002     	adrp	x2, 0xa000 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4b0>
    7fc8: 91004260     	add	x0, x19, #0x10
    7fcc: 91354042     	add	x2, x2, #0xd50
    7fd0: aa1f03e1     	mov	x1, xzr
    7fd4: aa1303e3     	mov	x3, x19
    7fd8: 39002275     	strb	w21, [x19, #0x8]
    7fdc: 94000bb5     	bl	0xaeb0 <pthread_create@plt>
    7fe0: 2a0003f4     	mov	w20, w0
    7fe4: 34fff160     	cbz	w0, 0x7e10 <_ZN17UIDLookupListener4Impl5startEi+0x80>
    7fe8: d0ffffe1     	adrp	x1, 0x5000
    7fec: d0ffffe2     	adrp	x2, 0x5000
    7ff0: 9109f821     	add	x1, x1, #0x27e
    7ff4: 91184442     	add	x2, x2, #0x611
    7ff8: 528000c0     	mov	w0, #0x6                // =6
    7ffc: 2a1403e3     	mov	w3, w20
    8000: 94000b94     	bl	0xae50 <__android_log_print@plt>
    8004: 39402268     	ldrb	w8, [x19, #0x8]
    8008: 340000a8     	cbz	w8, 0x801c <_ZN17UIDLookupListener4Impl5startEi+0x28c>
    800c: f9400a60     	ldr	x0, [x19, #0x10]
    8010: aa1f03e1     	mov	x1, xzr
    8014: 3900227f     	strb	wzr, [x19, #0x8]
    8018: 94000baa     	bl	0xaec0 <pthread_join@plt>
    801c: f9400260     	ldr	x0, [x19]
    8020: b4ffef80     	cbz	x0, 0x7e10 <_ZN17UIDLookupListener4Impl5startEi+0x80>
    8024: 94000bab     	bl	0xaed0 <QSEECom_unregister_listener@plt>
    8028: f900027f     	str	xzr, [x19]
    802c: 17ffff79     	b	0x7e10 <_ZN17UIDLookupListener4Impl5startEi+0x80>
    8030: 94000bac     	bl	0xaee0 <__stack_chk_fail@plt>
    8034: d503233f     	paciasp
    8038: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    803c: 910003fd     	mov	x29, sp
    8040: 94000bac     	bl	0xaef0 <_ZN17UIDLookupListener4Impl8dispatchEv@plt>

0000000000008044 <_ZN17UIDLookupListener4Impl8dispatchEv>:
    8044: d503233f     	paciasp
    8048: d101c3ff     	sub	sp, sp, #0x70
    804c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    8050: a90367fa     	stp	x26, x25, [sp, #0x30]
    8054: a9045ff8     	stp	x24, x23, [sp, #0x40]
    8058: a90557f6     	stp	x22, x21, [sp, #0x50]
    805c: a9064ff4     	stp	x20, x19, [sp, #0x60]
    8060: 910083fd     	add	x29, sp, #0x20
    8064: 39402008     	ldrb	w8, [x0, #0x8]
    8068: 340008e8     	cbz	w8, 0x8184 <_ZN17UIDLookupListener4Impl8dispatchEv+0x140>
    806c: b0fffff5     	adrp	x21, 0x5000
    8070: b0fffff6     	adrp	x22, 0x5000
    8074: b0fffff7     	adrp	x23, 0x5000
    8078: b0fffff8     	adrp	x24, 0x5000
    807c: b0fffff9     	adrp	x25, 0x5000
    8080: aa0003f3     	mov	x19, x0
    8084: 91006014     	add	x20, x0, #0x18
    8088: 9109fab5     	add	x21, x21, #0x27e
    808c: 911cc6d6     	add	x22, x22, #0x731
    8090: 91230af7     	add	x23, x23, #0x8c2
    8094: 9108ef18     	add	x24, x24, #0x23b
    8098: 910d7b39     	add	x25, x25, #0x35e
    809c: 14000013     	b	0x80e8 <_ZN17UIDLookupListener4Impl8dispatchEv+0xa4>
    80a0: d10023a1     	sub	x1, x29, #0x8
    80a4: 910003e2     	mov	x2, sp
    80a8: aa1303e0     	mov	x0, x19
    80ac: 94000b95     	bl	0xaf00 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_@plt>
    80b0: 2a0003fa     	mov	w26, w0
    80b4: aa1403e0     	mov	x0, x20
    80b8: 94000b96     	bl	0xaf10 <pthread_mutex_unlock@plt>
    80bc: 52800060     	mov	w0, #0x3                // =3
    80c0: aa1503e1     	mov	x1, x21
    80c4: aa1703e2     	mov	x2, x23
    80c8: 94000b62     	bl	0xae50 <__android_log_print@plt>
    80cc: 52800060     	mov	w0, #0x3                // =3
    80d0: aa1503e1     	mov	x1, x21
    80d4: aa1803e2     	mov	x2, x24
    80d8: 2a1a03e3     	mov	w3, w26
    80dc: 94000b5d     	bl	0xae50 <__android_log_print@plt>
    80e0: 39402268     	ldrb	w8, [x19, #0x8]
    80e4: 34000508     	cbz	w8, 0x8184 <_ZN17UIDLookupListener4Impl8dispatchEv+0x140>
    80e8: f81f83bf     	stur	xzr, [x29, #-0x8]
    80ec: a9007fff     	stp	xzr, xzr, [sp]
    80f0: b90013ff     	str	wzr, [sp, #0x10]
    80f4: f9400260     	ldr	x0, [x19]
    80f8: d10023a1     	sub	x1, x29, #0x8
    80fc: 52800102     	mov	w2, #0x8                // =8
    8100: 94000b88     	bl	0xaf20 <QSEECom_receive_req@plt>
    8104: 340001a0     	cbz	w0, 0x8138 <_ZN17UIDLookupListener4Impl8dispatchEv+0xf4>
    8108: 2a0003fa     	mov	w26, w0
    810c: 94000b89     	bl	0xaf30 <__errno@plt>
    8110: b9400008     	ldr	w8, [x0]
    8114: 7100111f     	cmp	w8, #0x4
    8118: 54000281     	b.ne	0x8168 <_ZN17UIDLookupListener4Impl8dispatchEv+0x124>
    811c: 52800060     	mov	w0, #0x3                // =3
    8120: aa1503e1     	mov	x1, x21
    8124: aa1903e2     	mov	x2, x25
    8128: 94000b4a     	bl	0xae50 <__android_log_print@plt>
    812c: 39402268     	ldrb	w8, [x19, #0x8]
    8130: 35fffdc8     	cbnz	w8, 0x80e8 <_ZN17UIDLookupListener4Impl8dispatchEv+0xa4>
    8134: 14000014     	b	0x8184 <_ZN17UIDLookupListener4Impl8dispatchEv+0x140>
    8138: b85f83ba     	ldur	w26, [x29, #-0x8]
    813c: 52800060     	mov	w0, #0x3                // =3
    8140: aa1503e1     	mov	x1, x21
    8144: aa1603e2     	mov	x2, x22
    8148: 2a1a03e3     	mov	w3, w26
    814c: 94000b41     	bl	0xae50 <__android_log_print@plt>
    8150: aa1403e0     	mov	x0, x20
    8154: 94000b7b     	bl	0xaf40 <pthread_mutex_lock@plt>
    8158: 7140075f     	cmp	w26, #0x1, lsl #12      // =0x1000
    815c: 54fffa20     	b.eq	0x80a0 <_ZN17UIDLookupListener4Impl8dispatchEv+0x5c>
    8160: 129ffeba     	mov	w26, #-0xfff6           // =-65526
    8164: 17ffffd4     	b	0x80b4 <_ZN17UIDLookupListener4Impl8dispatchEv+0x70>
    8168: b0ffffe1     	adrp	x1, 0x5000
    816c: b0ffffe2     	adrp	x2, 0x5000
    8170: 9109f821     	add	x1, x1, #0x27e
    8174: 91205042     	add	x2, x2, #0x814
    8178: 528000c0     	mov	w0, #0x6                // =6
    817c: 2a1a03e3     	mov	w3, w26
    8180: 94000b34     	bl	0xae50 <__android_log_print@plt>
    8184: b0ffffe1     	adrp	x1, 0x5000
    8188: b0ffffe2     	adrp	x2, 0x5000
    818c: 9109f821     	add	x1, x1, #0x27e
    8190: 911f5442     	add	x2, x2, #0x7d5
    8194: 52800060     	mov	w0, #0x3                // =3
    8198: 94000b2e     	bl	0xae50 <__android_log_print@plt>
    819c: aa1f03e0     	mov	x0, xzr
    81a0: 94000b6c     	bl	0xaf50 <pthread_exit@plt>

00000000000081a4 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_>:
    81a4: d503233f     	paciasp
    81a8: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    81ac: a9016ffc     	stp	x28, x27, [sp, #0x10]
    81b0: a90267fa     	stp	x26, x25, [sp, #0x20]
    81b4: a9035ff8     	stp	x24, x23, [sp, #0x30]
    81b8: a90457f6     	stp	x22, x21, [sp, #0x40]
    81bc: a9054ff4     	stp	x20, x19, [sp, #0x50]
    81c0: 910003fd     	mov	x29, sp
    81c4: d10a43ff     	sub	sp, sp, #0x290
    81c8: d53bd057     	mrs	x23, TPIDR_EL0
    81cc: f94016e8     	ldr	x8, [x23, #0x28]
    81d0: 910283e9     	add	x9, sp, #0xa0
    81d4: d10303b8     	sub	x24, x29, #0xc0
    81d8: 6f00e400     	movi	v0.2d, #0000000000000000
    81dc: 91046529     	add	x9, x9, #0x119
    81e0: f81e83a8     	stur	x8, [x29, #-0x18]
    81e4: f801d31f     	stur	xzr, [x24, #0x1d]
    81e8: ad3a03a0     	stp	q0, q0, [x29, #-0xc0]
    81ec: 3d800120     	str	q0, [x9]
    81f0: ad0d03e0     	stp	q0, q0, [sp, #0x1a0]
    81f4: ad0c03e0     	stp	q0, q0, [sp, #0x180]
    81f8: ad0b03e0     	stp	q0, q0, [sp, #0x160]
    81fc: ad0a03e0     	stp	q0, q0, [sp, #0x140]
    8200: ad0903e0     	stp	q0, q0, [sp, #0x120]
    8204: ad0803e0     	stp	q0, q0, [sp, #0x100]
    8208: ad0703e0     	stp	q0, q0, [sp, #0xe0]
    820c: ad0603e0     	stp	q0, q0, [sp, #0xc0]
    8210: ad0503e0     	stp	q0, q0, [sp, #0xa0]
    8214: b9400436     	ldr	w22, [x1, #0x4]
    8218: aa0203f3     	mov	x19, x2
    821c: aa0103f5     	mov	x21, x1
    8220: aa0003f4     	mov	x20, x0
    8224: 53047ec8     	lsr	w8, w22, #4
    8228: 7109c11f     	cmp	w8, #0x270
    822c: a9097fff     	stp	xzr, xzr, [sp, #0x90]
    8230: 540005a8     	b.hi	0x82e4 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x140>
    8234: b0ffffe3     	adrp	x3, 0x5000
    8238: 91070063     	add	x3, x3, #0x1c0
    823c: 9101e3e0     	add	x0, sp, #0x78
    8240: 52800161     	mov	w1, #0xb                // =11
    8244: 52800162     	mov	w2, #0xb                // =11
    8248: 2a1603e4     	mov	w4, w22
    824c: b807f3ff     	stur	wzr, [sp, #0x7f]
    8250: f9003fff     	str	xzr, [sp, #0x78]
    8254: 9400014c     	bl	0x8784 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5e0>
    8258: 93407c16     	sxtw	x22, w0
    825c: 6f00e400     	movi	v0.2d, #0000000000000000
    8260: d10203a0     	sub	x0, x29, #0x80
    8264: ad3e03a0     	stp	q0, q0, [x29, #-0x40]
    8268: ad3d03a0     	stp	q0, q0, [x29, #-0x60]
    826c: ad3c03a0     	stp	q0, q0, [x29, #-0x80]
    8270: a936ffbf     	stp	xzr, xzr, [x29, #-0x98]
    8274: b81783bf     	stur	wzr, [x29, #-0x88]
    8278: 94000b3a     	bl	0xaf60 <SHA1_Init@plt>
    827c: b0ffffe1     	adrp	x1, 0x5000
    8280: 912b5021     	add	x1, x1, #0xad4
    8284: d10203a0     	sub	x0, x29, #0x80
    8288: 52800202     	mov	w2, #0x10               // =16
    828c: 94000b39     	bl	0xaf70 <SHA1_Update@plt>
    8290: d10203a0     	sub	x0, x29, #0x80
    8294: 9101e3e1     	add	x1, sp, #0x78
    8298: aa1603e2     	mov	x2, x22
    829c: 94000b35     	bl	0xaf70 <SHA1_Update@plt>
    82a0: d10263a0     	sub	x0, x29, #0x98
    82a4: d10203a1     	sub	x1, x29, #0x80
    82a8: 94000b36     	bl	0xaf80 <SHA1_Final@plt>
    82ac: 3cc28300     	ldur	q0, [x24, #0x28]
    82b0: 52800a0a     	mov	w10, #0x50              // =80
    82b4: 5280100b     	mov	w11, #0x80              // =128
    82b8: 2a1f03f9     	mov	w25, wzr
    82bc: 3d8027e0     	str	q0, [sp, #0x90]
    82c0: 39425be8     	ldrb	w8, [sp, #0x96]
    82c4: 394263e9     	ldrb	w9, [sp, #0x98]
    82c8: 33000d0a     	bfxil	w10, w8, #0, #4
    82cc: 3300112b     	bfxil	w11, w9, #0, #5
    82d0: 39025bea     	strb	w10, [sp, #0x96]
    82d4: 390263eb     	strb	w11, [sp, #0x98]
    82d8: 3dc027e0     	ldr	q0, [sp, #0x90]
    82dc: 3c804260     	stur	q0, [x19, #0x4]
    82e0: 1400006a     	b	0x8488 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x2e4>
    82e4: 53057ec8     	lsr	w8, w22, #5
    82e8: 7109c11f     	cmp	w8, #0x270
    82ec: 54000768     	b.hi	0x83d8 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x234>
    82f0: a907ffff     	stp	xzr, xzr, [sp, #0x78]
    82f4: f90047ff     	str	xzr, [sp, #0x88]
    82f8: a9067fff     	stp	xzr, xzr, [sp, #0x60]
    82fc: f9003bff     	str	xzr, [sp, #0x70]
    8300: 390173ff     	strb	wzr, [sp, #0x5c]
    8304: f9402288     	ldr	x8, [x20, #0x40]
    8308: f9400100     	ldr	x0, [x8]
    830c: b40007c0     	cbz	x0, 0x8404 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x260>
    8310: f9400008     	ldr	x8, [x0]
    8314: 90000029     	adrp	x9, 0xc000
    8318: 91048129     	add	x9, x9, #0x120
    831c: cb090109     	sub	x9, x8, x9
    8320: d1006129     	sub	x9, x9, #0x18
    8324: 93c91529     	ror	x9, x9, #0x5
    8328: f101253f     	cmp	x9, #0x49
    832c: 540020e8     	b.hi	0x8748 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5a4>
    8330: b0ffffea     	adrp	x10, 0x5000
    8334: 912bc14a     	add	x10, x10, #0xaf0
    8338: 38696949     	ldrb	w9, [x10, x9]
    833c: 36382069     	tbz	w9, #0x7, 0x8748 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5a4>
    8340: f9401109     	ldr	x9, [x8, #0x20]
    8344: d10203a8     	sub	x8, x29, #0x80
    8348: 9101e3e2     	add	x2, sp, #0x78
    834c: 910183e3     	add	x3, sp, #0x60
    8350: 910173e4     	add	x4, sp, #0x5c
    8354: 2a1603e1     	mov	w1, w22
    8358: d10203b8     	sub	x24, x29, #0x80
    835c: d63f0120     	blr	x9
    8360: b85803b9     	ldur	w25, [x29, #-0x80]
    8364: 91002300     	add	x0, x24, #0x8
    8368: 94000b0a     	bl	0xaf90 <_ZN7android7String8D1Ev@plt>
    836c: 350004d9     	cbnz	w25, 0x8404 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x260>
    8370: 394173e8     	ldrb	w8, [sp, #0x5c]
    8374: 34000488     	cbz	w8, 0x8404 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x260>
    8378: a94623f9     	ldp	x25, x8, [sp, #0x60]
    837c: cb190104     	sub	x4, x8, x25
    8380: f100509f     	cmp	x4, #0x14
    8384: 54000fe1     	b.ne	0x8580 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x3dc>
    8388: a947a3f6     	ldp	x22, x8, [sp, #0x78]
    838c: a9047fff     	stp	xzr, xzr, [sp, #0x40]
    8390: f9002bff     	str	xzr, [sp, #0x50]
    8394: eb0802df     	cmp	x22, x8
    8398: 54001040     	b.eq	0x85a0 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x3fc>
    839c: d10203a0     	sub	x0, x29, #0x80
    83a0: aa1603e1     	mov	x1, x22
    83a4: 94000aff     	bl	0xafa0 <_ZN7android7String8C1ERKNS_8String16E@plt>
    83a8: f85803a1     	ldur	x1, [x29, #-0x80]
    83ac: 910103e0     	add	x0, sp, #0x40
    83b0: 94000b00     	bl	0xafb0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKc@plt>
    83b4: d10203a0     	sub	x0, x29, #0x80
    83b8: 94000af6     	bl	0xaf90 <_ZN7android7String8D1Ev@plt>
    83bc: f94043e8     	ldr	x8, [sp, #0x80]
    83c0: 910022d6     	add	x22, x22, #0x8
    83c4: eb0802df     	cmp	x22, x8
    83c8: 54fffea1     	b.ne	0x839c <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x1f8>
    83cc: 394103e8     	ldrb	w8, [sp, #0x40]
    83d0: f94027e9     	ldr	x9, [sp, #0x48]
    83d4: 14000075     	b	0x85a8 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x404>
    83d8: b0ffffe1     	adrp	x1, 0x5000
    83dc: b0ffffe2     	adrp	x2, 0x5000
    83e0: b0ffffe3     	adrp	x3, 0x5000
    83e4: 9109f821     	add	x1, x1, #0x27e
    83e8: 911b8842     	add	x2, x2, #0x6e2
    83ec: 910a4063     	add	x3, x3, #0x290
    83f0: 528000c0     	mov	w0, #0x6                // =6
    83f4: 2a1603e4     	mov	w4, w22
    83f8: 94000a96     	bl	0xae50 <__android_log_print@plt>
    83fc: 129fff39     	mov	w25, #-0xfffa           // =-65530
    8400: 14000022     	b	0x8488 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x2e4>
    8404: b0ffffe1     	adrp	x1, 0x5000
    8408: b0ffffe2     	adrp	x2, 0x5000
    840c: b0ffffe3     	adrp	x3, 0x5000
    8410: 9109f821     	add	x1, x1, #0x27e
    8414: 910e5842     	add	x2, x2, #0x396
    8418: 910a4063     	add	x3, x3, #0x290
    841c: 528000c0     	mov	w0, #0x6                // =6
    8420: 2a1603e4     	mov	w4, w22
    8424: 94000a8b     	bl	0xae50 <__android_log_print@plt>
    8428: 52bffff9     	mov	w25, #-0x10000          // =-65536
    842c: f94033e0     	ldr	x0, [sp, #0x60]
    8430: b4000060     	cbz	x0, 0x843c <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x298>
    8434: f90037e0     	str	x0, [sp, #0x68]
    8438: 94000a7a     	bl	0xae20 <_ZdlPv@plt>
    843c: f9403ff8     	ldr	x24, [sp, #0x78]
    8440: b4000258     	cbz	x24, 0x8488 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x2e4>
    8444: f94043f6     	ldr	x22, [sp, #0x80]
    8448: aa1803e0     	mov	x0, x24
    844c: eb1802df     	cmp	x22, x24
    8450: 540000e0     	b.eq	0x846c <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x2c8>
    8454: d10022d6     	sub	x22, x22, #0x8
    8458: aa1603e0     	mov	x0, x22
    845c: 94000ad9     	bl	0xafc0 <_ZN7android8String16D1Ev@plt>
    8460: eb16031f     	cmp	x24, x22
    8464: 54ffff81     	b.ne	0x8454 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x2b0>
    8468: f9403fe0     	ldr	x0, [sp, #0x78]
    846c: f94047e8     	ldr	x8, [sp, #0x88]
    8470: f90043f8     	str	x24, [sp, #0x80]
    8474: cb000108     	sub	x8, x8, x0
    8478: 9343fd08     	asr	x8, x8, #3
    847c: d37dfd08     	lsr	x8, x8, #61
    8480: b50017a8     	cbnz	x8, 0x8774 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5d0>
    8484: 94000a67     	bl	0xae20 <_ZdlPv@plt>
    8488: b9400664     	ldr	w4, [x19, #0x4]
    848c: 79401265     	ldrh	w5, [x19, #0x8]
    8490: 79401666     	ldrh	w6, [x19, #0xa]
    8494: 39403267     	ldrb	w7, [x19, #0xc]
    8498: 39403668     	ldrb	w8, [x19, #0xd]
    849c: 39403a69     	ldrb	w9, [x19, #0xe]
    84a0: 39403e6a     	ldrb	w10, [x19, #0xf]
    84a4: 3940426b     	ldrb	w11, [x19, #0x10]
    84a8: 3940466c     	ldrb	w12, [x19, #0x11]
    84ac: 39404a6d     	ldrb	w13, [x19, #0x12]
    84b0: 39404e6e     	ldrb	w14, [x19, #0x13]
    84b4: b0ffffe3     	adrp	x3, 0x5000
    84b8: 9128c063     	add	x3, x3, #0xa30
    84bc: d10303a0     	sub	x0, x29, #0xc0
    84c0: 528004a1     	mov	w1, #0x25               // =37
    84c4: 528004a2     	mov	w2, #0x25               // =37
    84c8: b90033ee     	str	w14, [sp, #0x30]
    84cc: b9002bed     	str	w13, [sp, #0x28]
    84d0: b90023ec     	str	w12, [sp, #0x20]
    84d4: b9001beb     	str	w11, [sp, #0x18]
    84d8: b90013ea     	str	w10, [sp, #0x10]
    84dc: b9000be9     	str	w9, [sp, #0x8]
    84e0: b90003e8     	str	w8, [sp]
    84e4: 940000a8     	bl	0x8784 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5e0>
    84e8: b94006a4     	ldr	w4, [x21, #0x4]
    84ec: b0ffffe1     	adrp	x1, 0x5000
    84f0: b0ffffe2     	adrp	x2, 0x5000
    84f4: b0ffffe3     	adrp	x3, 0x5000
    84f8: 9109f821     	add	x1, x1, #0x27e
    84fc: 9110c442     	add	x2, x2, #0x431
    8500: 910a4063     	add	x3, x3, #0x290
    8504: d10303a5     	sub	x5, x29, #0xc0
    8508: 52800060     	mov	w0, #0x3                // =3
    850c: 94000a51     	bl	0xae50 <__android_log_print@plt>
    8510: b9000279     	str	w25, [x19]
    8514: f9400280     	ldr	x0, [x20]
    8518: 52800282     	mov	w2, #0x14               // =20
    851c: aa1303e1     	mov	x1, x19
    8520: 94000aac     	bl	0xafd0 <QSEECom_send_resp@plt>
    8524: 2a0003f3     	mov	w19, w0
    8528: 34000100     	cbz	w0, 0x8548 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x3a4>
    852c: b0ffffe1     	adrp	x1, 0x5000
    8530: b0ffffe2     	adrp	x2, 0x5000
    8534: 9109f821     	add	x1, x1, #0x27e
    8538: 9126d042     	add	x2, x2, #0x9b4
    853c: 528000c0     	mov	w0, #0x6                // =6
    8540: 2a1303e3     	mov	w3, w19
    8544: 94000a43     	bl	0xae50 <__android_log_print@plt>
    8548: f94016e8     	ldr	x8, [x23, #0x28]
    854c: f85e83a9     	ldur	x9, [x29, #-0x18]
    8550: eb09011f     	cmp	x8, x9
    8554: 54001161     	b.ne	0x8780 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5dc>
    8558: 2a1303e0     	mov	w0, w19
    855c: 910a43ff     	add	sp, sp, #0x290
    8560: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    8564: a94457f6     	ldp	x22, x21, [sp, #0x40]
    8568: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    856c: a94267fa     	ldp	x26, x25, [sp, #0x20]
    8570: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    8574: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    8578: d50323bf     	autiasp
    857c: d65f03c0     	ret
    8580: b0ffffe1     	adrp	x1, 0x5000
    8584: b0ffffe2     	adrp	x2, 0x5000
    8588: b0ffffe3     	adrp	x3, 0x5000
    858c: 9109f821     	add	x1, x1, #0x27e
    8590: 9120f042     	add	x2, x2, #0x83c
    8594: 910a4063     	add	x3, x3, #0x290
    8598: 528000c0     	mov	w0, #0x6                // =6
    859c: 17ffffa2     	b	0x8424 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x280>
    85a0: aa1f03e9     	mov	x9, xzr
    85a4: 2a1f03e8     	mov	w8, wzr
    85a8: 53017d0a     	lsr	w10, w8, #1
    85ac: 7200010b     	ands	w11, w8, #0x1
    85b0: 9a890144     	csel	x4, x10, x9, eq
    85b4: f103fd3f     	cmp	x9, #0xff
    85b8: 1a9f97e9     	cset	w9, hi
    85bc: 0a090169     	and	w9, w11, w9
    85c0: 370001e9     	tbnz	w9, #0x0, 0x85fc <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x458>
    85c4: b40001c4     	cbz	x4, 0x85fc <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x458>
    85c8: f9402be9     	ldr	x9, [sp, #0x50]
    85cc: 910103ea     	add	x10, sp, #0x40
    85d0: b240014a     	orr	x10, x10, #0x1
    85d4: 7200011f     	tst	w8, #0x1
    85d8: 9a890141     	csel	x1, x10, x9, eq
    85dc: 910283e0     	add	x0, sp, #0xa0
    85e0: 52802523     	mov	w3, #0x129              // =297
    85e4: aa0403e2     	mov	x2, x4
    85e8: 94000a7e     	bl	0xafe0 <__memcpy_chk@plt>
    85ec: 394103e8     	ldrb	w8, [sp, #0x40]
    85f0: 370001a8     	tbnz	w8, #0x0, 0x8624 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x480>
    85f4: d341fd08     	lsr	x8, x8, #1
    85f8: 1400000e     	b	0x8630 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x48c>
    85fc: b0ffffe1     	adrp	x1, 0x5000
    8600: b0ffffe2     	adrp	x2, 0x5000
    8604: b0ffffe3     	adrp	x3, 0x5000
    8608: 9109f821     	add	x1, x1, #0x27e
    860c: 91199442     	add	x2, x2, #0x665
    8610: 910a4063     	add	x3, x3, #0x290
    8614: 528000c0     	mov	w0, #0x6                // =6
    8618: 94000a0e     	bl	0xae50 <__android_log_print@plt>
    861c: 52bffff9     	mov	w25, #-0x10000          // =-65536
    8620: 14000043     	b	0x872c <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x588>
    8624: f94027e8     	ldr	x8, [sp, #0x48]
    8628: f104a91f     	cmp	x8, #0x12a
    862c: 54000a62     	b.hs	0x8778 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5d4>
    8630: 910283e9     	add	x9, sp, #0xa0
    8634: b0fffff6     	adrp	x22, 0x5000
    8638: aa1f03fb     	mov	x27, xzr
    863c: 2a1f03fa     	mov	w26, wzr
    8640: 5280053c     	mov	w28, #0x29              // =41
    8644: 8b080138     	add	x24, x9, x8
    8648: 91118ad6     	add	x22, x22, #0x462
    864c: 6b1a0388     	subs	w8, w28, w26
    8650: 540007a6     	b.vs	0x8744 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5a0>
    8654: 387b6b24     	ldrb	w4, [x25, x27]
    8658: 8b3ac300     	add	x0, x24, w26, sxtw
    865c: 93407d02     	sxtw	x2, w8
    8660: 92800001     	mov	x1, #-0x1               // =-1
    8664: aa1603e3     	mov	x3, x22
    8668: 94000047     	bl	0x8784 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5e0>
    866c: 2b00035a     	adds	w26, w26, w0
    8670: 54000686     	b.vs	0x8740 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x59c>
    8674: 71009f5f     	cmp	w26, #0x27
    8678: 5400008c     	b.gt	0x8688 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x4e4>
    867c: f1004f7f     	cmp	x27, #0x13
    8680: 9100077b     	add	x27, x27, #0x1
    8684: 54fffe43     	b.lo	0x864c <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x4a8>
    8688: 394103e8     	ldrb	w8, [sp, #0x40]
    868c: f94027e9     	ldr	x9, [sp, #0x48]
    8690: d341fd0a     	lsr	x10, x8, #1
    8694: 7200011f     	tst	w8, #0x1
    8698: 9a890148     	csel	x8, x10, x9, eq
    869c: ab3ac116     	adds	x22, x8, w26, sxtw
    86a0: 54000502     	b.hs	0x8740 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x59c>
    86a4: 6f00e400     	movi	v0.2d, #0000000000000000
    86a8: d10203a0     	sub	x0, x29, #0x80
    86ac: a936ffbf     	stp	xzr, xzr, [x29, #-0x98]
    86b0: ad3e03a0     	stp	q0, q0, [x29, #-0x40]
    86b4: ad3d03a0     	stp	q0, q0, [x29, #-0x60]
    86b8: ad3c03a0     	stp	q0, q0, [x29, #-0x80]
    86bc: b81783bf     	stur	wzr, [x29, #-0x88]
    86c0: 94000a28     	bl	0xaf60 <SHA1_Init@plt>
    86c4: b0ffffe1     	adrp	x1, 0x5000
    86c8: 912b5021     	add	x1, x1, #0xad4
    86cc: d10203a0     	sub	x0, x29, #0x80
    86d0: 52800202     	mov	w2, #0x10               // =16
    86d4: 94000a27     	bl	0xaf70 <SHA1_Update@plt>
    86d8: d10203a0     	sub	x0, x29, #0x80
    86dc: 910283e1     	add	x1, sp, #0xa0
    86e0: aa1603e2     	mov	x2, x22
    86e4: 94000a23     	bl	0xaf70 <SHA1_Update@plt>
    86e8: d10263a0     	sub	x0, x29, #0x98
    86ec: d10203a1     	sub	x1, x29, #0x80
    86f0: 94000a24     	bl	0xaf80 <SHA1_Final@plt>
    86f4: d10303a8     	sub	x8, x29, #0xc0
    86f8: 3cc28100     	ldur	q0, [x8, #0x28]
    86fc: 52800a0a     	mov	w10, #0x50              // =80
    8700: 5280100b     	mov	w11, #0x80              // =128
    8704: 2a1f03f9     	mov	w25, wzr
    8708: 3d8027e0     	str	q0, [sp, #0x90]
    870c: 39425be8     	ldrb	w8, [sp, #0x96]
    8710: 394263e9     	ldrb	w9, [sp, #0x98]
    8714: 33000d0a     	bfxil	w10, w8, #0, #4
    8718: 3300112b     	bfxil	w11, w9, #0, #5
    871c: 39025bea     	strb	w10, [sp, #0x96]
    8720: 390263eb     	strb	w11, [sp, #0x98]
    8724: 3dc027e0     	ldr	q0, [sp, #0x90]
    8728: 3c804260     	stur	q0, [x19, #0x4]
    872c: 394103e8     	ldrb	w8, [sp, #0x40]
    8730: 3607e7e8     	tbz	w8, #0x0, 0x842c <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x288>
    8734: f9402be0     	ldr	x0, [sp, #0x50]
    8738: 940009ba     	bl	0xae20 <_ZdlPv@plt>
    873c: 17ffff3c     	b	0x842c <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x288>
    8740: 94000a2c     	bl	0xaff0 <__ubsan_handle_add_overflow_minimal_abort@plt>
    8744: 94000a2f     	bl	0xb000 <__ubsan_handle_sub_overflow_minimal_abort@plt>
    8748: aa0003f8     	mov	x24, x0
    874c: d28cdf20     	mov	x0, #0x66f9             // =26361
    8750: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    8754: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    8758: f2ee8020     	movk	x0, #0x7401, lsl #48
    875c: aa0803e1     	mov	x1, x8
    8760: f9001fe8     	str	x8, [sp, #0x38]
    8764: 94000a2b     	bl	0xb010 <__cfi_slowpath@plt>
    8768: f9401fe8     	ldr	x8, [sp, #0x38]
    876c: aa1803e0     	mov	x0, x24
    8770: 17fffef4     	b	0x8340 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x19c>
    8774: 94000a2b     	bl	0xb020 <__ubsan_handle_mul_overflow_minimal_abort@plt>
    8778: 52800240     	mov	w0, #0x12               // =18
    877c: 94000999     	bl	0xade0 <abort@plt>
    8780: 940009d8     	bl	0xaee0 <__stack_chk_fail@plt>
    8784: d503233f     	paciasp
    8788: d10443ff     	sub	sp, sp, #0x110
    878c: a90f7bfd     	stp	x29, x30, [sp, #0xf0]
    8790: a9104ffc     	stp	x28, x19, [sp, #0x100]
    8794: 9103c3fd     	add	x29, sp, #0xf0
    8798: a93917a4     	stp	x4, x5, [x29, #-0x70]
    879c: a93a1fa6     	stp	x6, x7, [x29, #-0x60]
    87a0: ad0007e0     	stp	q0, q1, [sp]
    87a4: ad010fe2     	stp	q2, q3, [sp, #0x20]
    87a8: ad0217e4     	stp	q4, q5, [sp, #0x40]
    87ac: ad031fe6     	stp	q6, q7, [sp, #0x60]
    87b0: d53bd053     	mrs	x19, TPIDR_EL0
    87b4: f9401669     	ldr	x9, [x19, #0x28]
    87b8: d101c3ab     	sub	x11, x29, #0x70
    87bc: 910003ec     	mov	x12, sp
    87c0: 6f00e400     	movi	v0.2d, #0000000000000000
    87c4: f81f83a9     	stur	x9, [x29, #-0x8]
    87c8: 928003e9     	mov	x9, #-0x20              // =-32
    87cc: 910083aa     	add	x10, x29, #0x20
    87d0: f2dff009     	movk	x9, #0xff80, lsl #32
    87d4: 9100816b     	add	x11, x11, #0x20
    87d8: 9102018c     	add	x12, x12, #0x80
    87dc: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    87e0: a93d2faa     	stp	x10, x11, [x29, #-0x30]
    87e4: a93e27ac     	stp	x12, x9, [x29, #-0x20]
    87e8: ad7e87a0     	ldp	q0, q1, [x29, #-0x30]
    87ec: aa0303e8     	mov	x8, x3
    87f0: aa0103e3     	mov	x3, x1
    87f4: d10143a5     	sub	x5, x29, #0x50
    87f8: aa0203e1     	mov	x1, x2
    87fc: 2a1f03e2     	mov	w2, wzr
    8800: aa0803e4     	mov	x4, x8
    8804: ad3d87a0     	stp	q0, q1, [x29, #-0x50]
    8808: 94000a0a     	bl	0xb030 <__vsnprintf_chk@plt>
    880c: f9401668     	ldr	x8, [x19, #0x28]
    8810: f85f83a9     	ldur	x9, [x29, #-0x8]
    8814: eb09011f     	cmp	x8, x9
    8818: 540000c1     	b.ne	0x8830 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x68c>
    881c: a9504ffc     	ldp	x28, x19, [sp, #0x100]
    8820: a94f7bfd     	ldp	x29, x30, [sp, #0xf0]
    8824: 910443ff     	add	sp, sp, #0x110
    8828: d50323bf     	autiasp
    882c: d65f03c0     	ret
    8830: 940009ac     	bl	0xaee0 <__stack_chk_fail@plt>
    8834: d503233f     	paciasp
    8838: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    883c: f9000bf3     	str	x19, [sp, #0x10]
    8840: 910003fd     	mov	x29, sp
    8844: aa0003f3     	mov	x19, x0
    8848: 94000972     	bl	0xae10 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    884c: aa1303e0     	mov	x0, x19
    8850: f9400bf3     	ldr	x19, [sp, #0x10]
    8854: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8858: d50323bf     	autiasp
    885c: 14000971     	b	0xae20 <_ZdlPv@plt>
    8860: d503233f     	paciasp
    8864: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8868: f9000bf3     	str	x19, [sp, #0x10]
    886c: 910003fd     	mov	x29, sp
    8870: f9400c13     	ldr	x19, [x0, #0x18]
    8874: b4000333     	cbz	x19, 0x88d8 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x734>
    8878: f9400268     	ldr	x8, [x19]
    887c: b4000248     	cbz	x8, 0x88c4 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x720>
    8880: f9400109     	ldr	x9, [x8]
    8884: f85e8129     	ldur	x9, [x9, #-0x18]
    8888: 8b090100     	add	x0, x8, x9
    888c: f9400001     	ldr	x1, [x0]
    8890: 90000028     	adrp	x8, 0xc000
    8894: 91048108     	add	x8, x8, #0x120
    8898: cb080028     	sub	x8, x1, x8
    889c: d101e108     	sub	x8, x8, #0x78
    88a0: 93c80d08     	ror	x8, x8, #0x3
    88a4: f105891f     	cmp	x8, #0x162
    88a8: 54000208     	b.hi	0x88e8 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x744>
    88ac: b0ffffe9     	adrp	x9, 0x5000
    88b0: 912bc129     	add	x9, x9, #0xaf0
    88b4: 38686928     	ldrb	w8, [x9, x8]
    88b8: 36000188     	tbz	w8, #0x0, 0x88e8 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x744>
    88bc: aa1303e1     	mov	x1, x19
    88c0: 940009e0     	bl	0xb040 <_ZNK7android7RefBase9decStrongEPKv@plt>
    88c4: aa1303e0     	mov	x0, x19
    88c8: f9400bf3     	ldr	x19, [sp, #0x10]
    88cc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    88d0: d50323bf     	autiasp
    88d4: 14000953     	b	0xae20 <_ZdlPv@plt>
    88d8: f9400bf3     	ldr	x19, [sp, #0x10]
    88dc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    88e0: d50323bf     	autiasp
    88e4: d65f03c0     	ret
    88e8: f9000fa0     	str	x0, [x29, #0x18]
    88ec: d29ef500     	mov	x0, #0xf7a8             // =63400
    88f0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    88f4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    88f8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    88fc: 940009c5     	bl	0xb010 <__cfi_slowpath@plt>
    8900: f9400fa0     	ldr	x0, [x29, #0x18]
    8904: 17ffffee     	b	0x88bc <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x718>

0000000000008908 <_ZN17UIDLookupListenerD2Ev>:
    8908: d503233f     	paciasp
    890c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8910: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8914: 910003fd     	mov	x29, sp
    8918: 90000028     	adrp	x8, 0xc000
    891c: aa0003f3     	mov	x19, x0
    8920: f9400400     	ldr	x0, [x0, #0x8]
    8924: f947f108     	ldr	x8, [x8, #0xfe0]
    8928: 91004108     	add	x8, x8, #0x10
    892c: f9000268     	str	x8, [x19]
    8930: b4000180     	cbz	x0, 0x8960 <_ZN17UIDLookupListenerD2Ev+0x58>
    8934: 940009c7     	bl	0xb050 <_ZN17UIDLookupListener4Impl4stopEv@plt>
    8938: 34000140     	cbz	w0, 0x8960 <_ZN17UIDLookupListenerD2Ev+0x58>
    893c: b0ffffe1     	adrp	x1, 0x5000
    8940: b0ffffe2     	adrp	x2, 0x5000
    8944: b0ffffe3     	adrp	x3, 0x5000
    8948: 2a0003e4     	mov	w4, w0
    894c: 9109f821     	add	x1, x1, #0x27e
    8950: 910a8842     	add	x2, x2, #0x2a2
    8954: 910b4063     	add	x3, x3, #0x2d0
    8958: 528000c0     	mov	w0, #0x6                // =6
    895c: 9400093d     	bl	0xae50 <__android_log_print@plt>
    8960: f9400a74     	ldr	x20, [x19, #0x10]
    8964: a900fe7f     	stp	xzr, xzr, [x19, #0x8]
    8968: b4000314     	cbz	x20, 0x89c8 <_ZN17UIDLookupListenerD2Ev+0xc0>
    896c: 91002288     	add	x8, x20, #0x8
    8970: c85ffd09     	ldaxr	x9, [x8]
    8974: d100052a     	sub	x10, x9, #0x1
    8978: c80bfd0a     	stlxr	w11, x10, [x8]
    897c: 35ffffab     	cbnz	w11, 0x8970 <_ZN17UIDLookupListenerD2Ev+0x68>
    8980: b4000089     	cbz	x9, 0x8990 <_ZN17UIDLookupListenerD2Ev+0x88>
    8984: f9400a73     	ldr	x19, [x19, #0x10]
    8988: b5000153     	cbnz	x19, 0x89b0 <_ZN17UIDLookupListenerD2Ev+0xa8>
    898c: 1400000f     	b	0x89c8 <_ZN17UIDLookupListenerD2Ev+0xc0>
    8990: f9400288     	ldr	x8, [x20]
    8994: aa1403e0     	mov	x0, x20
    8998: f9400908     	ldr	x8, [x8, #0x10]
    899c: d63f0100     	blr	x8
    89a0: aa1403e0     	mov	x0, x20
    89a4: 94000917     	bl	0xae00 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    89a8: f9400a73     	ldr	x19, [x19, #0x10]
    89ac: b40000f3     	cbz	x19, 0x89c8 <_ZN17UIDLookupListenerD2Ev+0xc0>
    89b0: 91002268     	add	x8, x19, #0x8
    89b4: c85ffd09     	ldaxr	x9, [x8]
    89b8: d100052a     	sub	x10, x9, #0x1
    89bc: c80bfd0a     	stlxr	w11, x10, [x8]
    89c0: 35ffffab     	cbnz	w11, 0x89b4 <_ZN17UIDLookupListenerD2Ev+0xac>
    89c4: b40000a9     	cbz	x9, 0x89d8 <_ZN17UIDLookupListenerD2Ev+0xd0>
    89c8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    89cc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    89d0: d50323bf     	autiasp
    89d4: d65f03c0     	ret
    89d8: f9400268     	ldr	x8, [x19]
    89dc: aa1303e0     	mov	x0, x19
    89e0: f9400908     	ldr	x8, [x8, #0x10]
    89e4: d63f0100     	blr	x8
    89e8: aa1303e0     	mov	x0, x19
    89ec: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    89f0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    89f4: d50323bf     	autiasp
    89f8: 14000902     	b	0xae00 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>

00000000000089fc <_ZN17UIDLookupListener4Impl4stopEv>:
    89fc: d503233f     	paciasp
    8a00: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    8a04: f9000bf5     	str	x21, [sp, #0x10]
    8a08: a9024ff4     	stp	x20, x19, [sp, #0x20]
    8a0c: 910003fd     	mov	x29, sp
    8a10: b0ffffe1     	adrp	x1, 0x5000
    8a14: b0ffffe2     	adrp	x2, 0x5000
    8a18: b0ffffe3     	adrp	x3, 0x5000
    8a1c: aa0003f4     	mov	x20, x0
    8a20: 9109f821     	add	x1, x1, #0x27e
    8a24: 910d6c42     	add	x2, x2, #0x35b
    8a28: 910b8c63     	add	x3, x3, #0x2e3
    8a2c: 52800060     	mov	w0, #0x3                // =3
    8a30: 94000908     	bl	0xae50 <__android_log_print@plt>
    8a34: f9400280     	ldr	x0, [x20]
    8a38: b4000180     	cbz	x0, 0x8a68 <_ZN17UIDLookupListener4Impl4stopEv+0x6c>
    8a3c: 94000925     	bl	0xaed0 <QSEECom_unregister_listener@plt>
    8a40: 2a0003f3     	mov	w19, w0
    8a44: 34000160     	cbz	w0, 0x8a70 <_ZN17UIDLookupListener4Impl4stopEv+0x74>
    8a48: b0ffffe1     	adrp	x1, 0x5000
    8a4c: b0ffffe2     	adrp	x2, 0x5000
    8a50: 9109f821     	add	x1, x1, #0x27e
    8a54: 9111f042     	add	x2, x2, #0x47c
    8a58: 528000c0     	mov	w0, #0x6                // =6
    8a5c: 2a1303e3     	mov	w3, w19
    8a60: 940008fc     	bl	0xae50 <__android_log_print@plt>
    8a64: 14000025     	b	0x8af8 <_ZN17UIDLookupListener4Impl4stopEv+0xfc>
    8a68: 52bffff3     	mov	w19, #-0x10000          // =-65536
    8a6c: 14000002     	b	0x8a74 <_ZN17UIDLookupListener4Impl4stopEv+0x78>
    8a70: f900029f     	str	xzr, [x20]
    8a74: b0fffff5     	adrp	x21, 0x5000
    8a78: 9109fab5     	add	x21, x21, #0x27e
    8a7c: b0ffffe2     	adrp	x2, 0x5000
    8a80: 910f3842     	add	x2, x2, #0x3ce
    8a84: 52800060     	mov	w0, #0x3                // =3
    8a88: aa1503e1     	mov	x1, x21
    8a8c: 940008f1     	bl	0xae50 <__android_log_print@plt>
    8a90: b0ffffe2     	adrp	x2, 0x5000
    8a94: 9114c442     	add	x2, x2, #0x531
    8a98: 52800060     	mov	w0, #0x3                // =3
    8a9c: aa1503e1     	mov	x1, x21
    8aa0: 940008ec     	bl	0xae50 <__android_log_print@plt>
    8aa4: f9400a80     	ldr	x0, [x20, #0x10]
    8aa8: aa1f03e1     	mov	x1, xzr
    8aac: 3900229f     	strb	wzr, [x20, #0x8]
    8ab0: 94000904     	bl	0xaec0 <pthread_join@plt>
    8ab4: 91006280     	add	x0, x20, #0x18
    8ab8: 9400096a     	bl	0xb060 <pthread_mutex_destroy@plt>
    8abc: f9402695     	ldr	x21, [x20, #0x48]
    8ac0: a9047e9f     	stp	xzr, xzr, [x20, #0x40]
    8ac4: b40001b5     	cbz	x21, 0x8af8 <_ZN17UIDLookupListener4Impl4stopEv+0xfc>
    8ac8: 910022a8     	add	x8, x21, #0x8
    8acc: c85ffd09     	ldaxr	x9, [x8]
    8ad0: d100052a     	sub	x10, x9, #0x1
    8ad4: c80bfd0a     	stlxr	w11, x10, [x8]
    8ad8: 35ffffab     	cbnz	w11, 0x8acc <_ZN17UIDLookupListener4Impl4stopEv+0xd0>
    8adc: b50000e9     	cbnz	x9, 0x8af8 <_ZN17UIDLookupListener4Impl4stopEv+0xfc>
    8ae0: f94002a8     	ldr	x8, [x21]
    8ae4: aa1503e0     	mov	x0, x21
    8ae8: f9400908     	ldr	x8, [x8, #0x10]
    8aec: d63f0100     	blr	x8
    8af0: aa1503e0     	mov	x0, x21
    8af4: 940008c3     	bl	0xae00 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    8af8: 2a1303e0     	mov	w0, w19
    8afc: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    8b00: f9400bf5     	ldr	x21, [sp, #0x10]
    8b04: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    8b08: d50323bf     	autiasp
    8b0c: d65f03c0     	ret

0000000000008b10 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm>:
    8b10: d503233f     	paciasp
    8b14: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    8b18: 910003fd     	mov	x29, sp
    8b1c: ab040088     	adds	x8, x4, x4
    8b20: 54000622     	b.hs	0x8be4 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0xd4>
    8b24: eb02011f     	cmp	x8, x2
    8b28: aa1f03e0     	mov	x0, xzr
    8b2c: 54000563     	b.lo	0x8bd8 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0xc8>
    8b30: b4000544     	cbz	x4, 0x8bd8 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0xc8>
    8b34: aa1f03e8     	mov	x8, xzr
    8b38: 52800129     	mov	w9, #0x9                // =9
    8b3c: 1400000f     	b	0x8b78 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0x68>
    8b40: 12001d6b     	and	w11, w11, #0xff
    8b44: 12001d8e     	and	w14, w12, #0xff
    8b48: 321b01ad     	orr	w13, w13, #0x20
    8b4c: 7100257f     	cmp	w11, #0x9
    8b50: 51015dab     	sub	w11, w13, #0x57
    8b54: 1a9f812d     	csel	w13, w9, wzr, hi
    8b58: 710029df     	cmp	w14, #0xa
    8b5c: 0b0a01aa     	add	w10, w13, w10
    8b60: 1a8b318b     	csel	w11, w12, w11, lo
    8b64: 2a0a116a     	orr	w10, w11, w10, lsl #4
    8b68: 3828686a     	strb	w10, [x3, x8]
    8b6c: 91000508     	add	x8, x8, #0x1
    8b70: eb08009f     	cmp	x4, x8
    8b74: 54000300     	b.eq	0x8bd4 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0xc4>
    8b78: ab08010c     	adds	x12, x8, x8
    8b7c: 54000342     	b.hs	0x8be4 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0xd4>
    8b80: 386c682a     	ldrb	w10, [x1, x12]
    8b84: 5100c14b     	sub	w11, w10, #0x30
    8b88: 7100297f     	cmp	w11, #0xa
    8b8c: 540000c3     	b.lo	0x8ba4 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0x94>
    8b90: 321b014d     	orr	w13, w10, #0x20
    8b94: 510185ad     	sub	w13, w13, #0x61
    8b98: 12001dad     	and	w13, w13, #0xff
    8b9c: 710015bf     	cmp	w13, #0x5
    8ba0: 54000168     	b.hi	0x8bcc <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0xbc>
    8ba4: b240018c     	orr	x12, x12, #0x1
    8ba8: 386c682d     	ldrb	w13, [x1, x12]
    8bac: 5100c1ac     	sub	w12, w13, #0x30
    8bb0: 7100299f     	cmp	w12, #0xa
    8bb4: 54fffc63     	b.lo	0x8b40 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0x30>
    8bb8: 321b01ae     	orr	w14, w13, #0x20
    8bbc: 510185ce     	sub	w14, w14, #0x61
    8bc0: 12001dce     	and	w14, w14, #0xff
    8bc4: 710015df     	cmp	w14, #0x5
    8bc8: 54fffbc9     	b.ls	0x8b40 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0x30>
    8bcc: aa1f03e0     	mov	x0, xzr
    8bd0: 14000002     	b	0x8bd8 <_ZN17UIDLookupListener4Impl10hex_to_binEPKcmPhm+0xc8>
    8bd4: aa0403e0     	mov	x0, x4
    8bd8: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    8bdc: d50323bf     	autiasp
    8be0: d65f03c0     	ret
    8be4: 9400090f     	bl	0xb020 <__ubsan_handle_mul_overflow_minimal_abort@plt>

0000000000008be8 <_ZN17UIDLookupListener4Impl22convert_uuid_to_stringEP9TEEC_UUIDPcm>:
    8be8: d503245f     	bti	c
    8bec: 129fff20     	mov	w0, #-0xfffa            // =-65530
    8bf0: b40004a1     	cbz	x1, 0x8c84 <_ZN17UIDLookupListener4Impl22convert_uuid_to_stringEP9TEEC_UUIDPcm+0x9c>
    8bf4: b4000482     	cbz	x2, 0x8c84 <_ZN17UIDLookupListener4Impl22convert_uuid_to_stringEP9TEEC_UUIDPcm+0x9c>
    8bf8: f100947f     	cmp	x3, #0x25
    8bfc: 54000443     	b.lo	0x8c84 <_ZN17UIDLookupListener4Impl22convert_uuid_to_stringEP9TEEC_UUIDPcm+0x9c>
    8c00: d503233f     	paciasp
    8c04: d10143ff     	sub	sp, sp, #0x50
    8c08: a9047bfd     	stp	x29, x30, [sp, #0x40]
    8c0c: 910103fd     	add	x29, sp, #0x40
    8c10: 39402828     	ldrb	w8, [x1, #0xa]
    8c14: b9400024     	ldr	w4, [x1]
    8c18: 79400825     	ldrh	w5, [x1, #0x4]
    8c1c: 79400c26     	ldrh	w6, [x1, #0x6]
    8c20: 39402027     	ldrb	w7, [x1, #0x8]
    8c24: 39402429     	ldrb	w9, [x1, #0x9]
    8c28: 39402c2a     	ldrb	w10, [x1, #0xb]
    8c2c: 3940302b     	ldrb	w11, [x1, #0xc]
    8c30: 3940342c     	ldrb	w12, [x1, #0xd]
    8c34: 3940382d     	ldrb	w13, [x1, #0xe]
    8c38: 39403c2e     	ldrb	w14, [x1, #0xf]
    8c3c: b9000be8     	str	w8, [sp, #0x8]
    8c40: b0ffffe8     	adrp	x8, 0x5000
    8c44: 9128c108     	add	x8, x8, #0xa30
    8c48: 92800001     	mov	x1, #-0x1               // =-1
    8c4c: aa0203e0     	mov	x0, x2
    8c50: aa0303e2     	mov	x2, x3
    8c54: aa0803e3     	mov	x3, x8
    8c58: b90033ee     	str	w14, [sp, #0x30]
    8c5c: b9002bed     	str	w13, [sp, #0x28]
    8c60: b90023ec     	str	w12, [sp, #0x20]
    8c64: b9001beb     	str	w11, [sp, #0x18]
    8c68: b90013ea     	str	w10, [sp, #0x10]
    8c6c: b90003e9     	str	w9, [sp]
    8c70: 97fffec5     	bl	0x8784 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_+0x5e0>
    8c74: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    8c78: 2a1f03e0     	mov	w0, wzr
    8c7c: 910143ff     	add	sp, sp, #0x50
    8c80: d50323bf     	autiasp
    8c84: d65f03c0     	ret

0000000000008c88 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID>:
    8c88: d503233f     	paciasp
    8c8c: d10103ff     	sub	sp, sp, #0x40
    8c90: a9037bfd     	stp	x29, x30, [sp, #0x30]
    8c94: 9100c3fd     	add	x29, sp, #0x30
    8c98: d53bd048     	mrs	x8, TPIDR_EL0
    8c9c: f9401509     	ldr	x9, [x8, #0x28]
    8ca0: 6f00e400     	movi	v0.2d, #0000000000000000
    8ca4: f81f83a9     	stur	x9, [x29, #-0x8]
    8ca8: ad0003e0     	stp	q0, q0, [sp]
    8cac: b4000961     	cbz	x1, 0x8dd8 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x150>
    8cb0: 3940002b     	ldrb	w11, [x1]
    8cb4: 3400092b     	cbz	w11, 0x8dd8 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x150>
    8cb8: aa1f03e9     	mov	x9, xzr
    8cbc: 910003ea     	mov	x10, sp
    8cc0: 91000421     	add	x1, x1, #0x1
    8cc4: 5100c16c     	sub	w12, w11, #0x30
    8cc8: 12001d8c     	and	w12, w12, #0xff
    8ccc: 7100299f     	cmp	w12, #0xa
    8cd0: 54000183     	b.lo	0x8d00 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x78>
    8cd4: 321b016c     	orr	w12, w11, #0x20
    8cd8: 5101858c     	sub	w12, w12, #0x61
    8cdc: 12001d8c     	and	w12, w12, #0xff
    8ce0: 7100199f     	cmp	w12, #0x6
    8ce4: 540000e3     	b.lo	0x8d00 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x78>
    8ce8: 12001d6b     	and	w11, w11, #0xff
    8cec: 7100b57f     	cmp	w11, #0x2d
    8cf0: 54000741     	b.ne	0x8dd8 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x150>
    8cf4: 3840142b     	ldrb	w11, [x1], #0x1
    8cf8: 35fffe6b     	cbnz	w11, 0x8cc4 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x3c>
    8cfc: 1400000b     	b	0x8d28 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0xa0>
    8d00: 3829694b     	strb	w11, [x10, x9]
    8d04: 3940002b     	ldrb	w11, [x1]
    8d08: 9100052d     	add	x13, x9, #0x1
    8d0c: 7100017f     	cmp	w11, #0x0
    8d10: 1a9f07ec     	cset	w12, ne
    8d14: f100793f     	cmp	x9, #0x1e
    8d18: 540000c8     	b.hi	0x8d30 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0xa8>
    8d1c: aa0d03e9     	mov	x9, x13
    8d20: 35fffd0b     	cbnz	w11, 0x8cc0 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x38>
    8d24: 14000003     	b	0x8d30 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0xa8>
    8d28: 2a1f03ec     	mov	w12, wzr
    8d2c: aa0903ed     	mov	x13, x9
    8d30: f10081bf     	cmp	x13, #0x20
    8d34: 52bfffe0     	mov	w0, #-0x10000           // =-65536
    8d38: 54000521     	b.ne	0x8ddc <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x154>
    8d3c: 3700050c     	tbnz	w12, #0x0, 0x8ddc <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x154>
    8d40: 910003ea     	mov	x10, sp
    8d44: aa1f03e9     	mov	x9, xzr
    8d48: b240014a     	orr	x10, x10, #0x1
    8d4c: 5280012b     	mov	w11, #0x9               // =9
    8d50: 14000010     	b	0x8d90 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x108>
    8d54: 12001dad     	and	w13, w13, #0xff
    8d58: 12001dd0     	and	w16, w14, #0xff
    8d5c: 321b01ef     	orr	w15, w15, #0x20
    8d60: 710025bf     	cmp	w13, #0x9
    8d64: 51015ded     	sub	w13, w15, #0x57
    8d68: 1a9f816f     	csel	w15, w11, wzr, hi
    8d6c: 71002a1f     	cmp	w16, #0xa
    8d70: 0b0c01ec     	add	w12, w15, w12
    8d74: 1a8d31cd     	csel	w13, w14, w13, lo
    8d78: 2a0c11ac     	orr	w12, w13, w12, lsl #4
    8d7c: 3829684c     	strb	w12, [x2, x9]
    8d80: 91000529     	add	x9, x9, #0x1
    8d84: f100413f     	cmp	x9, #0x10
    8d88: 9100094a     	add	x10, x10, #0x2
    8d8c: 54000380     	b.eq	0x8dfc <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x174>
    8d90: 385ff14c     	ldurb	w12, [x10, #-0x1]
    8d94: 5100c18d     	sub	w13, w12, #0x30
    8d98: 710029bf     	cmp	w13, #0xa
    8d9c: 540000c3     	b.lo	0x8db4 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x12c>
    8da0: 321b018e     	orr	w14, w12, #0x20
    8da4: 510185ce     	sub	w14, w14, #0x61
    8da8: 12001dce     	and	w14, w14, #0xff
    8dac: 710015df     	cmp	w14, #0x5
    8db0: 54000148     	b.hi	0x8dd8 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x150>
    8db4: 3940014f     	ldrb	w15, [x10]
    8db8: 5100c1ee     	sub	w14, w15, #0x30
    8dbc: 710029df     	cmp	w14, #0xa
    8dc0: 54fffca3     	b.lo	0x8d54 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0xcc>
    8dc4: 321b01f0     	orr	w16, w15, #0x20
    8dc8: 51018610     	sub	w16, w16, #0x61
    8dcc: 12001e10     	and	w16, w16, #0xff
    8dd0: 7100161f     	cmp	w16, #0x5
    8dd4: 54fffc09     	b.ls	0x8d54 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0xcc>
    8dd8: 52bfffe0     	mov	w0, #-0x10000           // =-65536
    8ddc: f9401508     	ldr	x8, [x8, #0x28]
    8de0: f85f83a9     	ldur	x9, [x29, #-0x8]
    8de4: eb09011f     	cmp	x8, x9
    8de8: 54000241     	b.ne	0x8e30 <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x1a8>
    8dec: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    8df0: 910103ff     	add	sp, sp, #0x40
    8df4: d50323bf     	autiasp
    8df8: d65f03c0     	ret
    8dfc: b9400049     	ldr	w9, [x2]
    8e00: 7940084a     	ldrh	w10, [x2, #0x4]
    8e04: 79400c4b     	ldrh	w11, [x2, #0x6]
    8e08: 2a1f03e0     	mov	w0, wzr
    8e0c: 5ac00929     	rev	w9, w9
    8e10: 5ac0094a     	rev	w10, w10
    8e14: 5ac0096b     	rev	w11, w11
    8e18: b9000049     	str	w9, [x2]
    8e1c: 53107d49     	lsr	w9, w10, #16
    8e20: 53107d6a     	lsr	w10, w11, #16
    8e24: 79000849     	strh	w9, [x2, #0x4]
    8e28: 79000c4a     	strh	w10, [x2, #0x6]
    8e2c: 17ffffec     	b	0x8ddc <_ZN17UIDLookupListener4Impl22convert_string_to_uuidEPcP9TEEC_UUID+0x154>
    8e30: 9400082c     	bl	0xaee0 <__stack_chk_fail@plt>

0000000000008e34 <_ZN17UIDLookupListener4Impl13generate_uuidEP9TEEC_UUIDPKS1_PKcm>:
    8e34: d503233f     	paciasp
    8e38: d10343ff     	sub	sp, sp, #0xd0
    8e3c: a9097bfd     	stp	x29, x30, [sp, #0x90]
    8e40: f90053f7     	str	x23, [sp, #0xa0]
    8e44: a90b57f6     	stp	x22, x21, [sp, #0xb0]
    8e48: a90c4ff4     	stp	x20, x19, [sp, #0xc0]
    8e4c: 910243fd     	add	x29, sp, #0x90
    8e50: d53bd057     	mrs	x23, TPIDR_EL0
    8e54: f94016e8     	ldr	x8, [x23, #0x28]
    8e58: 6f00e400     	movi	v0.2d, #0000000000000000
    8e5c: 129fff20     	mov	w0, #-0xfffa            // =-65530
    8e60: f81f83a8     	stur	x8, [x29, #-0x8]
    8e64: ad0303e0     	stp	q0, q0, [sp, #0x60]
    8e68: ad0203e0     	stp	q0, q0, [sp, #0x40]
    8e6c: ad0103e0     	stp	q0, q0, [sp, #0x20]
    8e70: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    8e74: b9001bff     	str	wzr, [sp, #0x18]
    8e78: b40003e1     	cbz	x1, 0x8ef4 <_ZN17UIDLookupListener4Impl13generate_uuidEP9TEEC_UUIDPKS1_PKcm+0xc0>
    8e7c: aa0203f6     	mov	x22, x2
    8e80: b40003a2     	cbz	x2, 0x8ef4 <_ZN17UIDLookupListener4Impl13generate_uuidEP9TEEC_UUIDPKS1_PKcm+0xc0>
    8e84: aa0303f5     	mov	x21, x3
    8e88: b4000363     	cbz	x3, 0x8ef4 <_ZN17UIDLookupListener4Impl13generate_uuidEP9TEEC_UUIDPKS1_PKcm+0xc0>
    8e8c: 910083e0     	add	x0, sp, #0x20
    8e90: aa0403f4     	mov	x20, x4
    8e94: aa0103f3     	mov	x19, x1
    8e98: 94000832     	bl	0xaf60 <SHA1_Init@plt>
    8e9c: 910083e0     	add	x0, sp, #0x20
    8ea0: 52800202     	mov	w2, #0x10               // =16
    8ea4: aa1603e1     	mov	x1, x22
    8ea8: 94000832     	bl	0xaf70 <SHA1_Update@plt>
    8eac: 910083e0     	add	x0, sp, #0x20
    8eb0: aa1503e1     	mov	x1, x21
    8eb4: aa1403e2     	mov	x2, x20
    8eb8: 9400082e     	bl	0xaf70 <SHA1_Update@plt>
    8ebc: 910023e0     	add	x0, sp, #0x8
    8ec0: 910083e1     	add	x1, sp, #0x20
    8ec4: 9400082f     	bl	0xaf80 <SHA1_Final@plt>
    8ec8: 3cc083e0     	ldur	q0, [sp, #0x8]
    8ecc: 52800a0a     	mov	w10, #0x50              // =80
    8ed0: 5280100b     	mov	w11, #0x80              // =128
    8ed4: 2a1f03e0     	mov	w0, wzr
    8ed8: 3d800260     	str	q0, [x19]
    8edc: 39401a68     	ldrb	w8, [x19, #0x6]
    8ee0: 39402269     	ldrb	w9, [x19, #0x8]
    8ee4: 33000d0a     	bfxil	w10, w8, #0, #4
    8ee8: 3300112b     	bfxil	w11, w9, #0, #5
    8eec: 39001a6a     	strb	w10, [x19, #0x6]
    8ef0: 3900226b     	strb	w11, [x19, #0x8]
    8ef4: f94016e8     	ldr	x8, [x23, #0x28]
    8ef8: f85f83a9     	ldur	x9, [x29, #-0x8]
    8efc: eb09011f     	cmp	x8, x9
    8f00: 54000101     	b.ne	0x8f20 <_ZN17UIDLookupListener4Impl13generate_uuidEP9TEEC_UUIDPKS1_PKcm+0xec>
    8f04: a94c4ff4     	ldp	x20, x19, [sp, #0xc0]
    8f08: a94b57f6     	ldp	x22, x21, [sp, #0xb0]
    8f0c: f94053f7     	ldr	x23, [sp, #0xa0]
    8f10: a9497bfd     	ldp	x29, x30, [sp, #0x90]
    8f14: 910343ff     	add	sp, sp, #0xd0
    8f18: d50323bf     	autiasp
    8f1c: d65f03c0     	ret
    8f20: 940007f0     	bl	0xaee0 <__stack_chk_fail@plt>

0000000000008f24 <_ZN17UIDLookupListener4Impl14handle_commandEjPvS1_>:
    8f24: d503245f     	bti	c
    8f28: 7140043f     	cmp	w1, #0x1, lsl #12       // =0x1000
    8f2c: 54000081     	b.ne	0x8f3c <_ZN17UIDLookupListener4Impl14handle_commandEjPvS1_+0x18>
    8f30: aa0203e1     	mov	x1, x2
    8f34: aa0303e2     	mov	x2, x3
    8f38: 140007f2     	b	0xaf00 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_@plt>
    8f3c: 129ffea0     	mov	w0, #-0xfff6            // =-65526
    8f40: d65f03c0     	ret
    8f44: d503233f     	paciasp
    8f48: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8f4c: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8f50: 910003fd     	mov	x29, sp
    8f54: 2a0003f3     	mov	w19, w0
    8f58: 52800400     	mov	w0, #0x20               // =32
    8f5c: 940007a5     	bl	0xadf0 <_Znwm@plt>
    8f60: 90000028     	adrp	x8, 0xc000
    8f64: f947f108     	ldr	x8, [x8, #0xfe0]
    8f68: aa0003f4     	mov	x20, x0
    8f6c: 91004108     	add	x8, x8, #0x10
    8f70: f9000008     	str	x8, [x0]
    8f74: 52800d00     	mov	w0, #0x68               // =104
    8f78: 9400079e     	bl	0xadf0 <_Znwm@plt>
    8f7c: 90000028     	adrp	x8, 0xc000
    8f80: 91336108     	add	x8, x8, #0xcd8
    8f84: 6f00e400     	movi	v0.2d, #0000000000000000
    8f88: aa0003e9     	mov	x9, x0
    8f8c: 91004108     	add	x8, x8, #0x10
    8f90: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    8f94: f9000008     	str	x8, [x0]
    8f98: 52800028     	mov	w8, #0x1                // =1
    8f9c: 3c818d20     	str	q0, [x9, #0x18]!
    8fa0: 3c828000     	stur	q0, [x0, #0x28]
    8fa4: 3c838000     	stur	q0, [x0, #0x38]
    8fa8: 3c848000     	stur	q0, [x0, #0x48]
    8fac: 39008008     	strb	w8, [x0, #0x20]
    8fb0: a905fc1f     	stp	xzr, xzr, [x0, #0x58]
    8fb4: a9008289     	stp	x9, x0, [x20, #0x8]
    8fb8: b9001a93     	str	w19, [x20, #0x18]
    8fbc: aa1403e0     	mov	x0, x20
    8fc0: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8fc4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8fc8: d50323bf     	autiasp
    8fcc: d65f03c0     	ret
		...

0000000000009000 <__cfi_check>:
    9000: d503233f     	paciasp
    9004: f81f0ffe     	str	x30, [sp, #-0x10]!
    9008: d28b1f08     	mov	x8, #0x58f8             // =22776
    900c: f2bc84c8     	movk	x8, #0xe426, lsl #16
    9010: f2dd0288     	movk	x8, #0xe814, lsl #32
    9014: f2fb6268     	movk	x8, #0xdb13, lsl #48
    9018: eb08001f     	cmp	x0, x8
    901c: 5400056c     	b.gt	0x90c8 <__cfi_check+0xc8>
    9020: d28c2dc8     	mov	x8, #0x616e             // =24942
    9024: f2ba0108     	movk	x8, #0xd008, lsl #16
    9028: f2d7f6e8     	movk	x8, #0xbfb7, lsl #32
    902c: f2f94a08     	movk	x8, #0xca50, lsl #48
    9030: eb08001f     	cmp	x0, x8
    9034: 540008cc     	b.gt	0x914c <__cfi_check+0x14c>
    9038: d2999be8     	mov	x8, #0xccdf             // =52447
    903c: f2b61408     	movk	x8, #0xb0a0, lsl #16
    9040: f2dcc928     	movk	x8, #0xe649, lsl #32
    9044: f2f52568     	movk	x8, #0xa92b, lsl #48
    9048: eb08001f     	cmp	x0, x8
    904c: 5400110d     	b.le	0x926c <__cfi_check+0x26c>
    9050: d2999c08     	mov	x8, #0xcce0             // =52448
    9054: f2b61408     	movk	x8, #0xb0a0, lsl #16
    9058: f2dcc928     	movk	x8, #0xe649, lsl #32
    905c: f2f52568     	movk	x8, #0xa92b, lsl #48
    9060: eb08001f     	cmp	x0, x8
    9064: 540018e0     	b.eq	0x9380 <__cfi_check+0x380>
    9068: d292eb28     	mov	x8, #0x9759             // =38745
    906c: f2ae1348     	movk	x8, #0x709a, lsl #16
    9070: f2c5e6c8     	movk	x8, #0x2f36, lsl #32
    9074: f2f73fa8     	movk	x8, #0xb9fd, lsl #48
    9078: eb08001f     	cmp	x0, x8
    907c: 540018a0     	b.eq	0x9390 <__cfi_check+0x390>
    9080: d29ef508     	mov	x8, #0xf7a8             // =63400
    9084: f2a59b88     	movk	x8, #0x2cdc, lsl #16
    9088: f2ca35e8     	movk	x8, #0x51af, lsl #32
    908c: f2f7e5a8     	movk	x8, #0xbf2d, lsl #48
    9090: eb08001f     	cmp	x0, x8
    9094: 54001f61     	b.ne	0x9480 <__cfi_check+0x480>
    9098: f0000008     	adrp	x8, 0xc000
    909c: 91048108     	add	x8, x8, #0x120
    90a0: cb080028     	sub	x8, x1, x8
    90a4: d101e108     	sub	x8, x8, #0x78
    90a8: 93c80d08     	ror	x8, x8, #0x3
    90ac: f105891f     	cmp	x8, #0x162
    90b0: 54001e88     	b.hi	0x9480 <__cfi_check+0x480>
    90b4: 90ffffe9     	adrp	x9, 0x5000
    90b8: 912bc129     	add	x9, x9, #0xaf0
    90bc: 38686928     	ldrb	w8, [x9, x8]
    90c0: 37081f68     	tbnz	w8, #0x1, 0x94ac <__cfi_check+0x4ac>
    90c4: 140000ef     	b	0x9480 <__cfi_check+0x480>
    90c8: d29e0248     	mov	x8, #0xf012             // =61458
    90cc: f2b233e8     	movk	x8, #0x919f, lsl #16
    90d0: f2d164c8     	movk	x8, #0x8b26, lsl #32
    90d4: f2e6be88     	movk	x8, #0x35f4, lsl #48
    90d8: eb08001f     	cmp	x0, x8
    90dc: 5400080c     	b.gt	0x91dc <__cfi_check+0x1dc>
    90e0: d28329c8     	mov	x8, #0x194e             // =6478
    90e4: f2b19708     	movk	x8, #0x8cb8, lsl #16
    90e8: f2c7a3c8     	movk	x8, #0x3d1e, lsl #32
    90ec: f2e209e8     	movk	x8, #0x104f, lsl #48
    90f0: eb08001f     	cmp	x0, x8
    90f4: 54000e0d     	b.le	0x92b4 <__cfi_check+0x2b4>
    90f8: d28329e8     	mov	x8, #0x194f             // =6479
    90fc: f2b19708     	movk	x8, #0x8cb8, lsl #16
    9100: f2c7a3c8     	movk	x8, #0x3d1e, lsl #32
    9104: f2e209e8     	movk	x8, #0x104f, lsl #48
    9108: eb08001f     	cmp	x0, x8
    910c: 54001560     	b.eq	0x93b8 <__cfi_check+0x3b8>
    9110: d29b6da8     	mov	x8, #0xdb6d             // =56173
    9114: f2abd648     	movk	x8, #0x5eb2, lsl #16
    9118: f2d6eda8     	movk	x8, #0xb76d, lsl #32
    911c: f2e48348     	movk	x8, #0x241a, lsl #48
    9120: eb08001f     	cmp	x0, x8
    9124: 54001520     	b.eq	0x93c8 <__cfi_check+0x3c8>
    9128: d29c9cc8     	mov	x8, #0xe4e6             // =58598
    912c: f2aed628     	movk	x8, #0x76b1, lsl #16
    9130: f2cf65e8     	movk	x8, #0x7b2f, lsl #32
    9134: f2e654e8     	movk	x8, #0x32a7, lsl #48
    9138: eb08001f     	cmp	x0, x8
    913c: 54001a21     	b.ne	0x9480 <__cfi_check+0x480>
    9140: b0000008     	adrp	x8, 0xa000 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4b0>
    9144: 9135c108     	add	x8, x8, #0xd70
    9148: 140000d7     	b	0x94a4 <__cfi_check+0x4a4>
    914c: d29c56a8     	mov	x8, #0xe2b5             // =58037
    9150: f2aa0e68     	movk	x8, #0x5073, lsl #16
    9154: f2deb1c8     	movk	x8, #0xf58e, lsl #32
    9158: f2faba28     	movk	x8, #0xd5d1, lsl #48
    915c: eb08001f     	cmp	x0, x8
    9160: 54000c8d     	b.le	0x92f0 <__cfi_check+0x2f0>
    9164: d29c56c8     	mov	x8, #0xe2b6             // =58038
    9168: f2aa0e68     	movk	x8, #0x5073, lsl #16
    916c: f2deb1c8     	movk	x8, #0xf58e, lsl #32
    9170: f2faba28     	movk	x8, #0xd5d1, lsl #48
    9174: eb08001f     	cmp	x0, x8
    9178: 540012e0     	b.eq	0x93d4 <__cfi_check+0x3d4>
    917c: d29ee928     	mov	x8, #0xf749             // =63305
    9180: f2b47ca8     	movk	x8, #0xa3e5, lsl #16
    9184: f2d611c8     	movk	x8, #0xb08e, lsl #32
    9188: f2fb1c28     	movk	x8, #0xd8e1, lsl #48
    918c: eb08001f     	cmp	x0, x8
    9190: 540012a0     	b.eq	0x93e4 <__cfi_check+0x3e4>
    9194: d28a11a8     	mov	x8, #0x508d             // =20621
    9198: f2a51688     	movk	x8, #0x28b4, lsl #16
    919c: f2d840e8     	movk	x8, #0xc207, lsl #32
    91a0: f2fb2708     	movk	x8, #0xd938, lsl #48
    91a4: eb08001f     	cmp	x0, x8
    91a8: 540016c1     	b.ne	0x9480 <__cfi_check+0x480>
    91ac: f0000008     	adrp	x8, 0xc000
    91b0: 91048108     	add	x8, x8, #0x120
    91b4: cb080028     	sub	x8, x1, x8
    91b8: d1006108     	sub	x8, x8, #0x18
    91bc: 93c81508     	ror	x8, x8, #0x5
    91c0: f101651f     	cmp	x8, #0x59
    91c4: 540015e8     	b.hi	0x9480 <__cfi_check+0x480>
    91c8: 90ffffe9     	adrp	x9, 0x5000
    91cc: 912bc129     	add	x9, x9, #0xaf0
    91d0: 38686928     	ldrb	w8, [x9, x8]
    91d4: 372016c8     	tbnz	w8, #0x4, 0x94ac <__cfi_check+0x4ac>
    91d8: 140000aa     	b	0x9480 <__cfi_check+0x480>
    91dc: d28635e8     	mov	x8, #0x31af             // =12719
    91e0: f2bba0c8     	movk	x8, #0xdd06, lsl #16
    91e4: f2d6de28     	movk	x8, #0xb6f1, lsl #32
    91e8: f2ea8028     	movk	x8, #0x5401, lsl #48
    91ec: eb08001f     	cmp	x0, x8
    91f0: 54000a8d     	b.le	0x9340 <__cfi_check+0x340>
    91f4: d2863608     	mov	x8, #0x31b0             // =12720
    91f8: f2bba0c8     	movk	x8, #0xdd06, lsl #16
    91fc: f2d6de28     	movk	x8, #0xb6f1, lsl #32
    9200: f2ea8028     	movk	x8, #0x5401, lsl #48
    9204: eb08001f     	cmp	x0, x8
    9208: 540008c0     	b.eq	0x9320 <__cfi_check+0x320>
    920c: d28cdf28     	mov	x8, #0x66f9             // =26361
    9210: f2ad5e88     	movk	x8, #0x6af4, lsl #16
    9214: f2ca7d68     	movk	x8, #0x53eb, lsl #32
    9218: f2ee8028     	movk	x8, #0x7401, lsl #48
    921c: eb08001f     	cmp	x0, x8
    9220: 54000fa0     	b.eq	0x9414 <__cfi_check+0x414>
    9224: d29c9f08     	mov	x8, #0xe4f8             // =58616
    9228: f2ba7c68     	movk	x8, #0xd3e3, lsl #16
    922c: f2daca28     	movk	x8, #0xd651, lsl #32
    9230: f2ef1848     	movk	x8, #0x78c2, lsl #48
    9234: eb08001f     	cmp	x0, x8
    9238: 54001241     	b.ne	0x9480 <__cfi_check+0x480>
    923c: f0000008     	adrp	x8, 0xc000
    9240: 91048108     	add	x8, x8, #0x120
    9244: cb080028     	sub	x8, x1, x8
    9248: d112a108     	sub	x8, x8, #0x4a8
    924c: 93c80d08     	ror	x8, x8, #0x3
    9250: f101c91f     	cmp	x8, #0x72
    9254: 54001168     	b.hi	0x9480 <__cfi_check+0x480>
    9258: 90ffffe9     	adrp	x9, 0x5000
    925c: 912bc129     	add	x9, x9, #0xaf0
    9260: 38686928     	ldrb	w8, [x9, x8]
    9264: 37181248     	tbnz	w8, #0x3, 0x94ac <__cfi_check+0x4ac>
    9268: 14000086     	b	0x9480 <__cfi_check+0x480>
    926c: d29ea808     	mov	x8, #0xf540             // =62784
    9270: f2ad07e8     	movk	x8, #0x683f, lsl #16
    9274: f2cc55c8     	movk	x8, #0x62ae, lsl #32
    9278: f2f19668     	movk	x8, #0x8cb3, lsl #48
    927c: eb08001f     	cmp	x0, x8
    9280: 54000e20     	b.eq	0x9444 <__cfi_check+0x444>
    9284: d288ab88     	mov	x8, #0x455c             // =17756
    9288: f2b3ace8     	movk	x8, #0x9d67, lsl #16
    928c: f2d86ec8     	movk	x8, #0xc376, lsl #32
    9290: f2f1f708     	movk	x8, #0x8fb8, lsl #48
    9294: eb08001f     	cmp	x0, x8
    9298: 54000f41     	b.ne	0x9480 <__cfi_check+0x480>
    929c: f0000008     	adrp	x8, 0xc000
    92a0: 91048108     	add	x8, x8, #0x120
    92a4: cb080028     	sub	x8, x1, x8
    92a8: d1036108     	sub	x8, x8, #0xd8
    92ac: 93c82108     	ror	x8, x8, #0x8
    92b0: 14000021     	b	0x9334 <__cfi_check+0x334>
    92b4: d28b1f28     	mov	x8, #0x58f9             // =22777
    92b8: f2bc84c8     	movk	x8, #0xe426, lsl #16
    92bc: f2dd0288     	movk	x8, #0xe814, lsl #32
    92c0: f2fb6268     	movk	x8, #0xdb13, lsl #48
    92c4: eb08001f     	cmp	x0, x8
    92c8: 54000c40     	b.eq	0x9450 <__cfi_check+0x450>
    92cc: d2918b48     	mov	x8, #0x8c5a             // =35930
    92d0: f2b2dbe8     	movk	x8, #0x96df, lsl #16
    92d4: f2cc8468     	movk	x8, #0x6423, lsl #32
    92d8: f2fff388     	movk	x8, #0xff9c, lsl #48
    92dc: eb08001f     	cmp	x0, x8
    92e0: 54000d01     	b.ne	0x9480 <__cfi_check+0x480>
    92e4: b0000008     	adrp	x8, 0xa000 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4b0>
    92e8: 91358108     	add	x8, x8, #0xd60
    92ec: 1400006e     	b	0x94a4 <__cfi_check+0x4a4>
    92f0: d28c2de8     	mov	x8, #0x616f             // =24943
    92f4: f2ba0108     	movk	x8, #0xd008, lsl #16
    92f8: f2d7f6e8     	movk	x8, #0xbfb7, lsl #32
    92fc: f2f94a08     	movk	x8, #0xca50, lsl #48
    9300: eb08001f     	cmp	x0, x8
    9304: 54000c40     	b.eq	0x948c <__cfi_check+0x48c>
    9308: d29fe028     	mov	x8, #0xff01             // =65281
    930c: f2a2cb28     	movk	x8, #0x1659, lsl #16
    9310: f2d31168     	movk	x8, #0x988b, lsl #32
    9314: f2fa0ec8     	movk	x8, #0xd076, lsl #48
    9318: eb08001f     	cmp	x0, x8
    931c: 54000b21     	b.ne	0x9480 <__cfi_check+0x480>
    9320: f0000008     	adrp	x8, 0xc000
    9324: 91336108     	add	x8, x8, #0xcd8
    9328: cb080028     	sub	x8, x1, x8
    932c: d1004108     	sub	x8, x8, #0x10
    9330: 93c81908     	ror	x8, x8, #0x6
    9334: f100091f     	cmp	x8, #0x2
    9338: 54000ba3     	b.lo	0x94ac <__cfi_check+0x4ac>
    933c: 14000051     	b	0x9480 <__cfi_check+0x480>
    9340: d29e0268     	mov	x8, #0xf013             // =61459
    9344: f2b233e8     	movk	x8, #0x919f, lsl #16
    9348: f2d164c8     	movk	x8, #0x8b26, lsl #32
    934c: f2e6be88     	movk	x8, #0x35f4, lsl #48
    9350: eb08001f     	cmp	x0, x8
    9354: 54000a40     	b.eq	0x949c <__cfi_check+0x49c>
    9358: d2996528     	mov	x8, #0xcb29             // =52009
    935c: f2bc8728     	movk	x8, #0xe439, lsl #16
    9360: f2c0e008     	movk	x8, #0x700, lsl #32
    9364: f2e7ee88     	movk	x8, #0x3f74, lsl #48
    9368: eb08001f     	cmp	x0, x8
    936c: 540008a1     	b.ne	0x9480 <__cfi_check+0x480>
    9370: f0000008     	adrp	x8, 0xc000
    9374: 9103e108     	add	x8, x8, #0xf8
    9378: 91004108     	add	x8, x8, #0x10
    937c: 1400004a     	b	0x94a4 <__cfi_check+0x4a4>
    9380: f0000008     	adrp	x8, 0xc000
    9384: 91336108     	add	x8, x8, #0xcd8
    9388: 91014108     	add	x8, x8, #0x50
    938c: 14000046     	b	0x94a4 <__cfi_check+0x4a4>
    9390: f0000008     	adrp	x8, 0xc000
    9394: 91048108     	add	x8, x8, #0x120
    9398: cb080028     	sub	x8, x1, x8
    939c: d1116108     	sub	x8, x8, #0x458
    93a0: 93c81508     	ror	x8, x8, #0x5
    93a4: f1002d1f     	cmp	x8, #0xb
    93a8: 540006c8     	b.hi	0x9480 <__cfi_check+0x480>
    93ac: 52800029     	mov	w9, #0x1                // =1
    93b0: 5281002a     	mov	w10, #0x801             // =2049
    93b4: 14000030     	b	0x9474 <__cfi_check+0x474>
    93b8: f0000008     	adrp	x8, 0xc000
    93bc: 91048108     	add	x8, x8, #0x120
    93c0: 91076108     	add	x8, x8, #0x1d8
    93c4: 14000038     	b	0x94a4 <__cfi_check+0x4a4>
    93c8: b0000008     	adrp	x8, 0xa000 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4b0>
    93cc: 9135a108     	add	x8, x8, #0xd68
    93d0: 14000035     	b	0x94a4 <__cfi_check+0x4a4>
    93d4: f0000008     	adrp	x8, 0xc000
    93d8: 91048108     	add	x8, x8, #0x120
    93dc: 91116108     	add	x8, x8, #0x458
    93e0: 14000031     	b	0x94a4 <__cfi_check+0x4a4>
    93e4: f0000008     	adrp	x8, 0xc000
    93e8: 91048108     	add	x8, x8, #0x120
    93ec: cb080028     	sub	x8, x1, x8
    93f0: d112a108     	sub	x8, x8, #0x4a8
    93f4: 93c80d08     	ror	x8, x8, #0x3
    93f8: f101391f     	cmp	x8, #0x4e
    93fc: 54000428     	b.hi	0x9480 <__cfi_check+0x480>
    9400: 90ffffe9     	adrp	x9, 0x5000
    9404: 912bc129     	add	x9, x9, #0xaf0
    9408: 38686928     	ldrb	w8, [x9, x8]
    940c: 37300508     	tbnz	w8, #0x6, 0x94ac <__cfi_check+0x4ac>
    9410: 1400001c     	b	0x9480 <__cfi_check+0x480>
    9414: f0000008     	adrp	x8, 0xc000
    9418: 91048108     	add	x8, x8, #0x120
    941c: cb080028     	sub	x8, x1, x8
    9420: d1006108     	sub	x8, x8, #0x18
    9424: 93c81508     	ror	x8, x8, #0x5
    9428: f101251f     	cmp	x8, #0x49
    942c: 540002a8     	b.hi	0x9480 <__cfi_check+0x480>
    9430: 90ffffe9     	adrp	x9, 0x5000
    9434: 912ce929     	add	x9, x9, #0xb3a
    9438: 38686928     	ldrb	w8, [x9, x8]
    943c: 37380388     	tbnz	w8, #0x7, 0x94ac <__cfi_check+0x4ac>
    9440: 14000010     	b	0x9480 <__cfi_check+0x480>
    9444: b0000008     	adrp	x8, 0xa000 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4b0>
    9448: 91354108     	add	x8, x8, #0xd50
    944c: 14000016     	b	0x94a4 <__cfi_check+0x4a4>
    9450: f0000008     	adrp	x8, 0xc000
    9454: 91048108     	add	x8, x8, #0x120
    9458: cb080028     	sub	x8, x1, x8
    945c: d1046108     	sub	x8, x8, #0x118
    9460: 93c81908     	ror	x8, x8, #0x6
    9464: f1001d1f     	cmp	x8, #0x7
    9468: 540000c8     	b.hi	0x9480 <__cfi_check+0x480>
    946c: 52800029     	mov	w9, #0x1                // =1
    9470: 5280122a     	mov	w10, #0x91              // =145
    9474: 1ac82128     	lsl	w8, w9, w8
    9478: 6a0a011f     	tst	w8, w10
    947c: 54000181     	b.ne	0x94ac <__cfi_check+0x4ac>
    9480: aa0203e0     	mov	x0, x2
    9484: 97fff9af     	bl	0x7b40 <__ubsan_handle_cfi_check_fail_minimal_abort+0x20>
    9488: 14000009     	b	0x94ac <__cfi_check+0x4ac>
    948c: f0000008     	adrp	x8, 0xc000
    9490: 91336108     	add	x8, x8, #0xcd8
    9494: 91004108     	add	x8, x8, #0x10
    9498: 14000003     	b	0x94a4 <__cfi_check+0x4a4>
    949c: b0000008     	adrp	x8, 0xa000 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4b0>
    94a0: 91356108     	add	x8, x8, #0xd58
    94a4: eb08003f     	cmp	x1, x8
    94a8: 54fffec1     	b.ne	0x9480 <__cfi_check+0x480>
    94ac: f84107fe     	ldr	x30, [sp], #0x10
    94b0: d50323bf     	autiasp
    94b4: d65f03c0     	ret

00000000000094b8 <_ZN15GetAppInfoForTA4InitEv>:
    94b8: d503245f     	bti	c
    94bc: f9400008     	ldr	x8, [x0]
    94c0: f100011f     	cmp	x8, #0x0
    94c4: 1a9f07e0     	cset	w0, ne
    94c8: d65f03c0     	ret

00000000000094cc <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb>:
    94cc: d503233f     	paciasp
    94d0: d101c3ff     	sub	sp, sp, #0x70
    94d4: a9047bfd     	stp	x29, x30, [sp, #0x40]
    94d8: f9002bf5     	str	x21, [sp, #0x50]
    94dc: a9064ff4     	stp	x20, x19, [sp, #0x60]
    94e0: 910103fd     	add	x29, sp, #0x40
    94e4: d53bd054     	mrs	x20, TPIDR_EL0
    94e8: f9401688     	ldr	x8, [x20, #0x28]
    94ec: f81f83a8     	stur	x8, [x29, #-0x8]
    94f0: f9400000     	ldr	x0, [x0]
    94f4: b40002e0     	cbz	x0, 0x9550 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0x84>
    94f8: f9400008     	ldr	x8, [x0]
    94fc: f0000009     	adrp	x9, 0xc000
    9500: 91048129     	add	x9, x9, #0x120
    9504: cb090109     	sub	x9, x8, x9
    9508: d1006129     	sub	x9, x9, #0x18
    950c: 93c91529     	ror	x9, x9, #0x5
    9510: f101253f     	cmp	x9, #0x49
    9514: 54000368     	b.hi	0x9580 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0xb4>
    9518: 90ffffea     	adrp	x10, 0x5000
    951c: 912bc14a     	add	x10, x10, #0xaf0
    9520: 38696949     	ldrb	w9, [x10, x9]
    9524: 363802e9     	tbz	w9, #0x7, 0x9580 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0xb4>
    9528: f9401109     	ldr	x9, [x8, #0x20]
    952c: d10063a8     	sub	x8, x29, #0x18
    9530: d10063b5     	sub	x21, x29, #0x18
    9534: d63f0120     	blr	x9
    9538: b85e83a8     	ldur	w8, [x29, #-0x18]
    953c: 910022a0     	add	x0, x21, #0x8
    9540: 7100011f     	cmp	w8, #0x0
    9544: 1a9f17f3     	cset	w19, eq
    9548: 94000692     	bl	0xaf90 <_ZN7android7String8D1Ev@plt>
    954c: 14000002     	b	0x9554 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0x88>
    9550: 2a1f03f3     	mov	w19, wzr
    9554: f9401688     	ldr	x8, [x20, #0x28]
    9558: f85f83a9     	ldur	x9, [x29, #-0x8]
    955c: eb09011f     	cmp	x8, x9
    9560: 54000321     	b.ne	0x95c4 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0xf8>
    9564: 2a1303e0     	mov	w0, w19
    9568: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    956c: f9402bf5     	ldr	x21, [sp, #0x50]
    9570: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    9574: 9101c3ff     	add	sp, sp, #0x70
    9578: d50323bf     	autiasp
    957c: d65f03c0     	ret
    9580: f90013e0     	str	x0, [sp, #0x20]
    9584: d28cdf20     	mov	x0, #0x66f9             // =26361
    9588: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    958c: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    9590: f2ee8020     	movk	x0, #0x7401, lsl #48
    9594: b9001fe1     	str	w1, [sp, #0x1c]
    9598: aa0803e1     	mov	x1, x8
    959c: a9008be4     	stp	x4, x2, [sp, #0x8]
    95a0: aa0303f3     	mov	x19, x3
    95a4: f90003e8     	str	x8, [sp]
    95a8: 9400069a     	bl	0xb010 <__cfi_slowpath@plt>
    95ac: a94013e8     	ldp	x8, x4, [sp]
    95b0: f94013e0     	ldr	x0, [sp, #0x20]
    95b4: b9401fe1     	ldr	w1, [sp, #0x1c]
    95b8: f9400be2     	ldr	x2, [sp, #0x10]
    95bc: aa1303e3     	mov	x3, x19
    95c0: 17ffffda     	b	0x9528 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0x5c>
    95c4: 94000647     	bl	0xaee0 <__stack_chk_fail@plt>
    95c8: d503233f     	paciasp
    95cc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    95d0: f9000bf3     	str	x19, [sp, #0x10]
    95d4: 910003fd     	mov	x29, sp
    95d8: f0000000     	adrp	x0, 0xc000
    95dc: f947f400     	ldr	x0, [x0, #0xfe8]
    95e0: f0000013     	adrp	x19, 0xc000
    95e4: b0000021     	adrp	x1, 0xe000
    95e8: 91000273     	add	x19, x19, #0x0
    95ec: 910be021     	add	x1, x1, #0x2f8
    95f0: aa1303e2     	mov	x2, x19
    95f4: 9400069f     	bl	0xb070 <__cxa_atexit@plt>
    95f8: f0000000     	adrp	x0, 0xc000
    95fc: f0000001     	adrp	x1, 0xc000
    9600: f947f800     	ldr	x0, [x0, #0xff0]
    9604: f947fc21     	ldr	x1, [x1, #0xff8]
    9608: aa1303e2     	mov	x2, x19
    960c: 94000699     	bl	0xb070 <__cxa_atexit@plt>
    9610: 90000021     	adrp	x1, 0xd000
    9614: f9400021     	ldr	x1, [x1]
    9618: aa1303e2     	mov	x2, x19
    961c: f9400bf3     	ldr	x19, [sp, #0x10]
    9620: 90000000     	adrp	x0, 0x9000 <__cfi_check>
    9624: 9118d000     	add	x0, x0, #0x634
    9628: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    962c: d50323bf     	autiasp
    9630: 14000690     	b	0xb070 <__cxa_atexit@plt>
    9634: d503233f     	paciasp
    9638: d10083ff     	sub	sp, sp, #0x20
    963c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    9640: 910043fd     	add	x29, sp, #0x10
    9644: aa0003e8     	mov	x8, x0
    9648: f9400000     	ldr	x0, [x0]
    964c: f900011f     	str	xzr, [x8]
    9650: b4000240     	cbz	x0, 0x9698 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0x1cc>
    9654: f9400008     	ldr	x8, [x0]
    9658: f0000009     	adrp	x9, 0xc000
    965c: 91048129     	add	x9, x9, #0x120
    9660: cb090109     	sub	x9, x8, x9
    9664: d1006129     	sub	x9, x9, #0x18
    9668: 93c91529     	ror	x9, x9, #0x5
    966c: f101253f     	cmp	x9, #0x49
    9670: 540001c8     	b.hi	0x96a8 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0x1dc>
    9674: 90ffffea     	adrp	x10, 0x5000
    9678: 912bc14a     	add	x10, x10, #0xaf0
    967c: 38696949     	ldrb	w9, [x10, x9]
    9680: 36380149     	tbz	w9, #0x7, 0x96a8 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0x1dc>
    9684: f9400510     	ldr	x16, [x8, #0x8]
    9688: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    968c: 910083ff     	add	sp, sp, #0x20
    9690: d50323bf     	autiasp
    9694: d61f0200     	br	x16
    9698: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    969c: 910083ff     	add	sp, sp, #0x20
    96a0: d50323bf     	autiasp
    96a4: d65f03c0     	ret
    96a8: a90023e0     	stp	x0, x8, [sp]
    96ac: d28cdf20     	mov	x0, #0x66f9             // =26361
    96b0: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    96b4: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    96b8: f2ee8020     	movk	x0, #0x7401, lsl #48
    96bc: aa0803e1     	mov	x1, x8
    96c0: 94000654     	bl	0xb010 <__cfi_slowpath@plt>
    96c4: a94023e0     	ldp	x0, x8, [sp]
    96c8: 17ffffef     	b	0x9684 <_ZN15GetAppInfoForTA7getInfoEiPNSt3__16vectorIN7android8String16ENS0_9allocatorIS3_EEEEPNS1_IhNS4_IhEEEEPb+0x1b8>

00000000000096cc <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv>:
    96cc: d503245f     	bti	c
    96d0: f0000000     	adrp	x0, 0xc000
    96d4: f947fc00     	ldr	x0, [x0, #0xff8]
    96d8: d65f03c0     	ret
    96dc: d503233f     	paciasp
    96e0: d101c3ff     	sub	sp, sp, #0x70
    96e4: a9027bfd     	stp	x29, x30, [sp, #0x20]
    96e8: f9001bf9     	str	x25, [sp, #0x30]
    96ec: a9045ff8     	stp	x24, x23, [sp, #0x40]
    96f0: a90557f6     	stp	x22, x21, [sp, #0x50]
    96f4: a9064ff4     	stp	x20, x19, [sp, #0x60]
    96f8: 910083fd     	add	x29, sp, #0x20
    96fc: d53bd057     	mrs	x23, TPIDR_EL0
    9700: aa0803f3     	mov	x19, x8
    9704: f94016e8     	ldr	x8, [x23, #0x28]
    9708: f81f83a8     	stur	x8, [x29, #-0x8]
    970c: f900027f     	str	xzr, [x19]
    9710: f9400015     	ldr	x21, [x0]
    9714: b4001275     	cbz	x21, 0x9960 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x294>
    9718: f94002a8     	ldr	x8, [x21]
    971c: f0000018     	adrp	x24, 0xc000
    9720: 91048318     	add	x24, x24, #0x120
    9724: aa0003f4     	mov	x20, x0
    9728: cb180109     	sub	x9, x8, x24
    972c: d112a129     	sub	x9, x9, #0x4a8
    9730: 93c90d29     	ror	x9, x9, #0x3
    9734: f101c93f     	cmp	x9, #0x72
    9738: 540012c8     	b.hi	0x9990 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x2c4>
    973c: 90ffffea     	adrp	x10, 0x5000
    9740: 912bc14a     	add	x10, x10, #0xaf0
    9744: 38696949     	ldrb	w9, [x10, x9]
    9748: 36101249     	tbz	w9, #0x2, 0x9990 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x2c4>
    974c: f0000001     	adrp	x1, 0xc000
    9750: f9400109     	ldr	x9, [x8]
    9754: f947fc21     	ldr	x1, [x1, #0xff8]
    9758: 910043e8     	add	x8, sp, #0x10
    975c: aa1503e0     	mov	x0, x21
    9760: d63f0120     	blr	x9
    9764: f9400bf5     	ldr	x21, [sp, #0x10]
    9768: b40003d5     	cbz	x21, 0x97e0 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x114>
    976c: f94002a1     	ldr	x1, [x21]
    9770: cb180028     	sub	x8, x1, x24
    9774: d1006108     	sub	x8, x8, #0x18
    9778: 93c81508     	ror	x8, x8, #0x5
    977c: f101251f     	cmp	x8, #0x49
    9780: 540011a8     	b.hi	0x99b4 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x2e8>
    9784: 90ffffe9     	adrp	x9, 0x5000
    9788: 912bc129     	add	x9, x9, #0xaf0
    978c: 38686928     	ldrb	w8, [x9, x8]
    9790: 36381128     	tbz	w8, #0x7, 0x99b4 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x2e8>
    9794: ca1503a8     	eor	x8, x29, x21
    9798: f13ffd1f     	cmp	x8, #0xfff
    979c: 54000048     	b.hi	0x97a4 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0xd8>
    97a0: 94000638     	bl	0xb080 <_ZN7android23sp_report_stack_pointerEv@plt>
    97a4: f94002a8     	ldr	x8, [x21]
    97a8: f85e8108     	ldur	x8, [x8, #-0x18]
    97ac: 8b0802a0     	add	x0, x21, x8
    97b0: f9400001     	ldr	x1, [x0]
    97b4: cb180028     	sub	x8, x1, x24
    97b8: d101e108     	sub	x8, x8, #0x78
    97bc: 93c80d08     	ror	x8, x8, #0x3
    97c0: f105891f     	cmp	x8, #0x162
    97c4: 54001048     	b.hi	0x99cc <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x300>
    97c8: 90ffffe9     	adrp	x9, 0x5000
    97cc: 912bc129     	add	x9, x9, #0xaf0
    97d0: 38686928     	ldrb	w8, [x9, x8]
    97d4: 36000fc8     	tbz	w8, #0x0, 0x99cc <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x300>
    97d8: aa1503e1     	mov	x1, x21
    97dc: 9400062d     	bl	0xb090 <_ZNK7android7RefBase22incStrongRequireStrongEPKv@plt>
    97e0: f9400276     	ldr	x22, [x19]
    97e4: b4000216     	cbz	x22, 0x9824 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x158>
    97e8: f94002c8     	ldr	x8, [x22]
    97ec: f85e8108     	ldur	x8, [x8, #-0x18]
    97f0: 8b0802c0     	add	x0, x22, x8
    97f4: f9400001     	ldr	x1, [x0]
    97f8: cb180028     	sub	x8, x1, x24
    97fc: d101e108     	sub	x8, x8, #0x78
    9800: 93c80d08     	ror	x8, x8, #0x3
    9804: f105891f     	cmp	x8, #0x162
    9808: 54000f28     	b.hi	0x99ec <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x320>
    980c: 90ffffe9     	adrp	x9, 0x5000
    9810: 912bc129     	add	x9, x9, #0xaf0
    9814: 38686928     	ldrb	w8, [x9, x8]
    9818: 36000ea8     	tbz	w8, #0x0, 0x99ec <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x320>
    981c: aa1303e1     	mov	x1, x19
    9820: 94000608     	bl	0xb040 <_ZNK7android7RefBase9decStrongEPKv@plt>
    9824: f9400268     	ldr	x8, [x19]
    9828: eb0802df     	cmp	x22, x8
    982c: 54000040     	b.eq	0x9834 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x168>
    9830: 9400061c     	bl	0xb0a0 <_ZN7android14sp_report_raceEv@plt>
    9834: f9400be8     	ldr	x8, [sp, #0x10]
    9838: f9000275     	str	x21, [x19]
    983c: b4000248     	cbz	x8, 0x9884 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x1b8>
    9840: f9400109     	ldr	x9, [x8]
    9844: f85e8129     	ldur	x9, [x9, #-0x18]
    9848: 8b090115     	add	x21, x8, x9
    984c: f94002a1     	ldr	x1, [x21]
    9850: cb180028     	sub	x8, x1, x24
    9854: d101e108     	sub	x8, x8, #0x78
    9858: 93c80d08     	ror	x8, x8, #0x3
    985c: f105891f     	cmp	x8, #0x162
    9860: 54000d68     	b.hi	0x9a0c <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x340>
    9864: 90ffffe9     	adrp	x9, 0x5000
    9868: 912bc129     	add	x9, x9, #0xaf0
    986c: 38686928     	ldrb	w8, [x9, x8]
    9870: 36000ce8     	tbz	w8, #0x0, 0x9a0c <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x340>
    9874: 910043e1     	add	x1, sp, #0x10
    9878: aa1503e0     	mov	x0, x21
    987c: 940005f1     	bl	0xb040 <_ZNK7android7RefBase9decStrongEPKv@plt>
    9880: f9400275     	ldr	x21, [x19]
    9884: b50006f5     	cbnz	x21, 0x9960 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x294>
    9888: 52800700     	mov	w0, #0x38               // =56
    988c: 94000559     	bl	0xadf0 <_Znwm@plt>
    9890: 9100a016     	add	x22, x0, #0x28
    9894: aa0003f5     	mov	x21, x0
    9898: aa1603e0     	mov	x0, x22
    989c: 94000605     	bl	0xb0b0 <_ZN7android7RefBaseC2Ev@plt>
    98a0: 90000039     	adrp	x25, 0xd000
    98a4: f9400739     	ldr	x25, [x25, #0x8]
    98a8: aa1503e0     	mov	x0, x21
    98ac: 91006321     	add	x1, x25, #0x18
    98b0: 94000604     	bl	0xb0c0 <_ZN7android10IInterfaceC2Ev@plt>
    98b4: 90000028     	adrp	x8, 0xd000
    98b8: f9400908     	ldr	x8, [x8, #0x10]
    98bc: 910022a0     	add	x0, x21, #0x8
    98c0: 9100c321     	add	x1, x25, #0x30
    98c4: aa1403e2     	mov	x2, x20
    98c8: 91006109     	add	x9, x8, #0x18
    98cc: 9101e108     	add	x8, x8, #0x78
    98d0: f90002a9     	str	x9, [x21]
    98d4: f90016a8     	str	x8, [x21, #0x28]
    98d8: 940005fe     	bl	0xb0d0 <_ZN7android9BpRefBaseC2ERKNS_2spINS_7IBinderEEE@plt>
    98dc: 90000028     	adrp	x8, 0xd000
    98e0: f9400d08     	ldr	x8, [x8, #0x18]
    98e4: aa1603e0     	mov	x0, x22
    98e8: aa1503e1     	mov	x1, x21
    98ec: 91006109     	add	x9, x8, #0x18
    98f0: 9102e10a     	add	x10, x8, #0xb8
    98f4: 91016108     	add	x8, x8, #0x58
    98f8: f90016aa     	str	x10, [x21, #0x28]
    98fc: a90022a9     	stp	x9, x8, [x21]
    9900: 940005f8     	bl	0xb0e0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    9904: f9400276     	ldr	x22, [x19]
    9908: b4000236     	cbz	x22, 0x994c <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x280>
    990c: f94002c8     	ldr	x8, [x22]
    9910: f85e8108     	ldur	x8, [x8, #-0x18]
    9914: 8b0802d4     	add	x20, x22, x8
    9918: f9400281     	ldr	x1, [x20]
    991c: cb180028     	sub	x8, x1, x24
    9920: d101e108     	sub	x8, x8, #0x78
    9924: 93c80d08     	ror	x8, x8, #0x3
    9928: f105891f     	cmp	x8, #0x162
    992c: 540007c8     	b.hi	0x9a24 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x358>
    9930: 90ffffe9     	adrp	x9, 0x5000
    9934: 912bc129     	add	x9, x9, #0xaf0
    9938: 38686928     	ldrb	w8, [x9, x8]
    993c: 36000748     	tbz	w8, #0x0, 0x9a24 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x358>
    9940: aa1403e0     	mov	x0, x20
    9944: aa1303e1     	mov	x1, x19
    9948: 940005be     	bl	0xb040 <_ZNK7android7RefBase9decStrongEPKv@plt>
    994c: f9400268     	ldr	x8, [x19]
    9950: eb0802df     	cmp	x22, x8
    9954: 54000040     	b.eq	0x995c <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x290>
    9958: 940005d2     	bl	0xb0a0 <_ZN7android14sp_report_raceEv@plt>
    995c: f9000275     	str	x21, [x19]
    9960: f94016e8     	ldr	x8, [x23, #0x28]
    9964: f85f83a9     	ldur	x9, [x29, #-0x8]
    9968: eb09011f     	cmp	x8, x9
    996c: 54000681     	b.ne	0x9a3c <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x370>
    9970: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    9974: a94557f6     	ldp	x22, x21, [sp, #0x50]
    9978: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    997c: f9401bf9     	ldr	x25, [sp, #0x30]
    9980: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    9984: 9101c3ff     	add	sp, sp, #0x70
    9988: d50323bf     	autiasp
    998c: d65f03c0     	ret
    9990: d29c9f00     	mov	x0, #0xe4f8             // =58616
    9994: f2ba7c60     	movk	x0, #0xd3e3, lsl #16
    9998: f2daca20     	movk	x0, #0xd651, lsl #32
    999c: f2ef1840     	movk	x0, #0x78c2, lsl #48
    99a0: aa0803e1     	mov	x1, x8
    99a4: f90007e8     	str	x8, [sp, #0x8]
    99a8: 9400059a     	bl	0xb010 <__cfi_slowpath@plt>
    99ac: f94007e8     	ldr	x8, [sp, #0x8]
    99b0: 17ffff67     	b	0x974c <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x80>
    99b4: d28cdf20     	mov	x0, #0x66f9             // =26361
    99b8: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    99bc: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    99c0: f2ee8020     	movk	x0, #0x7401, lsl #48
    99c4: 94000593     	bl	0xb010 <__cfi_slowpath@plt>
    99c8: 17ffff73     	b	0x9794 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0xc8>
    99cc: aa0003f6     	mov	x22, x0
    99d0: d29ef500     	mov	x0, #0xf7a8             // =63400
    99d4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    99d8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    99dc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    99e0: 9400058c     	bl	0xb010 <__cfi_slowpath@plt>
    99e4: aa1603e0     	mov	x0, x22
    99e8: 17ffff7c     	b	0x97d8 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x10c>
    99ec: f90007e0     	str	x0, [sp, #0x8]
    99f0: d29ef500     	mov	x0, #0xf7a8             // =63400
    99f4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    99f8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    99fc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    9a00: 94000584     	bl	0xb010 <__cfi_slowpath@plt>
    9a04: f94007e0     	ldr	x0, [sp, #0x8]
    9a08: 17ffff85     	b	0x981c <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x150>
    9a0c: d29ef500     	mov	x0, #0xf7a8             // =63400
    9a10: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    9a14: f2ca35e0     	movk	x0, #0x51af, lsl #32
    9a18: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    9a1c: 9400057d     	bl	0xb010 <__cfi_slowpath@plt>
    9a20: 17ffff95     	b	0x9874 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x1a8>
    9a24: d29ef500     	mov	x0, #0xf7a8             // =63400
    9a28: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    9a2c: f2ca35e0     	movk	x0, #0x51af, lsl #32
    9a30: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    9a34: 94000577     	bl	0xb010 <__cfi_slowpath@plt>
    9a38: 17ffffc2     	b	0x9940 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x274>
    9a3c: 94000529     	bl	0xaee0 <__stack_chk_fail@plt>
    9a40: d503233f     	paciasp
    9a44: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9a48: a9014ff4     	stp	x20, x19, [sp, #0x10]
    9a4c: 910003fd     	mov	x29, sp
    9a50: 90000034     	adrp	x20, 0xd000
    9a54: f9400694     	ldr	x20, [x20, #0x8]
    9a58: aa0003f3     	mov	x19, x0
    9a5c: 91002000     	add	x0, x0, #0x8
    9a60: 9100c281     	add	x1, x20, #0x30
    9a64: 940005a3     	bl	0xb0f0 <_ZN7android9BpRefBaseD2Ev@plt>
    9a68: 91006281     	add	x1, x20, #0x18
    9a6c: aa1303e0     	mov	x0, x19
    9a70: 940005a4     	bl	0xb100 <_ZN7android10IInterfaceD2Ev@plt>
    9a74: 9100a260     	add	x0, x19, #0x28
    9a78: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    9a7c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9a80: d50323bf     	autiasp
    9a84: 140005a3     	b	0xb110 <_ZN7android7RefBaseD2Ev@plt>
    9a88: d503233f     	paciasp
    9a8c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9a90: a9014ff4     	stp	x20, x19, [sp, #0x10]
    9a94: 910003fd     	mov	x29, sp
    9a98: 90000034     	adrp	x20, 0xd000
    9a9c: f9400694     	ldr	x20, [x20, #0x8]
    9aa0: aa0003f3     	mov	x19, x0
    9aa4: 91002000     	add	x0, x0, #0x8
    9aa8: 9100c281     	add	x1, x20, #0x30
    9aac: 94000591     	bl	0xb0f0 <_ZN7android9BpRefBaseD2Ev@plt>
    9ab0: 91006281     	add	x1, x20, #0x18
    9ab4: aa1303e0     	mov	x0, x19
    9ab8: 94000592     	bl	0xb100 <_ZN7android10IInterfaceD2Ev@plt>
    9abc: 9100a260     	add	x0, x19, #0x28
    9ac0: 94000594     	bl	0xb110 <_ZN7android7RefBaseD2Ev@plt>
    9ac4: aa1303e0     	mov	x0, x19
    9ac8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    9acc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9ad0: d50323bf     	autiasp
    9ad4: 140004d3     	b	0xae20 <_ZdlPv@plt>
    9ad8: d503233f     	paciasp
    9adc: d10083ff     	sub	sp, sp, #0x20
    9ae0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    9ae4: 910043fd     	add	x29, sp, #0x10
    9ae8: f9400401     	ldr	x1, [x0, #0x8]
    9aec: f0000008     	adrp	x8, 0xc000
    9af0: 91048108     	add	x8, x8, #0x120
    9af4: cb080028     	sub	x8, x1, x8
    9af8: d1046108     	sub	x8, x8, #0x118
    9afc: 93c81908     	ror	x8, x8, #0x6
    9b00: f1001d1f     	cmp	x8, #0x7
    9b04: 54000168     	b.hi	0x9b30 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x464>
    9b08: 52800029     	mov	w9, #0x1                // =1
    9b0c: 1ac82128     	lsl	w8, w9, w8
    9b10: 52801229     	mov	w9, #0x91               // =145
    9b14: 6a09011f     	tst	w8, w9
    9b18: 540000c0     	b.eq	0x9b30 <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x464>
    9b1c: f9400800     	ldr	x0, [x0, #0x10]
    9b20: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    9b24: 910083ff     	add	sp, sp, #0x20
    9b28: d50323bf     	autiasp
    9b2c: d65f03c0     	ret
    9b30: f90007e0     	str	x0, [sp, #0x8]
    9b34: d28b1f20     	mov	x0, #0x58f9             // =22777
    9b38: f2bc84c0     	movk	x0, #0xe426, lsl #16
    9b3c: f2dd0280     	movk	x0, #0xe814, lsl #32
    9b40: f2fb6260     	movk	x0, #0xdb13, lsl #48
    9b44: 94000533     	bl	0xb010 <__cfi_slowpath@plt>
    9b48: f94007e0     	ldr	x0, [sp, #0x8]
    9b4c: 17fffff4     	b	0x9b1c <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x450>

0000000000009b50 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb>:
    9b50: d503233f     	paciasp
    9b54: d10603ff     	sub	sp, sp, #0x180
    9b58: a9127bfd     	stp	x29, x30, [sp, #0x120]
    9b5c: a9136ffc     	stp	x28, x27, [sp, #0x130]
    9b60: a91467fa     	stp	x26, x25, [sp, #0x140]
    9b64: a9155ff8     	stp	x24, x23, [sp, #0x150]
    9b68: a91657f6     	stp	x22, x21, [sp, #0x160]
    9b6c: a9174ff4     	stp	x20, x19, [sp, #0x170]
    9b70: 910483fd     	add	x29, sp, #0x120
    9b74: d53bd05a     	mrs	x26, TPIDR_EL0
    9b78: aa0803f3     	mov	x19, x8
    9b7c: f9401748     	ldr	x8, [x26, #0x28]
    9b80: aa0003f9     	mov	x25, x0
    9b84: 6f00e400     	movi	v0.2d, #0000000000000000
    9b88: d10203a0     	sub	x0, x29, #0x80
    9b8c: aa0403f6     	mov	x22, x4
    9b90: aa0303f4     	mov	x20, x3
    9b94: aa0203f5     	mov	x21, x2
    9b98: 2a0103f7     	mov	w23, w1
    9b9c: f81f83a8     	stur	x8, [x29, #-0x8]
    9ba0: f81f03bf     	stur	xzr, [x29, #-0x10]
    9ba4: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    9ba8: ad3d83a0     	stp	q0, q0, [x29, #-0x50]
    9bac: ad3c83a0     	stp	q0, q0, [x29, #-0x70]
    9bb0: 3c9803a0     	stur	q0, [x29, #-0x80]
    9bb4: 9400055b     	bl	0xb120 <_ZN7android6ParcelC1Ev@plt>
    9bb8: f9400721     	ldr	x1, [x25, #0x8]
    9bbc: f000001b     	adrp	x27, 0xc000
    9bc0: 9104837b     	add	x27, x27, #0x120
    9bc4: cb1b0028     	sub	x8, x1, x27
    9bc8: d1046108     	sub	x8, x8, #0x118
    9bcc: 93c81908     	ror	x8, x8, #0x6
    9bd0: f1001d1f     	cmp	x8, #0x7
    9bd4: 540003a8     	b.hi	0x9c48 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0xf8>
    9bd8: 52800029     	mov	w9, #0x1                // =1
    9bdc: 1ac82128     	lsl	w8, w9, w8
    9be0: 52801229     	mov	w9, #0x91               // =145
    9be4: 6a09011f     	tst	w8, w9
    9be8: 54000300     	b.eq	0x9c48 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0xf8>
    9bec: f9400b38     	ldr	x24, [x25, #0x10]
    9bf0: b40003b8     	cbz	x24, 0x9c64 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x114>
    9bf4: ca1803a8     	eor	x8, x29, x24
    9bf8: f13ffd1f     	cmp	x8, #0xfff
    9bfc: 54000048     	b.hi	0x9c04 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0xb4>
    9c00: 94000520     	bl	0xb080 <_ZN7android23sp_report_stack_pointerEv@plt>
    9c04: f9400308     	ldr	x8, [x24]
    9c08: f85e8108     	ldur	x8, [x8, #-0x18]
    9c0c: 8b080300     	add	x0, x24, x8
    9c10: f9400001     	ldr	x1, [x0]
    9c14: cb1b0028     	sub	x8, x1, x27
    9c18: d101e108     	sub	x8, x8, #0x78
    9c1c: 93c80d08     	ror	x8, x8, #0x3
    9c20: f105891f     	cmp	x8, #0x162
    9c24: 54001808     	b.hi	0x9f24 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x3d4>
    9c28: 90ffffe9     	adrp	x9, 0x5000
    9c2c: 912bc129     	add	x9, x9, #0xaf0
    9c30: 38686928     	ldrb	w8, [x9, x8]
    9c34: 36001788     	tbz	w8, #0x0, 0x9f24 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x3d4>
    9c38: aa1803e1     	mov	x1, x24
    9c3c: 94000515     	bl	0xb090 <_ZNK7android7RefBase22incStrongRequireStrongEPKv@plt>
    9c40: f90013f8     	str	x24, [sp, #0x20]
    9c44: 14000009     	b	0x9c68 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x118>
    9c48: d28b1f20     	mov	x0, #0x58f9             // =22777
    9c4c: f2bc84c0     	movk	x0, #0xe426, lsl #16
    9c50: f2dd0280     	movk	x0, #0xe814, lsl #32
    9c54: f2fb6260     	movk	x0, #0xdb13, lsl #48
    9c58: 940004ee     	bl	0xb010 <__cfi_slowpath@plt>
    9c5c: f9400b38     	ldr	x24, [x25, #0x10]
    9c60: b5fffcb8     	cbnz	x24, 0x9bf4 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0xa4>
    9c64: f90013ff     	str	xzr, [sp, #0x20]
    9c68: d10203a0     	sub	x0, x29, #0x80
    9c6c: 910083e1     	add	x1, sp, #0x20
    9c70: 94000530     	bl	0xb130 <_ZN7android6Parcel13markForBinderERKNS_2spINS_7IBinderEEE@plt>
    9c74: f94013e8     	ldr	x8, [sp, #0x20]
    9c78: b4000228     	cbz	x8, 0x9cbc <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x16c>
    9c7c: f9400109     	ldr	x9, [x8]
    9c80: f85e8129     	ldur	x9, [x9, #-0x18]
    9c84: 8b090118     	add	x24, x8, x9
    9c88: f9400301     	ldr	x1, [x24]
    9c8c: cb1b0028     	sub	x8, x1, x27
    9c90: d101e108     	sub	x8, x8, #0x78
    9c94: 93c80d08     	ror	x8, x8, #0x3
    9c98: f105891f     	cmp	x8, #0x162
    9c9c: 54001548     	b.hi	0x9f44 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x3f4>
    9ca0: 90ffffe9     	adrp	x9, 0x5000
    9ca4: 912bc129     	add	x9, x9, #0xaf0
    9ca8: 38686928     	ldrb	w8, [x9, x8]
    9cac: 360014c8     	tbz	w8, #0x0, 0x9f44 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x3f4>
    9cb0: 910083e1     	add	x1, sp, #0x20
    9cb4: aa1803e0     	mov	x0, x24
    9cb8: 940004e2     	bl	0xb040 <_ZNK7android7RefBase9decStrongEPKv@plt>
    9cbc: 6f00e400     	movi	v0.2d, #0000000000000000
    9cc0: 910083e0     	add	x0, sp, #0x20
    9cc4: f9004bff     	str	xzr, [sp, #0x90]
    9cc8: ad0383e0     	stp	q0, q0, [sp, #0x70]
    9ccc: ad0283e0     	stp	q0, q0, [sp, #0x50]
    9cd0: ad0183e0     	stp	q0, q0, [sp, #0x30]
    9cd4: 3d800be0     	str	q0, [sp, #0x20]
    9cd8: 94000512     	bl	0xb120 <_ZN7android6ParcelC1Ev@plt>
    9cdc: 910043e8     	add	x8, sp, #0x10
    9ce0: 91002118     	add	x24, x8, #0x8
    9ce4: aa1803e0     	mov	x0, x24
    9ce8: a9017fff     	stp	xzr, xzr, [sp, #0x10]
    9cec: 94000515     	bl	0xb140 <_ZN7android7String8C1Ev@plt>
    9cf0: f9400328     	ldr	x8, [x25]
    9cf4: cb1b0109     	sub	x9, x8, x27
    9cf8: d1006129     	sub	x9, x9, #0x18
    9cfc: 93c91529     	ror	x9, x9, #0x5
    9d00: f101253f     	cmp	x9, #0x49
    9d04: 54000fa8     	b.hi	0x9ef8 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x3a8>
    9d08: 90ffffea     	adrp	x10, 0x5000
    9d0c: 912bc14a     	add	x10, x10, #0xaf0
    9d10: 38696949     	ldrb	w9, [x10, x9]
    9d14: 36380f29     	tbz	w9, #0x7, 0x9ef8 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x3a8>
    9d18: f9400d08     	ldr	x8, [x8, #0x18]
    9d1c: aa1903e0     	mov	x0, x25
    9d20: d63f0100     	blr	x8
    9d24: aa0003e1     	mov	x1, x0
    9d28: d10203a0     	sub	x0, x29, #0x80
    9d2c: 94000509     	bl	0xb150 <_ZN7android6Parcel19writeInterfaceTokenERKNS_8String16E@plt>
    9d30: 2a0003e1     	mov	w1, w0
    9d34: 35000240     	cbnz	w0, 0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9d38: d10203a0     	sub	x0, x29, #0x80
    9d3c: 2a1703e1     	mov	w1, w23
    9d40: 94000508     	bl	0xb160 <_ZN7android6Parcel10writeInt32Ei@plt>
    9d44: 2a0003e1     	mov	w1, w0
    9d48: 350001a0     	cbnz	w0, 0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9d4c: a94022a9     	ldp	x9, x8, [x21]
    9d50: cb090108     	sub	x8, x8, x9
    9d54: 9343fd09     	asr	x9, x8, #3
    9d58: d35ffd29     	lsr	x9, x9, #31
    9d5c: b4000069     	cbz	x9, 0x9d68 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x218>
    9d60: 128002a1     	mov	w1, #-0x16              // =-22
    9d64: 14000006     	b	0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9d68: d343fd01     	lsr	x1, x8, #3
    9d6c: d10203a0     	sub	x0, x29, #0x80
    9d70: 940004fc     	bl	0xb160 <_ZN7android6Parcel10writeInt32Ei@plt>
    9d74: 2a0003e1     	mov	w1, w0
    9d78: 34000360     	cbz	w0, 0x9de4 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x294>
    9d7c: 910043e0     	add	x0, sp, #0x10
    9d80: 940004fc     	bl	0xb170 <_ZN7android6binder6Status14setFromStatusTEi@plt>
    9d84: f9400be8     	ldr	x8, [sp, #0x10]
    9d88: aa1803e1     	mov	x1, x24
    9d8c: f8008668     	str	x8, [x19], #0x8
    9d90: aa1303e0     	mov	x0, x19
    9d94: 940004fb     	bl	0xb180 <_ZN7android7String8C1ERKS0_@plt>
    9d98: aa1803e0     	mov	x0, x24
    9d9c: 9400047d     	bl	0xaf90 <_ZN7android7String8D1Ev@plt>
    9da0: 910083e0     	add	x0, sp, #0x20
    9da4: 940004fb     	bl	0xb190 <_ZN7android6ParcelD1Ev@plt>
    9da8: d10203a0     	sub	x0, x29, #0x80
    9dac: 940004f9     	bl	0xb190 <_ZN7android6ParcelD1Ev@plt>
    9db0: f9401748     	ldr	x8, [x26, #0x28]
    9db4: f85f83a9     	ldur	x9, [x29, #-0x8]
    9db8: eb09011f     	cmp	x8, x9
    9dbc: 540011c1     	b.ne	0x9ff4 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4a4>
    9dc0: a9574ff4     	ldp	x20, x19, [sp, #0x170]
    9dc4: a95657f6     	ldp	x22, x21, [sp, #0x160]
    9dc8: a9555ff8     	ldp	x24, x23, [sp, #0x150]
    9dcc: a95467fa     	ldp	x26, x25, [sp, #0x140]
    9dd0: a9536ffc     	ldp	x28, x27, [sp, #0x130]
    9dd4: a9527bfd     	ldp	x29, x30, [sp, #0x120]
    9dd8: 910603ff     	add	sp, sp, #0x180
    9ddc: d50323bf     	autiasp
    9de0: d65f03c0     	ret
    9de4: a9402289     	ldp	x9, x8, [x20]
    9de8: cb090101     	sub	x1, x8, x9
    9dec: d35ffc28     	lsr	x8, x1, #31
    9df0: b5fffb88     	cbnz	x8, 0x9d60 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x210>
    9df4: d10203a0     	sub	x0, x29, #0x80
    9df8: 940004da     	bl	0xb160 <_ZN7android6Parcel10writeInt32Ei@plt>
    9dfc: 2a0003e1     	mov	w1, w0
    9e00: 35fffbe0     	cbnz	w0, 0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9e04: f9400721     	ldr	x1, [x25, #0x8]
    9e08: cb1b0028     	sub	x8, x1, x27
    9e0c: d1046108     	sub	x8, x8, #0x118
    9e10: 93c81908     	ror	x8, x8, #0x6
    9e14: f1001d1f     	cmp	x8, #0x7
    9e18: 54000cc8     	b.hi	0x9fb0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x460>
    9e1c: 52800029     	mov	w9, #0x1                // =1
    9e20: 1ac82128     	lsl	w8, w9, w8
    9e24: 52801229     	mov	w9, #0x91               // =145
    9e28: 6a09011f     	tst	w8, w9
    9e2c: 54000c20     	b.eq	0x9fb0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x460>
    9e30: f9400b39     	ldr	x25, [x25, #0x10]
    9e34: f9400328     	ldr	x8, [x25]
    9e38: cb1b0109     	sub	x9, x8, x27
    9e3c: d112a129     	sub	x9, x9, #0x4a8
    9e40: 93c90d29     	ror	x9, x9, #0x3
    9e44: f101c93f     	cmp	x9, #0x72
    9e48: 54000c08     	b.hi	0x9fc8 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x478>
    9e4c: 90ffffea     	adrp	x10, 0x5000
    9e50: 912bc14a     	add	x10, x10, #0xaf0
    9e54: 38696949     	ldrb	w9, [x10, x9]
    9e58: 36100b89     	tbz	w9, #0x2, 0x9fc8 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x478>
    9e5c: f9401508     	ldr	x8, [x8, #0x28]
    9e60: d10203a2     	sub	x2, x29, #0x80
    9e64: 910083e3     	add	x3, sp, #0x20
    9e68: 52800021     	mov	w1, #0x1                // =1
    9e6c: aa1903e0     	mov	x0, x25
    9e70: 2a1f03e4     	mov	w4, wzr
    9e74: d63f0100     	blr	x8
    9e78: 34000140     	cbz	w0, 0x9ea0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x350>
    9e7c: 2a0003e1     	mov	w1, w0
    9e80: 3101281f     	cmn	w0, #0x4a
    9e84: 54fff7c1     	b.ne	0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9e88: 90000028     	adrp	x8, 0xd000
    9e8c: f9400108     	ldr	x8, [x8]
    9e90: f9400119     	ldr	x25, [x8]
    9e94: b5000659     	cbnz	x25, 0x9f5c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x40c>
    9e98: 12800921     	mov	w1, #-0x4a              // =-74
    9e9c: 17ffffb8     	b	0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9ea0: 910043e0     	add	x0, sp, #0x10
    9ea4: 910083e1     	add	x1, sp, #0x20
    9ea8: 940004be     	bl	0xb1a0 <_ZN7android6binder6Status14readFromParcelERKNS_6ParcelE@plt>
    9eac: 2a0003e1     	mov	w1, w0
    9eb0: 35fff660     	cbnz	w0, 0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9eb4: b94013e8     	ldr	w8, [sp, #0x10]
    9eb8: 35fff668     	cbnz	w8, 0x9d84 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x234>
    9ebc: 910083e0     	add	x0, sp, #0x20
    9ec0: aa1603e1     	mov	x1, x22
    9ec4: 940004bb     	bl	0xb1b0 <_ZNK7android6Parcel8readBoolEPb@plt>
    9ec8: 2a0003e1     	mov	w1, w0
    9ecc: 35fff580     	cbnz	w0, 0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9ed0: 910083e0     	add	x0, sp, #0x20
    9ed4: aa1503e1     	mov	x1, x21
    9ed8: 940004ba     	bl	0xb1c0 <_ZNK7android6Parcel18readString16VectorEPNSt3__16vectorINS_8String16ENS1_9allocatorIS3_EEEE@plt>
    9edc: 2a0003e1     	mov	w1, w0
    9ee0: 35fff4e0     	cbnz	w0, 0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9ee4: 910083e0     	add	x0, sp, #0x20
    9ee8: aa1403e1     	mov	x1, x20
    9eec: 940004b9     	bl	0xb1d0 <_ZNK7android6Parcel14readByteVectorEPNSt3__16vectorIhNS1_9allocatorIhEEEE@plt>
    9ef0: 2a0003e1     	mov	w1, w0
    9ef4: 17ffffa2     	b	0x9d7c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x22c>
    9ef8: d28cdf20     	mov	x0, #0x66f9             // =26361
    9efc: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    9f00: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    9f04: f2ee8020     	movk	x0, #0x7401, lsl #48
    9f08: aa0803e1     	mov	x1, x8
    9f0c: f90007fa     	str	x26, [sp, #0x8]
    9f10: aa0803fa     	mov	x26, x8
    9f14: 9400043f     	bl	0xb010 <__cfi_slowpath@plt>
    9f18: aa1a03e8     	mov	x8, x26
    9f1c: f94007fa     	ldr	x26, [sp, #0x8]
    9f20: 17ffff7e     	b	0x9d18 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x1c8>
    9f24: f90007e0     	str	x0, [sp, #0x8]
    9f28: d29ef500     	mov	x0, #0xf7a8             // =63400
    9f2c: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    9f30: f2ca35e0     	movk	x0, #0x51af, lsl #32
    9f34: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    9f38: 94000436     	bl	0xb010 <__cfi_slowpath@plt>
    9f3c: f94007e0     	ldr	x0, [sp, #0x8]
    9f40: 17ffff3e     	b	0x9c38 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0xe8>
    9f44: d29ef500     	mov	x0, #0xf7a8             // =63400
    9f48: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    9f4c: f2ca35e0     	movk	x0, #0x51af, lsl #32
    9f50: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    9f54: 9400042f     	bl	0xb010 <__cfi_slowpath@plt>
    9f58: 17ffff56     	b	0x9cb0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x160>
    9f5c: f90007fa     	str	x26, [sp, #0x8]
    9f60: f940033a     	ldr	x26, [x25]
    9f64: cb1b0348     	sub	x8, x26, x27
    9f68: d1006108     	sub	x8, x8, #0x18
    9f6c: 93c81508     	ror	x8, x8, #0x5
    9f70: f101251f     	cmp	x8, #0x49
    9f74: 54000428     	b.hi	0x9ff8 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4a8>
    9f78: 90ffffe9     	adrp	x9, 0x5000
    9f7c: 912bc129     	add	x9, x9, #0xaf0
    9f80: 38686928     	ldrb	w8, [x9, x8]
    9f84: 363803a8     	tbz	w8, #0x7, 0x9ff8 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x4a8>
    9f88: f9401349     	ldr	x9, [x26, #0x20]
    9f8c: aa1303e8     	mov	x8, x19
    9f90: aa1903e0     	mov	x0, x25
    9f94: 2a1703e1     	mov	w1, w23
    9f98: aa1503e2     	mov	x2, x21
    9f9c: aa1403e3     	mov	x3, x20
    9fa0: aa1603e4     	mov	x4, x22
    9fa4: d63f0120     	blr	x9
    9fa8: f94007fa     	ldr	x26, [sp, #0x8]
    9fac: 17ffff7b     	b	0x9d98 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x248>
    9fb0: d28b1f20     	mov	x0, #0x58f9             // =22777
    9fb4: f2bc84c0     	movk	x0, #0xe426, lsl #16
    9fb8: f2dd0280     	movk	x0, #0xe814, lsl #32
    9fbc: f2fb6260     	movk	x0, #0xdb13, lsl #48
    9fc0: 94000414     	bl	0xb010 <__cfi_slowpath@plt>
    9fc4: 17ffff9b     	b	0x9e30 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x2e0>
    9fc8: d29c9f00     	mov	x0, #0xe4f8             // =58616
    9fcc: f2ba7c60     	movk	x0, #0xd3e3, lsl #16
    9fd0: f2daca20     	movk	x0, #0xd651, lsl #32
    9fd4: f2ef1840     	movk	x0, #0x78c2, lsl #48
    9fd8: aa0803e1     	mov	x1, x8
    9fdc: f90007fa     	str	x26, [sp, #0x8]
    9fe0: aa0803fa     	mov	x26, x8
    9fe4: 9400040b     	bl	0xb010 <__cfi_slowpath@plt>
    9fe8: aa1a03e8     	mov	x8, x26
    9fec: f94007fa     	ldr	x26, [sp, #0x8]
    9ff0: 17ffff9b     	b	0x9e5c <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x30c>
    9ff4: 940003bb     	bl	0xaee0 <__stack_chk_fail@plt>
    9ff8: d28cdf20     	mov	x0, #0x66f9             // =26361
    9ffc: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    a000: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    a004: f2ee8020     	movk	x0, #0x7401, lsl #48
    a008: aa1a03e1     	mov	x1, x26
    a00c: 94000401     	bl	0xb010 <__cfi_slowpath@plt>
    a010: 17ffffde     	b	0x9f88 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfo7requestEiPNSt3__16vectorIN7android8String16ENS6_9allocatorIS9_EEEEPNS7_IhNSA_IhEEEEPb+0x438>
    a014: d503233f     	paciasp
    a018: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a01c: f9000bf5     	str	x21, [sp, #0x10]
    a020: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a024: 910003fd     	mov	x29, sp
    a028: f0000015     	adrp	x21, 0xd000
    a02c: f94006b5     	ldr	x21, [x21, #0x8]
    a030: aa0003f3     	mov	x19, x0
    a034: d1002014     	sub	x20, x0, #0x8
    a038: 9100c2a1     	add	x1, x21, #0x30
    a03c: 9400042d     	bl	0xb0f0 <_ZN7android9BpRefBaseD2Ev@plt>
    a040: 910062a1     	add	x1, x21, #0x18
    a044: aa1403e0     	mov	x0, x20
    a048: 9400042e     	bl	0xb100 <_ZN7android10IInterfaceD2Ev@plt>
    a04c: 91008260     	add	x0, x19, #0x20
    a050: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a054: f9400bf5     	ldr	x21, [sp, #0x10]
    a058: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a05c: d50323bf     	autiasp
    a060: 1400042c     	b	0xb110 <_ZN7android7RefBaseD2Ev@plt>
    a064: d503233f     	paciasp
    a068: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a06c: f9000bf5     	str	x21, [sp, #0x10]
    a070: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a074: 910003fd     	mov	x29, sp
    a078: f0000015     	adrp	x21, 0xd000
    a07c: f94006b5     	ldr	x21, [x21, #0x8]
    a080: aa0003f3     	mov	x19, x0
    a084: d1002014     	sub	x20, x0, #0x8
    a088: 9100c2a1     	add	x1, x21, #0x30
    a08c: 94000419     	bl	0xb0f0 <_ZN7android9BpRefBaseD2Ev@plt>
    a090: 910062a1     	add	x1, x21, #0x18
    a094: aa1403e0     	mov	x0, x20
    a098: 9400041a     	bl	0xb100 <_ZN7android10IInterfaceD2Ev@plt>
    a09c: 91008260     	add	x0, x19, #0x20
    a0a0: 9400041c     	bl	0xb110 <_ZN7android7RefBaseD2Ev@plt>
    a0a4: aa1403e0     	mov	x0, x20
    a0a8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a0ac: f9400bf5     	ldr	x21, [sp, #0x10]
    a0b0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a0b4: d50323bf     	autiasp
    a0b8: 1400035a     	b	0xae20 <_ZdlPv@plt>
    a0bc: d503233f     	paciasp
    a0c0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a0c4: a9014ff4     	stp	x20, x19, [sp, #0x10]
    a0c8: 910003fd     	mov	x29, sp
    a0cc: f9400008     	ldr	x8, [x0]
    a0d0: f0000014     	adrp	x20, 0xd000
    a0d4: f85e8108     	ldur	x8, [x8, #-0x18]
    a0d8: f9400694     	ldr	x20, [x20, #0x8]
    a0dc: 8b080013     	add	x19, x0, x8
    a0e0: 91002260     	add	x0, x19, #0x8
    a0e4: 9100c281     	add	x1, x20, #0x30
    a0e8: 94000402     	bl	0xb0f0 <_ZN7android9BpRefBaseD2Ev@plt>
    a0ec: 91006281     	add	x1, x20, #0x18
    a0f0: aa1303e0     	mov	x0, x19
    a0f4: 94000403     	bl	0xb100 <_ZN7android10IInterfaceD2Ev@plt>
    a0f8: 9100a260     	add	x0, x19, #0x28
    a0fc: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    a100: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a104: d50323bf     	autiasp
    a108: 14000402     	b	0xb110 <_ZN7android7RefBaseD2Ev@plt>
    a10c: d503233f     	paciasp
    a110: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a114: a9014ff4     	stp	x20, x19, [sp, #0x10]
    a118: 910003fd     	mov	x29, sp
    a11c: f9400008     	ldr	x8, [x0]
    a120: f0000014     	adrp	x20, 0xd000
    a124: f85e8108     	ldur	x8, [x8, #-0x18]
    a128: f9400694     	ldr	x20, [x20, #0x8]
    a12c: 8b080013     	add	x19, x0, x8
    a130: 91002260     	add	x0, x19, #0x8
    a134: 9100c281     	add	x1, x20, #0x30
    a138: 940003ee     	bl	0xb0f0 <_ZN7android9BpRefBaseD2Ev@plt>
    a13c: 91006281     	add	x1, x20, #0x18
    a140: aa1303e0     	mov	x0, x19
    a144: 940003ef     	bl	0xb100 <_ZN7android10IInterfaceD2Ev@plt>
    a148: 9100a260     	add	x0, x19, #0x28
    a14c: 940003f1     	bl	0xb110 <_ZN7android7RefBaseD2Ev@plt>
    a150: aa1303e0     	mov	x0, x19
    a154: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    a158: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a15c: d50323bf     	autiasp
    a160: 14000330     	b	0xae20 <_ZdlPv@plt>
    a164: d503233f     	paciasp
    a168: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a16c: 910003fd     	mov	x29, sp
    a170: 9400031c     	bl	0xade0 <abort@plt>

000000000000a174 <_ZN3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD1Ev>:
    a174: d503233f     	paciasp
    a178: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a17c: 910003fd     	mov	x29, sp
    a180: 94000318     	bl	0xade0 <abort@plt>

000000000000a184 <_ZN3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev>:
    a184: d503233f     	paciasp
    a188: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a18c: 910003fd     	mov	x29, sp
    a190: 94000314     	bl	0xade0 <abort@plt>

000000000000a194 <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD1Ev>:
    a194: d503233f     	paciasp
    a198: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a19c: 910003fd     	mov	x29, sp
    a1a0: 94000310     	bl	0xade0 <abort@plt>

000000000000a1a4 <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev>:
    a1a4: d503233f     	paciasp
    a1a8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a1ac: 910003fd     	mov	x29, sp
    a1b0: 9400030c     	bl	0xade0 <abort@plt>
    a1b4: d503233f     	paciasp
    a1b8: d100c3ff     	sub	sp, sp, #0x30
    a1bc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    a1c0: f90013f3     	str	x19, [sp, #0x20]
    a1c4: 910043fd     	add	x29, sp, #0x10
    a1c8: f9400013     	ldr	x19, [x0]
    a1cc: b40002b3     	cbz	x19, 0xa220 <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev+0x7c>
    a1d0: f900001f     	str	xzr, [x0]
    a1d4: f0000008     	adrp	x8, 0xd000
    a1d8: f9400108     	ldr	x8, [x8]
    a1dc: f9400100     	ldr	x0, [x8]
    a1e0: f9000113     	str	x19, [x8]
    a1e4: b40001e0     	cbz	x0, 0xa220 <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev+0x7c>
    a1e8: f9400008     	ldr	x8, [x0]
    a1ec: d0000009     	adrp	x9, 0xc000
    a1f0: 91048129     	add	x9, x9, #0x120
    a1f4: cb090109     	sub	x9, x8, x9
    a1f8: d1006129     	sub	x9, x9, #0x18
    a1fc: 93c91529     	ror	x9, x9, #0x5
    a200: f101253f     	cmp	x9, #0x49
    a204: 540001c8     	b.hi	0xa23c <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev+0x98>
    a208: f0ffffca     	adrp	x10, 0x5000
    a20c: 912bc14a     	add	x10, x10, #0xaf0
    a210: 38696949     	ldrb	w9, [x10, x9]
    a214: 36380149     	tbz	w9, #0x7, 0xa23c <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev+0x98>
    a218: f9400508     	ldr	x8, [x8, #0x8]
    a21c: d63f0100     	blr	x8
    a220: f100027f     	cmp	x19, #0x0
    a224: f94013f3     	ldr	x19, [sp, #0x20]
    a228: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    a22c: 1a9f07e0     	cset	w0, ne
    a230: 9100c3ff     	add	sp, sp, #0x30
    a234: d50323bf     	autiasp
    a238: d65f03c0     	ret
    a23c: f90007e0     	str	x0, [sp, #0x8]
    a240: d28cdf20     	mov	x0, #0x66f9             // =26361
    a244: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    a248: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    a24c: f2ee8020     	movk	x0, #0x7401, lsl #48
    a250: aa0803e1     	mov	x1, x8
    a254: f9000fa8     	str	x8, [x29, #0x18]
    a258: 9400036e     	bl	0xb010 <__cfi_slowpath@plt>
    a25c: f9400fa8     	ldr	x8, [x29, #0x18]
    a260: f94007e0     	ldr	x0, [sp, #0x8]
    a264: 17ffffed     	b	0xa218 <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev+0x74>
    a268: d503245f     	bti	c
    a26c: f0000000     	adrp	x0, 0xd000
    a270: f9400000     	ldr	x0, [x0]
    a274: d65f03c0     	ret

000000000000a278 <_ZN3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoC2Ev>:
    a278: d503233f     	paciasp
    a27c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a280: a9014ff4     	stp	x20, x19, [sp, #0x10]
    a284: 910003fd     	mov	x29, sp
    a288: aa0103f3     	mov	x19, x1
    a28c: 91002021     	add	x1, x1, #0x8
    a290: aa0003f4     	mov	x20, x0
    a294: 9400038b     	bl	0xb0c0 <_ZN7android10IInterfaceC2Ev@plt>
    a298: f9400268     	ldr	x8, [x19]
    a29c: f9000288     	str	x8, [x20]
    a2a0: f9400e69     	ldr	x9, [x19, #0x18]
    a2a4: f85e8108     	ldur	x8, [x8, #-0x18]
    a2a8: f8286a89     	str	x9, [x20, x8]
    a2ac: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    a2b0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a2b4: d50323bf     	autiasp
    a2b8: d65f03c0     	ret

000000000000a2bc <_ZN3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD2Ev>:
    a2bc: d503245f     	bti	c
    a2c0: 91002021     	add	x1, x1, #0x8
    a2c4: 1400038f     	b	0xb100 <_ZN7android10IInterfaceD2Ev@plt>

000000000000a2c8 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfoC2ERKN7android2spINS6_7IBinderEEE>:
    a2c8: d503233f     	paciasp
    a2cc: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a2d0: f9000bf5     	str	x21, [sp, #0x10]
    a2d4: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a2d8: 910003fd     	mov	x29, sp
    a2dc: aa0103f4     	mov	x20, x1
    a2e0: 91006021     	add	x1, x1, #0x18
    a2e4: aa0203f3     	mov	x19, x2
    a2e8: aa0003f5     	mov	x21, x0
    a2ec: 94000375     	bl	0xb0c0 <_ZN7android10IInterfaceC2Ev@plt>
    a2f0: f9400a88     	ldr	x8, [x20, #0x10]
    a2f4: 910022a0     	add	x0, x21, #0x8
    a2f8: 9100c281     	add	x1, x20, #0x30
    a2fc: aa1303e2     	mov	x2, x19
    a300: f90002a8     	str	x8, [x21]
    a304: f9401689     	ldr	x9, [x20, #0x28]
    a308: f85e8108     	ldur	x8, [x8, #-0x18]
    a30c: f8286aa9     	str	x9, [x21, x8]
    a310: 94000370     	bl	0xb0d0 <_ZN7android9BpRefBaseC2ERKNS_2spINS_7IBinderEEE@plt>
    a314: f9400688     	ldr	x8, [x20, #0x8]
    a318: f90002a8     	str	x8, [x21]
    a31c: f9402289     	ldr	x9, [x20, #0x40]
    a320: f85e8108     	ldur	x8, [x8, #-0x18]
    a324: f8286aa9     	str	x9, [x21, x8]
    a328: f9402688     	ldr	x8, [x20, #0x48]
    a32c: f90006a8     	str	x8, [x21, #0x8]
    a330: f9400288     	ldr	x8, [x20]
    a334: f90002a8     	str	x8, [x21]
    a338: f9402a89     	ldr	x9, [x20, #0x50]
    a33c: f85e8108     	ldur	x8, [x8, #-0x18]
    a340: f8286aa9     	str	x9, [x21, x8]
    a344: f9402e88     	ldr	x8, [x20, #0x58]
    a348: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a34c: f90006a8     	str	x8, [x21, #0x8]
    a350: f9400bf5     	ldr	x21, [sp, #0x10]
    a354: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a358: d50323bf     	autiasp
    a35c: d65f03c0     	ret

000000000000a360 <_ZN3com8qualcomm3qti3qms3api10minksocket18BpGetClientAppInfoC1ERKN7android2spINS6_7IBinderEEE>:
    a360: d503233f     	paciasp
    a364: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a368: f9000bf5     	str	x21, [sp, #0x10]
    a36c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a370: 910003fd     	mov	x29, sp
    a374: aa0003f4     	mov	x20, x0
    a378: 9100a000     	add	x0, x0, #0x28
    a37c: aa0103f3     	mov	x19, x1
    a380: 9400034c     	bl	0xb0b0 <_ZN7android7RefBaseC2Ev@plt>
    a384: f0000015     	adrp	x21, 0xd000
    a388: f94006b5     	ldr	x21, [x21, #0x8]
    a38c: aa1403e0     	mov	x0, x20
    a390: 910062a1     	add	x1, x21, #0x18
    a394: 9400034b     	bl	0xb0c0 <_ZN7android10IInterfaceC2Ev@plt>
    a398: f0000008     	adrp	x8, 0xd000
    a39c: f9400908     	ldr	x8, [x8, #0x10]
    a3a0: 91002280     	add	x0, x20, #0x8
    a3a4: 9100c2a1     	add	x1, x21, #0x30
    a3a8: aa1303e2     	mov	x2, x19
    a3ac: 91006109     	add	x9, x8, #0x18
    a3b0: 9101e108     	add	x8, x8, #0x78
    a3b4: f9000289     	str	x9, [x20]
    a3b8: f9001688     	str	x8, [x20, #0x28]
    a3bc: 94000345     	bl	0xb0d0 <_ZN7android9BpRefBaseC2ERKNS_2spINS_7IBinderEEE@plt>
    a3c0: f0000008     	adrp	x8, 0xd000
    a3c4: f9400d08     	ldr	x8, [x8, #0x18]
    a3c8: f9400bf5     	ldr	x21, [sp, #0x10]
    a3cc: 91006109     	add	x9, x8, #0x18
    a3d0: 9102e10a     	add	x10, x8, #0xb8
    a3d4: 91016108     	add	x8, x8, #0x58
    a3d8: f900168a     	str	x10, [x20, #0x28]
    a3dc: a9002289     	stp	x9, x8, [x20]
    a3e0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a3e4: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a3e8: d50323bf     	autiasp
    a3ec: d65f03c0     	ret

000000000000a3f0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfoC2Ev>:
    a3f0: d503233f     	paciasp
    a3f4: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a3f8: f9000bf5     	str	x21, [sp, #0x10]
    a3fc: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a400: 910003fd     	mov	x29, sp
    a404: aa0103f3     	mov	x19, x1
    a408: 91006021     	add	x1, x1, #0x18
    a40c: aa0003f4     	mov	x20, x0
    a410: 9400032c     	bl	0xb0c0 <_ZN7android10IInterfaceC2Ev@plt>
    a414: f9400a68     	ldr	x8, [x19, #0x10]
    a418: 91002295     	add	x21, x20, #0x8
    a41c: 9100c261     	add	x1, x19, #0x30
    a420: aa1503e0     	mov	x0, x21
    a424: f9000288     	str	x8, [x20]
    a428: f9401669     	ldr	x9, [x19, #0x28]
    a42c: f85e8108     	ldur	x8, [x8, #-0x18]
    a430: f8286a89     	str	x9, [x20, x8]
    a434: 9400036b     	bl	0xb1e0 <_ZN7android7BBinderC2Ev@plt>
    a438: f9400668     	ldr	x8, [x19, #0x8]
    a43c: aa1503e0     	mov	x0, x21
    a440: f9400bf5     	ldr	x21, [sp, #0x10]
    a444: f9000288     	str	x8, [x20]
    a448: f9402a69     	ldr	x9, [x19, #0x50]
    a44c: f85e8108     	ldur	x8, [x8, #-0x18]
    a450: f8286a89     	str	x9, [x20, x8]
    a454: f9402e68     	ldr	x8, [x19, #0x58]
    a458: f9000688     	str	x8, [x20, #0x8]
    a45c: f9400268     	ldr	x8, [x19]
    a460: f9000288     	str	x8, [x20]
    a464: f9403269     	ldr	x9, [x19, #0x60]
    a468: f85e8108     	ldur	x8, [x8, #-0x18]
    a46c: f8286a89     	str	x9, [x20, x8]
    a470: f9403668     	ldr	x8, [x19, #0x68]
    a474: f9000688     	str	x8, [x20, #0x8]
    a478: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a47c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a480: d50323bf     	autiasp
    a484: 1400035b     	b	0xb1f0 <_ZN7android8internal9Stability19markCompilationUnitEPNS_7IBinderE@plt>

000000000000a488 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j>:
    a488: d503233f     	paciasp
    a48c: d10283ff     	sub	sp, sp, #0xa0
    a490: a9067bfd     	stp	x29, x30, [sp, #0x60]
    a494: a9075ff8     	stp	x24, x23, [sp, #0x70]
    a498: a90857f6     	stp	x22, x21, [sp, #0x80]
    a49c: a9094ff4     	stp	x20, x19, [sp, #0x90]
    a4a0: 910183fd     	add	x29, sp, #0x60
    a4a4: d53bd057     	mrs	x23, TPIDR_EL0
    a4a8: f94016e8     	ldr	x8, [x23, #0x28]
    a4ac: 52800118     	mov	w24, #0x8               // =8
    a4b0: aa0303f3     	mov	x19, x3
    a4b4: aa0203f6     	mov	x22, x2
    a4b8: aa0003f4     	mov	x20, x0
    a4bc: 7100043f     	cmp	w1, #0x1
    a4c0: 72b00018     	movk	w24, #0x8000, lsl #16
    a4c4: f81f83a8     	stur	x8, [x29, #-0x8]
    a4c8: 540005a1     	b.ne	0xa57c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0xf4>
    a4cc: 91002281     	add	x1, x20, #0x8
    a4d0: aa1603e0     	mov	x0, x22
    a4d4: b81f43bf     	stur	wzr, [x29, #-0xc]
    a4d8: a93dffbf     	stp	xzr, xzr, [x29, #-0x28]
    a4dc: f81e83bf     	stur	xzr, [x29, #-0x18]
    a4e0: a9027fff     	stp	xzr, xzr, [sp, #0x20]
    a4e4: f9001bff     	str	xzr, [sp, #0x30]
    a4e8: 390073ff     	strb	wzr, [sp, #0x1c]
    a4ec: 94000345     	bl	0xb200 <_ZNK7android6Parcel14checkInterfaceEPNS_7IBinderE@plt>
    a4f0: 360006e0     	tbz	w0, #0x0, 0xa5cc <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x144>
    a4f4: d10033a1     	sub	x1, x29, #0xc
    a4f8: aa1603e0     	mov	x0, x22
    a4fc: 94000345     	bl	0xb210 <_ZNK7android6Parcel9readInt32EPi@plt>
    a500: 2a0003f5     	mov	w21, w0
    a504: 35000660     	cbnz	w0, 0xa5d0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x148>
    a508: 910023e1     	add	x1, sp, #0x8
    a50c: aa1603e0     	mov	x0, x22
    a510: b9000bff     	str	wzr, [sp, #0x8]
    a514: 9400033f     	bl	0xb210 <_ZNK7android6Parcel9readInt32EPi@plt>
    a518: 2a0003f5     	mov	w21, w0
    a51c: 350005a0     	cbnz	w0, 0xa5d0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x148>
    a520: b9400be1     	ldr	w1, [sp, #0x8]
    a524: 37f80b41     	tbnz	w1, #0x1f, 0xa68c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x204>
    a528: 34000061     	cbz	w1, 0xa534 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0xac>
    a52c: d100a3a0     	sub	x0, x29, #0x28
    a530: 9400033c     	bl	0xb220 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm@plt>
    a534: 910023e1     	add	x1, sp, #0x8
    a538: aa1603e0     	mov	x0, x22
    a53c: b9000bff     	str	wzr, [sp, #0x8]
    a540: 94000334     	bl	0xb210 <_ZNK7android6Parcel9readInt32EPi@plt>
    a544: 2a0003f5     	mov	w21, w0
    a548: 35000440     	cbnz	w0, 0xa5d0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x148>
    a54c: b9400be8     	ldr	w8, [sp, #0x8]
    a550: 52800115     	mov	w21, #0x8               // =8
    a554: 72b00015     	movk	w21, #0x8000, lsl #16
    a558: 37f803c8     	tbnz	w8, #0x1f, 0xa5d0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x148>
    a55c: a9422be9     	ldp	x9, x10, [sp, #0x20]
    a560: cb09014a     	sub	x10, x10, x9
    a564: eb08015f     	cmp	x10, x8
    a568: 54000982     	b.hs	0xa698 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x210>
    a56c: cb0a0101     	sub	x1, x8, x10
    a570: 910083e0     	add	x0, sp, #0x20
    a574: 9400032f     	bl	0xb230 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm@plt>
    a578: 1400004b     	b	0xa6a4 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x21c>
    a57c: f8408e88     	ldr	x8, [x20, #0x8]!
    a580: d0000009     	adrp	x9, 0xc000
    a584: 91048129     	add	x9, x9, #0x120
    a588: 2a0403f5     	mov	w21, w4
    a58c: cb090109     	sub	x9, x8, x9
    a590: d112a129     	sub	x9, x9, #0x4a8
    a594: 93c90d29     	ror	x9, x9, #0x3
    a598: f101393f     	cmp	x9, #0x4e
    a59c: 54000e68     	b.hi	0xa768 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2e0>
    a5a0: f0ffffca     	adrp	x10, 0x5000
    a5a4: 912bc14a     	add	x10, x10, #0xaf0
    a5a8: 38696949     	ldrb	w9, [x10, x9]
    a5ac: 36280de9     	tbz	w9, #0x5, 0xa768 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2e0>
    a5b0: aa1403e0     	mov	x0, x20
    a5b4: aa1603e2     	mov	x2, x22
    a5b8: aa1303e3     	mov	x3, x19
    a5bc: 2a1503e4     	mov	w4, w21
    a5c0: 94000320     	bl	0xb240 <_ZN7android7BBinder10onTransactEjRKNS_6ParcelEPS1_j@plt>
    a5c4: 2a0003f5     	mov	w21, w0
    a5c8: 14000019     	b	0xa62c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x1a4>
    a5cc: 320107f5     	mov	w21, #-0x7fffffff       // =-2147483647
    a5d0: f94013e0     	ldr	x0, [sp, #0x20]
    a5d4: b4000060     	cbz	x0, 0xa5e0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x158>
    a5d8: f90017e0     	str	x0, [sp, #0x28]
    a5dc: 94000211     	bl	0xae20 <_ZdlPv@plt>
    a5e0: f85d83b6     	ldur	x22, [x29, #-0x28]
    a5e4: b4000256     	cbz	x22, 0xa62c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x1a4>
    a5e8: f85e03b4     	ldur	x20, [x29, #-0x20]
    a5ec: aa1603e0     	mov	x0, x22
    a5f0: eb16029f     	cmp	x20, x22
    a5f4: 540000e0     	b.eq	0xa610 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x188>
    a5f8: d1002294     	sub	x20, x20, #0x8
    a5fc: aa1403e0     	mov	x0, x20
    a600: 94000270     	bl	0xafc0 <_ZN7android8String16D1Ev@plt>
    a604: eb1402df     	cmp	x22, x20
    a608: 54ffff81     	b.ne	0xa5f8 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x170>
    a60c: f85d83a0     	ldur	x0, [x29, #-0x28]
    a610: f85e83a8     	ldur	x8, [x29, #-0x18]
    a614: f81e03b6     	stur	x22, [x29, #-0x20]
    a618: cb000108     	sub	x8, x8, x0
    a61c: 9343fd08     	asr	x8, x8, #3
    a620: d37dfd08     	lsr	x8, x8, #61
    a624: b5000b48     	cbnz	x8, 0xa78c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x304>
    a628: 940001fe     	bl	0xae20 <_ZdlPv@plt>
    a62c: 6b1802bf     	cmp	w21, w24
    a630: 54000161     	b.ne	0xa65c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x1d4>
    a634: d100a3a8     	sub	x8, x29, #0x28
    a638: 12800060     	mov	w0, #-0x4               // =-4
    a63c: d100a3b4     	sub	x20, x29, #0x28
    a640: 94000304     	bl	0xb250 <_ZN7android6binder6Status17fromExceptionCodeEi@plt>
    a644: d100a3a0     	sub	x0, x29, #0x28
    a648: aa1303e1     	mov	x1, x19
    a64c: 94000305     	bl	0xb260 <_ZNK7android6binder6Status13writeToParcelEPNS_6ParcelE@plt>
    a650: 2a0003f5     	mov	w21, w0
    a654: 91002280     	add	x0, x20, #0x8
    a658: 9400024e     	bl	0xaf90 <_ZN7android7String8D1Ev@plt>
    a65c: f94016e8     	ldr	x8, [x23, #0x28]
    a660: f85f83a9     	ldur	x9, [x29, #-0x8]
    a664: eb09011f     	cmp	x8, x9
    a668: 54000a21     	b.ne	0xa7ac <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x324>
    a66c: 2a1503e0     	mov	w0, w21
    a670: a9494ff4     	ldp	x20, x19, [sp, #0x90]
    a674: a94857f6     	ldp	x22, x21, [sp, #0x80]
    a678: a9475ff8     	ldp	x24, x23, [sp, #0x70]
    a67c: a9467bfd     	ldp	x29, x30, [sp, #0x60]
    a680: 910283ff     	add	sp, sp, #0xa0
    a684: d50323bf     	autiasp
    a688: d65f03c0     	ret
    a68c: 52800115     	mov	w21, #0x8               // =8
    a690: 72b00015     	movk	w21, #0x8000, lsl #16
    a694: 17ffffcf     	b	0xa5d0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x148>
    a698: 54000069     	b.ls	0xa6a4 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x21c>
    a69c: 8b080128     	add	x8, x9, x8
    a6a0: f90017e8     	str	x8, [sp, #0x28]
    a6a4: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    a6a8: f9400296     	ldr	x22, [x20]
    a6ac: d0000008     	adrp	x8, 0xc000
    a6b0: 91048108     	add	x8, x8, #0x120
    a6b4: b85f43b5     	ldur	w21, [x29, #-0xc]
    a6b8: cb0802c8     	sub	x8, x22, x8
    a6bc: d1006108     	sub	x8, x8, #0x18
    a6c0: 93c81508     	ror	x8, x8, #0x5
    a6c4: f101251f     	cmp	x8, #0x49
    a6c8: 54000648     	b.hi	0xa790 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x308>
    a6cc: f0ffffc9     	adrp	x9, 0x5000
    a6d0: 912bc129     	add	x9, x9, #0xaf0
    a6d4: 38686928     	ldrb	w8, [x9, x8]
    a6d8: 363805c8     	tbz	w8, #0x7, 0xa790 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x308>
    a6dc: f94012c9     	ldr	x9, [x22, #0x20]
    a6e0: 910023e8     	add	x8, sp, #0x8
    a6e4: d100a3a2     	sub	x2, x29, #0x28
    a6e8: 910083e3     	add	x3, sp, #0x20
    a6ec: 910073e4     	add	x4, sp, #0x1c
    a6f0: aa1403e0     	mov	x0, x20
    a6f4: 2a1503e1     	mov	w1, w21
    a6f8: 910023f6     	add	x22, sp, #0x8
    a6fc: d63f0120     	blr	x9
    a700: 910023e0     	add	x0, sp, #0x8
    a704: aa1303e1     	mov	x1, x19
    a708: 940002d6     	bl	0xb260 <_ZNK7android6binder6Status13writeToParcelEPNS_6ParcelE@plt>
    a70c: 2a0003f5     	mov	w21, w0
    a710: 35000260     	cbnz	w0, 0xa75c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2d4>
    a714: b9400be8     	ldr	w8, [sp, #0x8]
    a718: 34000068     	cbz	w8, 0xa724 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x29c>
    a71c: 2a1f03f5     	mov	w21, wzr
    a720: 1400000f     	b	0xa75c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2d4>
    a724: 394073e1     	ldrb	w1, [sp, #0x1c]
    a728: aa1303e0     	mov	x0, x19
    a72c: 940002d1     	bl	0xb270 <_ZN7android6Parcel9writeBoolEb@plt>
    a730: 2a0003f5     	mov	w21, w0
    a734: 35000140     	cbnz	w0, 0xa75c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2d4>
    a738: d100a3a1     	sub	x1, x29, #0x28
    a73c: aa1303e0     	mov	x0, x19
    a740: 940002d0     	bl	0xb280 <_ZN7android6Parcel19writeString16VectorERKNSt3__16vectorINS_8String16ENS1_9allocatorIS3_EEEE@plt>
    a744: 2a0003f5     	mov	w21, w0
    a748: 350000a0     	cbnz	w0, 0xa75c <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2d4>
    a74c: 910083e1     	add	x1, sp, #0x20
    a750: aa1303e0     	mov	x0, x19
    a754: 940002cf     	bl	0xb290 <_ZN7android6Parcel15writeByteVectorERKNSt3__16vectorIhNS1_9allocatorIhEEEE@plt>
    a758: 2a0003f5     	mov	w21, w0
    a75c: 910022c0     	add	x0, x22, #0x8
    a760: 9400020c     	bl	0xaf90 <_ZN7android7String8D1Ev@plt>
    a764: 17ffff9b     	b	0xa5d0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x148>
    a768: d29ee920     	mov	x0, #0xf749             // =63305
    a76c: f2b47ca0     	movk	x0, #0xa3e5, lsl #16
    a770: f2d611c0     	movk	x0, #0xb08e, lsl #32
    a774: f2fb1c20     	movk	x0, #0xd8e1, lsl #48
    a778: b90007e1     	str	w1, [sp, #0x4]
    a77c: aa0803e1     	mov	x1, x8
    a780: 94000224     	bl	0xb010 <__cfi_slowpath@plt>
    a784: b94007e1     	ldr	w1, [sp, #0x4]
    a788: 17ffff8a     	b	0xa5b0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x128>
    a78c: 94000225     	bl	0xb020 <__ubsan_handle_mul_overflow_minimal_abort@plt>
    a790: d28cdf20     	mov	x0, #0x66f9             // =26361
    a794: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    a798: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    a79c: f2ee8020     	movk	x0, #0x7401, lsl #48
    a7a0: aa1603e1     	mov	x1, x22
    a7a4: 9400021b     	bl	0xb010 <__cfi_slowpath@plt>
    a7a8: 17ffffcd     	b	0xa6dc <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x254>
    a7ac: 940001cd     	bl	0xaee0 <__stack_chk_fail@plt>

000000000000a7b0 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm>:
    a7b0: d503233f     	paciasp
    a7b4: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    a7b8: f9000bf9     	str	x25, [sp, #0x10]
    a7bc: a9025ff8     	stp	x24, x23, [sp, #0x20]
    a7c0: a90357f6     	stp	x22, x21, [sp, #0x30]
    a7c4: a9044ff4     	stp	x20, x19, [sp, #0x40]
    a7c8: 910003fd     	mov	x29, sp
    a7cc: aa0003f3     	mov	x19, x0
    a7d0: a940a000     	ldp	x0, x8, [x0, #0x8]
    a7d4: aa0103f4     	mov	x20, x1
    a7d8: cb000109     	sub	x9, x8, x0
    a7dc: eb890c3f     	cmp	x1, x9, asr #3
    a7e0: 540001c9     	b.ls	0xa818 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x68>
    a7e4: f940026a     	ldr	x10, [x19]
    a7e8: cb0a0009     	sub	x9, x0, x10
    a7ec: 9343fd35     	asr	x21, x9, #3
    a7f0: ab1402a9     	adds	x9, x21, x20
    a7f4: 54000a02     	b.hs	0xa934 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x184>
    a7f8: d37dfd2b     	lsr	x11, x9, #61
    a7fc: b50009eb     	cbnz	x11, 0xa938 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x188>
    a800: cb0a0108     	sub	x8, x8, x10
    a804: b27febea     	mov	x10, #0xffffffffffffffe // =1152921504606846974
    a808: eb880d5f     	cmp	x10, x8, asr #3
    a80c: 54000162     	b.hs	0xa838 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x88>
    a810: 92fc0019     	mov	x25, #0x1fffffffffffffff // =2305843009213693951
    a814: 1400000d     	b	0xa848 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x98>
    a818: 940002a2     	bl	0xb2a0 <_ZN7android8String16C1Ev@plt>
    a81c: f9400668     	ldr	x8, [x19, #0x8]
    a820: f1000694     	subs	x20, x20, #0x1
    a824: 91002100     	add	x0, x8, #0x8
    a828: f9000660     	str	x0, [x19, #0x8]
    a82c: 54000823     	b.lo	0xa930 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x180>
    a830: b5ffff54     	cbnz	x20, 0xa818 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x68>
    a834: 14000036     	b	0xa90c <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x15c>
    a838: 9342fd08     	asr	x8, x8, #2
    a83c: eb09011f     	cmp	x8, x9
    a840: 9a883139     	csel	x25, x9, x8, lo
    a844: b4000739     	cbz	x25, 0xa928 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x178>
    a848: d37df320     	lsl	x0, x25, #3
    a84c: 94000169     	bl	0xadf0 <_Znwm@plt>
    a850: aa0003f7     	mov	x23, x0
    a854: 8b150ef5     	add	x21, x23, x21, lsl #3
    a858: aa1503f6     	mov	x22, x21
    a85c: aa1603e0     	mov	x0, x22
    a860: 94000290     	bl	0xb2a0 <_ZN7android8String16C1Ev@plt>
    a864: f1000694     	subs	x20, x20, #0x1
    a868: 910022d6     	add	x22, x22, #0x8
    a86c: 54ffff81     	b.ne	0xa85c <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0xac>
    a870: a9406274     	ldp	x20, x24, [x19]
    a874: 8b190ef9     	add	x25, x23, x25, lsl #3
    a878: eb14031f     	cmp	x24, x20
    a87c: 54000400     	b.eq	0xa8fc <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x14c>
    a880: d10022b5     	sub	x21, x21, #0x8
    a884: d1002318     	sub	x24, x24, #0x8
    a888: aa1503e0     	mov	x0, x21
    a88c: aa1803e1     	mov	x1, x24
    a890: 94000288     	bl	0xb2b0 <_ZN7android8String16C1ERKS0_@plt>
    a894: eb18029f     	cmp	x20, x24
    a898: 54ffff41     	b.ne	0xa880 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0xd0>
    a89c: a9405e74     	ldp	x20, x23, [x19]
    a8a0: f9400a78     	ldr	x24, [x19, #0x10]
    a8a4: a9005a75     	stp	x21, x22, [x19]
    a8a8: f9000a79     	str	x25, [x19, #0x10]
    a8ac: eb1402ff     	cmp	x23, x20
    a8b0: 540000c0     	b.eq	0xa8c8 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x118>
    a8b4: d10022f7     	sub	x23, x23, #0x8
    a8b8: aa1703e0     	mov	x0, x23
    a8bc: 940001c1     	bl	0xafc0 <_ZN7android8String16D1Ev@plt>
    a8c0: eb17029f     	cmp	x20, x23
    a8c4: 54ffff81     	b.ne	0xa8b4 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x104>
    a8c8: b4000234     	cbz	x20, 0xa90c <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x15c>
    a8cc: cb140308     	sub	x8, x24, x20
    a8d0: 9343fd08     	asr	x8, x8, #3
    a8d4: d37dfd08     	lsr	x8, x8, #61
    a8d8: b5000348     	cbnz	x8, 0xa940 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x190>
    a8dc: aa1403e0     	mov	x0, x20
    a8e0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    a8e4: a94357f6     	ldp	x22, x21, [sp, #0x30]
    a8e8: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    a8ec: f9400bf9     	ldr	x25, [sp, #0x10]
    a8f0: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    a8f4: d50323bf     	autiasp
    a8f8: 1400014a     	b	0xae20 <_ZdlPv@plt>
    a8fc: f9400a78     	ldr	x24, [x19, #0x10]
    a900: a9005a75     	stp	x21, x22, [x19]
    a904: f9000a79     	str	x25, [x19, #0x10]
    a908: b5fffe34     	cbnz	x20, 0xa8cc <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0x11c>
    a90c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    a910: a94357f6     	ldp	x22, x21, [sp, #0x30]
    a914: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    a918: f9400bf9     	ldr	x25, [sp, #0x10]
    a91c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    a920: d50323bf     	autiasp
    a924: d65f03c0     	ret
    a928: aa1f03f7     	mov	x23, xzr
    a92c: 17ffffca     	b	0xa854 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm+0xa4>
    a930: 940001b4     	bl	0xb000 <__ubsan_handle_sub_overflow_minimal_abort@plt>
    a934: 940001af     	bl	0xaff0 <__ubsan_handle_add_overflow_minimal_abort@plt>
    a938: aa1303e0     	mov	x0, x19
    a93c: 94000261     	bl	0xb2c0 <_ZNKSt3__120__vector_base_commonILb1EE20__throw_length_errorEv@plt>
    a940: 940001b8     	bl	0xb020 <__ubsan_handle_mul_overflow_minimal_abort@plt>

000000000000a944 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm>:
    a944: d503233f     	paciasp
    a948: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    a94c: f9000bf9     	str	x25, [sp, #0x10]
    a950: a9025ff8     	stp	x24, x23, [sp, #0x20]
    a954: a90357f6     	stp	x22, x21, [sp, #0x30]
    a958: a9044ff4     	stp	x20, x19, [sp, #0x40]
    a95c: 910003fd     	mov	x29, sp
    a960: a940a019     	ldp	x25, x8, [x0, #0x8]
    a964: aa0103f4     	mov	x20, x1
    a968: aa0003f3     	mov	x19, x0
    a96c: cb190109     	sub	x9, x8, x25
    a970: eb01013f     	cmp	x9, x1
    a974: 54000182     	b.hs	0xa9a4 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x60>
    a978: f9400275     	ldr	x21, [x19]
    a97c: cb150336     	sub	x22, x25, x21
    a980: ab1402c9     	adds	x9, x22, x20
    a984: 54000762     	b.hs	0xaa70 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x12c>
    a988: b7f80769     	tbnz	x9, #0x3f, 0xaa74 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x130>
    a98c: cb150108     	sub	x8, x8, x21
    a990: b27ff3ea     	mov	x10, #0x3ffffffffffffffe // =4611686018427387902
    a994: eb0a011f     	cmp	x8, x10
    a998: 54000169     	b.ls	0xa9c4 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x80>
    a99c: 92f00018     	mov	x24, #0x7fffffffffffffff // =9223372036854775807
    a9a0: 1400000d     	b	0xa9d4 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x90>
    a9a4: 3900033f     	strb	wzr, [x25]
    a9a8: f9400668     	ldr	x8, [x19, #0x8]
    a9ac: f1000694     	subs	x20, x20, #0x1
    a9b0: 91000519     	add	x25, x8, #0x1
    a9b4: f9000679     	str	x25, [x19, #0x8]
    a9b8: 540005a3     	b.lo	0xaa6c <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x128>
    a9bc: b5ffff54     	cbnz	x20, 0xa9a4 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x60>
    a9c0: 14000022     	b	0xaa48 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x104>
    a9c4: d37ff908     	lsl	x8, x8, #1
    a9c8: eb09011f     	cmp	x8, x9
    a9cc: 9a883138     	csel	x24, x9, x8, lo
    a9d0: b40004b8     	cbz	x24, 0xaa64 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x120>
    a9d4: aa1803e0     	mov	x0, x24
    a9d8: 94000106     	bl	0xadf0 <_Znwm@plt>
    a9dc: aa0003f7     	mov	x23, x0
    a9e0: 8b1602e0     	add	x0, x23, x22
    a9e4: 2a1f03e1     	mov	w1, wzr
    a9e8: aa1403e2     	mov	x2, x20
    a9ec: 94000239     	bl	0xb2d0 <memset@plt>
    a9f0: 8b140328     	add	x8, x25, x20
    a9f4: cb150108     	sub	x8, x8, x21
    a9f8: 8b1802f4     	add	x20, x23, x24
    a9fc: f10006df     	cmp	x22, #0x1
    aa00: 8b0802f8     	add	x24, x23, x8
    aa04: 540000cb     	b.lt	0xaa1c <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0xd8>
    aa08: aa1703e0     	mov	x0, x23
    aa0c: aa1503e1     	mov	x1, x21
    aa10: aa1603e2     	mov	x2, x22
    aa14: 94000233     	bl	0xb2e0 <memcpy@plt>
    aa18: f9400275     	ldr	x21, [x19]
    aa1c: a9006277     	stp	x23, x24, [x19]
    aa20: f9000a74     	str	x20, [x19, #0x10]
    aa24: b4000135     	cbz	x21, 0xaa48 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x104>
    aa28: aa1503e0     	mov	x0, x21
    aa2c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    aa30: a94357f6     	ldp	x22, x21, [sp, #0x30]
    aa34: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    aa38: f9400bf9     	ldr	x25, [sp, #0x10]
    aa3c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    aa40: d50323bf     	autiasp
    aa44: 140000f7     	b	0xae20 <_ZdlPv@plt>
    aa48: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    aa4c: a94357f6     	ldp	x22, x21, [sp, #0x30]
    aa50: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    aa54: f9400bf9     	ldr	x25, [sp, #0x10]
    aa58: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    aa5c: d50323bf     	autiasp
    aa60: d65f03c0     	ret
    aa64: aa1f03f7     	mov	x23, xzr
    aa68: 17ffffde     	b	0xa9e0 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm+0x9c>
    aa6c: 94000165     	bl	0xb000 <__ubsan_handle_sub_overflow_minimal_abort@plt>
    aa70: 94000160     	bl	0xaff0 <__ubsan_handle_add_overflow_minimal_abort@plt>
    aa74: aa1303e0     	mov	x0, x19
    aa78: 94000212     	bl	0xb2c0 <_ZNKSt3__120__vector_base_commonILb1EE20__throw_length_errorEv@plt>

000000000000aa7c <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j>:
    aa7c: d503245f     	bti	c
    aa80: d1002000     	sub	x0, x0, #0x8
    aa84: 1400021b     	b	0xb2f0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j@plt>
    aa88: d503245f     	bti	c
    aa8c: 91002000     	add	x0, x0, #0x8
    aa90: d65f03c0     	ret
    aa94: d503233f     	paciasp
    aa98: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    aa9c: 910003fd     	mov	x29, sp
    aaa0: f9400001     	ldr	x1, [x0]
    aaa4: d0000008     	adrp	x8, 0xc000
    aaa8: 91048108     	add	x8, x8, #0x120
    aaac: cb080028     	sub	x8, x1, x8
    aab0: d1006108     	sub	x8, x8, #0x18
    aab4: 93c81508     	ror	x8, x8, #0x5
    aab8: f101251f     	cmp	x8, #0x49
    aabc: 54000148     	b.hi	0xaae4 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x68>
    aac0: f0ffffc9     	adrp	x9, 0x5000
    aac4: 912bc129     	add	x9, x9, #0xaf0
    aac8: 38686928     	ldrb	w8, [x9, x8]
    aacc: 363800c8     	tbz	w8, #0x7, 0xaae4 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x68>
    aad0: d0000000     	adrp	x0, 0xc000
    aad4: f947fc00     	ldr	x0, [x0, #0xff8]
    aad8: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    aadc: d50323bf     	autiasp
    aae0: d65f03c0     	ret
    aae4: d28cdf20     	mov	x0, #0x66f9             // =26361
    aae8: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    aaec: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    aaf0: f2ee8020     	movk	x0, #0x7401, lsl #48
    aaf4: 94000147     	bl	0xb010 <__cfi_slowpath@plt>
    aaf8: 17fffff6     	b	0xaad0 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x54>
    aafc: d503233f     	paciasp
    ab00: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    ab04: f9000bf7     	str	x23, [sp, #0x10]
    ab08: a90257f6     	stp	x22, x21, [sp, #0x20]
    ab0c: a9034ff4     	stp	x20, x19, [sp, #0x30]
    ab10: 910003fd     	mov	x29, sp
    ab14: f9400035     	ldr	x21, [x1]
    ab18: aa0003f3     	mov	x19, x0
    ab1c: aa0103e0     	mov	x0, x1
    ab20: aa0803f4     	mov	x20, x8
    ab24: 940001f7     	bl	0xb300 <_ZNK7android8String164sizeEv@plt>
    ab28: d0000008     	adrp	x8, 0xc000
    ab2c: f947fd08     	ldr	x8, [x8, #0xff8]
    ab30: aa0003f7     	mov	x23, x0
    ab34: f9400116     	ldr	x22, [x8]
    ab38: aa0803e0     	mov	x0, x8
    ab3c: 940001f1     	bl	0xb300 <_ZNK7android8String164sizeEv@plt>
    ab40: aa0003e3     	mov	x3, x0
    ab44: aa1503e0     	mov	x0, x21
    ab48: aa1703e1     	mov	x1, x23
    ab4c: aa1603e2     	mov	x2, x22
    ab50: 940001f0     	bl	0xb310 <strzcmp16@plt>
    ab54: 34000060     	cbz	w0, 0xab60 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0xe4>
    ab58: f900029f     	str	xzr, [x20]
    ab5c: 14000017     	b	0xabb8 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x13c>
    ab60: ca1303a8     	eor	x8, x29, x19
    ab64: f13ffd1f     	cmp	x8, #0xfff
    ab68: 54000048     	b.hi	0xab70 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0xf4>
    ab6c: 94000145     	bl	0xb080 <_ZN7android23sp_report_stack_pointerEv@plt>
    ab70: f9400268     	ldr	x8, [x19]
    ab74: f85e8108     	ldur	x8, [x8, #-0x18]
    ab78: 8b080260     	add	x0, x19, x8
    ab7c: f9400001     	ldr	x1, [x0]
    ab80: d0000008     	adrp	x8, 0xc000
    ab84: 91048108     	add	x8, x8, #0x120
    ab88: cb080028     	sub	x8, x1, x8
    ab8c: d101e108     	sub	x8, x8, #0x78
    ab90: 93c80d08     	ror	x8, x8, #0x3
    ab94: f105891f     	cmp	x8, #0x162
    ab98: 540001c8     	b.hi	0xabd0 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x154>
    ab9c: f0ffffc9     	adrp	x9, 0x5000
    aba0: 912bc129     	add	x9, x9, #0xaf0
    aba4: 38686928     	ldrb	w8, [x9, x8]
    aba8: 36000148     	tbz	w8, #0x0, 0xabd0 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x154>
    abac: aa1303e1     	mov	x1, x19
    abb0: 94000138     	bl	0xb090 <_ZNK7android7RefBase22incStrongRequireStrongEPKv@plt>
    abb4: f9000293     	str	x19, [x20]
    abb8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    abbc: a94257f6     	ldp	x22, x21, [sp, #0x20]
    abc0: f9400bf7     	ldr	x23, [sp, #0x10]
    abc4: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    abc8: d50323bf     	autiasp
    abcc: d65f03c0     	ret
    abd0: aa0003f5     	mov	x21, x0
    abd4: d29ef500     	mov	x0, #0xf7a8             // =63400
    abd8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    abdc: f2ca35e0     	movk	x0, #0x51af, lsl #32
    abe0: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    abe4: 9400010b     	bl	0xb010 <__cfi_slowpath@plt>
    abe8: aa1503e0     	mov	x0, x21
    abec: 17fffff0     	b	0xabac <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x130>
    abf0: d503233f     	paciasp
    abf4: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    abf8: f9000bf7     	str	x23, [sp, #0x10]
    abfc: a90257f6     	stp	x22, x21, [sp, #0x20]
    ac00: a9034ff4     	stp	x20, x19, [sp, #0x30]
    ac04: 910003fd     	mov	x29, sp
    ac08: f9400035     	ldr	x21, [x1]
    ac0c: aa0003f4     	mov	x20, x0
    ac10: aa0103e0     	mov	x0, x1
    ac14: aa0803f3     	mov	x19, x8
    ac18: 940001ba     	bl	0xb300 <_ZNK7android8String164sizeEv@plt>
    ac1c: d0000008     	adrp	x8, 0xc000
    ac20: f947fd08     	ldr	x8, [x8, #0xff8]
    ac24: aa0003f7     	mov	x23, x0
    ac28: f9400116     	ldr	x22, [x8]
    ac2c: aa0803e0     	mov	x0, x8
    ac30: 940001b4     	bl	0xb300 <_ZNK7android8String164sizeEv@plt>
    ac34: aa0003e3     	mov	x3, x0
    ac38: aa1503e0     	mov	x0, x21
    ac3c: aa1703e1     	mov	x1, x23
    ac40: aa1603e2     	mov	x2, x22
    ac44: 940001b3     	bl	0xb310 <strzcmp16@plt>
    ac48: 34000060     	cbz	w0, 0xac54 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x1d8>
    ac4c: f900027f     	str	xzr, [x19]
    ac50: 14000018     	b	0xacb0 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x234>
    ac54: d1002294     	sub	x20, x20, #0x8
    ac58: ca1403a8     	eor	x8, x29, x20
    ac5c: f13ffd1f     	cmp	x8, #0xfff
    ac60: 54000048     	b.hi	0xac68 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x1ec>
    ac64: 94000107     	bl	0xb080 <_ZN7android23sp_report_stack_pointerEv@plt>
    ac68: f9400288     	ldr	x8, [x20]
    ac6c: f85e8108     	ldur	x8, [x8, #-0x18]
    ac70: 8b080280     	add	x0, x20, x8
    ac74: f9400001     	ldr	x1, [x0]
    ac78: d0000008     	adrp	x8, 0xc000
    ac7c: 91048108     	add	x8, x8, #0x120
    ac80: cb080028     	sub	x8, x1, x8
    ac84: d101e108     	sub	x8, x8, #0x78
    ac88: 93c80d08     	ror	x8, x8, #0x3
    ac8c: f105891f     	cmp	x8, #0x162
    ac90: 540001c8     	b.hi	0xacc8 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x24c>
    ac94: f0ffffc9     	adrp	x9, 0x5000
    ac98: 912bc129     	add	x9, x9, #0xaf0
    ac9c: 38686928     	ldrb	w8, [x9, x8]
    aca0: 36000148     	tbz	w8, #0x0, 0xacc8 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x24c>
    aca4: aa1403e1     	mov	x1, x20
    aca8: 940000fa     	bl	0xb090 <_ZNK7android7RefBase22incStrongRequireStrongEPKv@plt>
    acac: f9000274     	str	x20, [x19]
    acb0: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    acb4: a94257f6     	ldp	x22, x21, [sp, #0x20]
    acb8: f9400bf7     	ldr	x23, [sp, #0x10]
    acbc: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    acc0: d50323bf     	autiasp
    acc4: d65f03c0     	ret
    acc8: aa0003f5     	mov	x21, x0
    accc: d29ef500     	mov	x0, #0xf7a8             // =63400
    acd0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    acd4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    acd8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    acdc: 940000cd     	bl	0xb010 <__cfi_slowpath@plt>
    ace0: aa1503e0     	mov	x0, x21
    ace4: 17fffff0     	b	0xaca4 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x228>
    ace8: d503233f     	paciasp
    acec: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    acf0: 910003fd     	mov	x29, sp
    acf4: f85f8001     	ldur	x1, [x0, #-0x8]
    acf8: d0000008     	adrp	x8, 0xc000
    acfc: 91048108     	add	x8, x8, #0x120
    ad00: cb080028     	sub	x8, x1, x8
    ad04: d1006108     	sub	x8, x8, #0x18
    ad08: 93c81508     	ror	x8, x8, #0x5
    ad0c: f101251f     	cmp	x8, #0x49
    ad10: 54000148     	b.hi	0xad38 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2bc>
    ad14: f0ffffc9     	adrp	x9, 0x5000
    ad18: 912bc129     	add	x9, x9, #0xaf0
    ad1c: 38686928     	ldrb	w8, [x9, x8]
    ad20: 363800c8     	tbz	w8, #0x7, 0xad38 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2bc>
    ad24: d0000000     	adrp	x0, 0xc000
    ad28: f947fc00     	ldr	x0, [x0, #0xff8]
    ad2c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    ad30: d50323bf     	autiasp
    ad34: d65f03c0     	ret
    ad38: d28cdf20     	mov	x0, #0x66f9             // =26361
    ad3c: f2ad5e80     	movk	x0, #0x6af4, lsl #16
    ad40: f2ca7d60     	movk	x0, #0x53eb, lsl #32
    ad44: f2ee8020     	movk	x0, #0x7401, lsl #48
    ad48: 940000b2     	bl	0xb010 <__cfi_slowpath@plt>
    ad4c: 17fffff6     	b	0xad24 <_ZThn8_N3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j+0x2a8>
    ad50: d503245f     	bti	c
    ad54: 17fff4b8     	b	0x8034 <_ZN17UIDLookupListener4Impl5startEi+0x2a4>

000000000000ad58 <FETCH_UIDLookupListener>:
    ad58: d503245f     	bti	c
    ad5c: 17fff87a     	b	0x8f44 <_ZN17UIDLookupListener4Impl14handle_commandEjPvS1_+0x20>

000000000000ad60 <_ZN3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo11asInterfaceERKN7android2spINS6_7IBinderEEE>:
    ad60: d503245f     	bti	c
    ad64: 17fffa5e     	b	0x96dc <_ZNK3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo22getInterfaceDescriptorEv+0x10>

000000000000ad68 <_ZN3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo14setDefaultImplENSt3__110unique_ptrIS5_NS6_14default_deleteIS5_EEEE>:
    ad68: d503245f     	bti	c
    ad6c: 17fffd12     	b	0xa1b4 <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev+0x10>

000000000000ad70 <_ZN3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfo14getDefaultImplEv>:
    ad70: d503245f     	bti	c
    ad74: 17fffd3d     	b	0xa268 <_ZTv0_n24_N3com8qualcomm3qti3qms3api10minksocket17IGetClientAppInfoD0Ev+0xc4>

Disassembly of section .plt:

000000000000ad80 <.plt>:
    ad80: d503245f     	bti	c
    ad84: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    ad88: f0000010     	adrp	x16, 0xd000
    ad8c: f9401a11     	ldr	x17, [x16, #0x30]
    ad90: 9100c210     	add	x16, x16, #0x30
    ad94: d61f0220     	br	x17
    ad98: d503201f     	nop
    ad9c: d503201f     	nop

000000000000ada0 <__cxa_finalize@plt>:
    ada0: f0000010     	adrp	x16, 0xd000
    ada4: f9401e11     	ldr	x17, [x16, #0x38]
    ada8: 9100e210     	add	x16, x16, #0x38
    adac: d61f0220     	br	x17

000000000000adb0 <strlen@plt>:
    adb0: f0000010     	adrp	x16, 0xd000
    adb4: f9402211     	ldr	x17, [x16, #0x40]
    adb8: 91010210     	add	x16, x16, #0x40
    adbc: d61f0220     	br	x17

000000000000adc0 <write@plt>:
    adc0: f0000010     	adrp	x16, 0xd000
    adc4: f9402611     	ldr	x17, [x16, #0x48]
    adc8: 91012210     	add	x16, x16, #0x48
    adcc: d61f0220     	br	x17

000000000000add0 <android_set_abort_message@plt>:
    add0: f0000010     	adrp	x16, 0xd000
    add4: f9402a11     	ldr	x17, [x16, #0x50]
    add8: 91014210     	add	x16, x16, #0x50
    addc: d61f0220     	br	x17

000000000000ade0 <abort@plt>:
    ade0: f0000010     	adrp	x16, 0xd000
    ade4: f9402e11     	ldr	x17, [x16, #0x58]
    ade8: 91016210     	add	x16, x16, #0x58
    adec: d61f0220     	br	x17

000000000000adf0 <_Znwm@plt>:
    adf0: f0000010     	adrp	x16, 0xd000
    adf4: f9403211     	ldr	x17, [x16, #0x60]
    adf8: 91018210     	add	x16, x16, #0x60
    adfc: d61f0220     	br	x17

000000000000ae00 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>:
    ae00: f0000010     	adrp	x16, 0xd000
    ae04: f9403611     	ldr	x17, [x16, #0x68]
    ae08: 9101a210     	add	x16, x16, #0x68
    ae0c: d61f0220     	br	x17

000000000000ae10 <_ZNSt3__119__shared_weak_countD2Ev@plt>:
    ae10: f0000010     	adrp	x16, 0xd000
    ae14: f9403a11     	ldr	x17, [x16, #0x70]
    ae18: 9101c210     	add	x16, x16, #0x70
    ae1c: d61f0220     	br	x17

000000000000ae20 <_ZdlPv@plt>:
    ae20: f0000010     	adrp	x16, 0xd000
    ae24: f9403e11     	ldr	x17, [x16, #0x78]
    ae28: 9101e210     	add	x16, x16, #0x78
    ae2c: d61f0220     	br	x17

000000000000ae30 <_ZN17UIDLookupListenerD2Ev@plt>:
    ae30: f0000010     	adrp	x16, 0xd000
    ae34: f9404211     	ldr	x17, [x16, #0x80]
    ae38: 91020210     	add	x16, x16, #0x80
    ae3c: d61f0220     	br	x17

000000000000ae40 <_ZN17UIDLookupListener4Impl5startEi@plt>:
    ae40: f0000010     	adrp	x16, 0xd000
    ae44: f9404611     	ldr	x17, [x16, #0x88]
    ae48: 91022210     	add	x16, x16, #0x88
    ae4c: d61f0220     	br	x17

000000000000ae50 <__android_log_print@plt>:
    ae50: f0000010     	adrp	x16, 0xd000
    ae54: f9404a11     	ldr	x17, [x16, #0x90]
    ae58: 91024210     	add	x16, x16, #0x90
    ae5c: d61f0220     	br	x17

000000000000ae60 <QSEECom_register_listener@plt>:
    ae60: f0000010     	adrp	x16, 0xd000
    ae64: f9404e11     	ldr	x17, [x16, #0x98]
    ae68: 91026210     	add	x16, x16, #0x98
    ae6c: d61f0220     	br	x17

000000000000ae70 <pthread_mutexattr_init@plt>:
    ae70: f0000010     	adrp	x16, 0xd000
    ae74: f9405211     	ldr	x17, [x16, #0xa0]
    ae78: 91028210     	add	x16, x16, #0xa0
    ae7c: d61f0220     	br	x17

000000000000ae80 <pthread_mutexattr_settype@plt>:
    ae80: f0000010     	adrp	x16, 0xd000
    ae84: f9405611     	ldr	x17, [x16, #0xa8]
    ae88: 9102a210     	add	x16, x16, #0xa8
    ae8c: d61f0220     	br	x17

000000000000ae90 <pthread_mutex_init@plt>:
    ae90: f0000010     	adrp	x16, 0xd000
    ae94: f9405a11     	ldr	x17, [x16, #0xb0]
    ae98: 9102c210     	add	x16, x16, #0xb0
    ae9c: d61f0220     	br	x17

000000000000aea0 <pthread_mutexattr_destroy@plt>:
    aea0: f0000010     	adrp	x16, 0xd000
    aea4: f9405e11     	ldr	x17, [x16, #0xb8]
    aea8: 9102e210     	add	x16, x16, #0xb8
    aeac: d61f0220     	br	x17

000000000000aeb0 <pthread_create@plt>:
    aeb0: f0000010     	adrp	x16, 0xd000
    aeb4: f9406211     	ldr	x17, [x16, #0xc0]
    aeb8: 91030210     	add	x16, x16, #0xc0
    aebc: d61f0220     	br	x17

000000000000aec0 <pthread_join@plt>:
    aec0: f0000010     	adrp	x16, 0xd000
    aec4: f9406611     	ldr	x17, [x16, #0xc8]
    aec8: 91032210     	add	x16, x16, #0xc8
    aecc: d61f0220     	br	x17

000000000000aed0 <QSEECom_unregister_listener@plt>:
    aed0: f0000010     	adrp	x16, 0xd000
    aed4: f9406a11     	ldr	x17, [x16, #0xd0]
    aed8: 91034210     	add	x16, x16, #0xd0
    aedc: d61f0220     	br	x17

000000000000aee0 <__stack_chk_fail@plt>:
    aee0: f0000010     	adrp	x16, 0xd000
    aee4: f9406e11     	ldr	x17, [x16, #0xd8]
    aee8: 91036210     	add	x16, x16, #0xd8
    aeec: d61f0220     	br	x17

000000000000aef0 <_ZN17UIDLookupListener4Impl8dispatchEv@plt>:
    aef0: f0000010     	adrp	x16, 0xd000
    aef4: f9407211     	ldr	x17, [x16, #0xe0]
    aef8: 91038210     	add	x16, x16, #0xe0
    aefc: d61f0220     	br	x17

000000000000af00 <_ZN17UIDLookupListener4Impl17get_uuid_from_uidEPvS1_@plt>:
    af00: f0000010     	adrp	x16, 0xd000
    af04: f9407611     	ldr	x17, [x16, #0xe8]
    af08: 9103a210     	add	x16, x16, #0xe8
    af0c: d61f0220     	br	x17

000000000000af10 <pthread_mutex_unlock@plt>:
    af10: f0000010     	adrp	x16, 0xd000
    af14: f9407a11     	ldr	x17, [x16, #0xf0]
    af18: 9103c210     	add	x16, x16, #0xf0
    af1c: d61f0220     	br	x17

000000000000af20 <QSEECom_receive_req@plt>:
    af20: f0000010     	adrp	x16, 0xd000
    af24: f9407e11     	ldr	x17, [x16, #0xf8]
    af28: 9103e210     	add	x16, x16, #0xf8
    af2c: d61f0220     	br	x17

000000000000af30 <__errno@plt>:
    af30: f0000010     	adrp	x16, 0xd000
    af34: f9408211     	ldr	x17, [x16, #0x100]
    af38: 91040210     	add	x16, x16, #0x100
    af3c: d61f0220     	br	x17

000000000000af40 <pthread_mutex_lock@plt>:
    af40: f0000010     	adrp	x16, 0xd000
    af44: f9408611     	ldr	x17, [x16, #0x108]
    af48: 91042210     	add	x16, x16, #0x108
    af4c: d61f0220     	br	x17

000000000000af50 <pthread_exit@plt>:
    af50: f0000010     	adrp	x16, 0xd000
    af54: f9408a11     	ldr	x17, [x16, #0x110]
    af58: 91044210     	add	x16, x16, #0x110
    af5c: d61f0220     	br	x17

000000000000af60 <SHA1_Init@plt>:
    af60: f0000010     	adrp	x16, 0xd000
    af64: f9408e11     	ldr	x17, [x16, #0x118]
    af68: 91046210     	add	x16, x16, #0x118
    af6c: d61f0220     	br	x17

000000000000af70 <SHA1_Update@plt>:
    af70: f0000010     	adrp	x16, 0xd000
    af74: f9409211     	ldr	x17, [x16, #0x120]
    af78: 91048210     	add	x16, x16, #0x120
    af7c: d61f0220     	br	x17

000000000000af80 <SHA1_Final@plt>:
    af80: f0000010     	adrp	x16, 0xd000
    af84: f9409611     	ldr	x17, [x16, #0x128]
    af88: 9104a210     	add	x16, x16, #0x128
    af8c: d61f0220     	br	x17

000000000000af90 <_ZN7android7String8D1Ev@plt>:
    af90: f0000010     	adrp	x16, 0xd000
    af94: f9409a11     	ldr	x17, [x16, #0x130]
    af98: 9104c210     	add	x16, x16, #0x130
    af9c: d61f0220     	br	x17

000000000000afa0 <_ZN7android7String8C1ERKNS_8String16E@plt>:
    afa0: f0000010     	adrp	x16, 0xd000
    afa4: f9409e11     	ldr	x17, [x16, #0x138]
    afa8: 9104e210     	add	x16, x16, #0x138
    afac: d61f0220     	br	x17

000000000000afb0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKc@plt>:
    afb0: f0000010     	adrp	x16, 0xd000
    afb4: f940a211     	ldr	x17, [x16, #0x140]
    afb8: 91050210     	add	x16, x16, #0x140
    afbc: d61f0220     	br	x17

000000000000afc0 <_ZN7android8String16D1Ev@plt>:
    afc0: f0000010     	adrp	x16, 0xd000
    afc4: f940a611     	ldr	x17, [x16, #0x148]
    afc8: 91052210     	add	x16, x16, #0x148
    afcc: d61f0220     	br	x17

000000000000afd0 <QSEECom_send_resp@plt>:
    afd0: f0000010     	adrp	x16, 0xd000
    afd4: f940aa11     	ldr	x17, [x16, #0x150]
    afd8: 91054210     	add	x16, x16, #0x150
    afdc: d61f0220     	br	x17

000000000000afe0 <__memcpy_chk@plt>:
    afe0: f0000010     	adrp	x16, 0xd000
    afe4: f940ae11     	ldr	x17, [x16, #0x158]
    afe8: 91056210     	add	x16, x16, #0x158
    afec: d61f0220     	br	x17

000000000000aff0 <__ubsan_handle_add_overflow_minimal_abort@plt>:
    aff0: f0000010     	adrp	x16, 0xd000
    aff4: f940b211     	ldr	x17, [x16, #0x160]
    aff8: 91058210     	add	x16, x16, #0x160
    affc: d61f0220     	br	x17

000000000000b000 <__ubsan_handle_sub_overflow_minimal_abort@plt>:
    b000: d0000010     	adrp	x16, 0xd000
    b004: f940b611     	ldr	x17, [x16, #0x168]
    b008: 9105a210     	add	x16, x16, #0x168
    b00c: d61f0220     	br	x17

000000000000b010 <__cfi_slowpath@plt>:
    b010: d0000010     	adrp	x16, 0xd000
    b014: f940ba11     	ldr	x17, [x16, #0x170]
    b018: 9105c210     	add	x16, x16, #0x170
    b01c: d61f0220     	br	x17

000000000000b020 <__ubsan_handle_mul_overflow_minimal_abort@plt>:
    b020: d0000010     	adrp	x16, 0xd000
    b024: f940be11     	ldr	x17, [x16, #0x178]
    b028: 9105e210     	add	x16, x16, #0x178
    b02c: d61f0220     	br	x17

000000000000b030 <__vsnprintf_chk@plt>:
    b030: d0000010     	adrp	x16, 0xd000
    b034: f940c211     	ldr	x17, [x16, #0x180]
    b038: 91060210     	add	x16, x16, #0x180
    b03c: d61f0220     	br	x17

000000000000b040 <_ZNK7android7RefBase9decStrongEPKv@plt>:
    b040: d0000010     	adrp	x16, 0xd000
    b044: f940c611     	ldr	x17, [x16, #0x188]
    b048: 91062210     	add	x16, x16, #0x188
    b04c: d61f0220     	br	x17

000000000000b050 <_ZN17UIDLookupListener4Impl4stopEv@plt>:
    b050: d0000010     	adrp	x16, 0xd000
    b054: f940ca11     	ldr	x17, [x16, #0x190]
    b058: 91064210     	add	x16, x16, #0x190
    b05c: d61f0220     	br	x17

000000000000b060 <pthread_mutex_destroy@plt>:
    b060: d0000010     	adrp	x16, 0xd000
    b064: f940ce11     	ldr	x17, [x16, #0x198]
    b068: 91066210     	add	x16, x16, #0x198
    b06c: d61f0220     	br	x17

000000000000b070 <__cxa_atexit@plt>:
    b070: d0000010     	adrp	x16, 0xd000
    b074: f940d211     	ldr	x17, [x16, #0x1a0]
    b078: 91068210     	add	x16, x16, #0x1a0
    b07c: d61f0220     	br	x17

000000000000b080 <_ZN7android23sp_report_stack_pointerEv@plt>:
    b080: d0000010     	adrp	x16, 0xd000
    b084: f940d611     	ldr	x17, [x16, #0x1a8]
    b088: 9106a210     	add	x16, x16, #0x1a8
    b08c: d61f0220     	br	x17

000000000000b090 <_ZNK7android7RefBase22incStrongRequireStrongEPKv@plt>:
    b090: d0000010     	adrp	x16, 0xd000
    b094: f940da11     	ldr	x17, [x16, #0x1b0]
    b098: 9106c210     	add	x16, x16, #0x1b0
    b09c: d61f0220     	br	x17

000000000000b0a0 <_ZN7android14sp_report_raceEv@plt>:
    b0a0: d0000010     	adrp	x16, 0xd000
    b0a4: f940de11     	ldr	x17, [x16, #0x1b8]
    b0a8: 9106e210     	add	x16, x16, #0x1b8
    b0ac: d61f0220     	br	x17

000000000000b0b0 <_ZN7android7RefBaseC2Ev@plt>:
    b0b0: d0000010     	adrp	x16, 0xd000
    b0b4: f940e211     	ldr	x17, [x16, #0x1c0]
    b0b8: 91070210     	add	x16, x16, #0x1c0
    b0bc: d61f0220     	br	x17

000000000000b0c0 <_ZN7android10IInterfaceC2Ev@plt>:
    b0c0: d0000010     	adrp	x16, 0xd000
    b0c4: f940e611     	ldr	x17, [x16, #0x1c8]
    b0c8: 91072210     	add	x16, x16, #0x1c8
    b0cc: d61f0220     	br	x17

000000000000b0d0 <_ZN7android9BpRefBaseC2ERKNS_2spINS_7IBinderEEE@plt>:
    b0d0: d0000010     	adrp	x16, 0xd000
    b0d4: f940ea11     	ldr	x17, [x16, #0x1d0]
    b0d8: 91074210     	add	x16, x16, #0x1d0
    b0dc: d61f0220     	br	x17

000000000000b0e0 <_ZNK7android7RefBase9incStrongEPKv@plt>:
    b0e0: d0000010     	adrp	x16, 0xd000
    b0e4: f940ee11     	ldr	x17, [x16, #0x1d8]
    b0e8: 91076210     	add	x16, x16, #0x1d8
    b0ec: d61f0220     	br	x17

000000000000b0f0 <_ZN7android9BpRefBaseD2Ev@plt>:
    b0f0: d0000010     	adrp	x16, 0xd000
    b0f4: f940f211     	ldr	x17, [x16, #0x1e0]
    b0f8: 91078210     	add	x16, x16, #0x1e0
    b0fc: d61f0220     	br	x17

000000000000b100 <_ZN7android10IInterfaceD2Ev@plt>:
    b100: d0000010     	adrp	x16, 0xd000
    b104: f940f611     	ldr	x17, [x16, #0x1e8]
    b108: 9107a210     	add	x16, x16, #0x1e8
    b10c: d61f0220     	br	x17

000000000000b110 <_ZN7android7RefBaseD2Ev@plt>:
    b110: d0000010     	adrp	x16, 0xd000
    b114: f940fa11     	ldr	x17, [x16, #0x1f0]
    b118: 9107c210     	add	x16, x16, #0x1f0
    b11c: d61f0220     	br	x17

000000000000b120 <_ZN7android6ParcelC1Ev@plt>:
    b120: d0000010     	adrp	x16, 0xd000
    b124: f940fe11     	ldr	x17, [x16, #0x1f8]
    b128: 9107e210     	add	x16, x16, #0x1f8
    b12c: d61f0220     	br	x17

000000000000b130 <_ZN7android6Parcel13markForBinderERKNS_2spINS_7IBinderEEE@plt>:
    b130: d0000010     	adrp	x16, 0xd000
    b134: f9410211     	ldr	x17, [x16, #0x200]
    b138: 91080210     	add	x16, x16, #0x200
    b13c: d61f0220     	br	x17

000000000000b140 <_ZN7android7String8C1Ev@plt>:
    b140: d0000010     	adrp	x16, 0xd000
    b144: f9410611     	ldr	x17, [x16, #0x208]
    b148: 91082210     	add	x16, x16, #0x208
    b14c: d61f0220     	br	x17

000000000000b150 <_ZN7android6Parcel19writeInterfaceTokenERKNS_8String16E@plt>:
    b150: d0000010     	adrp	x16, 0xd000
    b154: f9410a11     	ldr	x17, [x16, #0x210]
    b158: 91084210     	add	x16, x16, #0x210
    b15c: d61f0220     	br	x17

000000000000b160 <_ZN7android6Parcel10writeInt32Ei@plt>:
    b160: d0000010     	adrp	x16, 0xd000
    b164: f9410e11     	ldr	x17, [x16, #0x218]
    b168: 91086210     	add	x16, x16, #0x218
    b16c: d61f0220     	br	x17

000000000000b170 <_ZN7android6binder6Status14setFromStatusTEi@plt>:
    b170: d0000010     	adrp	x16, 0xd000
    b174: f9411211     	ldr	x17, [x16, #0x220]
    b178: 91088210     	add	x16, x16, #0x220
    b17c: d61f0220     	br	x17

000000000000b180 <_ZN7android7String8C1ERKS0_@plt>:
    b180: d0000010     	adrp	x16, 0xd000
    b184: f9411611     	ldr	x17, [x16, #0x228]
    b188: 9108a210     	add	x16, x16, #0x228
    b18c: d61f0220     	br	x17

000000000000b190 <_ZN7android6ParcelD1Ev@plt>:
    b190: d0000010     	adrp	x16, 0xd000
    b194: f9411a11     	ldr	x17, [x16, #0x230]
    b198: 9108c210     	add	x16, x16, #0x230
    b19c: d61f0220     	br	x17

000000000000b1a0 <_ZN7android6binder6Status14readFromParcelERKNS_6ParcelE@plt>:
    b1a0: d0000010     	adrp	x16, 0xd000
    b1a4: f9411e11     	ldr	x17, [x16, #0x238]
    b1a8: 9108e210     	add	x16, x16, #0x238
    b1ac: d61f0220     	br	x17

000000000000b1b0 <_ZNK7android6Parcel8readBoolEPb@plt>:
    b1b0: d0000010     	adrp	x16, 0xd000
    b1b4: f9412211     	ldr	x17, [x16, #0x240]
    b1b8: 91090210     	add	x16, x16, #0x240
    b1bc: d61f0220     	br	x17

000000000000b1c0 <_ZNK7android6Parcel18readString16VectorEPNSt3__16vectorINS_8String16ENS1_9allocatorIS3_EEEE@plt>:
    b1c0: d0000010     	adrp	x16, 0xd000
    b1c4: f9412611     	ldr	x17, [x16, #0x248]
    b1c8: 91092210     	add	x16, x16, #0x248
    b1cc: d61f0220     	br	x17

000000000000b1d0 <_ZNK7android6Parcel14readByteVectorEPNSt3__16vectorIhNS1_9allocatorIhEEEE@plt>:
    b1d0: d0000010     	adrp	x16, 0xd000
    b1d4: f9412a11     	ldr	x17, [x16, #0x250]
    b1d8: 91094210     	add	x16, x16, #0x250
    b1dc: d61f0220     	br	x17

000000000000b1e0 <_ZN7android7BBinderC2Ev@plt>:
    b1e0: d0000010     	adrp	x16, 0xd000
    b1e4: f9412e11     	ldr	x17, [x16, #0x258]
    b1e8: 91096210     	add	x16, x16, #0x258
    b1ec: d61f0220     	br	x17

000000000000b1f0 <_ZN7android8internal9Stability19markCompilationUnitEPNS_7IBinderE@plt>:
    b1f0: d0000010     	adrp	x16, 0xd000
    b1f4: f9413211     	ldr	x17, [x16, #0x260]
    b1f8: 91098210     	add	x16, x16, #0x260
    b1fc: d61f0220     	br	x17

000000000000b200 <_ZNK7android6Parcel14checkInterfaceEPNS_7IBinderE@plt>:
    b200: d0000010     	adrp	x16, 0xd000
    b204: f9413611     	ldr	x17, [x16, #0x268]
    b208: 9109a210     	add	x16, x16, #0x268
    b20c: d61f0220     	br	x17

000000000000b210 <_ZNK7android6Parcel9readInt32EPi@plt>:
    b210: d0000010     	adrp	x16, 0xd000
    b214: f9413a11     	ldr	x17, [x16, #0x270]
    b218: 9109c210     	add	x16, x16, #0x270
    b21c: d61f0220     	br	x17

000000000000b220 <_ZNSt3__16vectorIN7android8String16ENS_9allocatorIS2_EEE8__appendEm@plt>:
    b220: d0000010     	adrp	x16, 0xd000
    b224: f9413e11     	ldr	x17, [x16, #0x278]
    b228: 9109e210     	add	x16, x16, #0x278
    b22c: d61f0220     	br	x17

000000000000b230 <_ZNSt3__16vectorIhNS_9allocatorIhEEE8__appendEm@plt>:
    b230: d0000010     	adrp	x16, 0xd000
    b234: f9414211     	ldr	x17, [x16, #0x280]
    b238: 910a0210     	add	x16, x16, #0x280
    b23c: d61f0220     	br	x17

000000000000b240 <_ZN7android7BBinder10onTransactEjRKNS_6ParcelEPS1_j@plt>:
    b240: d0000010     	adrp	x16, 0xd000
    b244: f9414611     	ldr	x17, [x16, #0x288]
    b248: 910a2210     	add	x16, x16, #0x288
    b24c: d61f0220     	br	x17

000000000000b250 <_ZN7android6binder6Status17fromExceptionCodeEi@plt>:
    b250: d0000010     	adrp	x16, 0xd000
    b254: f9414a11     	ldr	x17, [x16, #0x290]
    b258: 910a4210     	add	x16, x16, #0x290
    b25c: d61f0220     	br	x17

000000000000b260 <_ZNK7android6binder6Status13writeToParcelEPNS_6ParcelE@plt>:
    b260: d0000010     	adrp	x16, 0xd000
    b264: f9414e11     	ldr	x17, [x16, #0x298]
    b268: 910a6210     	add	x16, x16, #0x298
    b26c: d61f0220     	br	x17

000000000000b270 <_ZN7android6Parcel9writeBoolEb@plt>:
    b270: d0000010     	adrp	x16, 0xd000
    b274: f9415211     	ldr	x17, [x16, #0x2a0]
    b278: 910a8210     	add	x16, x16, #0x2a0
    b27c: d61f0220     	br	x17

000000000000b280 <_ZN7android6Parcel19writeString16VectorERKNSt3__16vectorINS_8String16ENS1_9allocatorIS3_EEEE@plt>:
    b280: d0000010     	adrp	x16, 0xd000
    b284: f9415611     	ldr	x17, [x16, #0x2a8]
    b288: 910aa210     	add	x16, x16, #0x2a8
    b28c: d61f0220     	br	x17

000000000000b290 <_ZN7android6Parcel15writeByteVectorERKNSt3__16vectorIhNS1_9allocatorIhEEEE@plt>:
    b290: d0000010     	adrp	x16, 0xd000
    b294: f9415a11     	ldr	x17, [x16, #0x2b0]
    b298: 910ac210     	add	x16, x16, #0x2b0
    b29c: d61f0220     	br	x17

000000000000b2a0 <_ZN7android8String16C1Ev@plt>:
    b2a0: d0000010     	adrp	x16, 0xd000
    b2a4: f9415e11     	ldr	x17, [x16, #0x2b8]
    b2a8: 910ae210     	add	x16, x16, #0x2b8
    b2ac: d61f0220     	br	x17

000000000000b2b0 <_ZN7android8String16C1ERKS0_@plt>:
    b2b0: d0000010     	adrp	x16, 0xd000
    b2b4: f9416211     	ldr	x17, [x16, #0x2c0]
    b2b8: 910b0210     	add	x16, x16, #0x2c0
    b2bc: d61f0220     	br	x17

000000000000b2c0 <_ZNKSt3__120__vector_base_commonILb1EE20__throw_length_errorEv@plt>:
    b2c0: d0000010     	adrp	x16, 0xd000
    b2c4: f9416611     	ldr	x17, [x16, #0x2c8]
    b2c8: 910b2210     	add	x16, x16, #0x2c8
    b2cc: d61f0220     	br	x17

000000000000b2d0 <memset@plt>:
    b2d0: d0000010     	adrp	x16, 0xd000
    b2d4: f9416a11     	ldr	x17, [x16, #0x2d0]
    b2d8: 910b4210     	add	x16, x16, #0x2d0
    b2dc: d61f0220     	br	x17

000000000000b2e0 <memcpy@plt>:
    b2e0: d0000010     	adrp	x16, 0xd000
    b2e4: f9416e11     	ldr	x17, [x16, #0x2d8]
    b2e8: 910b6210     	add	x16, x16, #0x2d8
    b2ec: d61f0220     	br	x17

000000000000b2f0 <_ZN3com8qualcomm3qti3qms3api10minksocket18BnGetClientAppInfo10onTransactEjRKN7android6ParcelEPS7_j@plt>:
    b2f0: d0000010     	adrp	x16, 0xd000
    b2f4: f9417211     	ldr	x17, [x16, #0x2e0]
    b2f8: 910b8210     	add	x16, x16, #0x2e0
    b2fc: d61f0220     	br	x17

000000000000b300 <_ZNK7android8String164sizeEv@plt>:
    b300: d0000010     	adrp	x16, 0xd000
    b304: f9417611     	ldr	x17, [x16, #0x2e8]
    b308: 910ba210     	add	x16, x16, #0x2e8
    b30c: d61f0220     	br	x17

000000000000b310 <strzcmp16@plt>:
    b310: d0000010     	adrp	x16, 0xd000
    b314: f9417a11     	ldr	x17, [x16, #0x2f0]
    b318: 910bc210     	add	x16, x16, #0x2f0
    b31c: d61f0220     	br	x17


<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/stock-libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002c000 <__cfi_check>:
   3a1f0:      	adrp	x3, 0x27000
   3a1f4:      	add	x3, x3, #0xd50
   3a1f8:      	mov	w0, #0x10               // =16
   3a1fc:      	mov	w2, #0x8f0              // =2288
   3a200:      	mov	x1, x21
   3a204:      	bl	0x2cad4 <__cfi_check+0xad4>
   3a208:      	adrp	x1, 0x1c000
   3a20c:      	add	x1, x1, #0xc94
   3a210:      	cmp	w20, #0x8
   3a214:      	b.lo	0x3a260 <__cfi_check+0xe260>
   3a218:      	adrp	x3, 0x1d000
   3a21c:      	add	x3, x3, #0x3e5
   3a220:      	mov	w0, #0x13               // =19
   3a224:      	mov	w2, #0x8f0              // =2288
   3a228:      	mov	w4, #0xe                // =14
   3a22c:      	mov	w21, #0xe               // =14
   3a230:      	bl	0x2cad4 <__cfi_check+0xad4>
   3a234:      	b	0x3a2b8 <__cfi_check+0xe2b8>
   3a238:      	adrp	x1, 0x1c000
   3a23c:      	adrp	x3, 0x15000
   3a240:      	add	x1, x1, #0xc94
   3a244:      	add	x3, x3, #0x86a
   3a248:      	mov	w0, #0x13               // =19
   3a24c:      	mov	w2, #0x8ef              // =2287
   3a250:      	mov	w4, #0x200              // =512
   3a254:      	mov	w21, #0x200             // =512
   3a258:      	bl	0x2cad4 <__cfi_check+0xad4>
   3a25c:      	b	0x3a2b8 <__cfi_check+0xe2b8>
   3a260:      	adrp	x3, 0x20000
   3a264:      	add	x3, x3, #0x5c
   3a268:      	mov	w0, #0x10               // =16
   3a26c:      	mov	w2, #0x8f0              // =2288
   3a270:      	bl	0x2cad4 <__cfi_check+0xad4>
   3a274:      	ldr	x8, [x22, #0xad8]
   3a278:      	mov	w9, #0x218              // =536
   3a27c:      	umaddl	x9, w20, w9, x8
   3a280:      	ldr	w9, [x9, #0x84]
   3a284:      	cmn	w9, #0x1
   3a288:      	b.eq	0x3a300 <__cfi_check+0xe300>
   3a28c:      	adrp	x1, 0x1c000
   3a290:      	adrp	x3, 0x23000
   3a294:      	adrp	x4, 0x12000
   3a298:      	add	x1, x1, #0xc94
   3a29c:      	add	x3, x3, #0x7
   3a2a0:      	add	x4, x4, #0xed7
   3a2a4:      	mov	w0, #0x3                // =3
   3a2a8:      	mov	w2, #0x8f4              // =2292
   3a2ac:      	mov	w5, w20
   3a2b0:      	bl	0x2cde0 <__cfi_check+0xde0>
   3a2b4:      	mov	w21, #0x200             // =512
   3a2b8:      	adrp	x1, 0x1c000
   3a2bc:      	adrp	x3, 0x8000
   3a2c0:      	adrp	x5, 0x12000
   3a2c4:      	add	x1, x1, #0xc94
   3a2c8:      	add	x3, x3, #0x8da
   3a2cc:      	add	x5, x5, #0xed7
   3a2d0:      	mov	w0, #0x3                // =3
   3a2d4:      	mov	w2, #0x8fa              // =2298
   3a2d8:      	mov	w4, w21
   3a2dc:      	mov	w6, w19
   3a2e0:      	mov	w7, w20
   3a2e4:      	bl	0x2cde0 <__cfi_check+0xde0>
   3a2e8:      	mov	w0, w21
   3a2ec:      	ldp	x20, x19, [sp, #0x20]
   3a2f0:      	ldp	x22, x21, [sp, #0x10]
   3a2f4:      	ldp	x29, x30, [sp], #0x30
   3a2f8:      	autiasp
   3a2fc:      	ret
   3a300:      	mov	w9, w20
   3a304:      	cmp	w19, #0x0
   3a308:      	mov	w10, #0x218             // =536
   3a30c:      	cset	w11, ne
   3a310:      	madd	x8, x9, x10, x8
   3a314:      	mov	w21, wzr
   3a318:      	strb	w11, [x8, #0x184]
   3a31c:      	b	0x3a2e8 <__cfi_check+0xe2e8>
   3a320:      	paciasp
   3a324:      	sub	sp, sp, #0x60
   3a328:      	stp	x29, x30, [sp, #0x20]
   3a32c:      	stp	x24, x23, [sp, #0x30]
   3a330:      	stp	x22, x21, [sp, #0x40]
   3a334:      	stp	x20, x19, [sp, #0x50]
   3a338:      	add	x29, sp, #0x20
   3a33c:      	mrs	x22, TPIDR_EL0
   3a340:      	ldr	x8, [x22, #0x28]
   3a344:      	mov	x21, x1
   3a348:      	adrp	x1, 0x1c000
   3a34c:      	adrp	x3, 0x1f000
   3a350:      	mov	w19, w0
   3a354:      	add	x1, x1, #0xc94

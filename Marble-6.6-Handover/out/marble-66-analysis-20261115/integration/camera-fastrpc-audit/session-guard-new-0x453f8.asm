
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/prepared-rpc/libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000035000 <__cfi_check>:
   45358:      	add	x1, x1, #0x7bf
   4535c:      	adrp	x3, 0x14000
   45360:      	add	x3, x3, #0xcdc
   45364:      	mov	w0, #0x10               // =16
   45368:      	mov	w2, #0xb53              // =2899
   4536c:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45370:      	ldp	w6, w7, [x20, #0x4]
   45374:      	ldr	w5, [x20]
   45378:      	adrp	x1, 0x10000
   4537c:      	add	x1, x1, #0x7bf
   45380:      	adrp	x3, 0xb000
   45384:      	add	x3, x3, #0x9a2
   45388:      	adrp	x4, 0x2c000
   4538c:      	add	x4, x4, #0xa14
   45390:      	mov	w0, #0x2                // =2
   45394:      	mov	w2, #0xb5a              // =2906
   45398:      	b	0x453e4 <__cfi_check+0x103e4>
   4539c:      	adrp	x1, 0x10000
   453a0:      	add	x1, x1, #0x7bf
   453a4:      	adrp	x3, 0x2b000
   453a8:      	add	x3, x3, #0x36e
   453ac:      	mov	w0, #0x10               // =16
   453b0:      	mov	w2, #0xb81              // =2945
   453b4:      	bl	0x720b0 <HAP_debug_runtime@plt>
   453b8:      	ldr	w6, [x20]
   453bc:      	adrp	x1, 0x10000
   453c0:      	add	x1, x1, #0x7bf
   453c4:      	adrp	x3, 0x25000
   453c8:      	add	x3, x3, #0xf70
   453cc:      	adrp	x4, 0x2c000
   453d0:      	add	x4, x4, #0xa14
   453d4:      	mov	w0, #0x2                // =2
   453d8:      	mov	w2, #0xb87              // =2951
   453dc:      	mov	w5, #0x4                // =4
   453e0:      	mov	w7, w22
   453e4:      	bl	0x720a0 <HAP_debug_v2@plt>
   453e8:      	mov	w21, wzr
   453ec:      	b	0x448a0 <__cfi_check+0xf8a0>
   453f0:      	adrp	x1, 0x10000
   453f4:      	add	x1, x1, #0x7bf
   453f8:      	adrp	x3, 0xc000
   453fc:      	add	x3, x3, #0xbca
   45400:      	mov	w0, #0x10               // =16
   45404:      	mov	w2, #0xb65              // =2917
   45408:      	bl	0x720b0 <HAP_debug_runtime@plt>
   4540c:      	ldp	w6, w5, [x20]
   45410:      	adrp	x1, 0x10000
   45414:      	add	x1, x1, #0x7bf
   45418:      	adrp	x3, 0xe000
   4541c:      	add	x3, x3, #0x117
   45420:      	adrp	x4, 0x2c000
   45424:      	add	x4, x4, #0xa14
   45428:      	mov	w0, #0x2                // =2
   4542c:      	mov	w2, #0xb6b              // =2923
   45430:      	b	0x454bc <__cfi_check+0x104bc>
   45434:      	adrp	x1, 0x10000
   45438:      	add	x1, x1, #0x7bf
   4543c:      	adrp	x3, 0xf000
   45440:      	add	x3, x3, #0x4ab
   45444:      	mov	w0, #0x10               // =16
   45448:      	mov	w2, #0xc07              // =3079
   4544c:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45450:      	ldp	w6, w7, [x20]
   45454:      	mov	w9, #0x1                // =1
   45458:      	sxtw	x6, w6
   4545c:      	movk	w9, #0xc50, lsl #16
   45460:      	sub	w8, w7, #0x300, lsl #12 // =0x300000
   45464:      	cmp	w8, w9
   45468:      	b.hs	0x458dc <__cfi_check+0x108dc>
   4546c:      	mov	w8, #0x278              // =632
   45470:      	ldr	x9, [x21, #0x120]
   45474:      	adrp	x1, 0x10000
   45478:      	add	x1, x1, #0x7bf
   4547c:      	smaddl	x8, w6, w8, x9
   45480:      	adrp	x3, 0x5000
   45484:      	add	x3, x3, #0x4bc
   45488:      	mov	w0, #0x10               // =16
   4548c:      	mov	w2, #0xc07              // =3079
   45490:      	str	w7, [x8, #0x244]
   45494:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45498:      	ldp	w5, w6, [x20]
   4549c:      	adrp	x1, 0x10000
   454a0:      	add	x1, x1, #0x7bf
   454a4:      	adrp	x3, 0x1d000
   454a8:      	add	x3, x3, #0x10d
   454ac:      	adrp	x4, 0x2c000
   454b0:      	add	x4, x4, #0xa14
   454b4:      	mov	w0, #0x2                // =2
   454b8:      	mov	w2, #0xc12              // =3090
   454bc:      	bl	0x720a0 <HAP_debug_v2@plt>

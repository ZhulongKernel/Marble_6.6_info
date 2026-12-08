
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/prepared-rpc/libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000035000 <__cfi_check>:
   46410:      	mov	w0, #0x10               // =16
   46414:      	mov	x1, x21
   46418:      	mov	w2, #0xb18              // =2840
   4641c:      	bl	0x720b0 <HAP_debug_runtime@plt>
   46420:      	adrp	x1, 0x10000
   46424:      	add	x1, x1, #0x7bf
   46428:      	cmp	w20, #0x10
   4642c:      	b.lo	0x46478 <__cfi_check+0x11478>
   46430:      	adrp	x3, 0x22000
   46434:      	add	x3, x3, #0xe9b
   46438:      	mov	w0, #0x13               // =19
   4643c:      	mov	w2, #0xb18              // =2840
   46440:      	mov	w4, #0xe                // =14
   46444:      	mov	w21, #0xe               // =14
   46448:      	bl	0x720b0 <HAP_debug_runtime@plt>
   4644c:      	b	0x464d4 <__cfi_check+0x114d4>
   46450:      	adrp	x1, 0x10000
   46454:      	add	x1, x1, #0x7bf
   46458:      	adrp	x3, 0x18000
   4645c:      	add	x3, x3, #0xc66
   46460:      	mov	w0, #0x13               // =19
   46464:      	mov	w2, #0xb17              // =2839
   46468:      	mov	w4, #0x200              // =512
   4646c:      	mov	w21, #0x200             // =512
   46470:      	bl	0x720b0 <HAP_debug_runtime@plt>
   46474:      	b	0x464d4 <__cfi_check+0x114d4>
   46478:      	adrp	x3, 0x15000
   4647c:      	add	x3, x3, #0xda7
   46480:      	mov	w0, #0x10               // =16
   46484:      	mov	w2, #0xb18              // =2840
   46488:      	bl	0x720b0 <HAP_debug_runtime@plt>
   4648c:      	mov	w9, #0x278              // =632
   46490:      	ldr	x8, [x22, #0x120]
   46494:      	nop
   46498:      	umaddl	x9, w20, w9, x8
   4649c:      	ldr	w9, [x9, #0xa4]
   464a0:      	cmn	w9, #0x1
   464a4:      	b.eq	0x46518 <__cfi_check+0x11518>
   464a8:      	adrp	x1, 0x10000
   464ac:      	add	x1, x1, #0x7bf
   464b0:      	adrp	x3, 0x7000
   464b4:      	add	x3, x3, #0xda8
   464b8:      	adrp	x4, 0x17000
   464bc:      	add	x4, x4, #0xcc6
   464c0:      	mov	w0, #0x3                // =3
   464c4:      	mov	w2, #0xb1c              // =2844
   464c8:      	mov	w5, w20
   464cc:      	bl	0x720a0 <HAP_debug_v2@plt>
   464d0:      	mov	w21, #0x200             // =512
   464d4:      	adrp	x1, 0x10000
   464d8:      	add	x1, x1, #0x7bf
   464dc:      	adrp	x3, 0x24000
   464e0:      	add	x3, x3, #0x779
   464e4:      	adrp	x5, 0x17000
   464e8:      	add	x5, x5, #0xcc6
   464ec:      	mov	w0, #0x3                // =3
   464f0:      	mov	w2, #0xb22              // =2850
   464f4:      	mov	w4, w21
   464f8:      	mov	w6, w19
   464fc:      	mov	w7, w20
   46500:      	bl	0x720a0 <HAP_debug_v2@plt>
   46504:      	mov	w0, w21
   46508:      	ldp	x20, x19, [sp, #0x20]
   4650c:      	ldp	x22, x21, [sp, #0x10]
   46510:      	ldp	x29, x30, [sp], #0x30
   46514:      	ret
   46518:      	mov	w9, w20
   4651c:      	mov	w10, #0x278             // =632
   46520:      	cmp	w19, #0x0
   46524:      	umaddl	x8, w9, w10, x8
   46528:      	cset	w9, ne
   4652c:      	mov	w21, wzr
   46530:      	strb	w9, [x8, #0x1bc]
   46534:      	b	0x46504 <__cfi_check+0x11504>
   46538:      	stp	x29, x30, [sp, #-0x40]!
   4653c:      	str	x23, [sp, #0x10]
   46540:      	stp	x22, x21, [sp, #0x20]
   46544:      	stp	x20, x19, [sp, #0x30]
   46548:      	mov	x29, sp
   4654c:      	mov	x21, x1
   46550:      	mov	w19, w0
   46554:      	adrp	x1, 0x10000
   46558:      	add	x1, x1, #0x7bf
   4655c:      	adrp	x3, 0x13000
   46560:      	add	x3, x3, #0xe63
   46564:      	mov	w0, #0x10               // =16
   46568:      	mov	w2, #0x862              // =2146
   4656c:      	bl	0x720b0 <HAP_debug_runtime@plt>
   46570:      	bl	0x35e3c <__cfi_check+0xe3c>
   46574:      	cbz	w0, 0x465a0 <__cfi_check+0x115a0>

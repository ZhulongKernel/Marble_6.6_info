
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/stock-libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002c000 <__cfi_check>:
   39690:      	mov	w2, #0x979              // =2425
   39694:      	b	0x3976c <__cfi_check+0xd76c>
   39698:      	adrp	x1, 0x1c000
   3969c:      	adrp	x3, 0x1f000
   396a0:      	mov	w21, w0
   396a4:      	add	x1, x1, #0xc94
   396a8:      	add	x3, x3, #0x2b2
   396ac:      	mov	w0, #0x13               // =19
   396b0:      	mov	w2, #0x919              // =2329
   396b4:      	b	0x37bf8 <__cfi_check+0xbbf8>
   396b8:      	adrp	x3, 0x8000
   396bc:      	add	x3, x3, #0x84b
   396c0:      	mov	w0, #0x10               // =16
   396c4:      	mov	w2, #0x98a              // =2442
   396c8:      	bl	0x2cad4 <__cfi_check+0xad4>
   396cc:      	adrp	x23, 0x62000
   396d0:      	ldr	w21, [x23, #0xa30]
   396d4:      	cmn	w21, #0x1
   396d8:      	b.ne	0x39878 <__cfi_check+0xd878>
   396dc:      	adrp	x0, 0x16000
   396e0:      	add	x0, x0, #0xd63
   396e4:      	sub	x1, x29, #0xc
   396e8:      	stur	w21, [x29, #-0xc]
   396ec:      	bl	0x5f920 <remote_handle_open@plt>
   396f0:      	cbnz	w0, 0x39878 <__cfi_check+0xd878>
   396f4:      	ldr	w8, [x23, #0xa30]
   396f8:      	cmn	w8, #0x1
   396fc:      	b.ne	0x39864 <__cfi_check+0xd864>
   39700:      	adrp	x9, 0x62000
   39704:      	add	x9, x9, #0xa30
   39708:      	ldur	w8, [x29, #-0xc]
   3970c:      	str	x9, [sp, #0x8]
   39710:      	ldr	x9, [sp, #0x8]
   39714:      	ldaxr	w10, [x9]
   39718:      	cmn	w10, #0x1
   3971c:      	b.ne	0x39860 <__cfi_check+0xd860>
   39720:      	stlxr	w10, w8, [x9]
   39724:      	cbnz	w10, 0x39714 <__cfi_check+0xd714>
   39728:      	b	0x39874 <__cfi_check+0xd874>
   3972c:      	adrp	x1, 0x1c000
   39730:      	adrp	x3, 0x7000
   39734:      	add	x1, x1, #0xc94
   39738:      	add	x3, x3, #0x498
   3973c:      	mov	w0, #0x10               // =16
   39740:      	mov	w2, #0x927              // =2343
   39744:      	bl	0x2cad4 <__cfi_check+0xad4>
   39748:      	ldp	w6, w5, [x20]
   3974c:      	adrp	x1, 0x1c000
   39750:      	adrp	x3, 0x8000
   39754:      	adrp	x4, 0x27000
   39758:      	add	x1, x1, #0xc94
   3975c:      	add	x3, x3, #0x798
   39760:      	add	x4, x4, #0x2ea
   39764:      	mov	w0, #0x2                // =2
   39768:      	mov	w2, #0x92d              // =2349
   3976c:      	bl	0x2cde0 <__cfi_check+0xde0>
   39770:      	mov	w21, wzr
   39774:      	b	0x39594 <__cfi_check+0xd594>
   39778:      	adrp	x1, 0x1c000
   3977c:      	adrp	x3, 0x12000
   39780:      	add	x1, x1, #0xc94
   39784:      	add	x3, x3, #0xe01
   39788:      	mov	w0, #0x10               // =16
   3978c:      	mov	w2, #0x988              // =2440
   39790:      	b	0x398c4 <__cfi_check+0xd8c4>
   39794:      	adrp	x1, 0x1c000
   39798:      	adrp	x3, 0x24000
   3979c:      	add	x1, x1, #0xc94
   397a0:      	add	x3, x3, #0xf83
   397a4:      	mov	w0, #0x10               // =16
   397a8:      	mov	w2, #0x943              // =2371
   397ac:      	bl	0x2cad4 <__cfi_check+0xad4>
   397b0:      	ldr	w6, [x20]
   397b4:      	adrp	x1, 0x1c000
   397b8:      	adrp	x3, 0x11000
   397bc:      	adrp	x4, 0x27000
   397c0:      	add	x1, x1, #0xc94
   397c4:      	add	x3, x3, #0xbcb
   397c8:      	add	x4, x4, #0x2ea
   397cc:      	mov	w0, #0x2                // =2
   397d0:      	mov	w2, #0x949              // =2377
   397d4:      	mov	w5, #0x4                // =4
   397d8:      	mov	w7, w22
   397dc:      	b	0x39824 <__cfi_check+0xd824>
   397e0:      	adrp	x1, 0x1c000
   397e4:      	adrp	x3, 0x11000
   397e8:      	add	x1, x1, #0xc94
   397ec:      	add	x3, x3, #0xb0e
   397f0:      	mov	w0, #0x10               // =16
   397f4:      	mov	w2, #0x915              // =2325

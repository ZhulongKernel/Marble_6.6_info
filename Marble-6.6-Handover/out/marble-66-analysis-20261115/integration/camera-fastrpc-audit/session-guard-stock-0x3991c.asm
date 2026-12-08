
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/stock-libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002c000 <__cfi_check>:
   3987c:      	mov	w0, w21
   39880:      	mov	x2, xzr
   39884:      	bl	0x5f940 <remote_handle_invoke@plt>
   39888:      	cbz	w0, 0x398ac <__cfi_check+0xd8ac>
   3988c:      	adrp	x1, 0x1c000
   39890:      	adrp	x3, 0x25000
   39894:      	mov	w21, w0
   39898:      	add	x1, x1, #0xc94
   3989c:      	add	x3, x3, #0x3a
   398a0:      	mov	w0, #0x13               // =19
   398a4:      	mov	w2, #0x98a              // =2442
   398a8:      	b	0x37bf8 <__cfi_check+0xbbf8>
   398ac:      	adrp	x1, 0x1c000
   398b0:      	adrp	x3, 0x1c000
   398b4:      	add	x1, x1, #0xc94
   398b8:      	add	x3, x3, #0xfe7
   398bc:      	mov	w0, #0x10               // =16
   398c0:      	mov	w2, #0x98a              // =2442
   398c4:      	bl	0x2cad4 <__cfi_check+0xad4>
   398c8:      	adrp	x1, 0x1c000
   398cc:      	adrp	x3, 0x25000
   398d0:      	adrp	x4, 0x27000
   398d4:      	add	x1, x1, #0xc94
   398d8:      	add	x3, x3, #0x80
   398dc:      	add	x4, x4, #0x2ea
   398e0:      	mov	w0, #0x2                // =2
   398e4:      	mov	w2, #0x98c              // =2444
   398e8:      	mov	w5, w20
   398ec:      	mov	x6, x22
   398f0:      	bl	0x2cde0 <__cfi_check+0xde0>
   398f4:      	mov	w21, wzr
   398f8:      	b	0x39594 <__cfi_check+0xd594>
   398fc:      	adrp	x1, 0x1c000
   39900:      	adrp	x3, 0x16000
   39904:      	add	x1, x1, #0xc94
   39908:      	add	x3, x3, #0xb97
   3990c:      	mov	w0, #0x10               // =16
   39910:      	mov	w2, #0x976              // =2422
   39914:      	b	0x3966c <__cfi_check+0xd66c>
   39918:      	adrp	x1, 0x1c000
   3991c:      	adrp	x3, 0x18000
   39920:      	add	x1, x1, #0xc94
   39924:      	add	x3, x3, #0xe48
   39928:      	mov	w0, #0x10               // =16
   3992c:      	mov	w2, #0x92a              // =2346
   39930:      	b	0x39744 <__cfi_check+0xd744>
   39934:      	adrp	x1, 0x1c000
   39938:      	adrp	x3, 0x16000
   3993c:      	add	x1, x1, #0xc94
   39940:      	add	x3, x3, #0xa0a
   39944:      	mov	w0, #0x10               // =16
   39948:      	mov	w2, #0x946              // =2374
   3994c:      	b	0x397ac <__cfi_check+0xd7ac>
   39950:      	adrp	x1, 0x1c000
   39954:      	adrp	x3, 0x1a000
   39958:      	add	x1, x1, #0xc94
   3995c:      	add	x3, x3, #0xd3d
   39960:      	mov	w0, #0x10               // =16
   39964:      	mov	w2, #0x967              // =2407
   39968:      	bl	0x2cad4 <__cfi_check+0xad4>
   3996c:      	b	0x39594 <__cfi_check+0xd594>
   39970:      	adrp	x1, 0x1c000
   39974:      	adrp	x3, 0xd000
   39978:      	add	x1, x1, #0xc94
   3997c:      	add	x3, x3, #0x872
   39980:      	mov	w0, #0x10               // =16
   39984:      	mov	w2, #0x9ac              // =2476
   39988:      	bl	0x2cad4 <__cfi_check+0xad4>
   3998c:      	b	0x39594 <__cfi_check+0xd594>
   39990:      	bl	0x5f770 <__stack_chk_fail@plt>
   39994:      	paciasp
   39998:      	sub	sp, sp, #0x50
   3999c:      	stp	x29, x30, [sp, #0x10]
   399a0:      	str	x23, [sp, #0x20]
   399a4:      	stp	x22, x21, [sp, #0x30]
   399a8:      	stp	x20, x19, [sp, #0x40]
   399ac:      	add	x29, sp, #0x10
   399b0:      	mov	w20, w1
   399b4:      	adrp	x1, 0x1c000
   399b8:      	adrp	x3, 0x11000
   399bc:      	mov	w21, w2
   399c0:      	mov	w19, w0
   399c4:      	add	x1, x1, #0xc94
   399c8:      	add	x3, x3, #0xc48
   399cc:      	mov	w0, #0x10               // =16
   399d0:      	mov	w2, #0x8c8              // =2248
   399d4:      	bl	0x2cad4 <__cfi_check+0xad4>
   399d8:      	adrp	x23, 0x62000
   399dc:      	ldr	x8, [x23, #0xad8]
   399e0:      	cbz	x8, 0x39a40 <__cfi_check+0xda40>

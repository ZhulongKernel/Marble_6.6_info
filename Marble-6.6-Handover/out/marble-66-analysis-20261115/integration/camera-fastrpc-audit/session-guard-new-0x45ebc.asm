
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/prepared-rpc/libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000035000 <__cfi_check>:
   45e1c:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45e20:      	adrp	x22, 0x78000
   45e24:      	ldr	x8, [x22, #0x120]
   45e28:      	cbz	x8, 0x45e88 <__cfi_check+0x10e88>
   45e2c:      	adrp	x21, 0x10000
   45e30:      	add	x21, x21, #0x7bf
   45e34:      	adrp	x3, 0x2d000
   45e38:      	add	x3, x3, #0xff5
   45e3c:      	mov	w0, #0x10               // =16
   45e40:      	mov	x1, x21
   45e44:      	mov	w2, #0xad7              // =2775
   45e48:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45e4c:      	adrp	x3, 0x17000
   45e50:      	add	x3, x3, #0x80b
   45e54:      	mov	w0, #0x10               // =16
   45e58:      	mov	x1, x21
   45e5c:      	mov	w2, #0xad8              // =2776
   45e60:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45e64:      	adrp	x1, 0x10000
   45e68:      	add	x1, x1, #0x7bf
   45e6c:      	cmp	w19, #0x10
   45e70:      	b.lo	0x45ef0 <__cfi_check+0x10ef0>
   45e74:      	adrp	x3, 0x22000
   45e78:      	add	x3, x3, #0xe9b
   45e7c:      	mov	w0, #0x13               // =19
   45e80:      	mov	w2, #0xad8              // =2776
   45e84:      	b	0x45ea0 <__cfi_check+0x10ea0>
   45e88:      	adrp	x1, 0x10000
   45e8c:      	add	x1, x1, #0x7bf
   45e90:      	adrp	x3, 0x18000
   45e94:      	add	x3, x3, #0xc66
   45e98:      	mov	w0, #0x13               // =19
   45e9c:      	mov	w2, #0xad7              // =2775
   45ea0:      	mov	w4, #0xe                // =14
   45ea4:      	mov	w21, #0xe               // =14
   45ea8:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45eac:      	adrp	x1, 0x10000
   45eb0:      	add	x1, x1, #0x7bf
   45eb4:      	adrp	x3, 0x22000
   45eb8:      	add	x3, x3, #0xf47
   45ebc:      	adrp	x5, 0xc000
   45ec0:      	add	x5, x5, #0xd06
   45ec4:      	mov	w0, #0x3                // =3
   45ec8:      	mov	w2, #0xae7              // =2791
   45ecc:      	mov	w4, w21
   45ed0:      	mov	w6, w19
   45ed4:      	bl	0x720a0 <HAP_debug_v2@plt>
   45ed8:      	mov	w0, w21
   45edc:      	ldp	x20, x19, [sp, #0x30]
   45ee0:      	ldp	x22, x21, [sp, #0x20]
   45ee4:      	ldp	x29, x30, [sp, #0x10]
   45ee8:      	add	sp, sp, #0x40
   45eec:      	ret
   45ef0:      	adrp	x3, 0x15000
   45ef4:      	add	x3, x3, #0xda7
   45ef8:      	mov	w0, #0x10               // =16
   45efc:      	mov	w2, #0xad8              // =2776
   45f00:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45f04:      	mov	w9, #0x278              // =632
   45f08:      	ldr	x8, [x22, #0x120]
   45f0c:      	nop
   45f10:      	umaddl	x9, w19, w9, x8
   45f14:      	ldr	w9, [x9, #0xa4]
   45f18:      	cmn	w9, #0x1
   45f1c:      	mov	w9, w19
   45f20:      	b.eq	0x45f40 <__cfi_check+0x10f40>
   45f24:      	mov	w10, #0x278             // =632
   45f28:      	umaddl	x8, w9, w10, x8
   45f2c:      	ldr	w8, [x8, #0x1b8]
   45f30:      	cmp	w8, w20
   45f34:      	b.ne	0x45f5c <__cfi_check+0x10f5c>
   45f38:      	mov	w21, wzr
   45f3c:      	b	0x45ed8 <__cfi_check+0x10ed8>
   45f40:      	mov	w10, #0x278             // =632
   45f44:      	cmp	w20, #0x0
   45f48:      	mov	w21, wzr
   45f4c:      	umaddl	x8, w9, w10, x8
   45f50:      	cset	w9, ne
   45f54:      	str	w9, [x8, #0x1b8]
   45f58:      	b	0x45ed8 <__cfi_check+0x10ed8>
   45f5c:      	adrp	x9, 0x26000
   45f60:      	add	x9, x9, #0x35d
   45f64:      	cmp	w8, #0x0
   45f68:      	adrp	x8, 0xa000
   45f6c:      	add	x8, x8, #0x70e
   45f70:      	adrp	x1, 0x10000
   45f74:      	add	x1, x1, #0x7bf
   45f78:      	csel	x6, x8, x9, eq
   45f7c:      	adrp	x3, 0x2c000
   45f80:      	add	x3, x3, #0xcc6

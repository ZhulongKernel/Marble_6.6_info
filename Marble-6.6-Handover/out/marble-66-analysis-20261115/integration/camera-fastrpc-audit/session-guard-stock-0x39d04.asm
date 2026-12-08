
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/stock-libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002c000 <__cfi_check>:
   39c64:      	add	x3, x3, #0xc48
   39c68:      	mov	w0, #0x10               // =16
   39c6c:      	mov	w2, #0x8af              // =2223
   39c70:      	bl	0x2cad4 <__cfi_check+0xad4>
   39c74:      	adrp	x22, 0x62000
   39c78:      	ldr	x8, [x22, #0xad8]
   39c7c:      	cbz	x8, 0x39cdc <__cfi_check+0xdcdc>
   39c80:      	adrp	x21, 0x1c000
   39c84:      	add	x21, x21, #0xc94
   39c88:      	adrp	x3, 0x21000
   39c8c:      	add	x3, x3, #0xc87
   39c90:      	mov	w0, #0x10               // =16
   39c94:      	mov	w2, #0x8af              // =2223
   39c98:      	mov	x1, x21
   39c9c:      	bl	0x2cad4 <__cfi_check+0xad4>
   39ca0:      	adrp	x3, 0x27000
   39ca4:      	add	x3, x3, #0xd50
   39ca8:      	mov	w0, #0x10               // =16
   39cac:      	mov	w2, #0x8b0              // =2224
   39cb0:      	mov	x1, x21
   39cb4:      	bl	0x2cad4 <__cfi_check+0xad4>
   39cb8:      	adrp	x1, 0x1c000
   39cbc:      	add	x1, x1, #0xc94
   39cc0:      	cmp	w19, #0x8
   39cc4:      	b.lo	0x39d44 <__cfi_check+0xdd44>
   39cc8:      	adrp	x3, 0x1d000
   39ccc:      	add	x3, x3, #0x3e5
   39cd0:      	mov	w0, #0x13               // =19
   39cd4:      	mov	w2, #0x8b0              // =2224
   39cd8:      	b	0x39cf4 <__cfi_check+0xdcf4>
   39cdc:      	adrp	x1, 0x1c000
   39ce0:      	adrp	x3, 0x15000
   39ce4:      	add	x1, x1, #0xc94
   39ce8:      	add	x3, x3, #0x86a
   39cec:      	mov	w0, #0x13               // =19
   39cf0:      	mov	w2, #0x8af              // =2223
   39cf4:      	mov	w4, #0xe                // =14
   39cf8:      	bl	0x2cad4 <__cfi_check+0xad4>
   39cfc:      	adrp	x1, 0x1c000
   39d00:      	adrp	x3, 0x23000
   39d04:      	adrp	x5, 0x5000
   39d08:      	add	x1, x1, #0xc94
   39d0c:      	add	x3, x3, #0x3bc
   39d10:      	add	x5, x5, #0xc0
   39d14:      	mov	w0, #0x3                // =3
   39d18:      	mov	w2, #0x8bf              // =2239
   39d1c:      	mov	w4, #0xe                // =14
   39d20:      	mov	w6, w19
   39d24:      	mov	w21, #0xe               // =14
   39d28:      	bl	0x2cde0 <__cfi_check+0xde0>
   39d2c:      	mov	w0, w21
   39d30:      	ldp	x20, x19, [sp, #0x20]
   39d34:      	ldp	x22, x21, [sp, #0x10]
   39d38:      	ldp	x29, x30, [sp], #0x30
   39d3c:      	autiasp
   39d40:      	ret
   39d44:      	adrp	x3, 0x20000
   39d48:      	add	x3, x3, #0x5c
   39d4c:      	mov	w0, #0x10               // =16
   39d50:      	mov	w2, #0x8b0              // =2224
   39d54:      	bl	0x2cad4 <__cfi_check+0xad4>
   39d58:      	ldr	x8, [x22, #0xad8]
   39d5c:      	mov	w9, #0x218              // =536
   39d60:      	umaddl	x9, w19, w9, x8
   39d64:      	ldr	w9, [x9, #0x84]
   39d68:      	cmn	w9, #0x1
   39d6c:      	mov	w9, w19
   39d70:      	b.eq	0x39d90 <__cfi_check+0xdd90>
   39d74:      	mov	w10, #0x218             // =536
   39d78:      	madd	x8, x9, x10, x8
   39d7c:      	ldr	w8, [x8, #0x180]
   39d80:      	cmp	w8, w20
   39d84:      	b.ne	0x39cfc <__cfi_check+0xdcfc>
   39d88:      	mov	w21, wzr
   39d8c:      	b	0x39d2c <__cfi_check+0xdd2c>
   39d90:      	cmp	w20, #0x0
   39d94:      	mov	w10, #0x218             // =536
   39d98:      	mov	w21, wzr
   39d9c:      	cset	w11, ne
   39da0:      	madd	x8, x9, x10, x8
   39da4:      	str	w11, [x8, #0x180]
   39da8:      	b	0x39d2c <__cfi_check+0xdd2c>
   39dac:      	paciasp
   39db0:      	sub	sp, sp, #0x180
   39db4:      	stp	x29, x30, [sp, #0x120]
   39db8:      	stp	x28, x27, [sp, #0x130]
   39dbc:      	stp	x26, x25, [sp, #0x140]
   39dc0:      	stp	x24, x23, [sp, #0x150]
   39dc4:      	stp	x22, x21, [sp, #0x160]
   39dc8:      	stp	x20, x19, [sp, #0x170]

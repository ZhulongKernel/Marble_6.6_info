
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/prepared-rpc/libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000035000 <__cfi_check>:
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
   45f84:      	adrp	x5, 0xc000
   45f88:      	add	x5, x5, #0xd06
   45f8c:      	mov	w0, #0x3                // =3
   45f90:      	mov	w2, #0xae0              // =2784
   45f94:      	mov	w4, #0x5                // =5
   45f98:      	mov	w7, w19
   45f9c:      	str	w20, [sp]
   45fa0:      	mov	w21, #0x5               // =5
   45fa4:      	bl	0x720a0 <HAP_debug_v2@plt>
   45fa8:      	b	0x45eac <__cfi_check+0x10eac>
   45fac:      	sub	sp, sp, #0x180
   45fb0:      	stp	x29, x30, [sp, #0x120]
   45fb4:      	stp	x28, x27, [sp, #0x130]
   45fb8:      	stp	x26, x25, [sp, #0x140]
   45fbc:      	stp	x24, x23, [sp, #0x150]
   45fc0:      	stp	x22, x21, [sp, #0x160]
   45fc4:      	stp	x20, x19, [sp, #0x170]
   45fc8:      	add	x29, sp, #0x120
   45fcc:      	mrs	x24, TPIDR_EL0
   45fd0:      	movi	v0.2d, #0000000000000000
   45fd4:      	adrp	x25, 0x78000
   45fd8:      	ldr	x8, [x24, #0x28]
   45fdc:      	mov	w21, #0x278             // =632
   45fe0:      	mov	w19, w0
   45fe4:      	adrp	x20, 0x10000
   45fe8:      	add	x20, x20, #0x7bf
   45fec:      	adrp	x3, 0x7000
   45ff0:      	add	x3, x3, #0xd66
   45ff4:      	stur	x8, [x29, #-0x10]
   45ff8:      	adrp	x4, 0x1b000
   45ffc:      	add	x4, x4, #0x99c
   46000:      	ldr	x8, [x25, #0x120]
   46004:      	stur	q0, [sp, #0xff]
   46008:      	nop
   4600c:      	smaddl	x8, w0, w21, x8
   46010:      	stp	q0, q0, [sp, #0x20]
   46014:      	mov	w0, #0x2                // =2
   46018:      	stp	q0, q0, [sp, #0x40]
   4601c:      	mov	x1, x20
   46020:      	mov	w2, #0xa51              // =2641
   46024:      	stp	q0, q0, [sp, #0x60]
   46028:      	mov	w5, w19
   4602c:      	stp	q0, q0, [sp, #0x80]
   46030:      	stp	q0, q0, [sp, #0xa0]
   46034:      	stp	q0, q0, [sp, #0xc0]
   46038:      	stp	q0, q0, [sp, #0xe0]
   4603c:      	str	q0, [sp, #0x10]
   46040:      	str	wzr, [sp, #0x8]

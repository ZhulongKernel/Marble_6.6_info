
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/prepared-rpc/libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000035000 <__cfi_check>:
   44ea8:      	mov	x1, x21
   44eac:      	mov	w2, #0xb80              // =2944
   44eb0:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44eb4:      	adrp	x3, 0x2a000
   44eb8:      	add	x3, x3, #0xe7
   44ebc:      	mov	w0, #0x10               // =16
   44ec0:      	mov	x1, x21
   44ec4:      	mov	w2, #0xb81              // =2945
   44ec8:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44ecc:      	ldr	w0, [x20]
   44ed0:      	mov	w1, w22
   44ed4:      	mov	w2, #-0x1               // =-1
   44ed8:      	bl	0x45b30 <__cfi_check+0x10b30>
   44edc:      	cbz	w0, 0x4539c <__cfi_check+0x1039c>
   44ee0:      	mov	w21, w0
   44ee4:      	adrp	x1, 0x10000
   44ee8:      	add	x1, x1, #0x7bf
   44eec:      	adrp	x3, 0x24000
   44ef0:      	add	x3, x3, #0x410
   44ef4:      	mov	w0, #0x13               // =19
   44ef8:      	mov	w2, #0xb81              // =2945
   44efc:      	b	0x43764 <__cfi_check+0xe764>
   44f00:      	adrp	x3, 0x1d000
   44f04:      	add	x3, x3, #0x29
   44f08:      	mov	w0, #0x10               // =16
   44f0c:      	mov	x1, x21
   44f10:      	mov	w2, #0xb64              // =2916
   44f14:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44f18:      	adrp	x3, 0x2a000
   44f1c:      	add	x3, x3, #0x8c
   44f20:      	mov	w0, #0x10               // =16
   44f24:      	mov	x1, x21
   44f28:      	mov	w2, #0xb65              // =2917
   44f2c:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44f30:      	ldp	w0, w1, [x20]
   44f34:      	bl	0x45de8 <__cfi_check+0x10de8>
   44f38:      	cbz	w0, 0x453f0 <__cfi_check+0x103f0>
   44f3c:      	mov	w21, w0
   44f40:      	adrp	x1, 0x10000
   44f44:      	add	x1, x1, #0x7bf
   44f48:      	adrp	x3, 0x14000
   44f4c:      	add	x3, x3, #0xd89
   44f50:      	mov	w0, #0x13               // =19
   44f54:      	mov	w2, #0xb65              // =2917
   44f58:      	b	0x43764 <__cfi_check+0xe764>
   44f5c:      	adrp	x1, 0x10000
   44f60:      	add	x1, x1, #0x7bf
   44f64:      	adrp	x3, 0x4000
   44f68:      	add	x3, x3, #0x5d
   44f6c:      	adrp	x4, 0x2c000
   44f70:      	add	x4, x4, #0xa14
   44f74:      	mov	w0, #0x3                // =3
   44f78:      	mov	w2, #0xbff              // =3071
   44f7c:      	b	0x45534 <__cfi_check+0x10534>
   44f80:      	adrp	x8, 0x74000
   44f84:      	adrp	x2, 0x1b000
   44f88:      	add	x2, x2, #0x930
   44f8c:      	ldr	x8, [x8, #0x488]
   44f90:      	mov	w0, #0x6                // =6
   44f94:      	mov	w3, #0x200              // =512
   44f98:      	mov	w21, #0x200             // =512
   44f9c:      	ldr	x1, [x8]
   44fa0:      	bl	0x72220 <__android_log_print@plt>
   44fa4:      	bl	0x72140 <__errno@plt>
   44fa8:      	ldr	w0, [x0]
   44fac:      	bl	0x72150 <strerror@plt>
   44fb0:      	adrp	x22, 0x10000
   44fb4:      	add	x22, x22, #0x7bf
   44fb8:      	mov	x7, x0
   44fbc:      	adrp	x3, 0xe000
   44fc0:      	add	x3, x3, #0x2ba
   44fc4:      	adrp	x5, 0x5000
   44fc8:      	add	x5, x5, #0x618
   44fcc:      	mov	w0, #0x3                // =3
   44fd0:      	mov	x1, x22
   44fd4:      	mov	w2, #0x9a3              // =2467
   44fd8:      	mov	w4, w21
   44fdc:      	mov	w6, w20
   44fe0:      	bl	0x720a0 <HAP_debug_v2@plt>
   44fe4:      	adrp	x3, 0x17000
   44fe8:      	add	x3, x3, #0xb4b
   44fec:      	mov	w0, #0x13               // =19
   44ff0:      	mov	x1, x22
   44ff4:      	mov	w2, #0xb92              // =2962
   44ff8:      	b	0x43764 <__cfi_check+0xe764>
   44ffc:      	mov	w8, #-0x1               // =-1
   45000:      	mov	w21, #0xe               // =14
   45004:      	str	w8, [x20, #0x4]
   45008:      	b	0x447dc <__cfi_check+0xf7dc>
   4500c:      	adrp	x1, 0x10000

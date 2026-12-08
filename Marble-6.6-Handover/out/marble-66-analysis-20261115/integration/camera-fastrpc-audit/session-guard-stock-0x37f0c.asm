
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/stock-libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002c000 <__cfi_check>:
   37e6c:      	add	x3, x3, #0x44b
   37e70:      	mov	w0, #0x10               // =16
   37e74:      	mov	w2, #0x923              // =2339
   37e78:      	mov	x1, x21
   37e7c:      	bl	0x2cad4 <__cfi_check+0xad4>
   37e80:      	adrp	x3, 0xf000
   37e84:      	add	x3, x3, #0xd33
   37e88:      	mov	w0, #0x10               // =16
   37e8c:      	mov	w2, #0x924              // =2340
   37e90:      	mov	x1, x21
   37e94:      	bl	0x2cad4 <__cfi_check+0xad4>
   37e98:      	adrp	x1, 0x1c000
   37e9c:      	add	x1, x1, #0xc94
   37ea0:      	cbz	x20, 0x3852c <__cfi_check+0xc52c>
   37ea4:      	adrp	x3, 0x1a000
   37ea8:      	add	x3, x3, #0xd22
   37eac:      	mov	w0, #0x10               // =16
   37eb0:      	mov	w2, #0x924              // =2340
   37eb4:      	bl	0x2cad4 <__cfi_check+0xad4>
   37eb8:      	ldr	w8, [x20]
   37ebc:      	adrp	x1, 0x1c000
   37ec0:      	add	x1, x1, #0xc94
   37ec4:      	cmn	w8, #0x1
   37ec8:      	b.eq	0x38ad0 <__cfi_check+0xcad0>
   37ecc:      	adrp	x3, 0x11000
   37ed0:      	add	x3, x3, #0xb83
   37ed4:      	mov	w0, #0x10               // =16
   37ed8:      	mov	w2, #0x926              // =2342
   37edc:      	bl	0x2cad4 <__cfi_check+0xad4>
   37ee0:      	ldr	w8, [x20]
   37ee4:      	cmp	w8, #0x8
   37ee8:      	b.hs	0x39474 <__cfi_check+0xd474>
   37eec:      	adrp	x21, 0x1c000
   37ef0:      	add	x21, x21, #0xc94
   37ef4:      	adrp	x3, 0x27000
   37ef8:      	add	x3, x3, #0x301
   37efc:      	mov	w0, #0x10               // =16
   37f00:      	mov	w2, #0x926              // =2342
   37f04:      	mov	x1, x21
   37f08:      	bl	0x2cad4 <__cfi_check+0xad4>
   37f0c:      	adrp	x3, 0x1f000
   37f10:      	add	x3, x3, #0x317
   37f14:      	mov	w0, #0x10               // =16
   37f18:      	mov	w2, #0x927              // =2343
   37f1c:      	mov	x1, x21
   37f20:      	bl	0x2cad4 <__cfi_check+0xad4>
   37f24:      	ldp	w0, w1, [x20]
   37f28:      	bl	0x39c3c <__cfi_check+0xdc3c>
   37f2c:      	cbz	w0, 0x3972c <__cfi_check+0xd72c>
   37f30:      	adrp	x1, 0x1c000
   37f34:      	adrp	x3, 0x18000
   37f38:      	mov	w21, w0
   37f3c:      	add	x1, x1, #0xc94
   37f40:      	add	x3, x3, #0xdf1
   37f44:      	mov	w0, #0x13               // =19
   37f48:      	mov	w2, #0x927              // =2343
   37f4c:      	b	0x37bf8 <__cfi_check+0xbbf8>
   37f50:      	bti	j
   37f54:      	adrp	x1, 0x1c000
   37f58:      	adrp	x3, 0x1f000
   37f5c:      	add	x1, x1, #0xc94
   37f60:      	add	x3, x3, #0x372
   37f64:      	mov	w0, #0x10               // =16
   37f68:      	mov	w2, #0x951              // =2385
   37f6c:      	bl	0x2cad4 <__cfi_check+0xad4>
   37f70:      	cmp	w22, #0x4
   37f74:      	b.ne	0x38420 <__cfi_check+0xc420>
   37f78:      	adrp	x21, 0x1c000
   37f7c:      	add	x21, x21, #0xc94
   37f80:      	adrp	x3, 0xe000
   37f84:      	add	x3, x3, #0x911
   37f88:      	mov	w0, #0x10               // =16
   37f8c:      	mov	w2, #0x951              // =2385
   37f90:      	mov	x1, x21
   37f94:      	bl	0x2cad4 <__cfi_check+0xad4>
   37f98:      	adrp	x3, 0x9000
   37f9c:      	add	x3, x3, #0xbf8
   37fa0:      	mov	w0, #0x10               // =16
   37fa4:      	mov	w2, #0x952              // =2386
   37fa8:      	mov	x1, x21
   37fac:      	bl	0x2cad4 <__cfi_check+0xad4>
   37fb0:      	cbz	x20, 0x38540 <__cfi_check+0xc540>
   37fb4:      	adrp	x21, 0x1c000
   37fb8:      	add	x21, x21, #0xc94
   37fbc:      	adrp	x3, 0x6000
   37fc0:      	add	x3, x3, #0x71
   37fc4:      	mov	w0, #0x10               // =16
   37fc8:      	mov	w2, #0x952              // =2386
   37fcc:      	mov	x1, x21
   37fd0:      	bl	0x2cad4 <__cfi_check+0xad4>

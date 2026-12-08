
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/stock-libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002c000 <__cfi_check>:
   38c70:      	cbnz	w0, 0x38d0c <__cfi_check+0xcd0c>
   38c74:      	adrp	x21, 0x1c000
   38c78:      	add	x21, x21, #0xc94
   38c7c:      	adrp	x3, 0x18000
   38c80:      	add	x3, x3, #0xe48
   38c84:      	mov	w0, #0x10               // =16
   38c88:      	mov	w2, #0x92a              // =2346
   38c8c:      	mov	x1, x21
   38c90:      	bl	0x2cad4 <__cfi_check+0xad4>
   38c94:      	adrp	x3, 0x22000
   38c98:      	add	x3, x3, #0xf3e
   38c9c:      	mov	w0, #0x10               // =16
   38ca0:      	mov	w2, #0x92a              // =2346
   38ca4:      	mov	x1, x21
   38ca8:      	bl	0x2cad4 <__cfi_check+0xad4>
   38cac:      	ldr	w1, [x20, #0x4]
   38cb0:      	mov	w0, #0x6                // =6
   38cb4:      	bl	0x39c3c <__cfi_check+0xdc3c>
   38cb8:      	mov	w21, w0
   38cbc:      	cbnz	w0, 0x38d0c <__cfi_check+0xcd0c>
   38cc0:      	adrp	x21, 0x1c000
   38cc4:      	add	x21, x21, #0xc94
   38cc8:      	adrp	x3, 0x18000
   38ccc:      	add	x3, x3, #0xe48
   38cd0:      	mov	w0, #0x10               // =16
   38cd4:      	mov	w2, #0x92a              // =2346
   38cd8:      	mov	x1, x21
   38cdc:      	bl	0x2cad4 <__cfi_check+0xad4>
   38ce0:      	adrp	x3, 0x22000
   38ce4:      	add	x3, x3, #0xf3e
   38ce8:      	mov	w0, #0x10               // =16
   38cec:      	mov	w2, #0x92a              // =2346
   38cf0:      	mov	x1, x21
   38cf4:      	bl	0x2cad4 <__cfi_check+0xad4>
   38cf8:      	ldr	w1, [x20, #0x4]
   38cfc:      	mov	w0, #0x7                // =7
   38d00:      	bl	0x39c3c <__cfi_check+0xdc3c>
   38d04:      	mov	w21, w0
   38d08:      	cbz	w0, 0x39918 <__cfi_check+0xd918>
   38d0c:      	adrp	x1, 0x1c000
   38d10:      	adrp	x3, 0x1e000
   38d14:      	add	x1, x1, #0xc94
   38d18:      	add	x3, x3, #0x122
   38d1c:      	mov	w0, #0x13               // =19
   38d20:      	mov	w2, #0x92a              // =2346
   38d24:      	b	0x37bf8 <__cfi_check+0xbbf8>
   38d28:      	adrp	x3, 0x18000
   38d2c:      	add	x3, x3, #0xe9a
   38d30:      	mov	w0, #0x10               // =16
   38d34:      	mov	w2, #0x946              // =2374
   38d38:      	bl	0x2cad4 <__cfi_check+0xad4>
   38d3c:      	mov	w2, #-0x1               // =-1
   38d40:      	mov	w0, wzr
   38d44:      	mov	w1, w22
   38d48:      	bl	0x39994 <__cfi_check+0xd994>
   38d4c:      	mov	w21, w0
   38d50:      	cbnz	w0, 0x38f84 <__cfi_check+0xcf84>
   38d54:      	adrp	x21, 0x1c000
   38d58:      	add	x21, x21, #0xc94
   38d5c:      	adrp	x3, 0x16000
   38d60:      	add	x3, x3, #0xa0a
   38d64:      	mov	w0, #0x10               // =16
   38d68:      	mov	w2, #0x946              // =2374
   38d6c:      	mov	x1, x21
   38d70:      	bl	0x2cad4 <__cfi_check+0xad4>
   38d74:      	adrp	x3, 0x18000
   38d78:      	add	x3, x3, #0xe9a
   38d7c:      	mov	w0, #0x10               // =16
   38d80:      	mov	w2, #0x946              // =2374
   38d84:      	mov	x1, x21
   38d88:      	bl	0x2cad4 <__cfi_check+0xad4>
   38d8c:      	mov	w0, #0x1                // =1
   38d90:      	mov	w2, #-0x1               // =-1
   38d94:      	mov	w1, w22
   38d98:      	bl	0x39994 <__cfi_check+0xd994>
   38d9c:      	mov	w21, w0
   38da0:      	cbnz	w0, 0x38f84 <__cfi_check+0xcf84>
   38da4:      	adrp	x21, 0x1c000
   38da8:      	add	x21, x21, #0xc94
   38dac:      	adrp	x3, 0x16000
   38db0:      	add	x3, x3, #0xa0a
   38db4:      	mov	w0, #0x10               // =16
   38db8:      	mov	w2, #0x946              // =2374
   38dbc:      	mov	x1, x21
   38dc0:      	bl	0x2cad4 <__cfi_check+0xad4>
   38dc4:      	adrp	x3, 0x18000
   38dc8:      	add	x3, x3, #0xe9a
   38dcc:      	mov	w0, #0x10               // =16
   38dd0:      	mov	w2, #0x946              // =2374
   38dd4:      	mov	x1, x21

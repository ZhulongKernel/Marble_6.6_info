.global _start
.text
_start:
  adrp x19, object
  add x19, x19, :lo12:object
  str xzr, [x19, #0xa8]
  str xzr, [x19, #0xb0]
  bl entry
  cbnz x0, fail
  adrp x11, data
  add x11, x11, :lo12:data
  str x11, [x19, #0xa8]
  str x11, [x19, #0xb0]
  bl entry
  cbnz x0, fail
  mov w10, #0x1234
  str w10, [x11]
  add x12, x11, #96
  str x12, [x19, #0xb0]
  mov x10, #0x345
  str x10, [x19, #0x290]
  bl entry
  cmp x0, #1
  b.ne fail
  mov x0, #0
  mov x8, #93
  svc #0
fail:
  mov x0, #1
  mov x8, #93
  svc #0
.org 0xad184
entry:
  .word 0xf9405a68
  .incbin "original-negative.so", 0xad188, 4
  .word 0xb85a0101
  mov x10, #0x345
  cmp x0, x10
  b.ne fail
  mov w10, #0x1234
  cmp w1, w10
  b.ne fail
  mov x0, #1
  ret
.org 0xad224
  mov x0, #0
  ret
.org 0xc4f00
  .incbin "original-negative.so", 0xc4f00, 20
.bss
.balign 16
object: .space 0x300
data: .space 96

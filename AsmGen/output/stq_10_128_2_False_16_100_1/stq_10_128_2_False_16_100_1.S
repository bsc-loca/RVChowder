.text
.global stq_10_128_2_False_16_100_1__10
.global stq_10_128_2_False_16_100_1__12
.global stq_10_128_2_False_16_100_1__14
.global stq_10_128_2_False_16_100_1__16
.global stq_10_128_2_False_16_100_1__18
.global stq_10_128_2_False_16_100_1__20
.global stq_10_128_2_False_16_100_1__22
.global stq_10_128_2_False_16_100_1__24
.global stq_10_128_2_False_16_100_1__26
.global stq_10_128_2_False_16_100_1__28
.global stq_10_128_2_False_16_100_1__30
.global stq_10_128_2_False_16_100_1__32
.global stq_10_128_2_False_16_100_1__34
.global stq_10_128_2_False_16_100_1__36
.global stq_10_128_2_False_16_100_1__38
.global stq_10_128_2_False_16_100_1__40
.global stq_10_128_2_False_16_100_1__42
.global stq_10_128_2_False_16_100_1__44
.global stq_10_128_2_False_16_100_1__46
.global stq_10_128_2_False_16_100_1__48
.global stq_10_128_2_False_16_100_1__50
.global stq_10_128_2_False_16_100_1__52
.global stq_10_128_2_False_16_100_1__54
.global stq_10_128_2_False_16_100_1__56
.global stq_10_128_2_False_16_100_1__58
.global stq_10_128_2_False_16_100_1__60
.global stq_10_128_2_False_16_100_1__62
.global stq_10_128_2_False_16_100_1__64
.global stq_10_128_2_False_16_100_1__66
.global stq_10_128_2_False_16_100_1__68
.global stq_10_128_2_False_16_100_1__70
.global stq_10_128_2_False_16_100_1__72
.global stq_10_128_2_False_16_100_1__74
.global stq_10_128_2_False_16_100_1__76
.global stq_10_128_2_False_16_100_1__78
.global stq_10_128_2_False_16_100_1__80
.global stq_10_128_2_False_16_100_1__82
.global stq_10_128_2_False_16_100_1__84
.global stq_10_128_2_False_16_100_1__86
.global stq_10_128_2_False_16_100_1__88
.global stq_10_128_2_False_16_100_1__90
.global stq_10_128_2_False_16_100_1__92
.global stq_10_128_2_False_16_100_1__94
.global stq_10_128_2_False_16_100_1__96
.global stq_10_128_2_False_16_100_1__98
.global stq_10_128_2_False_16_100_1__100
.global stq_10_128_2_False_16_100_1__102
.global stq_10_128_2_False_16_100_1__104
.global stq_10_128_2_False_16_100_1__106
.global stq_10_128_2_False_16_100_1__108
.global stq_10_128_2_False_16_100_1__110
.global stq_10_128_2_False_16_100_1__112
.global stq_10_128_2_False_16_100_1__114
.global stq_10_128_2_False_16_100_1__116
.global stq_10_128_2_False_16_100_1__118
.global stq_10_128_2_False_16_100_1__120
.global stq_10_128_2_False_16_100_1__122
.global stq_10_128_2_False_16_100_1__124
.global stq_10_128_2_False_16_100_1__126
.global stq_10_128_2_False_16_100_1__128

stq_10_128_2_False_16_100_1__10:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__10start
  mv  x6, x12

stq_10_128_2_False_16_100_1__10start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__10start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__12:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__12start
  mv  x6, x12

stq_10_128_2_False_16_100_1__12start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__12start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__14:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__14start
  mv  x6, x12

stq_10_128_2_False_16_100_1__14start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__14start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__16:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__16start
  mv  x6, x12

stq_10_128_2_False_16_100_1__16start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__16start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__18:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__18start
  mv  x6, x12

stq_10_128_2_False_16_100_1__18start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__18start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__20:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__20start
  mv  x6, x12

stq_10_128_2_False_16_100_1__20start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__20start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__22:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__22start
  mv  x6, x12

stq_10_128_2_False_16_100_1__22start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__22start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__24:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__24start
  mv  x6, x12

stq_10_128_2_False_16_100_1__24start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__24start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__26:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__26start
  mv  x6, x12

stq_10_128_2_False_16_100_1__26start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__26start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__28:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__28start
  mv  x6, x12

stq_10_128_2_False_16_100_1__28start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__28start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__30:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__30start
  mv  x6, x12

stq_10_128_2_False_16_100_1__30start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__30start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__32:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__32start
  mv  x6, x12

stq_10_128_2_False_16_100_1__32start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__32start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__34:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__34start
  mv  x6, x12

stq_10_128_2_False_16_100_1__34start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__34start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__36:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__36start
  mv  x6, x12

stq_10_128_2_False_16_100_1__36start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__36start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__38:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__38start
  mv  x6, x12

stq_10_128_2_False_16_100_1__38start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__38start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__40:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__40start
  mv  x6, x12

stq_10_128_2_False_16_100_1__40start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__40start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__42:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__42start
  mv  x6, x12

stq_10_128_2_False_16_100_1__42start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__42start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__44:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__44start
  mv  x6, x12

stq_10_128_2_False_16_100_1__44start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__44start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__46:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__46start
  mv  x6, x12

stq_10_128_2_False_16_100_1__46start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__46start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__48:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__48start
  mv  x6, x12

stq_10_128_2_False_16_100_1__48start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__48start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__50:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__50start
  mv  x6, x12

stq_10_128_2_False_16_100_1__50start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__50start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__52:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__52start
  mv  x6, x12

stq_10_128_2_False_16_100_1__52start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__52start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__54:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__54start
  mv  x6, x12

stq_10_128_2_False_16_100_1__54start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__54start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__56:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__56start
  mv  x6, x12

stq_10_128_2_False_16_100_1__56start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__56start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__58:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__58start
  mv  x6, x12

stq_10_128_2_False_16_100_1__58start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__58start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__60:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__60start
  mv  x6, x12

stq_10_128_2_False_16_100_1__60start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__60start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__62:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__62start
  mv  x6, x12

stq_10_128_2_False_16_100_1__62start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__62start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__64:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__64start
  mv  x6, x12

stq_10_128_2_False_16_100_1__64start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__64start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__66:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__66start
  mv  x6, x12

stq_10_128_2_False_16_100_1__66start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__66start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__68:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__68start
  mv  x6, x12

stq_10_128_2_False_16_100_1__68start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__68start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__70:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__70start
  mv  x6, x12

stq_10_128_2_False_16_100_1__70start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__70start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__72:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__72start
  mv  x6, x12

stq_10_128_2_False_16_100_1__72start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__72start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__74:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__74start
  mv  x6, x12

stq_10_128_2_False_16_100_1__74start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__74start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__76:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__76start
  mv  x6, x12

stq_10_128_2_False_16_100_1__76start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__76start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__78:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__78start
  mv  x6, x12

stq_10_128_2_False_16_100_1__78start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__78start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__80:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__80start
  mv  x6, x12

stq_10_128_2_False_16_100_1__80start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__80start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__82:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__82start
  mv  x6, x12

stq_10_128_2_False_16_100_1__82start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__82start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__84:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__84start
  mv  x6, x12

stq_10_128_2_False_16_100_1__84start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__84start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__86:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__86start
  mv  x6, x12

stq_10_128_2_False_16_100_1__86start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__86start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__88:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__88start
  mv  x6, x12

stq_10_128_2_False_16_100_1__88start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__88start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__90:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__90start
  mv  x6, x12

stq_10_128_2_False_16_100_1__90start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__90start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__92:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__92start
  mv  x6, x12

stq_10_128_2_False_16_100_1__92start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__92start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__94:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__94start
  mv  x6, x12

stq_10_128_2_False_16_100_1__94start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__94start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__96:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__96start
  mv  x6, x12

stq_10_128_2_False_16_100_1__96start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__96start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__98:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__98start
  mv  x6, x12

stq_10_128_2_False_16_100_1__98start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__98start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__100:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__100start
  mv  x6, x12

stq_10_128_2_False_16_100_1__100start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__100start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__102:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__102start
  mv  x6, x12

stq_10_128_2_False_16_100_1__102start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__102start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__104:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__104start
  mv  x6, x12

stq_10_128_2_False_16_100_1__104start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__104start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__106:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__106start
  mv  x6, x12

stq_10_128_2_False_16_100_1__106start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__106start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__108:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__108start
  mv  x6, x12

stq_10_128_2_False_16_100_1__108start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__108start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__110:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__110start
  mv  x6, x12

stq_10_128_2_False_16_100_1__110start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__110start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__112:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__112start
  mv  x6, x12

stq_10_128_2_False_16_100_1__112start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__112start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__114:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__114start
  mv  x6, x12

stq_10_128_2_False_16_100_1__114start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__114start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__116:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__116start
  mv  x6, x12

stq_10_128_2_False_16_100_1__116start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__116start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__118:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__118start
  mv  x6, x12

stq_10_128_2_False_16_100_1__118start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__118start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__120:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__120start
  mv  x6, x12

stq_10_128_2_False_16_100_1__120start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__120start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__122:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__122start
  mv  x6, x12

stq_10_128_2_False_16_100_1__122start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__122start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__124:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__124start
  mv  x6, x12

stq_10_128_2_False_16_100_1__124start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__124start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__126:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__126start
  mv  x6, x12

stq_10_128_2_False_16_100_1__126start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__126start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

stq_10_128_2_False_16_100_1__128:
  addi sp, sp, -88
  sd x18, 0(sp)
  sd x19, 8(sp)
  sd x20, 16(sp)
  sd x21, 24(sp)
  sd x22, 32(sp)
  sd x23, 40(sp)
  sd x24, 48(sp)
  sd x25, 56(sp)
  sd x26, 64(sp)
  sd x27, 72(sp)
  addi x28, x28, 1
  addi x29, x29, 1
  addi x30, x30, 1
  addi x31, x31, 1
  addi x18, x18, 2
  addi x19, x19, 3
  addi x20, x20, 4
  addi x22, x21, 5
  ld x5, (x11)
  lui t2, 2               # t2 = 2 << 12 = 8192
  add t2, x11, t2         # t2 = x11 + 8192
  ld x6, 0(t2)            # load from (x11 + 8192)
  fence                   # Finish any memory operation
  csrw mcountinhibit, x0  # Activate hpm's
  # Check if x6 is zero (if the x11 + 8192 is outside of the chasing pointer)
  bnez x6, stq_10_128_2_False_16_100_1__128start
  mv  x6, x12

stq_10_128_2_False_16_100_1__128start:
  ld x5, (x5)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  sd x28, 0(x13)
  sd x28, 16(x13)
  sd x28, 32(x13)
  sd x28, 48(x13)
  sd x28, 64(x13)
  sd x28, 80(x13)
  sd x28, 96(x13)
  sd x28, 112(x13)
  sd x28, 128(x13)
  sd x28, 144(x13)
  sd x28, 160(x13)
  sd x28, 176(x13)
  sd x28, 192(x13)
  sd x28, 208(x13)
  sd x28, 224(x13)
  sd x28, 240(x13)
  sd x28, 256(x13)
  sd x28, 272(x13)
  sd x28, 288(x13)
  sd x28, 304(x13)
  sd x28, 320(x13)
  sd x28, 336(x13)
  sd x28, 352(x13)
  sd x28, 368(x13)
  sd x28, 384(x13)
  sd x28, 400(x13)
  sd x28, 416(x13)
  sd x28, 432(x13)
  sd x28, 448(x13)
  sd x28, 464(x13)
  sd x28, 480(x13)
  sd x28, 496(x13)
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, stq_10_128_2_False_16_100_1__128start
  li t0, -1              # Inhibit hpm
  csrw mcountinhibit, t0 #
  addi x10, x6, 0     # set in x10 current position of the chasing ptr, return value
  ld x18, 0(sp)
  ld x19, 8(sp)
  ld x20, 16(sp)
  ld x21, 24(sp)
  ld x22, 32(sp)
  ld x23, 40(sp)
  ld x24, 48(sp)
  ld x25, 56(sp)
  ld x26, 64(sp)
  ld x27, 72(sp)
  addi sp, sp, 88
 ret

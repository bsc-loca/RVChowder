.text
.global rob_250_270_2_False_100_1__250
.global rob_250_270_2_False_100_1__252
.global rob_250_270_2_False_100_1__254
.global rob_250_270_2_False_100_1__256
.global rob_250_270_2_False_100_1__258
.global rob_250_270_2_False_100_1__260
.global rob_250_270_2_False_100_1__262
.global rob_250_270_2_False_100_1__264
.global rob_250_270_2_False_100_1__266
.global rob_250_270_2_False_100_1__268
.global rob_250_270_2_False_100_1__270

rob_250_270_2_False_100_1__250:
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
  bnez x6, rob_250_270_2_False_100_1__250start
  mv  x6, x12

rob_250_270_2_False_100_1__250start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__250start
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

rob_250_270_2_False_100_1__252:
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
  bnez x6, rob_250_270_2_False_100_1__252start
  mv  x6, x12

rob_250_270_2_False_100_1__252start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__252start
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

rob_250_270_2_False_100_1__254:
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
  bnez x6, rob_250_270_2_False_100_1__254start
  mv  x6, x12

rob_250_270_2_False_100_1__254start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__254start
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

rob_250_270_2_False_100_1__256:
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
  bnez x6, rob_250_270_2_False_100_1__256start
  mv  x6, x12

rob_250_270_2_False_100_1__256start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__256start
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

rob_250_270_2_False_100_1__258:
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
  bnez x6, rob_250_270_2_False_100_1__258start
  mv  x6, x12

rob_250_270_2_False_100_1__258start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__258start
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

rob_250_270_2_False_100_1__260:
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
  bnez x6, rob_250_270_2_False_100_1__260start
  mv  x6, x12

rob_250_270_2_False_100_1__260start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__260start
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

rob_250_270_2_False_100_1__262:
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
  bnez x6, rob_250_270_2_False_100_1__262start
  mv  x6, x12

rob_250_270_2_False_100_1__262start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__262start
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

rob_250_270_2_False_100_1__264:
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
  bnez x6, rob_250_270_2_False_100_1__264start
  mv  x6, x12

rob_250_270_2_False_100_1__264start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__264start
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

rob_250_270_2_False_100_1__266:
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
  bnez x6, rob_250_270_2_False_100_1__266start
  mv  x6, x12

rob_250_270_2_False_100_1__266start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__266start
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

rob_250_270_2_False_100_1__268:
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
  bnez x6, rob_250_270_2_False_100_1__268start
  mv  x6, x12

rob_250_270_2_False_100_1__268start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__268start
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

rob_250_270_2_False_100_1__270:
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
  bnez x6, rob_250_270_2_False_100_1__270start
  mv  x6, x12

rob_250_270_2_False_100_1__270start:
  ld x5, (x5)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, rob_250_270_2_False_100_1__270start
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

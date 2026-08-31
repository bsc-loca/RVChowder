.text
.global fprf_120_140_2_False_100_1__120
.global fprf_120_140_2_False_100_1__122
.global fprf_120_140_2_False_100_1__124
.global fprf_120_140_2_False_100_1__126
.global fprf_120_140_2_False_100_1__128
.global fprf_120_140_2_False_100_1__130
.global fprf_120_140_2_False_100_1__132
.global fprf_120_140_2_False_100_1__134
.global fprf_120_140_2_False_100_1__136
.global fprf_120_140_2_False_100_1__138
.global fprf_120_140_2_False_100_1__140

fprf_120_140_2_False_100_1__120:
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
  bnez x6, fprf_120_140_2_False_100_1__120start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__120start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__120start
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

fprf_120_140_2_False_100_1__122:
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
  bnez x6, fprf_120_140_2_False_100_1__122start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__122start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__122start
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

fprf_120_140_2_False_100_1__124:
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
  bnez x6, fprf_120_140_2_False_100_1__124start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__124start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__124start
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

fprf_120_140_2_False_100_1__126:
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
  bnez x6, fprf_120_140_2_False_100_1__126start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__126start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__126start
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

fprf_120_140_2_False_100_1__128:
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
  bnez x6, fprf_120_140_2_False_100_1__128start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__128start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__128start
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

fprf_120_140_2_False_100_1__130:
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
  bnez x6, fprf_120_140_2_False_100_1__130start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__130start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__130start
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

fprf_120_140_2_False_100_1__132:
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
  bnez x6, fprf_120_140_2_False_100_1__132start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__132start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__132start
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

fprf_120_140_2_False_100_1__134:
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
  bnez x6, fprf_120_140_2_False_100_1__134start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__134start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__134start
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

fprf_120_140_2_False_100_1__136:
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
  bnez x6, fprf_120_140_2_False_100_1__136start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__136start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__136start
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

fprf_120_140_2_False_100_1__138:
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
  bnez x6, fprf_120_140_2_False_100_1__138start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__138start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__138start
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

fprf_120_140_2_False_100_1__140:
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
  bnez x6, fprf_120_140_2_False_100_1__140start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


fprf_120_140_2_False_100_1__140start:
  ld x5, (x5)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, fprf_120_140_2_False_100_1__140start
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

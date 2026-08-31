.text
.global faddsched_1_60_2_100_1__1
.global faddsched_1_60_2_100_1__3
.global faddsched_1_60_2_100_1__5
.global faddsched_1_60_2_100_1__7
.global faddsched_1_60_2_100_1__9
.global faddsched_1_60_2_100_1__11
.global faddsched_1_60_2_100_1__13
.global faddsched_1_60_2_100_1__15
.global faddsched_1_60_2_100_1__17
.global faddsched_1_60_2_100_1__19
.global faddsched_1_60_2_100_1__21
.global faddsched_1_60_2_100_1__23
.global faddsched_1_60_2_100_1__25
.global faddsched_1_60_2_100_1__27
.global faddsched_1_60_2_100_1__29
.global faddsched_1_60_2_100_1__31
.global faddsched_1_60_2_100_1__33
.global faddsched_1_60_2_100_1__35
.global faddsched_1_60_2_100_1__37
.global faddsched_1_60_2_100_1__39
.global faddsched_1_60_2_100_1__41
.global faddsched_1_60_2_100_1__43
.global faddsched_1_60_2_100_1__45
.global faddsched_1_60_2_100_1__47
.global faddsched_1_60_2_100_1__49
.global faddsched_1_60_2_100_1__51
.global faddsched_1_60_2_100_1__53
.global faddsched_1_60_2_100_1__55
.global faddsched_1_60_2_100_1__57
.global faddsched_1_60_2_100_1__59

faddsched_1_60_2_100_1__1:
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
  bnez x6, faddsched_1_60_2_100_1__1start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__1start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__1start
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

faddsched_1_60_2_100_1__3:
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
  bnez x6, faddsched_1_60_2_100_1__3start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__3start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__3start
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

faddsched_1_60_2_100_1__5:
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
  bnez x6, faddsched_1_60_2_100_1__5start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__5start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__5start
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

faddsched_1_60_2_100_1__7:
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
  bnez x6, faddsched_1_60_2_100_1__7start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__7start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__7start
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

faddsched_1_60_2_100_1__9:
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
  bnez x6, faddsched_1_60_2_100_1__9start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__9start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__9start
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

faddsched_1_60_2_100_1__11:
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
  bnez x6, faddsched_1_60_2_100_1__11start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__11start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__11start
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

faddsched_1_60_2_100_1__13:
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
  bnez x6, faddsched_1_60_2_100_1__13start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__13start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__13start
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

faddsched_1_60_2_100_1__15:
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
  bnez x6, faddsched_1_60_2_100_1__15start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__15start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__15start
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

faddsched_1_60_2_100_1__17:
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
  bnez x6, faddsched_1_60_2_100_1__17start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__17start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__17start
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

faddsched_1_60_2_100_1__19:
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
  bnez x6, faddsched_1_60_2_100_1__19start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__19start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__19start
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

faddsched_1_60_2_100_1__21:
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
  bnez x6, faddsched_1_60_2_100_1__21start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__21start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__21start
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

faddsched_1_60_2_100_1__23:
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
  bnez x6, faddsched_1_60_2_100_1__23start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__23start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__23start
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

faddsched_1_60_2_100_1__25:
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
  bnez x6, faddsched_1_60_2_100_1__25start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__25start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__25start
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

faddsched_1_60_2_100_1__27:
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
  bnez x6, faddsched_1_60_2_100_1__27start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__27start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__27start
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

faddsched_1_60_2_100_1__29:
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
  bnez x6, faddsched_1_60_2_100_1__29start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__29start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__29start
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

faddsched_1_60_2_100_1__31:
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
  bnez x6, faddsched_1_60_2_100_1__31start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__31start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__31start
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

faddsched_1_60_2_100_1__33:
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
  bnez x6, faddsched_1_60_2_100_1__33start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__33start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__33start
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

faddsched_1_60_2_100_1__35:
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
  bnez x6, faddsched_1_60_2_100_1__35start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__35start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__35start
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

faddsched_1_60_2_100_1__37:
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
  bnez x6, faddsched_1_60_2_100_1__37start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__37start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__37start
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

faddsched_1_60_2_100_1__39:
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
  bnez x6, faddsched_1_60_2_100_1__39start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__39start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__39start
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

faddsched_1_60_2_100_1__41:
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
  bnez x6, faddsched_1_60_2_100_1__41start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__41start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__41start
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

faddsched_1_60_2_100_1__43:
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
  bnez x6, faddsched_1_60_2_100_1__43start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__43start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__43start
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

faddsched_1_60_2_100_1__45:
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
  bnez x6, faddsched_1_60_2_100_1__45start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__45start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__45start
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

faddsched_1_60_2_100_1__47:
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
  bnez x6, faddsched_1_60_2_100_1__47start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__47start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__47start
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

faddsched_1_60_2_100_1__49:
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
  bnez x6, faddsched_1_60_2_100_1__49start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__49start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__49start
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

faddsched_1_60_2_100_1__51:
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
  bnez x6, faddsched_1_60_2_100_1__51start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__51start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__51start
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

faddsched_1_60_2_100_1__53:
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
  bnez x6, faddsched_1_60_2_100_1__53start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__53start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__53start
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

faddsched_1_60_2_100_1__55:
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
  bnez x6, faddsched_1_60_2_100_1__55start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__55start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__55start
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

faddsched_1_60_2_100_1__57:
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
  bnez x6, faddsched_1_60_2_100_1__57start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__57start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__57start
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

faddsched_1_60_2_100_1__59:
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
  bnez x6, faddsched_1_60_2_100_1__59start
  mv  x6, x12
  fld f0, (x13)
  fld f1, 8(x13)
  fld f2, 16(x13)
  fld f3, 24(x13)
  fld f4, 32(x13)


faddsched_1_60_2_100_1__59start:
  ld x5, (x5)
  andi x7, x5, 0xF
  add x7, x7, x12
  fld f4, (x7)
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  fadd.s f3, f3, f4
  fadd.s f0, f0, f4
  fadd.s f1, f1, f4
  fadd.s f2, f2, f4
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, faddsched_1_60_2_100_1__59start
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

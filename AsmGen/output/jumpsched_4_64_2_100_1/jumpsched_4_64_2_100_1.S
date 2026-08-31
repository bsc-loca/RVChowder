.text
.global jumpsched_4_64_2_100_1__4
.global jumpsched_4_64_2_100_1__6
.global jumpsched_4_64_2_100_1__8
.global jumpsched_4_64_2_100_1__10
.global jumpsched_4_64_2_100_1__12
.global jumpsched_4_64_2_100_1__14
.global jumpsched_4_64_2_100_1__16
.global jumpsched_4_64_2_100_1__18
.global jumpsched_4_64_2_100_1__20
.global jumpsched_4_64_2_100_1__22
.global jumpsched_4_64_2_100_1__24
.global jumpsched_4_64_2_100_1__26
.global jumpsched_4_64_2_100_1__28
.global jumpsched_4_64_2_100_1__30
.global jumpsched_4_64_2_100_1__32
.global jumpsched_4_64_2_100_1__34
.global jumpsched_4_64_2_100_1__36
.global jumpsched_4_64_2_100_1__38
.global jumpsched_4_64_2_100_1__40
.global jumpsched_4_64_2_100_1__42
.global jumpsched_4_64_2_100_1__44
.global jumpsched_4_64_2_100_1__46
.global jumpsched_4_64_2_100_1__48
.global jumpsched_4_64_2_100_1__50
.global jumpsched_4_64_2_100_1__52
.global jumpsched_4_64_2_100_1__54
.global jumpsched_4_64_2_100_1__56
.global jumpsched_4_64_2_100_1__58
.global jumpsched_4_64_2_100_1__60
.global jumpsched_4_64_2_100_1__62
.global jumpsched_4_64_2_100_1__64

jumpsched_4_64_2_100_1__4:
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
  bnez x6, jumpsched_4_64_2_100_1__4start
  mv  x6, x12

jumpsched_4_64_2_100_1__4start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__4start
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

jumpsched_4_64_2_100_1__6:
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
  bnez x6, jumpsched_4_64_2_100_1__6start
  mv  x6, x12

jumpsched_4_64_2_100_1__6start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__6start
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

jumpsched_4_64_2_100_1__8:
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
  bnez x6, jumpsched_4_64_2_100_1__8start
  mv  x6, x12

jumpsched_4_64_2_100_1__8start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__8start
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

jumpsched_4_64_2_100_1__10:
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
  bnez x6, jumpsched_4_64_2_100_1__10start
  mv  x6, x12

jumpsched_4_64_2_100_1__10start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__10start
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

jumpsched_4_64_2_100_1__12:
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
  bnez x6, jumpsched_4_64_2_100_1__12start
  mv  x6, x12

jumpsched_4_64_2_100_1__12start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__12start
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

jumpsched_4_64_2_100_1__14:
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
  bnez x6, jumpsched_4_64_2_100_1__14start
  mv  x6, x12

jumpsched_4_64_2_100_1__14start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__14start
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

jumpsched_4_64_2_100_1__16:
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
  bnez x6, jumpsched_4_64_2_100_1__16start
  mv  x6, x12

jumpsched_4_64_2_100_1__16start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__16start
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

jumpsched_4_64_2_100_1__18:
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
  bnez x6, jumpsched_4_64_2_100_1__18start
  mv  x6, x12

jumpsched_4_64_2_100_1__18start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__18start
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

jumpsched_4_64_2_100_1__20:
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
  bnez x6, jumpsched_4_64_2_100_1__20start
  mv  x6, x12

jumpsched_4_64_2_100_1__20start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__20start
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

jumpsched_4_64_2_100_1__22:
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
  bnez x6, jumpsched_4_64_2_100_1__22start
  mv  x6, x12

jumpsched_4_64_2_100_1__22start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__22start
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

jumpsched_4_64_2_100_1__24:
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
  bnez x6, jumpsched_4_64_2_100_1__24start
  mv  x6, x12

jumpsched_4_64_2_100_1__24start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__24start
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

jumpsched_4_64_2_100_1__26:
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
  bnez x6, jumpsched_4_64_2_100_1__26start
  mv  x6, x12

jumpsched_4_64_2_100_1__26start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__26start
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

jumpsched_4_64_2_100_1__28:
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
  bnez x6, jumpsched_4_64_2_100_1__28start
  mv  x6, x12

jumpsched_4_64_2_100_1__28start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__28start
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

jumpsched_4_64_2_100_1__30:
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
  bnez x6, jumpsched_4_64_2_100_1__30start
  mv  x6, x12

jumpsched_4_64_2_100_1__30start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__30start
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

jumpsched_4_64_2_100_1__32:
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
  bnez x6, jumpsched_4_64_2_100_1__32start
  mv  x6, x12

jumpsched_4_64_2_100_1__32start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__32start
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

jumpsched_4_64_2_100_1__34:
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
  bnez x6, jumpsched_4_64_2_100_1__34start
  mv  x6, x12

jumpsched_4_64_2_100_1__34start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__34start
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

jumpsched_4_64_2_100_1__36:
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
  bnez x6, jumpsched_4_64_2_100_1__36start
  mv  x6, x12

jumpsched_4_64_2_100_1__36start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__36start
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

jumpsched_4_64_2_100_1__38:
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
  bnez x6, jumpsched_4_64_2_100_1__38start
  mv  x6, x12

jumpsched_4_64_2_100_1__38start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__38start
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

jumpsched_4_64_2_100_1__40:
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
  bnez x6, jumpsched_4_64_2_100_1__40start
  mv  x6, x12

jumpsched_4_64_2_100_1__40start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__40start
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

jumpsched_4_64_2_100_1__42:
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
  bnez x6, jumpsched_4_64_2_100_1__42start
  mv  x6, x12

jumpsched_4_64_2_100_1__42start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__42start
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

jumpsched_4_64_2_100_1__44:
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
  bnez x6, jumpsched_4_64_2_100_1__44start
  mv  x6, x12

jumpsched_4_64_2_100_1__44start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__44start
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

jumpsched_4_64_2_100_1__46:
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
  bnez x6, jumpsched_4_64_2_100_1__46start
  mv  x6, x12

jumpsched_4_64_2_100_1__46start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__46start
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

jumpsched_4_64_2_100_1__48:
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
  bnez x6, jumpsched_4_64_2_100_1__48start
  mv  x6, x12

jumpsched_4_64_2_100_1__48start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__48start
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

jumpsched_4_64_2_100_1__50:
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
  bnez x6, jumpsched_4_64_2_100_1__50start
  mv  x6, x12

jumpsched_4_64_2_100_1__50start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__50start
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

jumpsched_4_64_2_100_1__52:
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
  bnez x6, jumpsched_4_64_2_100_1__52start
  mv  x6, x12

jumpsched_4_64_2_100_1__52start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__52start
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

jumpsched_4_64_2_100_1__54:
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
  bnez x6, jumpsched_4_64_2_100_1__54start
  mv  x6, x12

jumpsched_4_64_2_100_1__54start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__54start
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

jumpsched_4_64_2_100_1__56:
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
  bnez x6, jumpsched_4_64_2_100_1__56start
  mv  x6, x12

jumpsched_4_64_2_100_1__56start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__56start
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

jumpsched_4_64_2_100_1__58:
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
  bnez x6, jumpsched_4_64_2_100_1__58start
  mv  x6, x12

jumpsched_4_64_2_100_1__58start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__58start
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

jumpsched_4_64_2_100_1__60:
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
  bnez x6, jumpsched_4_64_2_100_1__60start
  mv  x6, x12

jumpsched_4_64_2_100_1__60start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__60start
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

jumpsched_4_64_2_100_1__62:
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
  bnez x6, jumpsched_4_64_2_100_1__62start
  mv  x6, x12

jumpsched_4_64_2_100_1__62start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__62start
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

jumpsched_4_64_2_100_1__64:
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
  bnez x6, jumpsched_4_64_2_100_1__64start
  mv  x6, x12

jumpsched_4_64_2_100_1__64start:
  ld x5, (x5)
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  beq x5, x6, jumpsched_reallybadthing
  ld x6, (x6)
  fence
  addi x10, x10, -1
  bge x10, x0, jumpsched_4_64_2_100_1__64start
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
jumpsched_reallybadthing:
  .word 0x00000000

.text
.global branchhist1
.global branchhist2
.global branchhist4
.global branchhist8
.global branchhist16
.global branchhist32
.global branchhist64
.global branchhist128
.global branchhist256
.global branchhist512

branchhist1:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist1_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist11_zero0
  addi t6, t6, 1
branchhist11_zero0:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist1_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist2:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist2_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist22_zero0
  addi t6, t6, 1
branchhist22_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist22_zero1
  addi t6, t6, 1
branchhist22_zero1:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist2_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist4:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist4_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist44_zero0
  addi t6, t6, 1
branchhist44_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist44_zero1
  addi t6, t6, 1
branchhist44_zero1:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist44_zero2
  addi t6, t6, 1
branchhist44_zero2:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist44_zero3
  addi t6, t6, 1
branchhist44_zero3:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist4_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist8:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist8_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist88_zero0
  addi t6, t6, 1
branchhist88_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist88_zero1
  addi t6, t6, 1
branchhist88_zero1:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist88_zero2
  addi t6, t6, 1
branchhist88_zero2:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist88_zero3
  addi t6, t6, 1
branchhist88_zero3:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist88_zero4
  addi t6, t6, 1
branchhist88_zero4:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist88_zero5
  addi t6, t6, 1
branchhist88_zero5:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist88_zero6
  addi t6, t6, 1
branchhist88_zero6:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist88_zero7
  addi t6, t6, 1
branchhist88_zero7:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist8_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist16:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist16_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero0
  addi t6, t6, 1
branchhist1616_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero1
  addi t6, t6, 1
branchhist1616_zero1:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero2
  addi t6, t6, 1
branchhist1616_zero2:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero3
  addi t6, t6, 1
branchhist1616_zero3:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero4
  addi t6, t6, 1
branchhist1616_zero4:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero5
  addi t6, t6, 1
branchhist1616_zero5:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero6
  addi t6, t6, 1
branchhist1616_zero6:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero7
  addi t6, t6, 1
branchhist1616_zero7:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero8
  addi t6, t6, 1
branchhist1616_zero8:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero9
  addi t6, t6, 1
branchhist1616_zero9:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero10
  addi t6, t6, 1
branchhist1616_zero10:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero11
  addi t6, t6, 1
branchhist1616_zero11:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero12
  addi t6, t6, 1
branchhist1616_zero12:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero13
  addi t6, t6, 1
branchhist1616_zero13:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero14
  addi t6, t6, 1
branchhist1616_zero14:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist1616_zero15
  addi t6, t6, 1
branchhist1616_zero15:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist16_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist32:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist32_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero0
  addi t6, t6, 1
branchhist3232_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero1
  addi t6, t6, 1
branchhist3232_zero1:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero2
  addi t6, t6, 1
branchhist3232_zero2:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero3
  addi t6, t6, 1
branchhist3232_zero3:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero4
  addi t6, t6, 1
branchhist3232_zero4:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero5
  addi t6, t6, 1
branchhist3232_zero5:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero6
  addi t6, t6, 1
branchhist3232_zero6:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero7
  addi t6, t6, 1
branchhist3232_zero7:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero8
  addi t6, t6, 1
branchhist3232_zero8:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero9
  addi t6, t6, 1
branchhist3232_zero9:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero10
  addi t6, t6, 1
branchhist3232_zero10:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero11
  addi t6, t6, 1
branchhist3232_zero11:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero12
  addi t6, t6, 1
branchhist3232_zero12:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero13
  addi t6, t6, 1
branchhist3232_zero13:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero14
  addi t6, t6, 1
branchhist3232_zero14:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero15
  addi t6, t6, 1
branchhist3232_zero15:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero16
  addi t6, t6, 1
branchhist3232_zero16:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero17
  addi t6, t6, 1
branchhist3232_zero17:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero18
  addi t6, t6, 1
branchhist3232_zero18:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero19
  addi t6, t6, 1
branchhist3232_zero19:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero20
  addi t6, t6, 1
branchhist3232_zero20:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero21
  addi t6, t6, 1
branchhist3232_zero21:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero22
  addi t6, t6, 1
branchhist3232_zero22:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero23
  addi t6, t6, 1
branchhist3232_zero23:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero24
  addi t6, t6, 1
branchhist3232_zero24:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero25
  addi t6, t6, 1
branchhist3232_zero25:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero26
  addi t6, t6, 1
branchhist3232_zero26:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero27
  addi t6, t6, 1
branchhist3232_zero27:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero28
  addi t6, t6, 1
branchhist3232_zero28:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero29
  addi t6, t6, 1
branchhist3232_zero29:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero30
  addi t6, t6, 1
branchhist3232_zero30:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist3232_zero31
  addi t6, t6, 1
branchhist3232_zero31:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist32_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist64:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist64_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero0
  addi t6, t6, 1
branchhist6464_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero1
  addi t6, t6, 1
branchhist6464_zero1:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero2
  addi t6, t6, 1
branchhist6464_zero2:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero3
  addi t6, t6, 1
branchhist6464_zero3:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero4
  addi t6, t6, 1
branchhist6464_zero4:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero5
  addi t6, t6, 1
branchhist6464_zero5:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero6
  addi t6, t6, 1
branchhist6464_zero6:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero7
  addi t6, t6, 1
branchhist6464_zero7:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero8
  addi t6, t6, 1
branchhist6464_zero8:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero9
  addi t6, t6, 1
branchhist6464_zero9:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero10
  addi t6, t6, 1
branchhist6464_zero10:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero11
  addi t6, t6, 1
branchhist6464_zero11:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero12
  addi t6, t6, 1
branchhist6464_zero12:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero13
  addi t6, t6, 1
branchhist6464_zero13:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero14
  addi t6, t6, 1
branchhist6464_zero14:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero15
  addi t6, t6, 1
branchhist6464_zero15:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero16
  addi t6, t6, 1
branchhist6464_zero16:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero17
  addi t6, t6, 1
branchhist6464_zero17:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero18
  addi t6, t6, 1
branchhist6464_zero18:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero19
  addi t6, t6, 1
branchhist6464_zero19:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero20
  addi t6, t6, 1
branchhist6464_zero20:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero21
  addi t6, t6, 1
branchhist6464_zero21:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero22
  addi t6, t6, 1
branchhist6464_zero22:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero23
  addi t6, t6, 1
branchhist6464_zero23:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero24
  addi t6, t6, 1
branchhist6464_zero24:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero25
  addi t6, t6, 1
branchhist6464_zero25:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero26
  addi t6, t6, 1
branchhist6464_zero26:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero27
  addi t6, t6, 1
branchhist6464_zero27:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero28
  addi t6, t6, 1
branchhist6464_zero28:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero29
  addi t6, t6, 1
branchhist6464_zero29:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero30
  addi t6, t6, 1
branchhist6464_zero30:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero31
  addi t6, t6, 1
branchhist6464_zero31:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero32
  addi t6, t6, 1
branchhist6464_zero32:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero33
  addi t6, t6, 1
branchhist6464_zero33:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero34
  addi t6, t6, 1
branchhist6464_zero34:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero35
  addi t6, t6, 1
branchhist6464_zero35:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero36
  addi t6, t6, 1
branchhist6464_zero36:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero37
  addi t6, t6, 1
branchhist6464_zero37:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero38
  addi t6, t6, 1
branchhist6464_zero38:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero39
  addi t6, t6, 1
branchhist6464_zero39:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero40
  addi t6, t6, 1
branchhist6464_zero40:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero41
  addi t6, t6, 1
branchhist6464_zero41:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero42
  addi t6, t6, 1
branchhist6464_zero42:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero43
  addi t6, t6, 1
branchhist6464_zero43:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero44
  addi t6, t6, 1
branchhist6464_zero44:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero45
  addi t6, t6, 1
branchhist6464_zero45:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero46
  addi t6, t6, 1
branchhist6464_zero46:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero47
  addi t6, t6, 1
branchhist6464_zero47:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero48
  addi t6, t6, 1
branchhist6464_zero48:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero49
  addi t6, t6, 1
branchhist6464_zero49:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero50
  addi t6, t6, 1
branchhist6464_zero50:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero51
  addi t6, t6, 1
branchhist6464_zero51:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero52
  addi t6, t6, 1
branchhist6464_zero52:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero53
  addi t6, t6, 1
branchhist6464_zero53:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero54
  addi t6, t6, 1
branchhist6464_zero54:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero55
  addi t6, t6, 1
branchhist6464_zero55:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero56
  addi t6, t6, 1
branchhist6464_zero56:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero57
  addi t6, t6, 1
branchhist6464_zero57:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero58
  addi t6, t6, 1
branchhist6464_zero58:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero59
  addi t6, t6, 1
branchhist6464_zero59:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero60
  addi t6, t6, 1
branchhist6464_zero60:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero61
  addi t6, t6, 1
branchhist6464_zero61:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero62
  addi t6, t6, 1
branchhist6464_zero62:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist6464_zero63
  addi t6, t6, 1
branchhist6464_zero63:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist64_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist128:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist128_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero0
  addi t6, t6, 1
branchhist128128_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero1
  addi t6, t6, 1
branchhist128128_zero1:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero2
  addi t6, t6, 1
branchhist128128_zero2:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero3
  addi t6, t6, 1
branchhist128128_zero3:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero4
  addi t6, t6, 1
branchhist128128_zero4:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero5
  addi t6, t6, 1
branchhist128128_zero5:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero6
  addi t6, t6, 1
branchhist128128_zero6:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero7
  addi t6, t6, 1
branchhist128128_zero7:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero8
  addi t6, t6, 1
branchhist128128_zero8:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero9
  addi t6, t6, 1
branchhist128128_zero9:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero10
  addi t6, t6, 1
branchhist128128_zero10:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero11
  addi t6, t6, 1
branchhist128128_zero11:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero12
  addi t6, t6, 1
branchhist128128_zero12:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero13
  addi t6, t6, 1
branchhist128128_zero13:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero14
  addi t6, t6, 1
branchhist128128_zero14:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero15
  addi t6, t6, 1
branchhist128128_zero15:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero16
  addi t6, t6, 1
branchhist128128_zero16:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero17
  addi t6, t6, 1
branchhist128128_zero17:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero18
  addi t6, t6, 1
branchhist128128_zero18:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero19
  addi t6, t6, 1
branchhist128128_zero19:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero20
  addi t6, t6, 1
branchhist128128_zero20:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero21
  addi t6, t6, 1
branchhist128128_zero21:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero22
  addi t6, t6, 1
branchhist128128_zero22:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero23
  addi t6, t6, 1
branchhist128128_zero23:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero24
  addi t6, t6, 1
branchhist128128_zero24:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero25
  addi t6, t6, 1
branchhist128128_zero25:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero26
  addi t6, t6, 1
branchhist128128_zero26:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero27
  addi t6, t6, 1
branchhist128128_zero27:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero28
  addi t6, t6, 1
branchhist128128_zero28:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero29
  addi t6, t6, 1
branchhist128128_zero29:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero30
  addi t6, t6, 1
branchhist128128_zero30:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero31
  addi t6, t6, 1
branchhist128128_zero31:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero32
  addi t6, t6, 1
branchhist128128_zero32:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero33
  addi t6, t6, 1
branchhist128128_zero33:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero34
  addi t6, t6, 1
branchhist128128_zero34:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero35
  addi t6, t6, 1
branchhist128128_zero35:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero36
  addi t6, t6, 1
branchhist128128_zero36:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero37
  addi t6, t6, 1
branchhist128128_zero37:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero38
  addi t6, t6, 1
branchhist128128_zero38:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero39
  addi t6, t6, 1
branchhist128128_zero39:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero40
  addi t6, t6, 1
branchhist128128_zero40:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero41
  addi t6, t6, 1
branchhist128128_zero41:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero42
  addi t6, t6, 1
branchhist128128_zero42:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero43
  addi t6, t6, 1
branchhist128128_zero43:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero44
  addi t6, t6, 1
branchhist128128_zero44:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero45
  addi t6, t6, 1
branchhist128128_zero45:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero46
  addi t6, t6, 1
branchhist128128_zero46:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero47
  addi t6, t6, 1
branchhist128128_zero47:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero48
  addi t6, t6, 1
branchhist128128_zero48:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero49
  addi t6, t6, 1
branchhist128128_zero49:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero50
  addi t6, t6, 1
branchhist128128_zero50:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero51
  addi t6, t6, 1
branchhist128128_zero51:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero52
  addi t6, t6, 1
branchhist128128_zero52:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero53
  addi t6, t6, 1
branchhist128128_zero53:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero54
  addi t6, t6, 1
branchhist128128_zero54:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero55
  addi t6, t6, 1
branchhist128128_zero55:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero56
  addi t6, t6, 1
branchhist128128_zero56:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero57
  addi t6, t6, 1
branchhist128128_zero57:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero58
  addi t6, t6, 1
branchhist128128_zero58:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero59
  addi t6, t6, 1
branchhist128128_zero59:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero60
  addi t6, t6, 1
branchhist128128_zero60:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero61
  addi t6, t6, 1
branchhist128128_zero61:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero62
  addi t6, t6, 1
branchhist128128_zero62:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero63
  addi t6, t6, 1
branchhist128128_zero63:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero64
  addi t6, t6, 1
branchhist128128_zero64:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero65
  addi t6, t6, 1
branchhist128128_zero65:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero66
  addi t6, t6, 1
branchhist128128_zero66:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero67
  addi t6, t6, 1
branchhist128128_zero67:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero68
  addi t6, t6, 1
branchhist128128_zero68:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero69
  addi t6, t6, 1
branchhist128128_zero69:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero70
  addi t6, t6, 1
branchhist128128_zero70:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero71
  addi t6, t6, 1
branchhist128128_zero71:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero72
  addi t6, t6, 1
branchhist128128_zero72:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero73
  addi t6, t6, 1
branchhist128128_zero73:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero74
  addi t6, t6, 1
branchhist128128_zero74:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero75
  addi t6, t6, 1
branchhist128128_zero75:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero76
  addi t6, t6, 1
branchhist128128_zero76:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero77
  addi t6, t6, 1
branchhist128128_zero77:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero78
  addi t6, t6, 1
branchhist128128_zero78:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero79
  addi t6, t6, 1
branchhist128128_zero79:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero80
  addi t6, t6, 1
branchhist128128_zero80:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero81
  addi t6, t6, 1
branchhist128128_zero81:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero82
  addi t6, t6, 1
branchhist128128_zero82:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero83
  addi t6, t6, 1
branchhist128128_zero83:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero84
  addi t6, t6, 1
branchhist128128_zero84:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero85
  addi t6, t6, 1
branchhist128128_zero85:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero86
  addi t6, t6, 1
branchhist128128_zero86:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero87
  addi t6, t6, 1
branchhist128128_zero87:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero88
  addi t6, t6, 1
branchhist128128_zero88:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero89
  addi t6, t6, 1
branchhist128128_zero89:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero90
  addi t6, t6, 1
branchhist128128_zero90:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero91
  addi t6, t6, 1
branchhist128128_zero91:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero92
  addi t6, t6, 1
branchhist128128_zero92:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero93
  addi t6, t6, 1
branchhist128128_zero93:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero94
  addi t6, t6, 1
branchhist128128_zero94:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero95
  addi t6, t6, 1
branchhist128128_zero95:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero96
  addi t6, t6, 1
branchhist128128_zero96:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero97
  addi t6, t6, 1
branchhist128128_zero97:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero98
  addi t6, t6, 1
branchhist128128_zero98:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero99
  addi t6, t6, 1
branchhist128128_zero99:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero100
  addi t6, t6, 1
branchhist128128_zero100:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero101
  addi t6, t6, 1
branchhist128128_zero101:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero102
  addi t6, t6, 1
branchhist128128_zero102:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero103
  addi t6, t6, 1
branchhist128128_zero103:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero104
  addi t6, t6, 1
branchhist128128_zero104:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero105
  addi t6, t6, 1
branchhist128128_zero105:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero106
  addi t6, t6, 1
branchhist128128_zero106:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero107
  addi t6, t6, 1
branchhist128128_zero107:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero108
  addi t6, t6, 1
branchhist128128_zero108:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero109
  addi t6, t6, 1
branchhist128128_zero109:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero110
  addi t6, t6, 1
branchhist128128_zero110:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero111
  addi t6, t6, 1
branchhist128128_zero111:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero112
  addi t6, t6, 1
branchhist128128_zero112:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero113
  addi t6, t6, 1
branchhist128128_zero113:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero114
  addi t6, t6, 1
branchhist128128_zero114:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero115
  addi t6, t6, 1
branchhist128128_zero115:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero116
  addi t6, t6, 1
branchhist128128_zero116:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero117
  addi t6, t6, 1
branchhist128128_zero117:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero118
  addi t6, t6, 1
branchhist128128_zero118:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero119
  addi t6, t6, 1
branchhist128128_zero119:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero120
  addi t6, t6, 1
branchhist128128_zero120:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero121
  addi t6, t6, 1
branchhist128128_zero121:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero122
  addi t6, t6, 1
branchhist128128_zero122:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero123
  addi t6, t6, 1
branchhist128128_zero123:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero124
  addi t6, t6, 1
branchhist128128_zero124:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero125
  addi t6, t6, 1
branchhist128128_zero125:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero126
  addi t6, t6, 1
branchhist128128_zero126:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist128128_zero127
  addi t6, t6, 1
branchhist128128_zero127:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist128_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist256:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist256_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero0
  addi t6, t6, 1
branchhist256256_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero1
  addi t6, t6, 1
branchhist256256_zero1:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero2
  addi t6, t6, 1
branchhist256256_zero2:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero3
  addi t6, t6, 1
branchhist256256_zero3:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero4
  addi t6, t6, 1
branchhist256256_zero4:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero5
  addi t6, t6, 1
branchhist256256_zero5:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero6
  addi t6, t6, 1
branchhist256256_zero6:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero7
  addi t6, t6, 1
branchhist256256_zero7:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero8
  addi t6, t6, 1
branchhist256256_zero8:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero9
  addi t6, t6, 1
branchhist256256_zero9:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero10
  addi t6, t6, 1
branchhist256256_zero10:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero11
  addi t6, t6, 1
branchhist256256_zero11:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero12
  addi t6, t6, 1
branchhist256256_zero12:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero13
  addi t6, t6, 1
branchhist256256_zero13:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero14
  addi t6, t6, 1
branchhist256256_zero14:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero15
  addi t6, t6, 1
branchhist256256_zero15:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero16
  addi t6, t6, 1
branchhist256256_zero16:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero17
  addi t6, t6, 1
branchhist256256_zero17:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero18
  addi t6, t6, 1
branchhist256256_zero18:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero19
  addi t6, t6, 1
branchhist256256_zero19:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero20
  addi t6, t6, 1
branchhist256256_zero20:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero21
  addi t6, t6, 1
branchhist256256_zero21:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero22
  addi t6, t6, 1
branchhist256256_zero22:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero23
  addi t6, t6, 1
branchhist256256_zero23:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero24
  addi t6, t6, 1
branchhist256256_zero24:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero25
  addi t6, t6, 1
branchhist256256_zero25:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero26
  addi t6, t6, 1
branchhist256256_zero26:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero27
  addi t6, t6, 1
branchhist256256_zero27:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero28
  addi t6, t6, 1
branchhist256256_zero28:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero29
  addi t6, t6, 1
branchhist256256_zero29:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero30
  addi t6, t6, 1
branchhist256256_zero30:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero31
  addi t6, t6, 1
branchhist256256_zero31:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero32
  addi t6, t6, 1
branchhist256256_zero32:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero33
  addi t6, t6, 1
branchhist256256_zero33:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero34
  addi t6, t6, 1
branchhist256256_zero34:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero35
  addi t6, t6, 1
branchhist256256_zero35:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero36
  addi t6, t6, 1
branchhist256256_zero36:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero37
  addi t6, t6, 1
branchhist256256_zero37:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero38
  addi t6, t6, 1
branchhist256256_zero38:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero39
  addi t6, t6, 1
branchhist256256_zero39:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero40
  addi t6, t6, 1
branchhist256256_zero40:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero41
  addi t6, t6, 1
branchhist256256_zero41:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero42
  addi t6, t6, 1
branchhist256256_zero42:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero43
  addi t6, t6, 1
branchhist256256_zero43:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero44
  addi t6, t6, 1
branchhist256256_zero44:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero45
  addi t6, t6, 1
branchhist256256_zero45:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero46
  addi t6, t6, 1
branchhist256256_zero46:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero47
  addi t6, t6, 1
branchhist256256_zero47:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero48
  addi t6, t6, 1
branchhist256256_zero48:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero49
  addi t6, t6, 1
branchhist256256_zero49:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero50
  addi t6, t6, 1
branchhist256256_zero50:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero51
  addi t6, t6, 1
branchhist256256_zero51:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero52
  addi t6, t6, 1
branchhist256256_zero52:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero53
  addi t6, t6, 1
branchhist256256_zero53:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero54
  addi t6, t6, 1
branchhist256256_zero54:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero55
  addi t6, t6, 1
branchhist256256_zero55:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero56
  addi t6, t6, 1
branchhist256256_zero56:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero57
  addi t6, t6, 1
branchhist256256_zero57:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero58
  addi t6, t6, 1
branchhist256256_zero58:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero59
  addi t6, t6, 1
branchhist256256_zero59:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero60
  addi t6, t6, 1
branchhist256256_zero60:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero61
  addi t6, t6, 1
branchhist256256_zero61:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero62
  addi t6, t6, 1
branchhist256256_zero62:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero63
  addi t6, t6, 1
branchhist256256_zero63:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero64
  addi t6, t6, 1
branchhist256256_zero64:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero65
  addi t6, t6, 1
branchhist256256_zero65:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero66
  addi t6, t6, 1
branchhist256256_zero66:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero67
  addi t6, t6, 1
branchhist256256_zero67:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero68
  addi t6, t6, 1
branchhist256256_zero68:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero69
  addi t6, t6, 1
branchhist256256_zero69:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero70
  addi t6, t6, 1
branchhist256256_zero70:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero71
  addi t6, t6, 1
branchhist256256_zero71:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero72
  addi t6, t6, 1
branchhist256256_zero72:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero73
  addi t6, t6, 1
branchhist256256_zero73:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero74
  addi t6, t6, 1
branchhist256256_zero74:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero75
  addi t6, t6, 1
branchhist256256_zero75:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero76
  addi t6, t6, 1
branchhist256256_zero76:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero77
  addi t6, t6, 1
branchhist256256_zero77:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero78
  addi t6, t6, 1
branchhist256256_zero78:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero79
  addi t6, t6, 1
branchhist256256_zero79:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero80
  addi t6, t6, 1
branchhist256256_zero80:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero81
  addi t6, t6, 1
branchhist256256_zero81:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero82
  addi t6, t6, 1
branchhist256256_zero82:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero83
  addi t6, t6, 1
branchhist256256_zero83:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero84
  addi t6, t6, 1
branchhist256256_zero84:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero85
  addi t6, t6, 1
branchhist256256_zero85:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero86
  addi t6, t6, 1
branchhist256256_zero86:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero87
  addi t6, t6, 1
branchhist256256_zero87:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero88
  addi t6, t6, 1
branchhist256256_zero88:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero89
  addi t6, t6, 1
branchhist256256_zero89:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero90
  addi t6, t6, 1
branchhist256256_zero90:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero91
  addi t6, t6, 1
branchhist256256_zero91:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero92
  addi t6, t6, 1
branchhist256256_zero92:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero93
  addi t6, t6, 1
branchhist256256_zero93:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero94
  addi t6, t6, 1
branchhist256256_zero94:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero95
  addi t6, t6, 1
branchhist256256_zero95:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero96
  addi t6, t6, 1
branchhist256256_zero96:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero97
  addi t6, t6, 1
branchhist256256_zero97:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero98
  addi t6, t6, 1
branchhist256256_zero98:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero99
  addi t6, t6, 1
branchhist256256_zero99:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero100
  addi t6, t6, 1
branchhist256256_zero100:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero101
  addi t6, t6, 1
branchhist256256_zero101:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero102
  addi t6, t6, 1
branchhist256256_zero102:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero103
  addi t6, t6, 1
branchhist256256_zero103:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero104
  addi t6, t6, 1
branchhist256256_zero104:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero105
  addi t6, t6, 1
branchhist256256_zero105:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero106
  addi t6, t6, 1
branchhist256256_zero106:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero107
  addi t6, t6, 1
branchhist256256_zero107:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero108
  addi t6, t6, 1
branchhist256256_zero108:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero109
  addi t6, t6, 1
branchhist256256_zero109:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero110
  addi t6, t6, 1
branchhist256256_zero110:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero111
  addi t6, t6, 1
branchhist256256_zero111:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero112
  addi t6, t6, 1
branchhist256256_zero112:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero113
  addi t6, t6, 1
branchhist256256_zero113:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero114
  addi t6, t6, 1
branchhist256256_zero114:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero115
  addi t6, t6, 1
branchhist256256_zero115:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero116
  addi t6, t6, 1
branchhist256256_zero116:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero117
  addi t6, t6, 1
branchhist256256_zero117:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero118
  addi t6, t6, 1
branchhist256256_zero118:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero119
  addi t6, t6, 1
branchhist256256_zero119:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero120
  addi t6, t6, 1
branchhist256256_zero120:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero121
  addi t6, t6, 1
branchhist256256_zero121:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero122
  addi t6, t6, 1
branchhist256256_zero122:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero123
  addi t6, t6, 1
branchhist256256_zero123:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero124
  addi t6, t6, 1
branchhist256256_zero124:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero125
  addi t6, t6, 1
branchhist256256_zero125:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero126
  addi t6, t6, 1
branchhist256256_zero126:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero127
  addi t6, t6, 1
branchhist256256_zero127:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero128
  addi t6, t6, 1
branchhist256256_zero128:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero129
  addi t6, t6, 1
branchhist256256_zero129:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero130
  addi t6, t6, 1
branchhist256256_zero130:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero131
  addi t6, t6, 1
branchhist256256_zero131:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero132
  addi t6, t6, 1
branchhist256256_zero132:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero133
  addi t6, t6, 1
branchhist256256_zero133:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero134
  addi t6, t6, 1
branchhist256256_zero134:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero135
  addi t6, t6, 1
branchhist256256_zero135:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero136
  addi t6, t6, 1
branchhist256256_zero136:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero137
  addi t6, t6, 1
branchhist256256_zero137:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero138
  addi t6, t6, 1
branchhist256256_zero138:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero139
  addi t6, t6, 1
branchhist256256_zero139:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero140
  addi t6, t6, 1
branchhist256256_zero140:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero141
  addi t6, t6, 1
branchhist256256_zero141:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero142
  addi t6, t6, 1
branchhist256256_zero142:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero143
  addi t6, t6, 1
branchhist256256_zero143:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero144
  addi t6, t6, 1
branchhist256256_zero144:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero145
  addi t6, t6, 1
branchhist256256_zero145:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero146
  addi t6, t6, 1
branchhist256256_zero146:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero147
  addi t6, t6, 1
branchhist256256_zero147:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero148
  addi t6, t6, 1
branchhist256256_zero148:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero149
  addi t6, t6, 1
branchhist256256_zero149:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero150
  addi t6, t6, 1
branchhist256256_zero150:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero151
  addi t6, t6, 1
branchhist256256_zero151:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero152
  addi t6, t6, 1
branchhist256256_zero152:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero153
  addi t6, t6, 1
branchhist256256_zero153:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero154
  addi t6, t6, 1
branchhist256256_zero154:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero155
  addi t6, t6, 1
branchhist256256_zero155:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero156
  addi t6, t6, 1
branchhist256256_zero156:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero157
  addi t6, t6, 1
branchhist256256_zero157:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero158
  addi t6, t6, 1
branchhist256256_zero158:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero159
  addi t6, t6, 1
branchhist256256_zero159:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero160
  addi t6, t6, 1
branchhist256256_zero160:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero161
  addi t6, t6, 1
branchhist256256_zero161:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero162
  addi t6, t6, 1
branchhist256256_zero162:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero163
  addi t6, t6, 1
branchhist256256_zero163:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero164
  addi t6, t6, 1
branchhist256256_zero164:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero165
  addi t6, t6, 1
branchhist256256_zero165:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero166
  addi t6, t6, 1
branchhist256256_zero166:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero167
  addi t6, t6, 1
branchhist256256_zero167:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero168
  addi t6, t6, 1
branchhist256256_zero168:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero169
  addi t6, t6, 1
branchhist256256_zero169:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero170
  addi t6, t6, 1
branchhist256256_zero170:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero171
  addi t6, t6, 1
branchhist256256_zero171:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero172
  addi t6, t6, 1
branchhist256256_zero172:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero173
  addi t6, t6, 1
branchhist256256_zero173:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero174
  addi t6, t6, 1
branchhist256256_zero174:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero175
  addi t6, t6, 1
branchhist256256_zero175:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero176
  addi t6, t6, 1
branchhist256256_zero176:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero177
  addi t6, t6, 1
branchhist256256_zero177:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero178
  addi t6, t6, 1
branchhist256256_zero178:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero179
  addi t6, t6, 1
branchhist256256_zero179:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero180
  addi t6, t6, 1
branchhist256256_zero180:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero181
  addi t6, t6, 1
branchhist256256_zero181:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero182
  addi t6, t6, 1
branchhist256256_zero182:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero183
  addi t6, t6, 1
branchhist256256_zero183:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero184
  addi t6, t6, 1
branchhist256256_zero184:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero185
  addi t6, t6, 1
branchhist256256_zero185:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero186
  addi t6, t6, 1
branchhist256256_zero186:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero187
  addi t6, t6, 1
branchhist256256_zero187:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero188
  addi t6, t6, 1
branchhist256256_zero188:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero189
  addi t6, t6, 1
branchhist256256_zero189:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero190
  addi t6, t6, 1
branchhist256256_zero190:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero191
  addi t6, t6, 1
branchhist256256_zero191:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero192
  addi t6, t6, 1
branchhist256256_zero192:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero193
  addi t6, t6, 1
branchhist256256_zero193:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero194
  addi t6, t6, 1
branchhist256256_zero194:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero195
  addi t6, t6, 1
branchhist256256_zero195:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero196
  addi t6, t6, 1
branchhist256256_zero196:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero197
  addi t6, t6, 1
branchhist256256_zero197:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero198
  addi t6, t6, 1
branchhist256256_zero198:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero199
  addi t6, t6, 1
branchhist256256_zero199:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero200
  addi t6, t6, 1
branchhist256256_zero200:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero201
  addi t6, t6, 1
branchhist256256_zero201:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero202
  addi t6, t6, 1
branchhist256256_zero202:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero203
  addi t6, t6, 1
branchhist256256_zero203:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero204
  addi t6, t6, 1
branchhist256256_zero204:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero205
  addi t6, t6, 1
branchhist256256_zero205:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero206
  addi t6, t6, 1
branchhist256256_zero206:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero207
  addi t6, t6, 1
branchhist256256_zero207:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero208
  addi t6, t6, 1
branchhist256256_zero208:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero209
  addi t6, t6, 1
branchhist256256_zero209:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero210
  addi t6, t6, 1
branchhist256256_zero210:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero211
  addi t6, t6, 1
branchhist256256_zero211:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero212
  addi t6, t6, 1
branchhist256256_zero212:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero213
  addi t6, t6, 1
branchhist256256_zero213:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero214
  addi t6, t6, 1
branchhist256256_zero214:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero215
  addi t6, t6, 1
branchhist256256_zero215:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero216
  addi t6, t6, 1
branchhist256256_zero216:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero217
  addi t6, t6, 1
branchhist256256_zero217:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero218
  addi t6, t6, 1
branchhist256256_zero218:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero219
  addi t6, t6, 1
branchhist256256_zero219:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero220
  addi t6, t6, 1
branchhist256256_zero220:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero221
  addi t6, t6, 1
branchhist256256_zero221:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero222
  addi t6, t6, 1
branchhist256256_zero222:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero223
  addi t6, t6, 1
branchhist256256_zero223:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero224
  addi t6, t6, 1
branchhist256256_zero224:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero225
  addi t6, t6, 1
branchhist256256_zero225:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero226
  addi t6, t6, 1
branchhist256256_zero226:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero227
  addi t6, t6, 1
branchhist256256_zero227:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero228
  addi t6, t6, 1
branchhist256256_zero228:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero229
  addi t6, t6, 1
branchhist256256_zero229:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero230
  addi t6, t6, 1
branchhist256256_zero230:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero231
  addi t6, t6, 1
branchhist256256_zero231:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero232
  addi t6, t6, 1
branchhist256256_zero232:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero233
  addi t6, t6, 1
branchhist256256_zero233:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero234
  addi t6, t6, 1
branchhist256256_zero234:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero235
  addi t6, t6, 1
branchhist256256_zero235:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero236
  addi t6, t6, 1
branchhist256256_zero236:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero237
  addi t6, t6, 1
branchhist256256_zero237:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero238
  addi t6, t6, 1
branchhist256256_zero238:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero239
  addi t6, t6, 1
branchhist256256_zero239:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero240
  addi t6, t6, 1
branchhist256256_zero240:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero241
  addi t6, t6, 1
branchhist256256_zero241:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero242
  addi t6, t6, 1
branchhist256256_zero242:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero243
  addi t6, t6, 1
branchhist256256_zero243:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero244
  addi t6, t6, 1
branchhist256256_zero244:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero245
  addi t6, t6, 1
branchhist256256_zero245:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero246
  addi t6, t6, 1
branchhist256256_zero246:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero247
  addi t6, t6, 1
branchhist256256_zero247:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero248
  addi t6, t6, 1
branchhist256256_zero248:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero249
  addi t6, t6, 1
branchhist256256_zero249:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero250
  addi t6, t6, 1
branchhist256256_zero250:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero251
  addi t6, t6, 1
branchhist256256_zero251:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero252
  addi t6, t6, 1
branchhist256256_zero252:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero253
  addi t6, t6, 1
branchhist256256_zero253:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero254
  addi t6, t6, 1
branchhist256256_zero254:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist256256_zero255
  addi t6, t6, 1
branchhist256256_zero255:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist256_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

branchhist512:
  addi sp, sp, -16
  sd s0, (sp)
  li t1, 0
  li t6, 0

branchhist512_loop:
  mv t2, a1
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero0
  addi t6, t6, 1
branchhist512512_zero0:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero1
  addi t6, t6, 1
branchhist512512_zero1:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero2
  addi t6, t6, 1
branchhist512512_zero2:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero3
  addi t6, t6, 1
branchhist512512_zero3:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero4
  addi t6, t6, 1
branchhist512512_zero4:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero5
  addi t6, t6, 1
branchhist512512_zero5:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero6
  addi t6, t6, 1
branchhist512512_zero6:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero7
  addi t6, t6, 1
branchhist512512_zero7:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero8
  addi t6, t6, 1
branchhist512512_zero8:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero9
  addi t6, t6, 1
branchhist512512_zero9:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero10
  addi t6, t6, 1
branchhist512512_zero10:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero11
  addi t6, t6, 1
branchhist512512_zero11:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero12
  addi t6, t6, 1
branchhist512512_zero12:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero13
  addi t6, t6, 1
branchhist512512_zero13:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero14
  addi t6, t6, 1
branchhist512512_zero14:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero15
  addi t6, t6, 1
branchhist512512_zero15:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero16
  addi t6, t6, 1
branchhist512512_zero16:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero17
  addi t6, t6, 1
branchhist512512_zero17:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero18
  addi t6, t6, 1
branchhist512512_zero18:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero19
  addi t6, t6, 1
branchhist512512_zero19:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero20
  addi t6, t6, 1
branchhist512512_zero20:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero21
  addi t6, t6, 1
branchhist512512_zero21:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero22
  addi t6, t6, 1
branchhist512512_zero22:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero23
  addi t6, t6, 1
branchhist512512_zero23:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero24
  addi t6, t6, 1
branchhist512512_zero24:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero25
  addi t6, t6, 1
branchhist512512_zero25:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero26
  addi t6, t6, 1
branchhist512512_zero26:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero27
  addi t6, t6, 1
branchhist512512_zero27:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero28
  addi t6, t6, 1
branchhist512512_zero28:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero29
  addi t6, t6, 1
branchhist512512_zero29:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero30
  addi t6, t6, 1
branchhist512512_zero30:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero31
  addi t6, t6, 1
branchhist512512_zero31:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero32
  addi t6, t6, 1
branchhist512512_zero32:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero33
  addi t6, t6, 1
branchhist512512_zero33:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero34
  addi t6, t6, 1
branchhist512512_zero34:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero35
  addi t6, t6, 1
branchhist512512_zero35:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero36
  addi t6, t6, 1
branchhist512512_zero36:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero37
  addi t6, t6, 1
branchhist512512_zero37:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero38
  addi t6, t6, 1
branchhist512512_zero38:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero39
  addi t6, t6, 1
branchhist512512_zero39:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero40
  addi t6, t6, 1
branchhist512512_zero40:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero41
  addi t6, t6, 1
branchhist512512_zero41:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero42
  addi t6, t6, 1
branchhist512512_zero42:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero43
  addi t6, t6, 1
branchhist512512_zero43:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero44
  addi t6, t6, 1
branchhist512512_zero44:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero45
  addi t6, t6, 1
branchhist512512_zero45:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero46
  addi t6, t6, 1
branchhist512512_zero46:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero47
  addi t6, t6, 1
branchhist512512_zero47:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero48
  addi t6, t6, 1
branchhist512512_zero48:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero49
  addi t6, t6, 1
branchhist512512_zero49:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero50
  addi t6, t6, 1
branchhist512512_zero50:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero51
  addi t6, t6, 1
branchhist512512_zero51:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero52
  addi t6, t6, 1
branchhist512512_zero52:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero53
  addi t6, t6, 1
branchhist512512_zero53:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero54
  addi t6, t6, 1
branchhist512512_zero54:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero55
  addi t6, t6, 1
branchhist512512_zero55:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero56
  addi t6, t6, 1
branchhist512512_zero56:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero57
  addi t6, t6, 1
branchhist512512_zero57:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero58
  addi t6, t6, 1
branchhist512512_zero58:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero59
  addi t6, t6, 1
branchhist512512_zero59:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero60
  addi t6, t6, 1
branchhist512512_zero60:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero61
  addi t6, t6, 1
branchhist512512_zero61:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero62
  addi t6, t6, 1
branchhist512512_zero62:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero63
  addi t6, t6, 1
branchhist512512_zero63:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero64
  addi t6, t6, 1
branchhist512512_zero64:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero65
  addi t6, t6, 1
branchhist512512_zero65:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero66
  addi t6, t6, 1
branchhist512512_zero66:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero67
  addi t6, t6, 1
branchhist512512_zero67:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero68
  addi t6, t6, 1
branchhist512512_zero68:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero69
  addi t6, t6, 1
branchhist512512_zero69:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero70
  addi t6, t6, 1
branchhist512512_zero70:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero71
  addi t6, t6, 1
branchhist512512_zero71:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero72
  addi t6, t6, 1
branchhist512512_zero72:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero73
  addi t6, t6, 1
branchhist512512_zero73:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero74
  addi t6, t6, 1
branchhist512512_zero74:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero75
  addi t6, t6, 1
branchhist512512_zero75:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero76
  addi t6, t6, 1
branchhist512512_zero76:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero77
  addi t6, t6, 1
branchhist512512_zero77:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero78
  addi t6, t6, 1
branchhist512512_zero78:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero79
  addi t6, t6, 1
branchhist512512_zero79:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero80
  addi t6, t6, 1
branchhist512512_zero80:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero81
  addi t6, t6, 1
branchhist512512_zero81:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero82
  addi t6, t6, 1
branchhist512512_zero82:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero83
  addi t6, t6, 1
branchhist512512_zero83:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero84
  addi t6, t6, 1
branchhist512512_zero84:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero85
  addi t6, t6, 1
branchhist512512_zero85:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero86
  addi t6, t6, 1
branchhist512512_zero86:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero87
  addi t6, t6, 1
branchhist512512_zero87:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero88
  addi t6, t6, 1
branchhist512512_zero88:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero89
  addi t6, t6, 1
branchhist512512_zero89:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero90
  addi t6, t6, 1
branchhist512512_zero90:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero91
  addi t6, t6, 1
branchhist512512_zero91:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero92
  addi t6, t6, 1
branchhist512512_zero92:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero93
  addi t6, t6, 1
branchhist512512_zero93:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero94
  addi t6, t6, 1
branchhist512512_zero94:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero95
  addi t6, t6, 1
branchhist512512_zero95:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero96
  addi t6, t6, 1
branchhist512512_zero96:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero97
  addi t6, t6, 1
branchhist512512_zero97:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero98
  addi t6, t6, 1
branchhist512512_zero98:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero99
  addi t6, t6, 1
branchhist512512_zero99:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero100
  addi t6, t6, 1
branchhist512512_zero100:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero101
  addi t6, t6, 1
branchhist512512_zero101:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero102
  addi t6, t6, 1
branchhist512512_zero102:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero103
  addi t6, t6, 1
branchhist512512_zero103:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero104
  addi t6, t6, 1
branchhist512512_zero104:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero105
  addi t6, t6, 1
branchhist512512_zero105:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero106
  addi t6, t6, 1
branchhist512512_zero106:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero107
  addi t6, t6, 1
branchhist512512_zero107:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero108
  addi t6, t6, 1
branchhist512512_zero108:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero109
  addi t6, t6, 1
branchhist512512_zero109:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero110
  addi t6, t6, 1
branchhist512512_zero110:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero111
  addi t6, t6, 1
branchhist512512_zero111:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero112
  addi t6, t6, 1
branchhist512512_zero112:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero113
  addi t6, t6, 1
branchhist512512_zero113:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero114
  addi t6, t6, 1
branchhist512512_zero114:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero115
  addi t6, t6, 1
branchhist512512_zero115:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero116
  addi t6, t6, 1
branchhist512512_zero116:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero117
  addi t6, t6, 1
branchhist512512_zero117:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero118
  addi t6, t6, 1
branchhist512512_zero118:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero119
  addi t6, t6, 1
branchhist512512_zero119:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero120
  addi t6, t6, 1
branchhist512512_zero120:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero121
  addi t6, t6, 1
branchhist512512_zero121:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero122
  addi t6, t6, 1
branchhist512512_zero122:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero123
  addi t6, t6, 1
branchhist512512_zero123:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero124
  addi t6, t6, 1
branchhist512512_zero124:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero125
  addi t6, t6, 1
branchhist512512_zero125:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero126
  addi t6, t6, 1
branchhist512512_zero126:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero127
  addi t6, t6, 1
branchhist512512_zero127:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero128
  addi t6, t6, 1
branchhist512512_zero128:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero129
  addi t6, t6, 1
branchhist512512_zero129:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero130
  addi t6, t6, 1
branchhist512512_zero130:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero131
  addi t6, t6, 1
branchhist512512_zero131:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero132
  addi t6, t6, 1
branchhist512512_zero132:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero133
  addi t6, t6, 1
branchhist512512_zero133:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero134
  addi t6, t6, 1
branchhist512512_zero134:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero135
  addi t6, t6, 1
branchhist512512_zero135:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero136
  addi t6, t6, 1
branchhist512512_zero136:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero137
  addi t6, t6, 1
branchhist512512_zero137:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero138
  addi t6, t6, 1
branchhist512512_zero138:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero139
  addi t6, t6, 1
branchhist512512_zero139:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero140
  addi t6, t6, 1
branchhist512512_zero140:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero141
  addi t6, t6, 1
branchhist512512_zero141:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero142
  addi t6, t6, 1
branchhist512512_zero142:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero143
  addi t6, t6, 1
branchhist512512_zero143:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero144
  addi t6, t6, 1
branchhist512512_zero144:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero145
  addi t6, t6, 1
branchhist512512_zero145:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero146
  addi t6, t6, 1
branchhist512512_zero146:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero147
  addi t6, t6, 1
branchhist512512_zero147:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero148
  addi t6, t6, 1
branchhist512512_zero148:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero149
  addi t6, t6, 1
branchhist512512_zero149:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero150
  addi t6, t6, 1
branchhist512512_zero150:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero151
  addi t6, t6, 1
branchhist512512_zero151:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero152
  addi t6, t6, 1
branchhist512512_zero152:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero153
  addi t6, t6, 1
branchhist512512_zero153:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero154
  addi t6, t6, 1
branchhist512512_zero154:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero155
  addi t6, t6, 1
branchhist512512_zero155:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero156
  addi t6, t6, 1
branchhist512512_zero156:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero157
  addi t6, t6, 1
branchhist512512_zero157:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero158
  addi t6, t6, 1
branchhist512512_zero158:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero159
  addi t6, t6, 1
branchhist512512_zero159:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero160
  addi t6, t6, 1
branchhist512512_zero160:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero161
  addi t6, t6, 1
branchhist512512_zero161:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero162
  addi t6, t6, 1
branchhist512512_zero162:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero163
  addi t6, t6, 1
branchhist512512_zero163:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero164
  addi t6, t6, 1
branchhist512512_zero164:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero165
  addi t6, t6, 1
branchhist512512_zero165:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero166
  addi t6, t6, 1
branchhist512512_zero166:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero167
  addi t6, t6, 1
branchhist512512_zero167:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero168
  addi t6, t6, 1
branchhist512512_zero168:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero169
  addi t6, t6, 1
branchhist512512_zero169:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero170
  addi t6, t6, 1
branchhist512512_zero170:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero171
  addi t6, t6, 1
branchhist512512_zero171:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero172
  addi t6, t6, 1
branchhist512512_zero172:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero173
  addi t6, t6, 1
branchhist512512_zero173:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero174
  addi t6, t6, 1
branchhist512512_zero174:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero175
  addi t6, t6, 1
branchhist512512_zero175:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero176
  addi t6, t6, 1
branchhist512512_zero176:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero177
  addi t6, t6, 1
branchhist512512_zero177:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero178
  addi t6, t6, 1
branchhist512512_zero178:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero179
  addi t6, t6, 1
branchhist512512_zero179:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero180
  addi t6, t6, 1
branchhist512512_zero180:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero181
  addi t6, t6, 1
branchhist512512_zero181:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero182
  addi t6, t6, 1
branchhist512512_zero182:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero183
  addi t6, t6, 1
branchhist512512_zero183:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero184
  addi t6, t6, 1
branchhist512512_zero184:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero185
  addi t6, t6, 1
branchhist512512_zero185:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero186
  addi t6, t6, 1
branchhist512512_zero186:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero187
  addi t6, t6, 1
branchhist512512_zero187:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero188
  addi t6, t6, 1
branchhist512512_zero188:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero189
  addi t6, t6, 1
branchhist512512_zero189:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero190
  addi t6, t6, 1
branchhist512512_zero190:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero191
  addi t6, t6, 1
branchhist512512_zero191:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero192
  addi t6, t6, 1
branchhist512512_zero192:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero193
  addi t6, t6, 1
branchhist512512_zero193:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero194
  addi t6, t6, 1
branchhist512512_zero194:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero195
  addi t6, t6, 1
branchhist512512_zero195:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero196
  addi t6, t6, 1
branchhist512512_zero196:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero197
  addi t6, t6, 1
branchhist512512_zero197:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero198
  addi t6, t6, 1
branchhist512512_zero198:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero199
  addi t6, t6, 1
branchhist512512_zero199:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero200
  addi t6, t6, 1
branchhist512512_zero200:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero201
  addi t6, t6, 1
branchhist512512_zero201:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero202
  addi t6, t6, 1
branchhist512512_zero202:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero203
  addi t6, t6, 1
branchhist512512_zero203:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero204
  addi t6, t6, 1
branchhist512512_zero204:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero205
  addi t6, t6, 1
branchhist512512_zero205:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero206
  addi t6, t6, 1
branchhist512512_zero206:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero207
  addi t6, t6, 1
branchhist512512_zero207:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero208
  addi t6, t6, 1
branchhist512512_zero208:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero209
  addi t6, t6, 1
branchhist512512_zero209:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero210
  addi t6, t6, 1
branchhist512512_zero210:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero211
  addi t6, t6, 1
branchhist512512_zero211:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero212
  addi t6, t6, 1
branchhist512512_zero212:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero213
  addi t6, t6, 1
branchhist512512_zero213:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero214
  addi t6, t6, 1
branchhist512512_zero214:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero215
  addi t6, t6, 1
branchhist512512_zero215:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero216
  addi t6, t6, 1
branchhist512512_zero216:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero217
  addi t6, t6, 1
branchhist512512_zero217:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero218
  addi t6, t6, 1
branchhist512512_zero218:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero219
  addi t6, t6, 1
branchhist512512_zero219:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero220
  addi t6, t6, 1
branchhist512512_zero220:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero221
  addi t6, t6, 1
branchhist512512_zero221:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero222
  addi t6, t6, 1
branchhist512512_zero222:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero223
  addi t6, t6, 1
branchhist512512_zero223:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero224
  addi t6, t6, 1
branchhist512512_zero224:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero225
  addi t6, t6, 1
branchhist512512_zero225:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero226
  addi t6, t6, 1
branchhist512512_zero226:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero227
  addi t6, t6, 1
branchhist512512_zero227:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero228
  addi t6, t6, 1
branchhist512512_zero228:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero229
  addi t6, t6, 1
branchhist512512_zero229:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero230
  addi t6, t6, 1
branchhist512512_zero230:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero231
  addi t6, t6, 1
branchhist512512_zero231:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero232
  addi t6, t6, 1
branchhist512512_zero232:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero233
  addi t6, t6, 1
branchhist512512_zero233:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero234
  addi t6, t6, 1
branchhist512512_zero234:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero235
  addi t6, t6, 1
branchhist512512_zero235:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero236
  addi t6, t6, 1
branchhist512512_zero236:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero237
  addi t6, t6, 1
branchhist512512_zero237:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero238
  addi t6, t6, 1
branchhist512512_zero238:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero239
  addi t6, t6, 1
branchhist512512_zero239:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero240
  addi t6, t6, 1
branchhist512512_zero240:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero241
  addi t6, t6, 1
branchhist512512_zero241:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero242
  addi t6, t6, 1
branchhist512512_zero242:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero243
  addi t6, t6, 1
branchhist512512_zero243:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero244
  addi t6, t6, 1
branchhist512512_zero244:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero245
  addi t6, t6, 1
branchhist512512_zero245:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero246
  addi t6, t6, 1
branchhist512512_zero246:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero247
  addi t6, t6, 1
branchhist512512_zero247:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero248
  addi t6, t6, 1
branchhist512512_zero248:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero249
  addi t6, t6, 1
branchhist512512_zero249:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero250
  addi t6, t6, 1
branchhist512512_zero250:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero251
  addi t6, t6, 1
branchhist512512_zero251:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero252
  addi t6, t6, 1
branchhist512512_zero252:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero253
  addi t6, t6, 1
branchhist512512_zero253:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero254
  addi t6, t6, 1
branchhist512512_zero254:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero255
  addi t6, t6, 1
branchhist512512_zero255:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero256
  addi t6, t6, 1
branchhist512512_zero256:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero257
  addi t6, t6, 1
branchhist512512_zero257:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero258
  addi t6, t6, 1
branchhist512512_zero258:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero259
  addi t6, t6, 1
branchhist512512_zero259:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero260
  addi t6, t6, 1
branchhist512512_zero260:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero261
  addi t6, t6, 1
branchhist512512_zero261:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero262
  addi t6, t6, 1
branchhist512512_zero262:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero263
  addi t6, t6, 1
branchhist512512_zero263:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero264
  addi t6, t6, 1
branchhist512512_zero264:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero265
  addi t6, t6, 1
branchhist512512_zero265:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero266
  addi t6, t6, 1
branchhist512512_zero266:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero267
  addi t6, t6, 1
branchhist512512_zero267:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero268
  addi t6, t6, 1
branchhist512512_zero268:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero269
  addi t6, t6, 1
branchhist512512_zero269:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero270
  addi t6, t6, 1
branchhist512512_zero270:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero271
  addi t6, t6, 1
branchhist512512_zero271:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero272
  addi t6, t6, 1
branchhist512512_zero272:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero273
  addi t6, t6, 1
branchhist512512_zero273:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero274
  addi t6, t6, 1
branchhist512512_zero274:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero275
  addi t6, t6, 1
branchhist512512_zero275:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero276
  addi t6, t6, 1
branchhist512512_zero276:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero277
  addi t6, t6, 1
branchhist512512_zero277:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero278
  addi t6, t6, 1
branchhist512512_zero278:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero279
  addi t6, t6, 1
branchhist512512_zero279:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero280
  addi t6, t6, 1
branchhist512512_zero280:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero281
  addi t6, t6, 1
branchhist512512_zero281:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero282
  addi t6, t6, 1
branchhist512512_zero282:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero283
  addi t6, t6, 1
branchhist512512_zero283:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero284
  addi t6, t6, 1
branchhist512512_zero284:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero285
  addi t6, t6, 1
branchhist512512_zero285:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero286
  addi t6, t6, 1
branchhist512512_zero286:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero287
  addi t6, t6, 1
branchhist512512_zero287:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero288
  addi t6, t6, 1
branchhist512512_zero288:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero289
  addi t6, t6, 1
branchhist512512_zero289:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero290
  addi t6, t6, 1
branchhist512512_zero290:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero291
  addi t6, t6, 1
branchhist512512_zero291:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero292
  addi t6, t6, 1
branchhist512512_zero292:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero293
  addi t6, t6, 1
branchhist512512_zero293:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero294
  addi t6, t6, 1
branchhist512512_zero294:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero295
  addi t6, t6, 1
branchhist512512_zero295:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero296
  addi t6, t6, 1
branchhist512512_zero296:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero297
  addi t6, t6, 1
branchhist512512_zero297:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero298
  addi t6, t6, 1
branchhist512512_zero298:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero299
  addi t6, t6, 1
branchhist512512_zero299:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero300
  addi t6, t6, 1
branchhist512512_zero300:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero301
  addi t6, t6, 1
branchhist512512_zero301:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero302
  addi t6, t6, 1
branchhist512512_zero302:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero303
  addi t6, t6, 1
branchhist512512_zero303:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero304
  addi t6, t6, 1
branchhist512512_zero304:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero305
  addi t6, t6, 1
branchhist512512_zero305:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero306
  addi t6, t6, 1
branchhist512512_zero306:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero307
  addi t6, t6, 1
branchhist512512_zero307:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero308
  addi t6, t6, 1
branchhist512512_zero308:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero309
  addi t6, t6, 1
branchhist512512_zero309:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero310
  addi t6, t6, 1
branchhist512512_zero310:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero311
  addi t6, t6, 1
branchhist512512_zero311:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero312
  addi t6, t6, 1
branchhist512512_zero312:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero313
  addi t6, t6, 1
branchhist512512_zero313:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero314
  addi t6, t6, 1
branchhist512512_zero314:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero315
  addi t6, t6, 1
branchhist512512_zero315:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero316
  addi t6, t6, 1
branchhist512512_zero316:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero317
  addi t6, t6, 1
branchhist512512_zero317:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero318
  addi t6, t6, 1
branchhist512512_zero318:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero319
  addi t6, t6, 1
branchhist512512_zero319:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero320
  addi t6, t6, 1
branchhist512512_zero320:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero321
  addi t6, t6, 1
branchhist512512_zero321:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero322
  addi t6, t6, 1
branchhist512512_zero322:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero323
  addi t6, t6, 1
branchhist512512_zero323:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero324
  addi t6, t6, 1
branchhist512512_zero324:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero325
  addi t6, t6, 1
branchhist512512_zero325:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero326
  addi t6, t6, 1
branchhist512512_zero326:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero327
  addi t6, t6, 1
branchhist512512_zero327:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero328
  addi t6, t6, 1
branchhist512512_zero328:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero329
  addi t6, t6, 1
branchhist512512_zero329:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero330
  addi t6, t6, 1
branchhist512512_zero330:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero331
  addi t6, t6, 1
branchhist512512_zero331:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero332
  addi t6, t6, 1
branchhist512512_zero332:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero333
  addi t6, t6, 1
branchhist512512_zero333:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero334
  addi t6, t6, 1
branchhist512512_zero334:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero335
  addi t6, t6, 1
branchhist512512_zero335:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero336
  addi t6, t6, 1
branchhist512512_zero336:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero337
  addi t6, t6, 1
branchhist512512_zero337:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero338
  addi t6, t6, 1
branchhist512512_zero338:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero339
  addi t6, t6, 1
branchhist512512_zero339:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero340
  addi t6, t6, 1
branchhist512512_zero340:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero341
  addi t6, t6, 1
branchhist512512_zero341:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero342
  addi t6, t6, 1
branchhist512512_zero342:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero343
  addi t6, t6, 1
branchhist512512_zero343:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero344
  addi t6, t6, 1
branchhist512512_zero344:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero345
  addi t6, t6, 1
branchhist512512_zero345:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero346
  addi t6, t6, 1
branchhist512512_zero346:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero347
  addi t6, t6, 1
branchhist512512_zero347:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero348
  addi t6, t6, 1
branchhist512512_zero348:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero349
  addi t6, t6, 1
branchhist512512_zero349:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero350
  addi t6, t6, 1
branchhist512512_zero350:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero351
  addi t6, t6, 1
branchhist512512_zero351:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero352
  addi t6, t6, 1
branchhist512512_zero352:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero353
  addi t6, t6, 1
branchhist512512_zero353:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero354
  addi t6, t6, 1
branchhist512512_zero354:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero355
  addi t6, t6, 1
branchhist512512_zero355:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero356
  addi t6, t6, 1
branchhist512512_zero356:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero357
  addi t6, t6, 1
branchhist512512_zero357:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero358
  addi t6, t6, 1
branchhist512512_zero358:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero359
  addi t6, t6, 1
branchhist512512_zero359:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero360
  addi t6, t6, 1
branchhist512512_zero360:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero361
  addi t6, t6, 1
branchhist512512_zero361:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero362
  addi t6, t6, 1
branchhist512512_zero362:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero363
  addi t6, t6, 1
branchhist512512_zero363:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero364
  addi t6, t6, 1
branchhist512512_zero364:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero365
  addi t6, t6, 1
branchhist512512_zero365:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero366
  addi t6, t6, 1
branchhist512512_zero366:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero367
  addi t6, t6, 1
branchhist512512_zero367:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero368
  addi t6, t6, 1
branchhist512512_zero368:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero369
  addi t6, t6, 1
branchhist512512_zero369:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero370
  addi t6, t6, 1
branchhist512512_zero370:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero371
  addi t6, t6, 1
branchhist512512_zero371:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero372
  addi t6, t6, 1
branchhist512512_zero372:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero373
  addi t6, t6, 1
branchhist512512_zero373:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero374
  addi t6, t6, 1
branchhist512512_zero374:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero375
  addi t6, t6, 1
branchhist512512_zero375:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero376
  addi t6, t6, 1
branchhist512512_zero376:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero377
  addi t6, t6, 1
branchhist512512_zero377:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero378
  addi t6, t6, 1
branchhist512512_zero378:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero379
  addi t6, t6, 1
branchhist512512_zero379:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero380
  addi t6, t6, 1
branchhist512512_zero380:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero381
  addi t6, t6, 1
branchhist512512_zero381:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero382
  addi t6, t6, 1
branchhist512512_zero382:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero383
  addi t6, t6, 1
branchhist512512_zero383:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero384
  addi t6, t6, 1
branchhist512512_zero384:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero385
  addi t6, t6, 1
branchhist512512_zero385:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero386
  addi t6, t6, 1
branchhist512512_zero386:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero387
  addi t6, t6, 1
branchhist512512_zero387:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero388
  addi t6, t6, 1
branchhist512512_zero388:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero389
  addi t6, t6, 1
branchhist512512_zero389:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero390
  addi t6, t6, 1
branchhist512512_zero390:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero391
  addi t6, t6, 1
branchhist512512_zero391:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero392
  addi t6, t6, 1
branchhist512512_zero392:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero393
  addi t6, t6, 1
branchhist512512_zero393:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero394
  addi t6, t6, 1
branchhist512512_zero394:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero395
  addi t6, t6, 1
branchhist512512_zero395:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero396
  addi t6, t6, 1
branchhist512512_zero396:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero397
  addi t6, t6, 1
branchhist512512_zero397:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero398
  addi t6, t6, 1
branchhist512512_zero398:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero399
  addi t6, t6, 1
branchhist512512_zero399:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero400
  addi t6, t6, 1
branchhist512512_zero400:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero401
  addi t6, t6, 1
branchhist512512_zero401:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero402
  addi t6, t6, 1
branchhist512512_zero402:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero403
  addi t6, t6, 1
branchhist512512_zero403:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero404
  addi t6, t6, 1
branchhist512512_zero404:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero405
  addi t6, t6, 1
branchhist512512_zero405:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero406
  addi t6, t6, 1
branchhist512512_zero406:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero407
  addi t6, t6, 1
branchhist512512_zero407:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero408
  addi t6, t6, 1
branchhist512512_zero408:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero409
  addi t6, t6, 1
branchhist512512_zero409:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero410
  addi t6, t6, 1
branchhist512512_zero410:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero411
  addi t6, t6, 1
branchhist512512_zero411:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero412
  addi t6, t6, 1
branchhist512512_zero412:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero413
  addi t6, t6, 1
branchhist512512_zero413:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero414
  addi t6, t6, 1
branchhist512512_zero414:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero415
  addi t6, t6, 1
branchhist512512_zero415:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero416
  addi t6, t6, 1
branchhist512512_zero416:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero417
  addi t6, t6, 1
branchhist512512_zero417:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero418
  addi t6, t6, 1
branchhist512512_zero418:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero419
  addi t6, t6, 1
branchhist512512_zero419:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero420
  addi t6, t6, 1
branchhist512512_zero420:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero421
  addi t6, t6, 1
branchhist512512_zero421:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero422
  addi t6, t6, 1
branchhist512512_zero422:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero423
  addi t6, t6, 1
branchhist512512_zero423:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero424
  addi t6, t6, 1
branchhist512512_zero424:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero425
  addi t6, t6, 1
branchhist512512_zero425:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero426
  addi t6, t6, 1
branchhist512512_zero426:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero427
  addi t6, t6, 1
branchhist512512_zero427:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero428
  addi t6, t6, 1
branchhist512512_zero428:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero429
  addi t6, t6, 1
branchhist512512_zero429:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero430
  addi t6, t6, 1
branchhist512512_zero430:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero431
  addi t6, t6, 1
branchhist512512_zero431:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero432
  addi t6, t6, 1
branchhist512512_zero432:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero433
  addi t6, t6, 1
branchhist512512_zero433:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero434
  addi t6, t6, 1
branchhist512512_zero434:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero435
  addi t6, t6, 1
branchhist512512_zero435:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero436
  addi t6, t6, 1
branchhist512512_zero436:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero437
  addi t6, t6, 1
branchhist512512_zero437:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero438
  addi t6, t6, 1
branchhist512512_zero438:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero439
  addi t6, t6, 1
branchhist512512_zero439:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero440
  addi t6, t6, 1
branchhist512512_zero440:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero441
  addi t6, t6, 1
branchhist512512_zero441:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero442
  addi t6, t6, 1
branchhist512512_zero442:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero443
  addi t6, t6, 1
branchhist512512_zero443:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero444
  addi t6, t6, 1
branchhist512512_zero444:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero445
  addi t6, t6, 1
branchhist512512_zero445:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero446
  addi t6, t6, 1
branchhist512512_zero446:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero447
  addi t6, t6, 1
branchhist512512_zero447:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero448
  addi t6, t6, 1
branchhist512512_zero448:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero449
  addi t6, t6, 1
branchhist512512_zero449:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero450
  addi t6, t6, 1
branchhist512512_zero450:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero451
  addi t6, t6, 1
branchhist512512_zero451:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero452
  addi t6, t6, 1
branchhist512512_zero452:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero453
  addi t6, t6, 1
branchhist512512_zero453:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero454
  addi t6, t6, 1
branchhist512512_zero454:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero455
  addi t6, t6, 1
branchhist512512_zero455:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero456
  addi t6, t6, 1
branchhist512512_zero456:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero457
  addi t6, t6, 1
branchhist512512_zero457:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero458
  addi t6, t6, 1
branchhist512512_zero458:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero459
  addi t6, t6, 1
branchhist512512_zero459:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero460
  addi t6, t6, 1
branchhist512512_zero460:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero461
  addi t6, t6, 1
branchhist512512_zero461:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero462
  addi t6, t6, 1
branchhist512512_zero462:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero463
  addi t6, t6, 1
branchhist512512_zero463:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero464
  addi t6, t6, 1
branchhist512512_zero464:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero465
  addi t6, t6, 1
branchhist512512_zero465:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero466
  addi t6, t6, 1
branchhist512512_zero466:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero467
  addi t6, t6, 1
branchhist512512_zero467:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero468
  addi t6, t6, 1
branchhist512512_zero468:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero469
  addi t6, t6, 1
branchhist512512_zero469:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero470
  addi t6, t6, 1
branchhist512512_zero470:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero471
  addi t6, t6, 1
branchhist512512_zero471:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero472
  addi t6, t6, 1
branchhist512512_zero472:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero473
  addi t6, t6, 1
branchhist512512_zero473:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero474
  addi t6, t6, 1
branchhist512512_zero474:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero475
  addi t6, t6, 1
branchhist512512_zero475:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero476
  addi t6, t6, 1
branchhist512512_zero476:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero477
  addi t6, t6, 1
branchhist512512_zero477:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero478
  addi t6, t6, 1
branchhist512512_zero478:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero479
  addi t6, t6, 1
branchhist512512_zero479:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero480
  addi t6, t6, 1
branchhist512512_zero480:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero481
  addi t6, t6, 1
branchhist512512_zero481:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero482
  addi t6, t6, 1
branchhist512512_zero482:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero483
  addi t6, t6, 1
branchhist512512_zero483:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero484
  addi t6, t6, 1
branchhist512512_zero484:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero485
  addi t6, t6, 1
branchhist512512_zero485:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero486
  addi t6, t6, 1
branchhist512512_zero486:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero487
  addi t6, t6, 1
branchhist512512_zero487:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero488
  addi t6, t6, 1
branchhist512512_zero488:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero489
  addi t6, t6, 1
branchhist512512_zero489:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero490
  addi t6, t6, 1
branchhist512512_zero490:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero491
  addi t6, t6, 1
branchhist512512_zero491:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero492
  addi t6, t6, 1
branchhist512512_zero492:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero493
  addi t6, t6, 1
branchhist512512_zero493:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero494
  addi t6, t6, 1
branchhist512512_zero494:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero495
  addi t6, t6, 1
branchhist512512_zero495:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero496
  addi t6, t6, 1
branchhist512512_zero496:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero497
  addi t6, t6, 1
branchhist512512_zero497:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero498
  addi t6, t6, 1
branchhist512512_zero498:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero499
  addi t6, t6, 1
branchhist512512_zero499:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero500
  addi t6, t6, 1
branchhist512512_zero500:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero501
  addi t6, t6, 1
branchhist512512_zero501:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero502
  addi t6, t6, 1
branchhist512512_zero502:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero503
  addi t6, t6, 1
branchhist512512_zero503:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero504
  addi t6, t6, 1
branchhist512512_zero504:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero505
  addi t6, t6, 1
branchhist512512_zero505:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero506
  addi t6, t6, 1
branchhist512512_zero506:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero507
  addi t6, t6, 1
branchhist512512_zero507:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero508
  addi t6, t6, 1
branchhist512512_zero508:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero509
  addi t6, t6, 1
branchhist512512_zero509:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero510
  addi t6, t6, 1
branchhist512512_zero510:
  ld t3, (t2)
  slli t4, t1, 2
  add t4, t4, t3
  lw t5, (t4)
  addi t2, t2, 8
  beq t5, x0, branchhist512512_zero511
  addi t6, t6, 1
branchhist512512_zero511:
  addi t1, t1, 1
  slt s0, t1, a2
  mul t1, t1, s0
  addi a0, a0, -1
  bne a0, x0, branchhist512_loop
  mv a0, t6
  ld s0, (sp)
  addi sp, sp, 16
  ret

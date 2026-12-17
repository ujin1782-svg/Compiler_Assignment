  .text
  .globl main

main:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -64
L31:
  sw $s0, -12($fp)
  sw $s1, -16($fp)
  sw $s2, -20($fp)
  sw $s3, -24($fp)
  sw $s4, -28($fp)
  sw $s5, -32($fp)
  sw $s6, -36($fp)
  sw $s7, -40($fp)
  li $t8, 8
  sw $t8, -44($fp)
  lw $a0, -44($fp)
  jal _heapAlloc
  sw $v0, -48($fp)
  li $t8, 0
  sw $t8, -52($fp)
  lw $t8, -52($fp)
  lw $t9, -48($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -56($fp)
  lw $t8, -56($fp)
  lw $t9, -48($fp)
  sw $t8, 4($t9)
  li $t8, 10
  sw $t8, -60($fp)
  lw $a0, -48($fp)
  lw $a1, -60($fp)
  jal LS_Start
  sw $v0, -64($fp)
  lw $a0, -64($fp)
  jal _print
  lw $s7, -40($fp)
  lw $s6, -36($fp)
  lw $s5, -32($fp)
  lw $s4, -28($fp)
  lw $s3, -24($fp)
  lw $s2, -20($fp)
  lw $s1, -16($fp)
  lw $s0, -12($fp)
  j L30
L30:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  li $v0, 10
  syscall

LS_Start:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -92
L33:
  sw $a0, -12($fp)
  sw $a1, -16($fp)
  sw $s0, -20($fp)
  sw $s1, -24($fp)
  sw $s2, -28($fp)
  sw $s3, -32($fp)
  sw $s4, -36($fp)
  sw $s5, -40($fp)
  sw $s6, -44($fp)
  sw $s7, -48($fp)
  lw $a0, -12($fp)
  lw $a1, -16($fp)
  jal LS_Init
  sw $v0, -52($fp)
  lw $a0, -12($fp)
  jal LS_Print
  sw $v0, -56($fp)
  li $t8, 9999
  sw $t8, -60($fp)
  lw $a0, -60($fp)
  jal _print
  li $t8, 8
  sw $t8, -64($fp)
  lw $a0, -12($fp)
  lw $a1, -64($fp)
  jal LS_Search
  sw $v0, -68($fp)
  lw $a0, -68($fp)
  jal _print
  li $t8, 12
  sw $t8, -72($fp)
  lw $a0, -12($fp)
  lw $a1, -72($fp)
  jal LS_Search
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal _print
  li $t8, 17
  sw $t8, -80($fp)
  lw $a0, -12($fp)
  lw $a1, -80($fp)
  jal LS_Search
  sw $v0, -84($fp)
  lw $a0, -84($fp)
  jal _print
  li $t8, 50
  sw $t8, -88($fp)
  lw $a0, -12($fp)
  lw $a1, -88($fp)
  jal LS_Search
  sw $v0, -92($fp)
  lw $a0, -92($fp)
  jal _print
  li $v0, 55
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L32
L32:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

LS_Print:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -84
L35:
  sw $a0, -12($fp)
  sw $s0, -16($fp)
  sw $s1, -20($fp)
  sw $s2, -24($fp)
  sw $s3, -28($fp)
  sw $s4, -32($fp)
  sw $s5, -36($fp)
  sw $s6, -40($fp)
  sw $s7, -44($fp)
  li $t8, 1
  sw $t8, -48($fp)
L3:
  li $t8, 0
  sw $t8, -52($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -56($fp)
  lw $t8, -48($fp)
  lw $t9, -56($fp)
  blt $t8, $t9, L0
L1:
L2:
  lw $t8, -52($fp)
  bne $t8, $zero, L4
L5:
  li $v0, 0
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L34
L0:
  li $t8, 1
  sw $t8, -52($fp)
  j L2
L4:
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -60($fp)
  li $t8, 4
  sw $t8, -64($fp)
  lw $t8, -48($fp)
  lw $t9, -64($fp)
  mul $t8, $t8, $t9
  sw $t8, -68($fp)
  lw $t8, -68($fp)
  addi $t8, $t8, 4
  sw $t8, -72($fp)
  lw $t8, -60($fp)
  lw $t9, -72($fp)
  add $t8, $t8, $t9
  sw $t8, -76($fp)
  lw $t8, -76($fp)
  lw $t8, 0($t8)
  sw $t8, -80($fp)
  lw $a0, -80($fp)
  jal _print
  lw $t8, -48($fp)
  addi $t8, $t8, 1
  sw $t8, -84($fp)
  lw $t8, -84($fp)
  sw $t8, -48($fp)
  j L3
L34:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

LS_Search:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -124
L37:
  sw $a0, -12($fp)
  sw $a1, -16($fp)
  sw $s0, -20($fp)
  sw $s1, -24($fp)
  sw $s2, -28($fp)
  sw $s3, -32($fp)
  sw $s4, -36($fp)
  sw $s5, -40($fp)
  sw $s6, -44($fp)
  sw $s7, -48($fp)
  li $t8, 1
  sw $t8, -52($fp)
  li $t8, 0
  sw $t8, -56($fp)
  li $t8, 0
  sw $t8, -60($fp)
L21:
  li $t8, 0
  sw $t8, -64($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -68($fp)
  lw $t8, -52($fp)
  lw $t9, -68($fp)
  blt $t8, $t9, L6
L7:
L8:
  lw $t8, -64($fp)
  bne $t8, $zero, L22
L23:
  lw $v0, -60($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L36
L6:
  li $t8, 1
  sw $t8, -64($fp)
  j L8
L22:
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -72($fp)
  li $t8, 4
  sw $t8, -76($fp)
  lw $t8, -52($fp)
  lw $t9, -76($fp)
  mul $t8, $t8, $t9
  sw $t8, -80($fp)
  lw $t8, -80($fp)
  addi $t8, $t8, 4
  sw $t8, -84($fp)
  lw $t8, -72($fp)
  lw $t9, -84($fp)
  add $t8, $t8, $t9
  sw $t8, -88($fp)
  lw $t8, -88($fp)
  lw $t8, 0($t8)
  sw $t8, -92($fp)
  lw $t8, -16($fp)
  addi $t8, $t8, 1
  sw $t8, -96($fp)
  lw $t8, -96($fp)
  sw $t8, -100($fp)
  li $t8, 0
  sw $t8, -104($fp)
  lw $t8, -92($fp)
  lw $t9, -16($fp)
  blt $t8, $t9, L9
L10:
L11:
  lw $t8, -104($fp)
  bne $t8, $zero, L18
L19:
  li $t8, 0
  sw $t8, -108($fp)
  lw $t8, -92($fp)
  lw $t9, -100($fp)
  blt $t8, $t9, L12
L13:
L14:
  li $t8, 1
  sw $t8, -112($fp)
  lw $t8, -108($fp)
  lw $t9, -112($fp)
  xor $t8, $t8, $t9
  sw $t8, -116($fp)
  lw $t8, -116($fp)
  bne $t8, $zero, L15
L16:
  li $t8, 1
  sw $t8, -56($fp)
  li $t8, 1
  sw $t8, -60($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -52($fp)
L17:
L20:
  lw $t8, -52($fp)
  addi $t8, $t8, 1
  sw $t8, -120($fp)
  lw $t8, -120($fp)
  sw $t8, -52($fp)
  j L21
L9:
  li $t8, 1
  sw $t8, -104($fp)
  j L11
L18:
  li $t8, 0
  sw $t8, -124($fp)
  j L20
L12:
  li $t8, 1
  sw $t8, -108($fp)
  j L14
L15:
  li $t8, 0
  sw $t8, -124($fp)
  j L17
L36:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

LS_Init:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -136
L39:
  sw $a0, -12($fp)
  sw $a1, -16($fp)
  sw $s0, -20($fp)
  sw $s1, -24($fp)
  sw $s2, -28($fp)
  sw $s3, -32($fp)
  sw $s4, -36($fp)
  sw $s5, -40($fp)
  sw $s6, -44($fp)
  sw $s7, -48($fp)
  lw $t8, -16($fp)
  lw $t9, -12($fp)
  sw $t8, 4($t9)
  lw $t8, -12($fp)
  addi $t8, $t8, 0
  sw $t8, -52($fp)
  lw $t8, -52($fp)
  sw $t8, -56($fp)
  lw $a0, -16($fp)
  jal _allocArray
  sw $v0, -60($fp)
  lw $t8, -60($fp)
  lw $t9, -56($fp)
  sw $t8, 0($t9)
  li $t8, 1
  sw $t8, -64($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -68($fp)
  lw $t8, -68($fp)
  addi $t8, $t8, 1
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  sw $t8, -76($fp)
L27:
  li $t8, 0
  sw $t8, -80($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -84($fp)
  lw $t8, -64($fp)
  lw $t9, -84($fp)
  blt $t8, $t9, L24
L25:
L26:
  lw $t8, -80($fp)
  bne $t8, $zero, L28
L29:
  li $v0, 0
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L38
L24:
  li $t8, 1
  sw $t8, -80($fp)
  j L26
L28:
  li $t8, 2
  sw $t8, -88($fp)
  lw $t8, -88($fp)
  lw $t9, -64($fp)
  mul $t8, $t8, $t9
  sw $t8, -92($fp)
  lw $t8, -92($fp)
  sw $t8, -96($fp)
  lw $t8, -76($fp)
  addi $t8, $t8, -3
  sw $t8, -100($fp)
  lw $t8, -100($fp)
  sw $t8, -104($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -108($fp)
  li $t8, 4
  sw $t8, -112($fp)
  lw $t8, -64($fp)
  lw $t9, -112($fp)
  mul $t8, $t8, $t9
  sw $t8, -116($fp)
  lw $t8, -116($fp)
  addi $t8, $t8, 4
  sw $t8, -120($fp)
  lw $t8, -108($fp)
  lw $t9, -120($fp)
  add $t8, $t8, $t9
  sw $t8, -124($fp)
  lw $t8, -96($fp)
  lw $t9, -104($fp)
  add $t8, $t8, $t9
  sw $t8, -128($fp)
  lw $t8, -128($fp)
  lw $t9, -124($fp)
  sw $t8, 0($t9)
  lw $t8, -64($fp)
  addi $t8, $t8, 1
  sw $t8, -132($fp)
  lw $t8, -132($fp)
  sw $t8, -64($fp)
  lw $t8, -76($fp)
  addi $t8, $t8, -1
  sw $t8, -136($fp)
  lw $t8, -136($fp)
  sw $t8, -76($fp)
  j L27
L38:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

_print:
  li $v0, 1
  syscall
  li $a0, 10
  li $v0, 11
  syscall
  jr $ra
_heapAlloc:
  li $v0, 9
  syscall
  jr $ra
_allocArray:
  move $t0, $a0
  addi $a0, $a0, 1
  sll $a0, $a0, 2
  li $v0, 9
  syscall
  sw $t0, 0($v0)
  jr $ra

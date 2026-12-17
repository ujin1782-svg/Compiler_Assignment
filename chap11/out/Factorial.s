  .text
  .globl main

main:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -56
L7:
  sw $s0, -12($fp)
  sw $s1, -16($fp)
  sw $s2, -20($fp)
  sw $s3, -24($fp)
  sw $s4, -28($fp)
  sw $s5, -32($fp)
  sw $s6, -36($fp)
  sw $s7, -40($fp)
  li $t8, 0
  sw $t8, -44($fp)
  lw $a0, -44($fp)
  jal _heapAlloc
  sw $v0, -48($fp)
  li $t8, 10
  sw $t8, -52($fp)
  lw $a0, -48($fp)
  lw $a1, -52($fp)
  jal Fac_ComputeFac
  sw $v0, -56($fp)
  lw $a0, -56($fp)
  jal _print
  lw $s7, -40($fp)
  lw $s6, -36($fp)
  lw $s5, -32($fp)
  lw $s4, -28($fp)
  lw $s3, -24($fp)
  lw $s2, -20($fp)
  lw $s1, -16($fp)
  lw $s0, -12($fp)
  j L6
L6:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  li $v0, 10
  syscall

Fac_ComputeFac:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -76
L9:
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
  li $t8, 0
  sw $t8, -52($fp)
  li $t8, 1
  sw $t8, -56($fp)
  lw $t8, -16($fp)
  lw $t9, -56($fp)
  blt $t8, $t9, L0
L1:
L2:
  lw $t8, -52($fp)
  bne $t8, $zero, L3
L4:
  lw $t8, -16($fp)
  sw $t8, -60($fp)
  lw $t8, -16($fp)
  addi $t8, $t8, -1
  sw $t8, -64($fp)
  lw $a0, -12($fp)
  lw $a1, -64($fp)
  jal Fac_ComputeFac
  sw $v0, -68($fp)
  lw $t8, -60($fp)
  lw $t9, -68($fp)
  mul $t8, $t8, $t9
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  sw $t8, -76($fp)
L5:
  lw $v0, -76($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L8
L0:
  li $t8, 1
  sw $t8, -52($fp)
  j L2
L3:
  li $t8, 1
  sw $t8, -76($fp)
  j L5
L8:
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

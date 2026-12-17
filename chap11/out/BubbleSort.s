  .text
  .globl main

main:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -64
L25:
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
  jal BBS_Start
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
  j L24
L24:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  li $v0, 10
  syscall

BBS_Start:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -56
L27:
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
  jal BBS_Init
  sw $v0, -52($fp)
  lw $a0, -12($fp)
  jal BBS_Print
  sw $v0, -52($fp)
  li $t8, 99999
  sw $t8, -56($fp)
  lw $a0, -56($fp)
  jal _print
  lw $a0, -12($fp)
  jal BBS_Sort
  sw $v0, -52($fp)
  lw $a0, -12($fp)
  jal BBS_Print
  sw $v0, -52($fp)
  li $v0, 0
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L26
L26:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

BBS_Sort:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -252
L29:
  sw $a0, -12($fp)
  sw $s0, -16($fp)
  sw $s1, -20($fp)
  sw $s2, -24($fp)
  sw $s3, -28($fp)
  sw $s4, -32($fp)
  sw $s5, -36($fp)
  sw $s6, -40($fp)
  sw $s7, -44($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -48($fp)
  lw $t8, -48($fp)
  addi $t8, $t8, -1
  sw $t8, -52($fp)
  lw $t8, -52($fp)
  sw $t8, -56($fp)
  li $t8, 0
  sw $t8, -60($fp)
  lw $t8, -60($fp)
  addi $t8, $t8, -1
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  sw $t8, -68($fp)
L15:
  li $t8, 0
  sw $t8, -72($fp)
  lw $t8, -68($fp)
  lw $t9, -56($fp)
  blt $t8, $t9, L0
L1:
L2:
  lw $t8, -72($fp)
  bne $t8, $zero, L16
L17:
  li $v0, 0
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L28
L0:
  li $t8, 1
  sw $t8, -72($fp)
  j L2
L16:
  li $t8, 1
  sw $t8, -76($fp)
L12:
  li $t8, 0
  sw $t8, -80($fp)
  lw $t8, -56($fp)
  addi $t8, $t8, 1
  sw $t8, -84($fp)
  lw $t8, -76($fp)
  lw $t9, -84($fp)
  blt $t8, $t9, L3
L4:
L5:
  lw $t8, -80($fp)
  bne $t8, $zero, L13
L14:
  lw $t8, -56($fp)
  addi $t8, $t8, -1
  sw $t8, -88($fp)
  lw $t8, -88($fp)
  sw $t8, -56($fp)
  j L15
L3:
  li $t8, 1
  sw $t8, -80($fp)
  j L5
L13:
  lw $t8, -76($fp)
  addi $t8, $t8, -1
  sw $t8, -92($fp)
  lw $t8, -92($fp)
  sw $t8, -96($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -100($fp)
  li $t8, 4
  sw $t8, -104($fp)
  lw $t8, -96($fp)
  lw $t9, -104($fp)
  mul $t8, $t8, $t9
  sw $t8, -108($fp)
  lw $t8, -108($fp)
  addi $t8, $t8, 4
  sw $t8, -112($fp)
  lw $t8, -100($fp)
  lw $t9, -112($fp)
  add $t8, $t8, $t9
  sw $t8, -116($fp)
  lw $t8, -116($fp)
  lw $t8, 0($t8)
  sw $t8, -120($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -124($fp)
  li $t8, 4
  sw $t8, -128($fp)
  lw $t8, -76($fp)
  lw $t9, -128($fp)
  mul $t8, $t8, $t9
  sw $t8, -132($fp)
  lw $t8, -132($fp)
  addi $t8, $t8, 4
  sw $t8, -136($fp)
  lw $t8, -124($fp)
  lw $t9, -136($fp)
  add $t8, $t8, $t9
  sw $t8, -140($fp)
  lw $t8, -140($fp)
  lw $t8, 0($t8)
  sw $t8, -144($fp)
  li $t8, 0
  sw $t8, -148($fp)
  lw $t8, -144($fp)
  lw $t9, -120($fp)
  blt $t8, $t9, L6
L7:
L8:
  lw $t8, -148($fp)
  bne $t8, $zero, L9
L10:
  li $t8, 0
  sw $t8, -152($fp)
L11:
  lw $t8, -76($fp)
  addi $t8, $t8, 1
  sw $t8, -156($fp)
  lw $t8, -156($fp)
  sw $t8, -76($fp)
  j L12
L6:
  li $t8, 1
  sw $t8, -148($fp)
  j L8
L9:
  lw $t8, -76($fp)
  addi $t8, $t8, -1
  sw $t8, -160($fp)
  lw $t8, -160($fp)
  sw $t8, -164($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -168($fp)
  li $t8, 4
  sw $t8, -172($fp)
  lw $t8, -164($fp)
  lw $t9, -172($fp)
  mul $t8, $t8, $t9
  sw $t8, -176($fp)
  lw $t8, -176($fp)
  addi $t8, $t8, 4
  sw $t8, -180($fp)
  lw $t8, -168($fp)
  lw $t9, -180($fp)
  add $t8, $t8, $t9
  sw $t8, -184($fp)
  lw $t8, -184($fp)
  lw $t8, 0($t8)
  sw $t8, -188($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -192($fp)
  li $t8, 4
  sw $t8, -196($fp)
  lw $t8, -164($fp)
  lw $t9, -196($fp)
  mul $t8, $t8, $t9
  sw $t8, -200($fp)
  lw $t8, -200($fp)
  addi $t8, $t8, 4
  sw $t8, -204($fp)
  lw $t8, -192($fp)
  lw $t9, -204($fp)
  add $t8, $t8, $t9
  sw $t8, -208($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -212($fp)
  li $t8, 4
  sw $t8, -216($fp)
  lw $t8, -76($fp)
  lw $t9, -216($fp)
  mul $t8, $t8, $t9
  sw $t8, -220($fp)
  lw $t8, -220($fp)
  addi $t8, $t8, 4
  sw $t8, -224($fp)
  lw $t8, -212($fp)
  lw $t9, -224($fp)
  add $t8, $t8, $t9
  sw $t8, -228($fp)
  lw $t8, -228($fp)
  lw $t8, 0($t8)
  sw $t8, -232($fp)
  lw $t8, -232($fp)
  lw $t9, -208($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -236($fp)
  li $t8, 4
  sw $t8, -240($fp)
  lw $t8, -76($fp)
  lw $t9, -240($fp)
  mul $t8, $t8, $t9
  sw $t8, -244($fp)
  lw $t8, -244($fp)
  addi $t8, $t8, 4
  sw $t8, -248($fp)
  lw $t8, -236($fp)
  lw $t9, -248($fp)
  add $t8, $t8, $t9
  sw $t8, -252($fp)
  lw $t8, -188($fp)
  lw $t9, -252($fp)
  sw $t8, 0($t9)
  j L11
L28:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

BBS_Print:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -84
L31:
  sw $a0, -12($fp)
  sw $s0, -16($fp)
  sw $s1, -20($fp)
  sw $s2, -24($fp)
  sw $s3, -28($fp)
  sw $s4, -32($fp)
  sw $s5, -36($fp)
  sw $s6, -40($fp)
  sw $s7, -44($fp)
  li $t8, 0
  sw $t8, -48($fp)
L21:
  li $t8, 0
  sw $t8, -52($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -56($fp)
  lw $t8, -48($fp)
  lw $t9, -56($fp)
  blt $t8, $t9, L18
L19:
L20:
  lw $t8, -52($fp)
  bne $t8, $zero, L22
L23:
  li $v0, 0
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L30
L18:
  li $t8, 1
  sw $t8, -52($fp)
  j L20
L22:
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
  j L21
L30:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

BBS_Init:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -340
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
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -64($fp)
  li $t8, 0
  sw $t8, -68($fp)
  li $t8, 4
  sw $t8, -72($fp)
  lw $t8, -68($fp)
  lw $t9, -72($fp)
  mul $t8, $t8, $t9
  sw $t8, -76($fp)
  lw $t8, -76($fp)
  addi $t8, $t8, 4
  sw $t8, -80($fp)
  lw $t8, -64($fp)
  lw $t9, -80($fp)
  add $t8, $t8, $t9
  sw $t8, -84($fp)
  li $t8, 20
  sw $t8, -88($fp)
  lw $t8, -88($fp)
  lw $t9, -84($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -92($fp)
  li $t8, 1
  sw $t8, -96($fp)
  li $t8, 4
  sw $t8, -100($fp)
  lw $t8, -96($fp)
  lw $t9, -100($fp)
  mul $t8, $t8, $t9
  sw $t8, -104($fp)
  lw $t8, -104($fp)
  addi $t8, $t8, 4
  sw $t8, -108($fp)
  lw $t8, -92($fp)
  lw $t9, -108($fp)
  add $t8, $t8, $t9
  sw $t8, -112($fp)
  li $t8, 7
  sw $t8, -116($fp)
  lw $t8, -116($fp)
  lw $t9, -112($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -120($fp)
  li $t8, 2
  sw $t8, -124($fp)
  li $t8, 4
  sw $t8, -128($fp)
  lw $t8, -124($fp)
  lw $t9, -128($fp)
  mul $t8, $t8, $t9
  sw $t8, -132($fp)
  lw $t8, -132($fp)
  addi $t8, $t8, 4
  sw $t8, -136($fp)
  lw $t8, -120($fp)
  lw $t9, -136($fp)
  add $t8, $t8, $t9
  sw $t8, -140($fp)
  li $t8, 12
  sw $t8, -144($fp)
  lw $t8, -144($fp)
  lw $t9, -140($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -148($fp)
  li $t8, 3
  sw $t8, -152($fp)
  li $t8, 4
  sw $t8, -156($fp)
  lw $t8, -152($fp)
  lw $t9, -156($fp)
  mul $t8, $t8, $t9
  sw $t8, -160($fp)
  lw $t8, -160($fp)
  addi $t8, $t8, 4
  sw $t8, -164($fp)
  lw $t8, -148($fp)
  lw $t9, -164($fp)
  add $t8, $t8, $t9
  sw $t8, -168($fp)
  li $t8, 18
  sw $t8, -172($fp)
  lw $t8, -172($fp)
  lw $t9, -168($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -176($fp)
  li $t8, 4
  sw $t8, -180($fp)
  li $t8, 4
  sw $t8, -184($fp)
  lw $t8, -180($fp)
  lw $t9, -184($fp)
  mul $t8, $t8, $t9
  sw $t8, -188($fp)
  lw $t8, -188($fp)
  addi $t8, $t8, 4
  sw $t8, -192($fp)
  lw $t8, -176($fp)
  lw $t9, -192($fp)
  add $t8, $t8, $t9
  sw $t8, -196($fp)
  li $t8, 2
  sw $t8, -200($fp)
  lw $t8, -200($fp)
  lw $t9, -196($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -204($fp)
  li $t8, 5
  sw $t8, -208($fp)
  li $t8, 4
  sw $t8, -212($fp)
  lw $t8, -208($fp)
  lw $t9, -212($fp)
  mul $t8, $t8, $t9
  sw $t8, -216($fp)
  lw $t8, -216($fp)
  addi $t8, $t8, 4
  sw $t8, -220($fp)
  lw $t8, -204($fp)
  lw $t9, -220($fp)
  add $t8, $t8, $t9
  sw $t8, -224($fp)
  li $t8, 11
  sw $t8, -228($fp)
  lw $t8, -228($fp)
  lw $t9, -224($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -232($fp)
  li $t8, 6
  sw $t8, -236($fp)
  li $t8, 4
  sw $t8, -240($fp)
  lw $t8, -236($fp)
  lw $t9, -240($fp)
  mul $t8, $t8, $t9
  sw $t8, -244($fp)
  lw $t8, -244($fp)
  addi $t8, $t8, 4
  sw $t8, -248($fp)
  lw $t8, -232($fp)
  lw $t9, -248($fp)
  add $t8, $t8, $t9
  sw $t8, -252($fp)
  li $t8, 6
  sw $t8, -256($fp)
  lw $t8, -256($fp)
  lw $t9, -252($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -260($fp)
  li $t8, 7
  sw $t8, -264($fp)
  li $t8, 4
  sw $t8, -268($fp)
  lw $t8, -264($fp)
  lw $t9, -268($fp)
  mul $t8, $t8, $t9
  sw $t8, -272($fp)
  lw $t8, -272($fp)
  addi $t8, $t8, 4
  sw $t8, -276($fp)
  lw $t8, -260($fp)
  lw $t9, -276($fp)
  add $t8, $t8, $t9
  sw $t8, -280($fp)
  li $t8, 9
  sw $t8, -284($fp)
  lw $t8, -284($fp)
  lw $t9, -280($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -288($fp)
  li $t8, 8
  sw $t8, -292($fp)
  li $t8, 4
  sw $t8, -296($fp)
  lw $t8, -292($fp)
  lw $t9, -296($fp)
  mul $t8, $t8, $t9
  sw $t8, -300($fp)
  lw $t8, -300($fp)
  addi $t8, $t8, 4
  sw $t8, -304($fp)
  lw $t8, -288($fp)
  lw $t9, -304($fp)
  add $t8, $t8, $t9
  sw $t8, -308($fp)
  li $t8, 19
  sw $t8, -312($fp)
  lw $t8, -312($fp)
  lw $t9, -308($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -316($fp)
  li $t8, 9
  sw $t8, -320($fp)
  li $t8, 4
  sw $t8, -324($fp)
  lw $t8, -320($fp)
  lw $t9, -324($fp)
  mul $t8, $t8, $t9
  sw $t8, -328($fp)
  lw $t8, -328($fp)
  addi $t8, $t8, 4
  sw $t8, -332($fp)
  lw $t8, -316($fp)
  lw $t9, -332($fp)
  add $t8, $t8, $t9
  sw $t8, -336($fp)
  li $t8, 5
  sw $t8, -340($fp)
  lw $t8, -340($fp)
  lw $t9, -336($fp)
  sw $t8, 0($t9)
  li $v0, 0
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

  .text
  .globl main

main:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -64
L40:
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
  jal QS_Start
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
  j L39
L39:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  li $v0, 10
  syscall

QS_Start:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -68
L42:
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
  jal QS_Init
  sw $v0, -52($fp)
  lw $a0, -12($fp)
  jal QS_Print
  sw $v0, -52($fp)
  li $t8, 9999
  sw $t8, -56($fp)
  lw $a0, -56($fp)
  jal _print
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -60($fp)
  lw $t8, -60($fp)
  addi $t8, $t8, -1
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  sw $t8, -52($fp)
  li $t8, 0
  sw $t8, -68($fp)
  lw $a0, -12($fp)
  lw $a1, -68($fp)
  lw $a2, -52($fp)
  jal QS_Sort
  sw $v0, -52($fp)
  lw $a0, -12($fp)
  jal QS_Print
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
  j L41
L41:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

QS_Sort:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -392
L44:
  sw $a0, -12($fp)
  sw $a1, -16($fp)
  sw $a2, -20($fp)
  sw $s0, -24($fp)
  sw $s1, -28($fp)
  sw $s2, -32($fp)
  sw $s3, -36($fp)
  sw $s4, -40($fp)
  sw $s5, -44($fp)
  sw $s6, -48($fp)
  sw $s7, -52($fp)
  li $t8, 0
  sw $t8, -56($fp)
  li $t8, 0
  sw $t8, -60($fp)
  lw $t8, -16($fp)
  lw $t9, -20($fp)
  blt $t8, $t9, L0
L1:
L2:
  lw $t8, -60($fp)
  bne $t8, $zero, L30
L31:
  li $t8, 0
  sw $t8, -64($fp)
L32:
  li $v0, 0
  lw $s7, -52($fp)
  lw $s6, -48($fp)
  lw $s5, -44($fp)
  lw $s4, -40($fp)
  lw $s3, -36($fp)
  lw $s2, -32($fp)
  lw $s1, -28($fp)
  lw $s0, -24($fp)
  j L43
L0:
  li $t8, 1
  sw $t8, -60($fp)
  j L2
L30:
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -68($fp)
  li $t8, 4
  sw $t8, -72($fp)
  lw $t8, -20($fp)
  lw $t9, -72($fp)
  mul $t8, $t8, $t9
  sw $t8, -76($fp)
  lw $t8, -76($fp)
  addi $t8, $t8, 4
  sw $t8, -80($fp)
  lw $t8, -68($fp)
  lw $t9, -80($fp)
  add $t8, $t8, $t9
  sw $t8, -84($fp)
  lw $t8, -84($fp)
  lw $t8, 0($t8)
  sw $t8, -88($fp)
  lw $t8, -16($fp)
  addi $t8, $t8, -1
  sw $t8, -92($fp)
  lw $t8, -92($fp)
  sw $t8, -96($fp)
  lw $t8, -20($fp)
  sw $t8, -100($fp)
  li $t8, 1
  sw $t8, -104($fp)
L27:
  lw $t8, -104($fp)
  bne $t8, $zero, L28
L29:
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -108($fp)
  li $t8, 4
  sw $t8, -112($fp)
  lw $t8, -100($fp)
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
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -128($fp)
  li $t8, 4
  sw $t8, -132($fp)
  lw $t8, -96($fp)
  lw $t9, -132($fp)
  mul $t8, $t8, $t9
  sw $t8, -136($fp)
  lw $t8, -136($fp)
  addi $t8, $t8, 4
  sw $t8, -140($fp)
  lw $t8, -128($fp)
  lw $t9, -140($fp)
  add $t8, $t8, $t9
  sw $t8, -144($fp)
  lw $t8, -144($fp)
  lw $t8, 0($t8)
  sw $t8, -148($fp)
  lw $t8, -148($fp)
  lw $t9, -124($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -152($fp)
  li $t8, 4
  sw $t8, -156($fp)
  lw $t8, -96($fp)
  lw $t9, -156($fp)
  mul $t8, $t8, $t9
  sw $t8, -160($fp)
  lw $t8, -160($fp)
  addi $t8, $t8, 4
  sw $t8, -164($fp)
  lw $t8, -152($fp)
  lw $t9, -164($fp)
  add $t8, $t8, $t9
  sw $t8, -168($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -172($fp)
  li $t8, 4
  sw $t8, -176($fp)
  lw $t8, -20($fp)
  lw $t9, -176($fp)
  mul $t8, $t8, $t9
  sw $t8, -180($fp)
  lw $t8, -180($fp)
  addi $t8, $t8, 4
  sw $t8, -184($fp)
  lw $t8, -172($fp)
  lw $t9, -184($fp)
  add $t8, $t8, $t9
  sw $t8, -188($fp)
  lw $t8, -188($fp)
  lw $t8, 0($t8)
  sw $t8, -192($fp)
  lw $t8, -192($fp)
  lw $t9, -168($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -196($fp)
  li $t8, 4
  sw $t8, -200($fp)
  lw $t8, -20($fp)
  lw $t9, -200($fp)
  mul $t8, $t8, $t9
  sw $t8, -204($fp)
  lw $t8, -204($fp)
  addi $t8, $t8, 4
  sw $t8, -208($fp)
  lw $t8, -196($fp)
  lw $t9, -208($fp)
  add $t8, $t8, $t9
  sw $t8, -212($fp)
  lw $t8, -56($fp)
  lw $t9, -212($fp)
  sw $t8, 0($t9)
  lw $t8, -96($fp)
  addi $t8, $t8, -1
  sw $t8, -216($fp)
  lw $a0, -12($fp)
  lw $a1, -16($fp)
  lw $a2, -216($fp)
  jal QS_Sort
  sw $v0, -64($fp)
  lw $t8, -96($fp)
  addi $t8, $t8, 1
  sw $t8, -220($fp)
  lw $a0, -12($fp)
  lw $a1, -220($fp)
  lw $a2, -20($fp)
  jal QS_Sort
  sw $v0, -64($fp)
  j L32
L28:
  li $t8, 1
  sw $t8, -224($fp)
L9:
  lw $t8, -224($fp)
  bne $t8, $zero, L10
L11:
  li $t8, 1
  sw $t8, -224($fp)
L18:
  lw $t8, -224($fp)
  bne $t8, $zero, L19
L20:
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -228($fp)
  li $t8, 4
  sw $t8, -232($fp)
  lw $t8, -96($fp)
  lw $t9, -232($fp)
  mul $t8, $t8, $t9
  sw $t8, -236($fp)
  lw $t8, -236($fp)
  addi $t8, $t8, 4
  sw $t8, -240($fp)
  lw $t8, -228($fp)
  lw $t9, -240($fp)
  add $t8, $t8, $t9
  sw $t8, -244($fp)
  lw $t8, -244($fp)
  lw $t8, 0($t8)
  sw $t8, -56($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -248($fp)
  li $t8, 4
  sw $t8, -252($fp)
  lw $t8, -96($fp)
  lw $t9, -252($fp)
  mul $t8, $t8, $t9
  sw $t8, -256($fp)
  lw $t8, -256($fp)
  addi $t8, $t8, 4
  sw $t8, -260($fp)
  lw $t8, -248($fp)
  lw $t9, -260($fp)
  add $t8, $t8, $t9
  sw $t8, -264($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -268($fp)
  li $t8, 4
  sw $t8, -272($fp)
  lw $t8, -100($fp)
  lw $t9, -272($fp)
  mul $t8, $t8, $t9
  sw $t8, -276($fp)
  lw $t8, -276($fp)
  addi $t8, $t8, 4
  sw $t8, -280($fp)
  lw $t8, -268($fp)
  lw $t9, -280($fp)
  add $t8, $t8, $t9
  sw $t8, -284($fp)
  lw $t8, -284($fp)
  lw $t8, 0($t8)
  sw $t8, -288($fp)
  lw $t8, -288($fp)
  lw $t9, -264($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -292($fp)
  li $t8, 4
  sw $t8, -296($fp)
  lw $t8, -100($fp)
  lw $t9, -296($fp)
  mul $t8, $t8, $t9
  sw $t8, -300($fp)
  lw $t8, -300($fp)
  addi $t8, $t8, 4
  sw $t8, -304($fp)
  lw $t8, -292($fp)
  lw $t9, -304($fp)
  add $t8, $t8, $t9
  sw $t8, -308($fp)
  lw $t8, -56($fp)
  lw $t9, -308($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -312($fp)
  lw $t8, -96($fp)
  addi $t8, $t8, 1
  sw $t8, -316($fp)
  lw $t8, -100($fp)
  lw $t9, -316($fp)
  blt $t8, $t9, L21
L22:
L23:
  lw $t8, -312($fp)
  bne $t8, $zero, L24
L25:
  li $t8, 1
  sw $t8, -104($fp)
L26:
  j L27
L10:
  lw $t8, -96($fp)
  addi $t8, $t8, 1
  sw $t8, -320($fp)
  lw $t8, -320($fp)
  sw $t8, -96($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -324($fp)
  li $t8, 4
  sw $t8, -328($fp)
  lw $t8, -96($fp)
  lw $t9, -328($fp)
  mul $t8, $t8, $t9
  sw $t8, -332($fp)
  lw $t8, -332($fp)
  addi $t8, $t8, 4
  sw $t8, -336($fp)
  lw $t8, -324($fp)
  lw $t9, -336($fp)
  add $t8, $t8, $t9
  sw $t8, -340($fp)
  lw $t8, -340($fp)
  lw $t8, 0($t8)
  sw $t8, -344($fp)
  li $t8, 0
  sw $t8, -348($fp)
  lw $t8, -344($fp)
  lw $t9, -88($fp)
  blt $t8, $t9, L3
L4:
L5:
  li $t8, 1
  sw $t8, -352($fp)
  lw $t8, -348($fp)
  lw $t9, -352($fp)
  xor $t8, $t8, $t9
  sw $t8, -356($fp)
  lw $t8, -356($fp)
  bne $t8, $zero, L6
L7:
  li $t8, 1
  sw $t8, -224($fp)
L8:
  j L9
L3:
  li $t8, 1
  sw $t8, -348($fp)
  j L5
L6:
  li $t8, 0
  sw $t8, -224($fp)
  j L8
L19:
  lw $t8, -100($fp)
  addi $t8, $t8, -1
  sw $t8, -360($fp)
  lw $t8, -360($fp)
  sw $t8, -100($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -364($fp)
  li $t8, 4
  sw $t8, -368($fp)
  lw $t8, -100($fp)
  lw $t9, -368($fp)
  mul $t8, $t8, $t9
  sw $t8, -372($fp)
  lw $t8, -372($fp)
  addi $t8, $t8, 4
  sw $t8, -376($fp)
  lw $t8, -364($fp)
  lw $t9, -376($fp)
  add $t8, $t8, $t9
  sw $t8, -380($fp)
  lw $t8, -380($fp)
  lw $t8, 0($t8)
  sw $t8, -344($fp)
  li $t8, 0
  sw $t8, -384($fp)
  lw $t8, -88($fp)
  lw $t9, -344($fp)
  blt $t8, $t9, L12
L13:
L14:
  li $t8, 1
  sw $t8, -388($fp)
  lw $t8, -384($fp)
  lw $t9, -388($fp)
  xor $t8, $t8, $t9
  sw $t8, -392($fp)
  lw $t8, -392($fp)
  bne $t8, $zero, L15
L16:
  li $t8, 1
  sw $t8, -224($fp)
L17:
  j L18
L12:
  li $t8, 1
  sw $t8, -384($fp)
  j L14
L15:
  li $t8, 0
  sw $t8, -224($fp)
  j L17
L21:
  li $t8, 1
  sw $t8, -312($fp)
  j L23
L24:
  li $t8, 0
  sw $t8, -104($fp)
  j L26
L43:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

QS_Print:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -84
L46:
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
L36:
  li $t8, 0
  sw $t8, -52($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -56($fp)
  lw $t8, -48($fp)
  lw $t9, -56($fp)
  blt $t8, $t9, L33
L34:
L35:
  lw $t8, -52($fp)
  bne $t8, $zero, L37
L38:
  li $v0, 0
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L45
L33:
  li $t8, 1
  sw $t8, -52($fp)
  j L35
L37:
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
  j L36
L45:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

QS_Init:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -340
L48:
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
  j L47
L47:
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

  .text
  .globl main

main:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -52
L109:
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
  lw $a0, -48($fp)
  jal TV_Start
  sw $v0, -52($fp)
  lw $a0, -52($fp)
  jal _print
  lw $s7, -40($fp)
  lw $s6, -36($fp)
  lw $s5, -32($fp)
  lw $s4, -28($fp)
  lw $s3, -24($fp)
  lw $s2, -20($fp)
  lw $s1, -16($fp)
  lw $s0, -12($fp)
  j L108
L108:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  li $v0, 10
  syscall

TV_Start:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -208
L111:
  sw $a0, -12($fp)
  sw $s0, -16($fp)
  sw $s1, -20($fp)
  sw $s2, -24($fp)
  sw $s3, -28($fp)
  sw $s4, -32($fp)
  sw $s5, -36($fp)
  sw $s6, -40($fp)
  sw $s7, -44($fp)
  li $t8, 24
  sw $t8, -48($fp)
  lw $a0, -48($fp)
  jal _heapAlloc
  sw $v0, -52($fp)
  li $t8, 0
  sw $t8, -56($fp)
  lw $t8, -56($fp)
  lw $t9, -52($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -60($fp)
  lw $t8, -60($fp)
  lw $t9, -52($fp)
  sw $t8, 4($t9)
  li $t8, 0
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  lw $t9, -52($fp)
  sw $t8, 8($t9)
  li $t8, 0
  sw $t8, -68($fp)
  lw $t8, -68($fp)
  lw $t9, -52($fp)
  sw $t8, 12($t9)
  li $t8, 0
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  lw $t9, -52($fp)
  sw $t8, 16($t9)
  li $t8, 0
  sw $t8, -76($fp)
  lw $t8, -76($fp)
  lw $t9, -52($fp)
  sw $t8, 20($t9)
  lw $t8, -52($fp)
  sw $t8, -80($fp)
  li $t8, 16
  sw $t8, -84($fp)
  lw $a0, -80($fp)
  lw $a1, -84($fp)
  jal Tree_Init
  sw $v0, -88($fp)
  lw $a0, -80($fp)
  jal Tree_Print
  sw $v0, -88($fp)
  li $t8, 100000000
  sw $t8, -92($fp)
  lw $a0, -92($fp)
  jal _print
  li $t8, 8
  sw $t8, -96($fp)
  lw $a0, -80($fp)
  lw $a1, -96($fp)
  jal Tree_Insert
  sw $v0, -88($fp)
  li $t8, 24
  sw $t8, -100($fp)
  lw $a0, -80($fp)
  lw $a1, -100($fp)
  jal Tree_Insert
  sw $v0, -88($fp)
  li $t8, 4
  sw $t8, -104($fp)
  lw $a0, -80($fp)
  lw $a1, -104($fp)
  jal Tree_Insert
  sw $v0, -88($fp)
  li $t8, 12
  sw $t8, -108($fp)
  lw $a0, -80($fp)
  lw $a1, -108($fp)
  jal Tree_Insert
  sw $v0, -88($fp)
  li $t8, 20
  sw $t8, -112($fp)
  lw $a0, -80($fp)
  lw $a1, -112($fp)
  jal Tree_Insert
  sw $v0, -88($fp)
  li $t8, 28
  sw $t8, -116($fp)
  lw $a0, -80($fp)
  lw $a1, -116($fp)
  jal Tree_Insert
  sw $v0, -88($fp)
  li $t8, 14
  sw $t8, -120($fp)
  lw $a0, -80($fp)
  lw $a1, -120($fp)
  jal Tree_Insert
  sw $v0, -88($fp)
  lw $a0, -80($fp)
  jal Tree_Print
  sw $v0, -88($fp)
  li $t8, 100000000
  sw $t8, -124($fp)
  lw $a0, -124($fp)
  jal _print
  li $t8, 8
  sw $t8, -128($fp)
  lw $a0, -128($fp)
  jal _heapAlloc
  sw $v0, -132($fp)
  li $t8, 0
  sw $t8, -136($fp)
  lw $t8, -136($fp)
  lw $t9, -132($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -140($fp)
  lw $t8, -140($fp)
  lw $t9, -132($fp)
  sw $t8, 4($t9)
  lw $t8, -132($fp)
  sw $t8, -144($fp)
  li $t8, 50000000
  sw $t8, -148($fp)
  lw $a0, -148($fp)
  jal _print
  lw $a0, -80($fp)
  lw $a1, -144($fp)
  jal Tree_accept
  sw $v0, -152($fp)
  li $t8, 100000000
  sw $t8, -156($fp)
  lw $a0, -156($fp)
  jal _print
  li $t8, 24
  sw $t8, -160($fp)
  lw $a0, -80($fp)
  lw $a1, -160($fp)
  jal Tree_Search
  sw $v0, -164($fp)
  lw $a0, -164($fp)
  jal _print
  li $t8, 12
  sw $t8, -168($fp)
  lw $a0, -80($fp)
  lw $a1, -168($fp)
  jal Tree_Search
  sw $v0, -172($fp)
  lw $a0, -172($fp)
  jal _print
  li $t8, 16
  sw $t8, -176($fp)
  lw $a0, -80($fp)
  lw $a1, -176($fp)
  jal Tree_Search
  sw $v0, -180($fp)
  lw $a0, -180($fp)
  jal _print
  li $t8, 50
  sw $t8, -184($fp)
  lw $a0, -80($fp)
  lw $a1, -184($fp)
  jal Tree_Search
  sw $v0, -188($fp)
  lw $a0, -188($fp)
  jal _print
  li $t8, 12
  sw $t8, -192($fp)
  lw $a0, -80($fp)
  lw $a1, -192($fp)
  jal Tree_Search
  sw $v0, -196($fp)
  lw $a0, -196($fp)
  jal _print
  li $t8, 12
  sw $t8, -200($fp)
  lw $a0, -80($fp)
  lw $a1, -200($fp)
  jal Tree_Delete
  sw $v0, -88($fp)
  lw $a0, -80($fp)
  jal Tree_Print
  sw $v0, -88($fp)
  li $t8, 12
  sw $t8, -204($fp)
  lw $a0, -80($fp)
  lw $a1, -204($fp)
  jal Tree_Search
  sw $v0, -208($fp)
  lw $a0, -208($fp)
  jal _print
  li $v0, 0
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L110
L110:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_Init:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -56
L113:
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
  sw $t8, 8($t9)
  li $t8, 0
  sw $t8, -52($fp)
  lw $t8, -52($fp)
  lw $t9, -12($fp)
  sw $t8, 12($t9)
  li $t8, 0
  sw $t8, -56($fp)
  lw $t8, -56($fp)
  lw $t9, -12($fp)
  sw $t8, 16($t9)
  li $v0, 1
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L112
L112:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_SetRight:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -48
L115:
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
  li $v0, 1
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L114
L114:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_SetLeft:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -48
L117:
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
  sw $t8, 0($t9)
  li $v0, 1
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L116
L116:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_GetRight:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L119:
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
  lw $v0, 4($t8)
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L118
L118:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_GetLeft:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L121:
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
  lw $v0, 0($t8)
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L120
L120:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_GetKey:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L123:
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
  lw $v0, 8($t8)
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L122
L122:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_SetKey:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -48
L125:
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
  sw $t8, 8($t9)
  li $v0, 1
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L124
L124:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_GetHas_Right:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L127:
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
  lw $v0, 16($t8)
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L126
L126:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_GetHas_Left:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L129:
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
  lw $v0, 12($t8)
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L128
L128:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_SetHas_Left:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -48
L131:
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
  sw $t8, 12($t9)
  li $v0, 1
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L130
L130:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_SetHas_Right:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -48
L133:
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
  sw $t8, 16($t9)
  li $v0, 1
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L132
L132:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_Compare:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -80
L135:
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
  lw $t8, -20($fp)
  addi $t8, $t8, 1
  sw $t8, -60($fp)
  lw $t8, -60($fp)
  sw $t8, -64($fp)
  li $t8, 0
  sw $t8, -68($fp)
  lw $t8, -16($fp)
  lw $t9, -20($fp)
  blt $t8, $t9, L0
L1:
L2:
  lw $t8, -68($fp)
  bne $t8, $zero, L9
L10:
  li $t8, 0
  sw $t8, -72($fp)
  lw $t8, -16($fp)
  lw $t9, -64($fp)
  blt $t8, $t9, L3
L4:
L5:
  li $t8, 1
  sw $t8, -76($fp)
  lw $t8, -72($fp)
  lw $t9, -76($fp)
  xor $t8, $t8, $t9
  sw $t8, -80($fp)
  lw $t8, -80($fp)
  bne $t8, $zero, L6
L7:
  li $t8, 1
  sw $t8, -56($fp)
L8:
L11:
  lw $v0, -56($fp)
  lw $s7, -52($fp)
  lw $s6, -48($fp)
  lw $s5, -44($fp)
  lw $s4, -40($fp)
  lw $s3, -36($fp)
  lw $s2, -32($fp)
  lw $s1, -28($fp)
  lw $s0, -24($fp)
  j L134
L0:
  li $t8, 1
  sw $t8, -68($fp)
  j L2
L9:
  li $t8, 0
  sw $t8, -56($fp)
  j L11
L3:
  li $t8, 1
  sw $t8, -72($fp)
  j L5
L6:
  li $t8, 0
  sw $t8, -56($fp)
  j L8
L134:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_Insert:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -120
L137:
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
  li $t8, 24
  sw $t8, -52($fp)
  lw $a0, -52($fp)
  jal _heapAlloc
  sw $v0, -56($fp)
  li $t8, 0
  sw $t8, -60($fp)
  lw $t8, -60($fp)
  lw $t9, -56($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  lw $t9, -56($fp)
  sw $t8, 4($t9)
  li $t8, 0
  sw $t8, -68($fp)
  lw $t8, -68($fp)
  lw $t9, -56($fp)
  sw $t8, 8($t9)
  li $t8, 0
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  lw $t9, -56($fp)
  sw $t8, 12($t9)
  li $t8, 0
  sw $t8, -76($fp)
  lw $t8, -76($fp)
  lw $t9, -56($fp)
  sw $t8, 16($t9)
  li $t8, 0
  sw $t8, -80($fp)
  lw $t8, -80($fp)
  lw $t9, -56($fp)
  sw $t8, 20($t9)
  lw $t8, -56($fp)
  sw $t8, -84($fp)
  lw $a0, -84($fp)
  lw $a1, -16($fp)
  jal Tree_Init
  sw $v0, -88($fp)
  lw $t8, -12($fp)
  sw $t8, -92($fp)
  li $t8, 1
  sw $t8, -96($fp)
L24:
  lw $t8, -96($fp)
  bne $t8, $zero, L25
L26:
  li $v0, 1
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L136
L25:
  lw $a0, -92($fp)
  jal Tree_GetKey
  sw $v0, -100($fp)
  li $t8, 0
  sw $t8, -104($fp)
  lw $t8, -16($fp)
  lw $t9, -100($fp)
  blt $t8, $t9, L12
L13:
L14:
  lw $t8, -104($fp)
  bne $t8, $zero, L21
L22:
  lw $a0, -92($fp)
  jal Tree_GetHas_Right
  sw $v0, -108($fp)
  lw $t8, -108($fp)
  bne $t8, $zero, L18
L19:
  li $t8, 0
  sw $t8, -96($fp)
  li $t8, 1
  sw $t8, -112($fp)
  lw $a0, -92($fp)
  lw $a1, -112($fp)
  jal Tree_SetHas_Right
  sw $v0, -88($fp)
  lw $a0, -92($fp)
  lw $a1, -84($fp)
  jal Tree_SetRight
  sw $v0, -88($fp)
L20:
L23:
  j L24
L12:
  li $t8, 1
  sw $t8, -104($fp)
  j L14
L21:
  lw $a0, -92($fp)
  jal Tree_GetHas_Left
  sw $v0, -116($fp)
  lw $t8, -116($fp)
  bne $t8, $zero, L15
L16:
  li $t8, 0
  sw $t8, -96($fp)
  li $t8, 1
  sw $t8, -120($fp)
  lw $a0, -92($fp)
  lw $a1, -120($fp)
  jal Tree_SetHas_Left
  sw $v0, -88($fp)
  lw $a0, -92($fp)
  lw $a1, -84($fp)
  jal Tree_SetLeft
  sw $v0, -88($fp)
L17:
  j L23
L15:
  lw $a0, -92($fp)
  jal Tree_GetLeft
  sw $v0, -92($fp)
  j L17
L18:
  lw $a0, -92($fp)
  jal Tree_GetRight
  sw $v0, -92($fp)
  j L20
L136:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_Delete:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -124
L139:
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
  lw $t8, -12($fp)
  sw $t8, -52($fp)
  lw $t8, -12($fp)
  sw $t8, -56($fp)
  li $t8, 1
  sw $t8, -60($fp)
  li $t8, 0
  sw $t8, -64($fp)
  li $t8, 1
  sw $t8, -68($fp)
L51:
  lw $t8, -60($fp)
  bne $t8, $zero, L52
L53:
  lw $v0, -64($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L138
L52:
  lw $a0, -52($fp)
  jal Tree_GetKey
  sw $v0, -72($fp)
  li $t8, 0
  sw $t8, -76($fp)
  lw $t8, -16($fp)
  lw $t9, -72($fp)
  blt $t8, $t9, L27
L28:
L29:
  lw $t8, -76($fp)
  bne $t8, $zero, L48
L49:
  li $t8, 0
  sw $t8, -80($fp)
  lw $t8, -72($fp)
  lw $t9, -16($fp)
  blt $t8, $t9, L33
L34:
L35:
  lw $t8, -80($fp)
  bne $t8, $zero, L45
L46:
  lw $t8, -68($fp)
  bne $t8, $zero, L42
L43:
  lw $a0, -12($fp)
  lw $a1, -56($fp)
  lw $a2, -52($fp)
  jal Tree_Remove
  sw $v0, -84($fp)
L44:
  li $t8, 1
  sw $t8, -64($fp)
  li $t8, 0
  sw $t8, -60($fp)
L47:
L50:
  li $t8, 0
  sw $t8, -68($fp)
  j L51
L27:
  li $t8, 1
  sw $t8, -76($fp)
  j L29
L48:
  lw $a0, -52($fp)
  jal Tree_GetHas_Left
  sw $v0, -88($fp)
  lw $t8, -88($fp)
  bne $t8, $zero, L30
L31:
  li $t8, 0
  sw $t8, -60($fp)
L32:
  j L50
L30:
  lw $t8, -52($fp)
  sw $t8, -56($fp)
  lw $a0, -52($fp)
  jal Tree_GetLeft
  sw $v0, -52($fp)
  j L32
L33:
  li $t8, 1
  sw $t8, -80($fp)
  j L35
L45:
  lw $a0, -52($fp)
  jal Tree_GetHas_Right
  sw $v0, -92($fp)
  lw $t8, -92($fp)
  bne $t8, $zero, L36
L37:
  li $t8, 0
  sw $t8, -60($fp)
L38:
  j L47
L36:
  lw $t8, -52($fp)
  sw $t8, -56($fp)
  lw $a0, -52($fp)
  jal Tree_GetRight
  sw $v0, -52($fp)
  j L38
L42:
  lw $a0, -52($fp)
  jal Tree_GetHas_Right
  sw $v0, -96($fp)
  li $t8, 1
  sw $t8, -100($fp)
  lw $t8, -96($fp)
  lw $t9, -100($fp)
  xor $t8, $t8, $t9
  sw $t8, -104($fp)
  lw $t8, -104($fp)
  sw $t8, -108($fp)
  lw $a0, -52($fp)
  jal Tree_GetHas_Left
  sw $v0, -112($fp)
  li $t8, 1
  sw $t8, -116($fp)
  lw $t8, -112($fp)
  lw $t9, -116($fp)
  xor $t8, $t8, $t9
  sw $t8, -120($fp)
  lw $t8, -108($fp)
  lw $t9, -120($fp)
  and $t8, $t8, $t9
  sw $t8, -124($fp)
  lw $t8, -124($fp)
  bne $t8, $zero, L39
L40:
  lw $a0, -12($fp)
  lw $a1, -56($fp)
  lw $a2, -52($fp)
  jal Tree_Remove
  sw $v0, -84($fp)
L41:
  j L44
L39:
  li $t8, 1
  sw $t8, -84($fp)
  j L41
L138:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_Remove:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -96
L141:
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
  lw $a0, -20($fp)
  jal Tree_GetHas_Left
  sw $v0, -56($fp)
  lw $t8, -56($fp)
  bne $t8, $zero, L60
L61:
  lw $a0, -20($fp)
  jal Tree_GetHas_Right
  sw $v0, -60($fp)
  lw $t8, -60($fp)
  bne $t8, $zero, L57
L58:
  lw $a0, -20($fp)
  jal Tree_GetKey
  sw $v0, -64($fp)
  lw $a0, -16($fp)
  jal Tree_GetLeft
  sw $v0, -68($fp)
  lw $a0, -68($fp)
  jal Tree_GetKey
  sw $v0, -72($fp)
  lw $a0, -12($fp)
  lw $a1, -64($fp)
  lw $a2, -72($fp)
  jal Tree_Compare
  sw $v0, -76($fp)
  lw $t8, -76($fp)
  bne $t8, $zero, L54
L55:
  lw $t8, -12($fp)
  lw $t8, 20($t8)
  sw $t8, -80($fp)
  lw $a0, -16($fp)
  lw $a1, -80($fp)
  jal Tree_SetRight
  sw $v0, -84($fp)
  li $t8, 0
  sw $t8, -88($fp)
  lw $a0, -16($fp)
  lw $a1, -88($fp)
  jal Tree_SetHas_Right
  sw $v0, -84($fp)
L56:
L59:
L62:
  li $v0, 1
  lw $s7, -52($fp)
  lw $s6, -48($fp)
  lw $s5, -44($fp)
  lw $s4, -40($fp)
  lw $s3, -36($fp)
  lw $s2, -32($fp)
  lw $s1, -28($fp)
  lw $s0, -24($fp)
  j L140
L60:
  lw $a0, -12($fp)
  lw $a1, -16($fp)
  lw $a2, -20($fp)
  jal Tree_RemoveLeft
  sw $v0, -84($fp)
  j L62
L57:
  lw $a0, -12($fp)
  lw $a1, -16($fp)
  lw $a2, -20($fp)
  jal Tree_RemoveRight
  sw $v0, -84($fp)
  j L59
L54:
  lw $t8, -12($fp)
  lw $t8, 20($t8)
  sw $t8, -92($fp)
  lw $a0, -16($fp)
  lw $a1, -92($fp)
  jal Tree_SetLeft
  sw $v0, -84($fp)
  li $t8, 0
  sw $t8, -96($fp)
  lw $a0, -16($fp)
  lw $a1, -96($fp)
  jal Tree_SetHas_Left
  sw $v0, -84($fp)
  j L56
L140:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_RemoveRight:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -80
L143:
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
L63:
  lw $a0, -20($fp)
  jal Tree_GetHas_Right
  sw $v0, -56($fp)
  lw $t8, -56($fp)
  bne $t8, $zero, L64
L65:
  lw $t8, -12($fp)
  lw $t8, 20($t8)
  sw $t8, -60($fp)
  lw $a0, -16($fp)
  lw $a1, -60($fp)
  jal Tree_SetRight
  sw $v0, -64($fp)
  li $t8, 0
  sw $t8, -68($fp)
  lw $a0, -16($fp)
  lw $a1, -68($fp)
  jal Tree_SetHas_Right
  sw $v0, -64($fp)
  li $v0, 1
  lw $s7, -52($fp)
  lw $s6, -48($fp)
  lw $s5, -44($fp)
  lw $s4, -40($fp)
  lw $s3, -36($fp)
  lw $s2, -32($fp)
  lw $s1, -28($fp)
  lw $s0, -24($fp)
  j L142
L64:
  lw $t8, -20($fp)
  sw $t8, -72($fp)
  lw $a0, -20($fp)
  jal Tree_GetRight
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal Tree_GetKey
  sw $v0, -80($fp)
  lw $a0, -72($fp)
  lw $a1, -80($fp)
  jal Tree_SetKey
  sw $v0, -64($fp)
  lw $t8, -20($fp)
  sw $t8, -16($fp)
  lw $a0, -20($fp)
  jal Tree_GetRight
  sw $v0, -20($fp)
  j L63
L142:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_RemoveLeft:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -80
L145:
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
L66:
  lw $a0, -20($fp)
  jal Tree_GetHas_Left
  sw $v0, -56($fp)
  lw $t8, -56($fp)
  bne $t8, $zero, L67
L68:
  lw $t8, -12($fp)
  lw $t8, 20($t8)
  sw $t8, -60($fp)
  lw $a0, -16($fp)
  lw $a1, -60($fp)
  jal Tree_SetLeft
  sw $v0, -64($fp)
  li $t8, 0
  sw $t8, -68($fp)
  lw $a0, -16($fp)
  lw $a1, -68($fp)
  jal Tree_SetHas_Left
  sw $v0, -64($fp)
  li $v0, 1
  lw $s7, -52($fp)
  lw $s6, -48($fp)
  lw $s5, -44($fp)
  lw $s4, -40($fp)
  lw $s3, -36($fp)
  lw $s2, -32($fp)
  lw $s1, -28($fp)
  lw $s0, -24($fp)
  j L144
L67:
  lw $t8, -20($fp)
  sw $t8, -72($fp)
  lw $a0, -20($fp)
  jal Tree_GetLeft
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal Tree_GetKey
  sw $v0, -80($fp)
  lw $a0, -72($fp)
  lw $a1, -80($fp)
  jal Tree_SetKey
  sw $v0, -64($fp)
  lw $t8, -20($fp)
  sw $t8, -16($fp)
  lw $a0, -20($fp)
  jal Tree_GetLeft
  sw $v0, -20($fp)
  j L66
L144:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_Search:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -80
L147:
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
  lw $t8, -12($fp)
  sw $t8, -52($fp)
  li $t8, 1
  sw $t8, -56($fp)
  li $t8, 0
  sw $t8, -60($fp)
L87:
  lw $t8, -56($fp)
  bne $t8, $zero, L88
L89:
  lw $v0, -60($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L146
L88:
  lw $a0, -52($fp)
  jal Tree_GetKey
  sw $v0, -64($fp)
  li $t8, 0
  sw $t8, -68($fp)
  lw $t8, -16($fp)
  lw $t9, -64($fp)
  blt $t8, $t9, L69
L70:
L71:
  lw $t8, -68($fp)
  bne $t8, $zero, L84
L85:
  li $t8, 0
  sw $t8, -72($fp)
  lw $t8, -64($fp)
  lw $t9, -16($fp)
  blt $t8, $t9, L75
L76:
L77:
  lw $t8, -72($fp)
  bne $t8, $zero, L81
L82:
  li $t8, 1
  sw $t8, -60($fp)
  li $t8, 0
  sw $t8, -56($fp)
L83:
L86:
  j L87
L69:
  li $t8, 1
  sw $t8, -68($fp)
  j L71
L84:
  lw $a0, -52($fp)
  jal Tree_GetHas_Left
  sw $v0, -76($fp)
  lw $t8, -76($fp)
  bne $t8, $zero, L72
L73:
  li $t8, 0
  sw $t8, -56($fp)
L74:
  j L86
L72:
  lw $a0, -52($fp)
  jal Tree_GetLeft
  sw $v0, -52($fp)
  j L74
L75:
  li $t8, 1
  sw $t8, -72($fp)
  j L77
L81:
  lw $a0, -52($fp)
  jal Tree_GetHas_Right
  sw $v0, -80($fp)
  lw $t8, -80($fp)
  bne $t8, $zero, L78
L79:
  li $t8, 0
  sw $t8, -56($fp)
L80:
  j L83
L78:
  lw $a0, -52($fp)
  jal Tree_GetRight
  sw $v0, -52($fp)
  j L80
L146:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_Print:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -52
L149:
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
  sw $t8, -48($fp)
  lw $a0, -12($fp)
  lw $a1, -48($fp)
  jal Tree_RecPrint
  sw $v0, -52($fp)
  li $v0, 1
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L148
L148:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_RecPrint:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -80
L151:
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
  lw $a0, -16($fp)
  jal Tree_GetHas_Left
  sw $v0, -52($fp)
  lw $t8, -52($fp)
  bne $t8, $zero, L90
L91:
  li $t8, 1
  sw $t8, -56($fp)
L92:
  lw $a0, -16($fp)
  jal Tree_GetKey
  sw $v0, -60($fp)
  lw $a0, -60($fp)
  jal _print
  lw $a0, -16($fp)
  jal Tree_GetHas_Right
  sw $v0, -64($fp)
  lw $t8, -64($fp)
  bne $t8, $zero, L93
L94:
  li $t8, 1
  sw $t8, -56($fp)
L95:
  li $v0, 1
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L150
L90:
  lw $t8, -12($fp)
  sw $t8, -68($fp)
  lw $a0, -16($fp)
  jal Tree_GetLeft
  sw $v0, -72($fp)
  lw $a0, -68($fp)
  lw $a1, -72($fp)
  jal Tree_RecPrint
  sw $v0, -56($fp)
  j L92
L93:
  lw $t8, -12($fp)
  sw $t8, -76($fp)
  lw $a0, -16($fp)
  jal Tree_GetRight
  sw $v0, -80($fp)
  lw $a0, -76($fp)
  lw $a1, -80($fp)
  jal Tree_RecPrint
  sw $v0, -56($fp)
  j L95
L150:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Tree_accept:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -56
L153:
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
  li $t8, 333
  sw $t8, -52($fp)
  lw $a0, -52($fp)
  jal _print
  lw $a0, -16($fp)
  lw $a1, -12($fp)
  jal Visitor_visit
  sw $v0, -56($fp)
  li $v0, 0
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L152
L152:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Visitor_visit:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -92
L155:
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
  lw $a0, -16($fp)
  jal Tree_GetHas_Right
  sw $v0, -52($fp)
  lw $t8, -52($fp)
  bne $t8, $zero, L96
L97:
  li $t8, 0
  sw $t8, -56($fp)
L98:
  lw $a0, -16($fp)
  jal Tree_GetHas_Left
  sw $v0, -60($fp)
  lw $t8, -60($fp)
  bne $t8, $zero, L99
L100:
  li $t8, 0
  sw $t8, -56($fp)
L101:
  li $v0, 0
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L154
L96:
  lw $t8, -12($fp)
  addi $t8, $t8, 4
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  sw $t8, -68($fp)
  lw $a0, -16($fp)
  jal Tree_GetRight
  sw $v0, -72($fp)
  lw $t8, -72($fp)
  lw $t9, -68($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -76($fp)
  lw $a0, -76($fp)
  lw $a1, -12($fp)
  jal Tree_accept
  sw $v0, -56($fp)
  j L98
L99:
  lw $t8, -12($fp)
  addi $t8, $t8, 0
  sw $t8, -80($fp)
  lw $t8, -80($fp)
  sw $t8, -84($fp)
  lw $a0, -16($fp)
  jal Tree_GetLeft
  sw $v0, -88($fp)
  lw $t8, -88($fp)
  lw $t9, -84($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -92($fp)
  lw $a0, -92($fp)
  lw $a1, -12($fp)
  jal Tree_accept
  sw $v0, -56($fp)
  j L101
L154:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

MyVisitor_visit:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -96
L157:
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
  lw $a0, -16($fp)
  jal Tree_GetHas_Right
  sw $v0, -52($fp)
  lw $t8, -52($fp)
  bne $t8, $zero, L102
L103:
  li $t8, 0
  sw $t8, -56($fp)
L104:
  lw $a0, -16($fp)
  jal Tree_GetKey
  sw $v0, -60($fp)
  lw $a0, -60($fp)
  jal _print
  lw $a0, -16($fp)
  jal Tree_GetHas_Left
  sw $v0, -64($fp)
  lw $t8, -64($fp)
  bne $t8, $zero, L105
L106:
  li $t8, 0
  sw $t8, -56($fp)
L107:
  li $v0, 0
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L156
L102:
  lw $t8, -12($fp)
  addi $t8, $t8, 4
  sw $t8, -68($fp)
  lw $t8, -68($fp)
  sw $t8, -72($fp)
  lw $a0, -16($fp)
  jal Tree_GetRight
  sw $v0, -76($fp)
  lw $t8, -76($fp)
  lw $t9, -72($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -80($fp)
  lw $a0, -80($fp)
  lw $a1, -12($fp)
  jal Tree_accept
  sw $v0, -56($fp)
  j L104
L105:
  lw $t8, -12($fp)
  addi $t8, $t8, 0
  sw $t8, -84($fp)
  lw $t8, -84($fp)
  sw $t8, -88($fp)
  lw $a0, -16($fp)
  jal Tree_GetLeft
  sw $v0, -92($fp)
  lw $t8, -92($fp)
  lw $t9, -88($fp)
  sw $t8, 0($t9)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -96($fp)
  lw $a0, -96($fp)
  lw $a1, -12($fp)
  jal Tree_accept
  sw $v0, -56($fp)
  j L107
L156:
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

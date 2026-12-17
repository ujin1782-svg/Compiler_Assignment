  .text
  .globl main

main:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -52
L52:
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
  jal LL_Start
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
  j L51
L51:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  li $v0, 10
  syscall

Element_Init:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -56
L54:
  sw $a0, -12($fp)
  sw $a1, -16($fp)
  sw $a2, -20($fp)
  sw $a3, -24($fp)
  sw $s0, -28($fp)
  sw $s1, -32($fp)
  sw $s2, -36($fp)
  sw $s3, -40($fp)
  sw $s4, -44($fp)
  sw $s5, -48($fp)
  sw $s6, -52($fp)
  sw $s7, -56($fp)
  lw $t8, -16($fp)
  lw $t9, -12($fp)
  sw $t8, 0($t9)
  lw $t8, -20($fp)
  lw $t9, -12($fp)
  sw $t8, 4($t9)
  lw $t8, -24($fp)
  lw $t9, -12($fp)
  sw $t8, 8($t9)
  li $v0, 1
  lw $s7, -56($fp)
  lw $s6, -52($fp)
  lw $s5, -48($fp)
  lw $s4, -44($fp)
  lw $s3, -40($fp)
  lw $s2, -36($fp)
  lw $s1, -32($fp)
  lw $s0, -28($fp)
  j L53
L53:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Element_GetAge:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L56:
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
  j L55
L55:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Element_GetSalary:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L58:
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
  j L57
L57:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Element_GetMarried:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L60:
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
  j L59
L59:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Element_Equal:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -116
L62:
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
  lw $a0, -16($fp)
  jal Element_GetAge
  sw $v0, -56($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -60($fp)
  lw $a0, -12($fp)
  lw $a1, -56($fp)
  lw $a2, -60($fp)
  jal Element_Compare
  sw $v0, -64($fp)
  li $t8, 1
  sw $t8, -68($fp)
  lw $t8, -64($fp)
  lw $t9, -68($fp)
  xor $t8, $t8, $t9
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  bne $t8, $zero, L12
L13:
  lw $a0, -16($fp)
  jal Element_GetSalary
  sw $v0, -76($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -80($fp)
  lw $a0, -12($fp)
  lw $a1, -76($fp)
  lw $a2, -80($fp)
  jal Element_Compare
  sw $v0, -84($fp)
  li $t8, 1
  sw $t8, -88($fp)
  lw $t8, -84($fp)
  lw $t9, -88($fp)
  xor $t8, $t8, $t9
  sw $t8, -92($fp)
  lw $t8, -92($fp)
  bne $t8, $zero, L9
L10:
  lw $t8, -12($fp)
  lw $t8, 8($t8)
  sw $t8, -96($fp)
  lw $t8, -96($fp)
  bne $t8, $zero, L6
L7:
  lw $a0, -16($fp)
  jal Element_GetMarried
  sw $v0, -100($fp)
  lw $t8, -100($fp)
  bne $t8, $zero, L3
L4:
  li $t8, 0
  sw $t8, -104($fp)
L5:
L8:
L11:
L14:
  lw $v0, -52($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L61
L12:
  li $t8, 0
  sw $t8, -52($fp)
  j L14
L9:
  li $t8, 0
  sw $t8, -52($fp)
  j L11
L6:
  lw $a0, -16($fp)
  jal Element_GetMarried
  sw $v0, -108($fp)
  li $t8, 1
  sw $t8, -112($fp)
  lw $t8, -108($fp)
  lw $t9, -112($fp)
  xor $t8, $t8, $t9
  sw $t8, -116($fp)
  lw $t8, -116($fp)
  bne $t8, $zero, L0
L1:
  li $t8, 0
  sw $t8, -104($fp)
L2:
  j L8
L0:
  li $t8, 0
  sw $t8, -52($fp)
  j L2
L3:
  li $t8, 0
  sw $t8, -52($fp)
  j L5
L61:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

Element_Compare:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -80
L64:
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
  blt $t8, $t9, L15
L16:
L17:
  lw $t8, -68($fp)
  bne $t8, $zero, L24
L25:
  li $t8, 0
  sw $t8, -72($fp)
  lw $t8, -16($fp)
  lw $t9, -64($fp)
  blt $t8, $t9, L18
L19:
L20:
  li $t8, 1
  sw $t8, -76($fp)
  lw $t8, -72($fp)
  lw $t9, -76($fp)
  xor $t8, $t8, $t9
  sw $t8, -80($fp)
  lw $t8, -80($fp)
  bne $t8, $zero, L21
L22:
  li $t8, 1
  sw $t8, -56($fp)
L23:
L26:
  lw $v0, -56($fp)
  lw $s7, -52($fp)
  lw $s6, -48($fp)
  lw $s5, -44($fp)
  lw $s4, -40($fp)
  lw $s3, -36($fp)
  lw $s2, -32($fp)
  lw $s1, -28($fp)
  lw $s0, -24($fp)
  j L63
L15:
  li $t8, 1
  sw $t8, -68($fp)
  j L17
L24:
  li $t8, 0
  sw $t8, -56($fp)
  j L26
L18:
  li $t8, 1
  sw $t8, -72($fp)
  j L20
L21:
  li $t8, 0
  sw $t8, -56($fp)
  j L23
L63:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_Init:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -48
L66:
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
  lw $t8, -48($fp)
  lw $t9, -12($fp)
  sw $t8, 8($t9)
  li $v0, 1
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L65
L65:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_InitNew:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -56
L68:
  sw $a0, -12($fp)
  sw $a1, -16($fp)
  sw $a2, -20($fp)
  sw $a3, -24($fp)
  sw $s0, -28($fp)
  sw $s1, -32($fp)
  sw $s2, -36($fp)
  sw $s3, -40($fp)
  sw $s4, -44($fp)
  sw $s5, -48($fp)
  sw $s6, -52($fp)
  sw $s7, -56($fp)
  lw $t8, -24($fp)
  lw $t9, -12($fp)
  sw $t8, 8($t9)
  lw $t8, -16($fp)
  lw $t9, -12($fp)
  sw $t8, 0($t9)
  lw $t8, -20($fp)
  lw $t9, -12($fp)
  sw $t8, 4($t9)
  li $v0, 1
  lw $s7, -56($fp)
  lw $s6, -52($fp)
  lw $s5, -48($fp)
  lw $s4, -44($fp)
  lw $s3, -40($fp)
  lw $s2, -36($fp)
  lw $s1, -32($fp)
  lw $s0, -28($fp)
  j L67
L67:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_Insert:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -84
L70:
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
  li $t8, 12
  sw $t8, -56($fp)
  lw $a0, -56($fp)
  jal _heapAlloc
  sw $v0, -60($fp)
  li $t8, 0
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  lw $t9, -60($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -68($fp)
  lw $t8, -68($fp)
  lw $t9, -60($fp)
  sw $t8, 4($t9)
  li $t8, 0
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  lw $t9, -60($fp)
  sw $t8, 8($t9)
  lw $t8, -60($fp)
  sw $t8, -76($fp)
  li $t8, 0
  sw $t8, -80($fp)
  lw $a0, -76($fp)
  lw $a1, -16($fp)
  lw $a2, -52($fp)
  lw $a3, -80($fp)
  jal List_InitNew
  sw $v0, -84($fp)
  lw $v0, -76($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L69
L69:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_SetNext:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -48
L72:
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
  j L71
L71:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_Delete:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -152
L74:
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
  li $t8, 0
  sw $t8, -56($fp)
  li $t8, 0
  sw $t8, -60($fp)
  lw $t8, -60($fp)
  addi $t8, $t8, -1
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  sw $t8, -68($fp)
  lw $t8, -12($fp)
  sw $t8, -72($fp)
  lw $t8, -12($fp)
  sw $t8, -76($fp)
  lw $t8, -12($fp)
  lw $t8, 8($t8)
  sw $t8, -80($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -84($fp)
L39:
  li $t8, 1
  sw $t8, -88($fp)
  lw $t8, -80($fp)
  lw $t9, -88($fp)
  xor $t8, $t8, $t9
  sw $t8, -92($fp)
  li $t8, 1
  sw $t8, -96($fp)
  lw $t8, -56($fp)
  lw $t9, -96($fp)
  xor $t8, $t8, $t9
  sw $t8, -100($fp)
  lw $t8, -92($fp)
  lw $t9, -100($fp)
  and $t8, $t8, $t9
  sw $t8, -104($fp)
  lw $t8, -104($fp)
  bne $t8, $zero, L40
L41:
  lw $v0, -52($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L73
L40:
  lw $a0, -16($fp)
  lw $a1, -84($fp)
  jal Element_Equal
  sw $v0, -108($fp)
  lw $t8, -108($fp)
  bne $t8, $zero, L33
L34:
  li $t8, 0
  sw $t8, -112($fp)
L35:
  li $t8, 1
  sw $t8, -116($fp)
  lw $t8, -56($fp)
  lw $t9, -116($fp)
  xor $t8, $t8, $t9
  sw $t8, -120($fp)
  lw $t8, -120($fp)
  bne $t8, $zero, L36
L37:
  li $t8, 0
  sw $t8, -112($fp)
L38:
  j L39
L33:
  li $t8, 1
  sw $t8, -56($fp)
  li $t8, 0
  sw $t8, -124($fp)
  lw $t8, -68($fp)
  blt $t8, $zero, L27
L28:
L29:
  lw $t8, -124($fp)
  bne $t8, $zero, L30
L31:
  li $t8, 0
  sw $t8, -128($fp)
  lw $t8, -128($fp)
  addi $t8, $t8, -555
  sw $t8, -132($fp)
  lw $a0, -132($fp)
  jal _print
  lw $t8, -76($fp)
  sw $t8, -136($fp)
  lw $a0, -72($fp)
  jal List_GetNext
  sw $v0, -140($fp)
  lw $a0, -136($fp)
  lw $a1, -140($fp)
  jal List_SetNext
  sw $v0, -144($fp)
  li $t8, 0
  sw $t8, -148($fp)
  lw $t8, -148($fp)
  addi $t8, $t8, -555
  sw $t8, -152($fp)
  lw $a0, -152($fp)
  jal _print
L32:
  j L35
L27:
  li $t8, 1
  sw $t8, -124($fp)
  j L29
L30:
  lw $a0, -72($fp)
  jal List_GetNext
  sw $v0, -52($fp)
  j L32
L36:
  lw $t8, -72($fp)
  sw $t8, -76($fp)
  lw $a0, -72($fp)
  jal List_GetNext
  sw $v0, -72($fp)
  lw $a0, -72($fp)
  jal List_GetEnd
  sw $v0, -80($fp)
  lw $a0, -72($fp)
  jal List_GetElem
  sw $v0, -84($fp)
  li $t8, 1
  sw $t8, -68($fp)
  j L38
L73:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_Search:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -80
L76:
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
  lw $t8, -12($fp)
  sw $t8, -56($fp)
  lw $t8, -12($fp)
  lw $t8, 8($t8)
  sw $t8, -60($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -64($fp)
L45:
  li $t8, 1
  sw $t8, -68($fp)
  lw $t8, -60($fp)
  lw $t9, -68($fp)
  xor $t8, $t8, $t9
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  bne $t8, $zero, L46
L47:
  lw $v0, -52($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L75
L46:
  lw $a0, -16($fp)
  lw $a1, -64($fp)
  jal Element_Equal
  sw $v0, -76($fp)
  lw $t8, -76($fp)
  bne $t8, $zero, L42
L43:
  li $t8, 0
  sw $t8, -80($fp)
L44:
  lw $a0, -56($fp)
  jal List_GetNext
  sw $v0, -56($fp)
  lw $a0, -56($fp)
  jal List_GetEnd
  sw $v0, -60($fp)
  lw $a0, -56($fp)
  jal List_GetElem
  sw $v0, -64($fp)
  j L45
L42:
  li $t8, 1
  sw $t8, -52($fp)
  j L44
L75:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_GetEnd:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L78:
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
  j L77
L77:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_GetElem:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L80:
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
  j L79
L79:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_GetNext:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -44
L82:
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
  j L81
L81:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

List_Print:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -68
L84:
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
  lw $t8, -12($fp)
  lw $t8, 8($t8)
  sw $t8, -52($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -56($fp)
L48:
  li $t8, 1
  sw $t8, -60($fp)
  lw $t8, -52($fp)
  lw $t9, -60($fp)
  xor $t8, $t8, $t9
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  bne $t8, $zero, L49
L50:
  li $v0, 1
  lw $s7, -44($fp)
  lw $s6, -40($fp)
  lw $s5, -36($fp)
  lw $s4, -32($fp)
  lw $s3, -28($fp)
  lw $s2, -24($fp)
  lw $s1, -20($fp)
  lw $s0, -16($fp)
  j L83
L49:
  lw $a0, -56($fp)
  jal Element_GetAge
  sw $v0, -68($fp)
  lw $a0, -68($fp)
  jal _print
  lw $a0, -48($fp)
  jal List_GetNext
  sw $v0, -48($fp)
  lw $a0, -48($fp)
  jal List_GetEnd
  sw $v0, -52($fp)
  lw $a0, -48($fp)
  jal List_GetElem
  sw $v0, -56($fp)
  j L48
L83:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

LL_Start:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -280
L86:
  sw $a0, -12($fp)
  sw $s0, -16($fp)
  sw $s1, -20($fp)
  sw $s2, -24($fp)
  sw $s3, -28($fp)
  sw $s4, -32($fp)
  sw $s5, -36($fp)
  sw $s6, -40($fp)
  sw $s7, -44($fp)
  li $t8, 12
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
  lw $t8, -52($fp)
  sw $t8, -68($fp)
  lw $a0, -68($fp)
  jal List_Init
  sw $v0, -72($fp)
  lw $t8, -68($fp)
  sw $t8, -76($fp)
  lw $a0, -76($fp)
  jal List_Init
  sw $v0, -72($fp)
  lw $a0, -76($fp)
  jal List_Print
  sw $v0, -72($fp)
  li $t8, 12
  sw $t8, -80($fp)
  lw $a0, -80($fp)
  jal _heapAlloc
  sw $v0, -84($fp)
  li $t8, 0
  sw $t8, -88($fp)
  lw $t8, -88($fp)
  lw $t9, -84($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -92($fp)
  lw $t8, -92($fp)
  lw $t9, -84($fp)
  sw $t8, 4($t9)
  li $t8, 0
  sw $t8, -96($fp)
  lw $t8, -96($fp)
  lw $t9, -84($fp)
  sw $t8, 8($t9)
  lw $t8, -84($fp)
  sw $t8, -100($fp)
  li $t8, 25
  sw $t8, -104($fp)
  li $t8, 37000
  sw $t8, -108($fp)
  li $t8, 0
  sw $t8, -112($fp)
  lw $a0, -100($fp)
  lw $a1, -104($fp)
  lw $a2, -108($fp)
  lw $a3, -112($fp)
  jal Element_Init
  sw $v0, -72($fp)
  lw $a0, -76($fp)
  lw $a1, -100($fp)
  jal List_Insert
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal List_Print
  sw $v0, -72($fp)
  li $t8, 10000000
  sw $t8, -116($fp)
  lw $a0, -116($fp)
  jal _print
  li $t8, 12
  sw $t8, -120($fp)
  lw $a0, -120($fp)
  jal _heapAlloc
  sw $v0, -124($fp)
  li $t8, 0
  sw $t8, -128($fp)
  lw $t8, -128($fp)
  lw $t9, -124($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -132($fp)
  lw $t8, -132($fp)
  lw $t9, -124($fp)
  sw $t8, 4($t9)
  li $t8, 0
  sw $t8, -136($fp)
  lw $t8, -136($fp)
  lw $t9, -124($fp)
  sw $t8, 8($t9)
  lw $t8, -124($fp)
  sw $t8, -100($fp)
  li $t8, 39
  sw $t8, -140($fp)
  li $t8, 42000
  sw $t8, -144($fp)
  li $t8, 1
  sw $t8, -148($fp)
  lw $a0, -100($fp)
  lw $a1, -140($fp)
  lw $a2, -144($fp)
  lw $a3, -148($fp)
  jal Element_Init
  sw $v0, -72($fp)
  lw $t8, -100($fp)
  sw $t8, -152($fp)
  lw $a0, -76($fp)
  lw $a1, -100($fp)
  jal List_Insert
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal List_Print
  sw $v0, -72($fp)
  li $t8, 10000000
  sw $t8, -156($fp)
  lw $a0, -156($fp)
  jal _print
  li $t8, 12
  sw $t8, -160($fp)
  lw $a0, -160($fp)
  jal _heapAlloc
  sw $v0, -164($fp)
  li $t8, 0
  sw $t8, -168($fp)
  lw $t8, -168($fp)
  lw $t9, -164($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -172($fp)
  lw $t8, -172($fp)
  lw $t9, -164($fp)
  sw $t8, 4($t9)
  li $t8, 0
  sw $t8, -176($fp)
  lw $t8, -176($fp)
  lw $t9, -164($fp)
  sw $t8, 8($t9)
  lw $t8, -164($fp)
  sw $t8, -100($fp)
  li $t8, 22
  sw $t8, -180($fp)
  li $t8, 34000
  sw $t8, -184($fp)
  li $t8, 0
  sw $t8, -188($fp)
  lw $a0, -100($fp)
  lw $a1, -180($fp)
  lw $a2, -184($fp)
  lw $a3, -188($fp)
  jal Element_Init
  sw $v0, -72($fp)
  lw $a0, -76($fp)
  lw $a1, -100($fp)
  jal List_Insert
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal List_Print
  sw $v0, -72($fp)
  li $t8, 12
  sw $t8, -192($fp)
  lw $a0, -192($fp)
  jal _heapAlloc
  sw $v0, -196($fp)
  li $t8, 0
  sw $t8, -200($fp)
  lw $t8, -200($fp)
  lw $t9, -196($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -204($fp)
  lw $t8, -204($fp)
  lw $t9, -196($fp)
  sw $t8, 4($t9)
  li $t8, 0
  sw $t8, -208($fp)
  lw $t8, -208($fp)
  lw $t9, -196($fp)
  sw $t8, 8($t9)
  lw $t8, -196($fp)
  sw $t8, -212($fp)
  li $t8, 27
  sw $t8, -216($fp)
  li $t8, 34000
  sw $t8, -220($fp)
  li $t8, 0
  sw $t8, -224($fp)
  lw $a0, -212($fp)
  lw $a1, -216($fp)
  lw $a2, -220($fp)
  lw $a3, -224($fp)
  jal Element_Init
  sw $v0, -72($fp)
  lw $a0, -76($fp)
  lw $a1, -152($fp)
  jal List_Search
  sw $v0, -228($fp)
  lw $a0, -228($fp)
  jal _print
  lw $a0, -76($fp)
  lw $a1, -212($fp)
  jal List_Search
  sw $v0, -232($fp)
  lw $a0, -232($fp)
  jal _print
  li $t8, 10000000
  sw $t8, -236($fp)
  lw $a0, -236($fp)
  jal _print
  li $t8, 12
  sw $t8, -240($fp)
  lw $a0, -240($fp)
  jal _heapAlloc
  sw $v0, -244($fp)
  li $t8, 0
  sw $t8, -248($fp)
  lw $t8, -248($fp)
  lw $t9, -244($fp)
  sw $t8, 0($t9)
  li $t8, 0
  sw $t8, -252($fp)
  lw $t8, -252($fp)
  lw $t9, -244($fp)
  sw $t8, 4($t9)
  li $t8, 0
  sw $t8, -256($fp)
  lw $t8, -256($fp)
  lw $t9, -244($fp)
  sw $t8, 8($t9)
  lw $t8, -244($fp)
  sw $t8, -100($fp)
  li $t8, 28
  sw $t8, -260($fp)
  li $t8, 35000
  sw $t8, -264($fp)
  li $t8, 0
  sw $t8, -268($fp)
  lw $a0, -100($fp)
  lw $a1, -260($fp)
  lw $a2, -264($fp)
  lw $a3, -268($fp)
  jal Element_Init
  sw $v0, -72($fp)
  lw $a0, -76($fp)
  lw $a1, -100($fp)
  jal List_Insert
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal List_Print
  sw $v0, -72($fp)
  li $t8, 2220000
  sw $t8, -272($fp)
  lw $a0, -272($fp)
  jal _print
  lw $a0, -76($fp)
  lw $a1, -152($fp)
  jal List_Delete
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal List_Print
  sw $v0, -72($fp)
  li $t8, 33300000
  sw $t8, -276($fp)
  lw $a0, -276($fp)
  jal _print
  lw $a0, -76($fp)
  lw $a1, -100($fp)
  jal List_Delete
  sw $v0, -76($fp)
  lw $a0, -76($fp)
  jal List_Print
  sw $v0, -72($fp)
  li $t8, 44440000
  sw $t8, -280($fp)
  lw $a0, -280($fp)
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
  j L85
L85:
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

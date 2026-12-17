  .text
  .globl main

main:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -64
L76:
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
  li $t8, 20
  sw $t8, -60($fp)
  lw $a0, -48($fp)
  lw $a1, -60($fp)
  jal BS_Start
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
  j L75
L75:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  li $v0, 10
  syscall

BS_Start:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -184
L78:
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
  jal BS_Init
  sw $v0, -52($fp)
  lw $a0, -12($fp)
  jal BS_Print
  sw $v0, -56($fp)
  li $t8, 8
  sw $t8, -60($fp)
  lw $a0, -12($fp)
  lw $a1, -60($fp)
  jal BS_Search
  sw $v0, -64($fp)
  lw $t8, -64($fp)
  bne $t8, $zero, L0
L1:
  li $t8, 0
  sw $t8, -68($fp)
  lw $a0, -68($fp)
  jal _print
L2:
  li $t8, 19
  sw $t8, -72($fp)
  lw $a0, -12($fp)
  lw $a1, -72($fp)
  jal BS_Search
  sw $v0, -76($fp)
  lw $t8, -76($fp)
  bne $t8, $zero, L3
L4:
  li $t8, 0
  sw $t8, -80($fp)
  lw $a0, -80($fp)
  jal _print
L5:
  li $t8, 20
  sw $t8, -84($fp)
  lw $a0, -12($fp)
  lw $a1, -84($fp)
  jal BS_Search
  sw $v0, -88($fp)
  lw $t8, -88($fp)
  bne $t8, $zero, L6
L7:
  li $t8, 0
  sw $t8, -92($fp)
  lw $a0, -92($fp)
  jal _print
L8:
  li $t8, 21
  sw $t8, -96($fp)
  lw $a0, -12($fp)
  lw $a1, -96($fp)
  jal BS_Search
  sw $v0, -100($fp)
  lw $t8, -100($fp)
  bne $t8, $zero, L9
L10:
  li $t8, 0
  sw $t8, -104($fp)
  lw $a0, -104($fp)
  jal _print
L11:
  li $t8, 37
  sw $t8, -108($fp)
  lw $a0, -12($fp)
  lw $a1, -108($fp)
  jal BS_Search
  sw $v0, -112($fp)
  lw $t8, -112($fp)
  bne $t8, $zero, L12
L13:
  li $t8, 0
  sw $t8, -116($fp)
  lw $a0, -116($fp)
  jal _print
L14:
  li $t8, 38
  sw $t8, -120($fp)
  lw $a0, -12($fp)
  lw $a1, -120($fp)
  jal BS_Search
  sw $v0, -124($fp)
  lw $t8, -124($fp)
  bne $t8, $zero, L15
L16:
  li $t8, 0
  sw $t8, -128($fp)
  lw $a0, -128($fp)
  jal _print
L17:
  li $t8, 39
  sw $t8, -132($fp)
  lw $a0, -12($fp)
  lw $a1, -132($fp)
  jal BS_Search
  sw $v0, -136($fp)
  lw $t8, -136($fp)
  bne $t8, $zero, L18
L19:
  li $t8, 0
  sw $t8, -140($fp)
  lw $a0, -140($fp)
  jal _print
L20:
  li $t8, 50
  sw $t8, -144($fp)
  lw $a0, -12($fp)
  lw $a1, -144($fp)
  jal BS_Search
  sw $v0, -148($fp)
  lw $t8, -148($fp)
  bne $t8, $zero, L21
L22:
  li $t8, 0
  sw $t8, -152($fp)
  lw $a0, -152($fp)
  jal _print
L23:
  li $v0, 999
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L77
L0:
  li $t8, 1
  sw $t8, -156($fp)
  lw $a0, -156($fp)
  jal _print
  j L2
L3:
  li $t8, 1
  sw $t8, -160($fp)
  lw $a0, -160($fp)
  jal _print
  j L5
L6:
  li $t8, 1
  sw $t8, -164($fp)
  lw $a0, -164($fp)
  jal _print
  j L8
L9:
  li $t8, 1
  sw $t8, -168($fp)
  lw $a0, -168($fp)
  jal _print
  j L11
L12:
  li $t8, 1
  sw $t8, -172($fp)
  lw $a0, -172($fp)
  jal _print
  j L14
L15:
  li $t8, 1
  sw $t8, -176($fp)
  lw $a0, -176($fp)
  jal _print
  j L17
L18:
  li $t8, 1
  sw $t8, -180($fp)
  lw $a0, -180($fp)
  jal _print
  j L20
L21:
  li $t8, 1
  sw $t8, -184($fp)
  lw $a0, -184($fp)
  jal _print
  j L23
L77:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

BS_Search:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -132
L80:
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
  li $t8, 0
  sw $t8, -56($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -60($fp)
  lw $t8, -60($fp)
  lw $t8, 0($t8)
  sw $t8, -64($fp)
  lw $t8, -64($fp)
  addi $t8, $t8, -1
  sw $t8, -68($fp)
  lw $t8, -68($fp)
  sw $t8, -64($fp)
  li $t8, 0
  sw $t8, -72($fp)
  li $t8, 1
  sw $t8, -76($fp)
L39:
  lw $t8, -76($fp)
  bne $t8, $zero, L40
L41:
  lw $a0, -12($fp)
  lw $a1, -52($fp)
  lw $a2, -16($fp)
  jal BS_Compare
  sw $v0, -80($fp)
  lw $t8, -80($fp)
  bne $t8, $zero, L42
L43:
  li $t8, 0
  sw $t8, -56($fp)
L44:
  lw $v0, -56($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L79
L40:
  lw $t8, -72($fp)
  lw $t9, -64($fp)
  add $t8, $t8, $t9
  sw $t8, -84($fp)
  lw $t8, -84($fp)
  sw $t8, -88($fp)
  lw $a0, -12($fp)
  lw $a1, -88($fp)
  jal BS_Div
  sw $v0, -88($fp)
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -92($fp)
  li $t8, 4
  sw $t8, -96($fp)
  lw $t8, -88($fp)
  lw $t9, -96($fp)
  mul $t8, $t8, $t9
  sw $t8, -100($fp)
  lw $t8, -100($fp)
  addi $t8, $t8, 4
  sw $t8, -104($fp)
  lw $t8, -92($fp)
  lw $t9, -104($fp)
  add $t8, $t8, $t9
  sw $t8, -108($fp)
  lw $t8, -108($fp)
  lw $t8, 0($t8)
  sw $t8, -52($fp)
  li $t8, 0
  sw $t8, -112($fp)
  lw $t8, -16($fp)
  lw $t9, -52($fp)
  blt $t8, $t9, L24
L25:
L26:
  lw $t8, -112($fp)
  bne $t8, $zero, L27
L28:
  lw $t8, -88($fp)
  addi $t8, $t8, 1
  sw $t8, -116($fp)
  lw $t8, -116($fp)
  sw $t8, -72($fp)
L29:
  lw $a0, -12($fp)
  lw $a1, -52($fp)
  lw $a2, -16($fp)
  jal BS_Compare
  sw $v0, -120($fp)
  lw $t8, -120($fp)
  bne $t8, $zero, L30
L31:
  li $t8, 1
  sw $t8, -76($fp)
L32:
  li $t8, 0
  sw $t8, -124($fp)
  lw $t8, -64($fp)
  lw $t9, -72($fp)
  blt $t8, $t9, L33
L34:
L35:
  lw $t8, -124($fp)
  bne $t8, $zero, L36
L37:
  li $t8, 0
  sw $t8, -128($fp)
L38:
  j L39
L24:
  li $t8, 1
  sw $t8, -112($fp)
  j L26
L27:
  lw $t8, -88($fp)
  addi $t8, $t8, -1
  sw $t8, -132($fp)
  lw $t8, -132($fp)
  sw $t8, -64($fp)
  j L29
L30:
  li $t8, 0
  sw $t8, -76($fp)
  j L32
L33:
  li $t8, 1
  sw $t8, -124($fp)
  j L35
L36:
  li $t8, 0
  sw $t8, -76($fp)
  j L38
L42:
  li $t8, 1
  sw $t8, -56($fp)
  j L44
L79:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

BS_Div:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -76
L82:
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
  li $t8, 0
  sw $t8, -56($fp)
  lw $t8, -16($fp)
  addi $t8, $t8, -1
  sw $t8, -60($fp)
  lw $t8, -60($fp)
  sw $t8, -64($fp)
L48:
  li $t8, 0
  sw $t8, -68($fp)
  lw $t8, -56($fp)
  lw $t9, -64($fp)
  blt $t8, $t9, L45
L46:
L47:
  lw $t8, -68($fp)
  bne $t8, $zero, L49
L50:
  lw $v0, -52($fp)
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L81
L45:
  li $t8, 1
  sw $t8, -68($fp)
  j L47
L49:
  lw $t8, -52($fp)
  addi $t8, $t8, 1
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  sw $t8, -52($fp)
  lw $t8, -56($fp)
  addi $t8, $t8, 2
  sw $t8, -76($fp)
  lw $t8, -76($fp)
  sw $t8, -56($fp)
  j L48
L81:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

BS_Compare:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -80
L84:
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
  blt $t8, $t9, L51
L52:
L53:
  lw $t8, -68($fp)
  bne $t8, $zero, L60
L61:
  li $t8, 0
  sw $t8, -72($fp)
  lw $t8, -16($fp)
  lw $t9, -64($fp)
  blt $t8, $t9, L54
L55:
L56:
  li $t8, 1
  sw $t8, -76($fp)
  lw $t8, -72($fp)
  lw $t9, -76($fp)
  xor $t8, $t8, $t9
  sw $t8, -80($fp)
  lw $t8, -80($fp)
  bne $t8, $zero, L57
L58:
  li $t8, 1
  sw $t8, -56($fp)
L59:
L62:
  lw $v0, -56($fp)
  lw $s7, -52($fp)
  lw $s6, -48($fp)
  lw $s5, -44($fp)
  lw $s4, -40($fp)
  lw $s3, -36($fp)
  lw $s2, -32($fp)
  lw $s1, -28($fp)
  lw $s0, -24($fp)
  j L83
L51:
  li $t8, 1
  sw $t8, -68($fp)
  j L53
L60:
  li $t8, 0
  sw $t8, -56($fp)
  j L62
L54:
  li $t8, 1
  sw $t8, -72($fp)
  j L56
L57:
  li $t8, 0
  sw $t8, -56($fp)
  j L59
L83:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

BS_Print:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -88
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
  li $t8, 1
  sw $t8, -48($fp)
L66:
  li $t8, 0
  sw $t8, -52($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -56($fp)
  lw $t8, -48($fp)
  lw $t9, -56($fp)
  blt $t8, $t9, L63
L64:
L65:
  lw $t8, -52($fp)
  bne $t8, $zero, L67
L68:
  li $t8, 99999
  sw $t8, -60($fp)
  lw $a0, -60($fp)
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
L63:
  li $t8, 1
  sw $t8, -52($fp)
  j L65
L67:
  lw $t8, -12($fp)
  lw $t8, 0($t8)
  sw $t8, -64($fp)
  li $t8, 4
  sw $t8, -68($fp)
  lw $t8, -48($fp)
  lw $t9, -68($fp)
  mul $t8, $t8, $t9
  sw $t8, -72($fp)
  lw $t8, -72($fp)
  addi $t8, $t8, 4
  sw $t8, -76($fp)
  lw $t8, -64($fp)
  lw $t9, -76($fp)
  add $t8, $t8, $t9
  sw $t8, -80($fp)
  lw $t8, -80($fp)
  lw $t8, 0($t8)
  sw $t8, -84($fp)
  lw $a0, -84($fp)
  jal _print
  lw $t8, -48($fp)
  addi $t8, $t8, 1
  sw $t8, -88($fp)
  lw $t8, -88($fp)
  sw $t8, -48($fp)
  j L66
L85:
  move $sp, $fp
  lw $ra, -4($fp)
  lw $fp, -8($fp)
  jr $ra

BS_Init:
  sw $ra, -4($sp)
  sw $fp, -8($sp)
  move $fp, $sp
  addi $sp, $sp, -136
L88:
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
L72:
  li $t8, 0
  sw $t8, -80($fp)
  lw $t8, -12($fp)
  lw $t8, 4($t8)
  sw $t8, -84($fp)
  lw $t8, -64($fp)
  lw $t9, -84($fp)
  blt $t8, $t9, L69
L70:
L71:
  lw $t8, -80($fp)
  bne $t8, $zero, L73
L74:
  li $v0, 0
  lw $s7, -48($fp)
  lw $s6, -44($fp)
  lw $s5, -40($fp)
  lw $s4, -36($fp)
  lw $s3, -32($fp)
  lw $s2, -28($fp)
  lw $s1, -24($fp)
  lw $s0, -20($fp)
  j L87
L69:
  li $t8, 1
  sw $t8, -80($fp)
  j L71
L73:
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
  j L72
L87:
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

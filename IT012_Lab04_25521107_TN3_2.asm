.data
m1:     .asciiz "Thang "
m2:     .asciiz ": "
mt:     .asciiz "Tong: "
mm:     .asciiz "Thang cao nhat: "
lp:     .asciiz "("
rp:     .asciiz ")"
nl:     .asciiz "\n"

reading: .word 1140, 1377, 1569, 1726, 1853, 1960, 2062
         .word 2179, 2326, 2498, 2710, 2957, 3219
usage:   .space 48
# Ma nguon 8 – dien nang tung thang
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang
Loop:
  # >>> thoat neu i == n
  beq  $s2, $s3, Done
  
  # >>> tinh dia chi reading[i]
  sll  $t1, $s2, 2
  add  $t2, $s0, $t1
  
  # >>> $t3 = reading[i], $t4 = reading[i+1]
  lw   $t3, 0($t2)
  addi $t4, $t2, 4
  
  # >>> $t5 = $t4 - $t3 (dien nang thang i+1)
  lw   $t5, 0($t4)
  
  # >>> tinh dia chi usage[i], luu $t5 vao usage[i]
  sub  $t6, $t5, $t3
  add  $t7, $s1, $t1
  sw   $t6, 0($t7)
  
  # >>> 3.3 mo rong chuong trinh
  add  $s4, $s4, $t6
  slt  $t7, $s5, $t6
  beq  $t7, $zero, NoMax
  move $s5, $t6
  addi $s6, $s2, 1
  
  # >>> in “Thang “, i+1, “: ", $t5, xuong dong
NoMax:
  li   $v0, 4
  la   $a0, m1
  syscall
  
  li   $v0, 1
  addi $a0, $s2, 1
  syscall
  
  li   $v0, 4
  la   $a0, m2
  syscall
  
  li   $v0, 1
  move $a0, $t6
  syscall
  
  li   $v0, 4
  la   $a0, nl
  syscall  
  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j    Loop
  
Done:
  li   $v0, 4
  la   $a0, mt
  syscall

  li   $v0, 1
  move $a0, $s4
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 4
  la   $a0, mm
  syscall

  li   $v0, 1
  move $a0, $s6
  syscall

  li   $v0, 4
  la   $a0, lp
  syscall

  li   $v0, 1
  move $a0, $s5
  syscall

  li   $v0, 4
  la   $a0, rp
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall

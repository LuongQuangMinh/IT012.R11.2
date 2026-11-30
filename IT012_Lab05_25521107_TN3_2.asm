# Ma nguon 5 -- bao cao ca nam (du lieu va main)
.data
reading: .word 930, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall
# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
# year_report: $a0 = dia chi reading, $a1 = so thang
#   in tung thang, tra ve $v0 = tong dien nang
year_report:
  # >>> mo dau: cap phat khung, cat $ra va cac $s su dung
  addi $sp, $sp, -24
  
  sw   $s2, 0($sp)
  sw   $s1, 4($sp)
  sw   $s0, 8($sp)
  sw   $ra, 12($sp)
  # >>> chep tham so vao $s, khoi tao i va tong
  add  $s0, $a0, $zero     
  li   $s1, 0              
  li   $s2, 0              

  sw   $a1, 20($sp)        
Loop:
  # >>> thoat neu i == n
  lw   $t0, 20($sp)
  beq  $s2, $t0, Done
  # >>> goi usage voi reading[i], reading[i+1]
  sll  $t1, $s2, 2
  add  $t1, $s0, $t1
  lw   $a0, 0($t1)
  lw   $a1, 4($t1)
  jal  usage
  # >>> giu dien nang cua thang, cong vao tong
  sw   $v0, 16($sp)
  add  $s1, $s1, $v0
  # >>> goi tier, roi goi print_line
  add  $a0, $v0, $zero
  jal  tier
  
  addi $a0, $s2, 1        
  lw   $a1, 16($sp)       
  add  $a2, $v0, $zero    
  
  jal  print_line
  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j    Loop
Done:
  # >>> dat tong vao $v0
  add  $v0, $s1, $zero
  # >>> ket thuc: khoi phuc thanh ghi, giai phong khung
  lw   $s2, 0($sp)
  lw   $s1, 4($sp)
  lw   $s0, 8($sp)
  lw   $ra, 12($sp)
  
  addi $sp, $sp, 24
  jr   $ra
usage:
  sub  $v0, $a1, $a0
  jr   $ra
tier:
  # >>> chep thu tuc tier da viet o Buoc 1.2
  slti $t1, $a0, 101     
  bne  $t1, $zero, bac1

  slti $t1, $a0, 151     
  bne  $t1, $zero, bac2

  slti $t1, $a0, 201     
  bne  $t1, $zero, bac3

  li   $v0, 4            
  jr   $ra

bac1:
  li   $v0, 1
  jr   $ra

bac2:
  li   $v0, 2
  jr   $ra

bac3:
  li   $v0, 3
  jr   $ra
  jr   $ra
# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra

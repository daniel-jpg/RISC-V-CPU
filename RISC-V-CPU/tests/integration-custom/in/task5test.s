.text
addi x5 x0 5
andi x6 x5 3
ori x7 x6 0x10
xori x8 x7 -1
slli x1 x5 2
srli x2 x1 1
srai x9 x1 1
slti x10 x0 1
addi x5 x0 -1
srli x6 x5 1
srai x7 x5 1
slli x8 x5 1
slti x9 x5 0
andi x10 x5 0xFF

add x1 x2 x3
mul x4 x5 x6
sub x7 x8 x9
sll x10 x11 x12
mulh x13 x14 x15
mulhu x16 x17 x18
slt x19 x20 x21
xor x22 x23 x24
srl x25 x26 x27
sra x28 x29 x30
or x31 x1 x2
and x3 x4 x5

beq x1 x2 16
bne x3 x4 -8
blt x5 x6 32
bge x7 x8 0
bltu x9 x10 100
bgeu x11 x12 256

         addi s1, x0, 1
         addi s0, x0, -1
label5:  beq  x0, x0, label1
label6:  bltu x0, s0, label8
label4:  blt  s1, x0, label5
         beq  x0, x0, label6
label3:  beq  s1, s1, label4
label10: beq  s0, s0, end
label2:  blt  x0, s1, label3
label9:  blt  s0, s1, label10
label1:  beq  x0, x0, label2
label8:  bltu s1, s1, label9
         beq  s1, s1, label9
end:     addi s0, x0, 2


lb x5 4(x10)
lh x6 -8(x11)
lw x7 12(x12)
sb x8 16(x13)
sh x9 -4(x14)
sw x10 32(x15)



start:
jal x1 L1
auipc x5 L2
jalr x1 x5 L2
lui x6 L3
jal x0 L3
L1:
auipc x7 L4
jalr x0 x7 L4
L2:
jal x1 L1
L3:
auipc x8 end2
jal x0 end2
L4:
lui x9 end2
jal x0 end2
end2:
jalr x0 x0 0

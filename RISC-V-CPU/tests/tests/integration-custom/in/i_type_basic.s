.text
addi x5  x0 5
andi x6 x5 3
ori  x7 x6 0x10
xori x8 x7 -1

slli x1 x5 2
srli x2 x1 1
srai x9 x1 1
slti x10 x0 1 

addi x5  x0 -1
srli x6 x5 1
srai x7 x5 1
slli x8 x5 1
slti x9 x5 0
andi x10 x5 0xFF
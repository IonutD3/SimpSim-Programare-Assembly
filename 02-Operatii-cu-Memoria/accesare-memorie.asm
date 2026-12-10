load RA, start_sir
load R7, 4
load R2, [RA]
addi RA,RA,R7
load R3, [RA]
addi RA,RA,R7
load R4, [RA]
addi RA,RA,R7
load R5, [RA]
addi RA,RA,R7
load R6, [RA]
addi RA,RA,R7
halt
start_sir: db "acesta este un program demonstrativ"
db 0h

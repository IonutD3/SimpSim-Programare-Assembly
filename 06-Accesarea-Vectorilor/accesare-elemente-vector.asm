load R0, start_sir
load R1, 5
load R2, [R0]
addi R0,R0,R1
load R3, [R0]
addi R0,R0,R1
load R4, [R0]
addi R0,R0,R1
load R5, [R0]
addi R0,R0,R1
load R6, [R0]
stop: halt
start_sir: db "acesta este un program demonstrativ"
db 0h

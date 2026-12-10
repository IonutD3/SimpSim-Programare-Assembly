load R1, sir_caractere
load R2, 0xF0
load R3, 1
load R4, 2
load R0, 0
parcurgere_sir: load RF, [R1]
load R5, [R1]
store R5, [R2]
addi R1, R1, R4
addi R2, R2, R3
jmpEQ RF=R0, stop
jmp parcurgere_sir
stop: halt
sir_caractere: db "acesta este un program demonstrativ"
db 0

load R1, sir_caractere
load R2, 1
load R3, 0
parcurgere_sir: load RF, [R1]
addi R1, R1, R2
load R0, 63h
jmpEQ RF=R0,numara_caracter_c
load R0, 0h
jmpEQ RF=R0, stop
jmp parcurgere_sir
numara_caracter_c: addi R3, R3, R2
jmp parcurgere_sir
stop: halt
sir_caractere: db 10
db "acesta este un program demonstrativ"
db 0h

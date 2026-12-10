load R1, sir_caractere
load R2, 1
load R3, 1
parcurgere_sir: load RF, [R1]
addi R1, R1, R2
load R0, 20h
jmpEQ RF=R0,numara_spatiu
load R0, 0h
jmpEQ RF=R0, stop
jmp parcurgere_sir
numara_spatiu: addi R3, R3, R2
jmp parcurgere_sir
stop: halt
sir_caractere: db "acesta este un program demonstrativ"
db 0h

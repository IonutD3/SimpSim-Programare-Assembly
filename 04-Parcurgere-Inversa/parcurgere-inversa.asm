load R1, sir_caractere
load R2, 1
load R0, 0
inceput_sfarsit: load RF, [R1]
addi R1, R1, R2
jmpEQ RF=R0, decrementare
jmp inceput_sfarsit
decrementare: load R2, -1
addi R1, R1, R2
sfarsit_inceput: addi R1, R1, R2
load RF, [R1]
jmpEQ RF=R0, stop
jmp sfarsit_inceput
stop: halt
sir_caractere: db 10
db "acesta este un program demonstrativ"
db 0h

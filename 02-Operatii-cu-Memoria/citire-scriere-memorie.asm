load R1, 2Ah
store R1, [0xA0]
load R2, 9d
store R2, [0xA2]
load R3, 0101b
store R3, [0xA4]
addi RE, R1, R2
addi RE, RE, R3
halt

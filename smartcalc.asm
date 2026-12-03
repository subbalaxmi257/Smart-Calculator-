; 8085 SmartCalc - arithmetic mini project
; Inputs:
; 3000H = operation code: 01H ADD, 02H SUB, 03H MUL, 04H DIV
; 3001H = operand A (00H-FFH)
; 3002H = operand B (00H-FFH)
; Outputs:
; 3003H = low result byte (or quotient for division)
; 3004H = high result byte (or remainder for division)
; 3005H = status: 00H success, 01H division-by-zero, 02H invalid operation
; Start execution at 2000H.
;
; NOTE: Enter input bytes directly into memory using GNUSim8085's memory editor.
; This program is for unsigned 8-bit operands.

        JMP START

START:  LDA 3005H
        MVI A,00H
        STA 3005H
        LDA 3000H
        CPI 01H
        JZ ADDOP
        CPI 02H
        JZ SUBOP
        CPI 03H
        JZ MULOP
        CPI 04H
        JZ DIVOP
        MVI A,02H
        STA 3005H
        HLT

; ---------- ADDITION: 16-bit result ----------
ADDOP:  LDA 3001H
        MOV B,A
        LDA 3002H
        ADD B
        STA 3003H
        MVI A,00H
        ADC A
        STA 3004H
        HLT

; ---------- SUBTRACTION: low byte + borrow indicator ----------
; For A < B, result is represented modulo 256 in 3003H and 3004H=FFH.
; For A >= B, 3004H=00H.
SUBOP:  LDA 3001H
        MOV B,A
        LDA 3002H
        MOV C,A
        MOV A,B
        SUB C
        STA 3003H
        MVI A,00H
        JNC SUBNOBO
        MVI A,0FFH
SUBNOBO:STA 3004H
        HLT

; ---------- MULTIPLICATION: repeated addition, 16-bit result ----------
; B = multiplicand; C = loop counter; D:E = product high:low.
MULOP:  LDA 3001H
        MOV B,A
        LDA 3002H
        MOV C,A
        MVI D,00H
        MVI E,00H
MULLOOP:MOV A,C
        ORA A
        JZ MULDONE
        MOV A,E
        ADD B
        MOV E,A
        JNC MULNC
        INR D
MULNC:  DCR C
        JMP MULLOOP
MULDONE:MOV A,E
        STA 3003H
        MOV A,D
        STA 3004H
        HLT

; ---------- DIVISION: repeated subtraction ----------
; 3003H = quotient, 3004H = remainder.
; If divisor is zero, status 01H and output bytes FFH.
DIVOP:  LDA 3002H
        ORA A
        JZ DIVZERO
        MOV C,A
        LDA 3001H
        MVI D,00H
DIVLOOP:CMP C
        JC DIVDONE
        SUB C
        INR D
        JMP DIVLOOP
DIVDONE:STA 3004H
        MOV A,D
        STA 3003H
        HLT

DIVZERO:MVI A,0FFH
        STA 3003H
        STA 3004H
        MVI A,01H
        STA 3005H
        HLT

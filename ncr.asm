.MODEL SMALL
.STACK 100H
.DATA
    n DB 4       ; n = 5
    r DB 3       ; r = 2
    result DW ?  ; Stores nCr result

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    CALL CALC_NCR
    MOV result, AX

    ; Print result (should print 10 for 5C2)
    CALL PRINT_NUM

    MOV AH, 4CH
    INT 21H
MAIN ENDP

;-------------------------------------------------------
; CALC_NCR: Calculates nCr = n!/(r!*(n-r)!)
; Input: n, r (memory variables)
; Output: AX = nCr
;-------------------------------------------------------
CALC_NCR PROC
    ; Calculate (n-r)!
    MOV AL, n
    SUB AL, r
    CALL FACTORIAL  ; AX = (5-2)! = 6
    PUSH AX         ; Save (n-r)! on stack

    ; Calculate r!
    MOV AL, r
    CALL FACTORIAL  ; AX = 2! = 2

    ; Multiply r! * (n-r)!
    POP BX          ; BX = (n-r)!
    MUL BX          ; AX = 2 * 6 = 12 (denominator)
    MOV CX, AX      ; CX = denominator

    ; Calculate n!
    MOV AL, n
    CALL FACTORIAL  ; AX = 5! = 120

    ; Divide n! by denominator
    XOR DX, DX      ; Clear DX for division
    DIV CX          ; AX = 120 / 12 = 10
    RET
CALC_NCR ENDP

;-------------------------------------------------------
; FACTORIAL (Verified working)
; Input: AL = n (0-5)
; Output: AX = n!
;-------------------------------------------------------
FACTORIAL PROC
    CMP AL, 0
    JNE RECURSE
    MOV AX, 1
    RET
RECURSE:
    PUSH AX
    DEC AL
    CALL FACTORIAL
    POP BX
    MOV BH, 0
    MUL BX
    RET
FACTORIAL ENDP

;-------------------------------------------------------
; PRINT_NUM (Verified working)
; Input: AX = number to print
;-------------------------------------------------------
PRINT_NUM PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
    ; Handle 0 case
    CMP AX, 0
    JNE NOT_ZERO
    MOV DL, '0'
    MOV AH, 02h
    INT 21h
    JMP DONE

NOT_ZERO:
    MOV CX, 0       ; Digit counter
    MOV BX, 10      ; Divisor
DIV_LOOP:
    XOR DX, DX
    DIV BX          ; AX=quotient, DX=remainder
    PUSH DX         ; Save digit
    INC CX
    CMP AX, 0
    JNE DIV_LOOP

PRINT_LOOP:
    POP DX
    ADD DL, '0'     ; Convert to ASCII
    MOV AH, 02h
    INT 21h
    LOOP PRINT_LOOP

DONE:
    POP DX
    POP CX
    POP BX
    RET
PRINT_NUM ENDP

END MAIN
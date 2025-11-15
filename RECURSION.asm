.MODEL SMALL
.STACK 100H        ; Crucial for recursion (stores return addresses)

.DATA
    N DB 5         ; Input number (5! = 120)
    RESULT DW ?    ; Store result (16-bit)
    MSG DB 'The factorial is: $', 0   ; Message to print

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Call factorial(N)
    MOV AL, N       ; AL = input (5)
    CALL FACTORIAL  ; Result in AX

    ; Store result
    MOV RESULT, AX

    ; Print message
    LEA DX, MSG     ; Load the address of the message
    MOV AH, 09h     ; DOS function 09h to print string
    INT 21h         ; Call DOS interrupt to print string

    ; Print the result (factorial)
    MOV AX, RESULT  ; Load the result into AX
    CALL PRINT_NUM  ; Call to print the number in AX

    ; Exit
    MOV AH, 4CH
    INT 21H
MAIN ENDP

;-------------------------------------------------------
; FACTORIAL Procedure (Recursive)
; Input: AL = n (8-bit)
; Output: AX = n! (16-bit)
; Uses: Stack for recursion
;-------------------------------------------------------
FACTORIAL PROC
    ; Base case: if n == 0, return 1
    CMP AL, 0
    JNE RECURSE
    MOV AX, 1       ; 0! = 1
    RET

RECURSE:
    ; Save n and prepare for recursion
    PUSH AX         ; Save current n (e.g., 5)

    ; Call factorial(n-1)
    DEC AL          ; n = n-1
    CALL FACTORIAL  ; AX = factorial(n-1)

    ; Multiply n * factorial(n-1)
    POP BX          ; Retrieve original n (now in BL)
    MOV BH, 0       ; Clear upper byte (BX = n)
    MUL BX          ; AX = AX * BX (n * factorial(n-1))

    RET
FACTORIAL ENDP        



















 ;-------------------------------------------------------
; PRINT_NUM Procedure (Non-recursive, prints AX)
; Input: AX = number to print
;-------------------------------------------------------
PRINT_NUM PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
    ; Handle case when AX=0
    CMP AX, 0
    JNE NOT_ZERO
    MOV DL, '0'
    MOV AH, 02h
    INT 21h
    JMP PRINT_DONE

NOT_ZERO:
    MOV CX, 0          ; Digit counter
    MOV BX, 10         ; Divisor

DIV_LOOP:
    XOR DX, DX         ; Clear DX for division
    DIV BX             ; AX = AX/10, DX = remainder (digit)
    PUSH DX            ; Save digit (0-9)
    INC CX             ; Count digits
    CMP AX, 0
    JNE DIV_LOOP       ; Continue until AX=0

PRINT_LOOP:
    POP DX             ; Get digit from stack
    ADD DL, '0'        ; Convert to ASCII
    MOV AH, 02h        ; Print character function
    INT 21h
    LOOP PRINT_LOOP

PRINT_DONE:
    POP DX
    POP CX
    POP BX
    RET
PRINT_NUM ENDP

END MAIN

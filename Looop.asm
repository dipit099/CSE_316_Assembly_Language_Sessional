.MODEL SMALL
.STACK 100H
.DATA

ARRAY DB 6,2,3,4,5,9  
MSG DB 'HI PLS ENTER HOW MANY NUMBERS$'
MSG2 DB 'ENTERED NUMBERS=$'
NEWLINE DB 13, 10, '$' 
ARRAY_SIZE DW 6
      

INPUT_ARRAY DB 6 DUP(?)

.CODE
MAIN PROC
    
    MOV AX,@DATA
    MOV DS,AX
           
    MOV AH,9
    LEA DX,MSG 
    INT 21H     
        
     
    ;;TAKE INPUT A CHAR
    MOV AH,1
    INT 21H
    MOV BL,AL ; AL E STORE HBE AMR INPUT TA  
    
      
    MOV AH,9
    LEA DX,NEWLINE 
    INT 21H 
          
    
    
   
    
    ;;CPONVERT CHAR TO A  INTEGER  
    CALL  PRINT_INTEGER 
    
    CALL BUBBLE_SORT
                    
                    
    CALL PRINT_ARRAY

    MOV AH,4CH
    INT 21H
      
       
MAIN ENDP      

   


BUBBLE_SORT PROC
   
    MOV SI, 0          ; SI = outer index (16-bit)

OUTER_LOOP:
    MOV DI, SI         ; DI = inner index (starts at SI+1)
    INC DI
    

INNER_LOOP:
    ; Load elements using 16-bit addressing
    MOV AL, ARRAY[SI]  ; AL = current element
    MOV BL, ARRAY[DI]  ; BL = next element

    ; Compare and conditionally swap
    CMP AL, BL
    JBE NO_SWAP        ; Skip if AL <= BL

    ; ===== SWAP CODE =====
    MOV ARRAY[DI], AL  ; Move AL to next position
    MOV ARRAY[SI], BL  ; Move BL to current position
   

NO_SWAP:
  
  
    INC DI            ; Decrement inner counter
    CMP DI,6 
    
    JB INNER_LOOP     ; Repeat until DX=0

  
    INC SI  
    CMP SI,6 
    
    JB OUTER_LOOP     
    
    RET        
    
BUBBLE_SORT ENDP








PRINT_ARRAY PROC
    MOV CX, ARRAY_SIZE
    MOV SI, 0

PRINT_LOOP:
    ; Print element (convert to ASCII)
    MOV DL, ARRAY[SI]
    ADD DL, '0'           ; Convert number to ASCII
    MOV AH, 2
    INT 21H

    ; Print space separator
    MOV DL, ' '
    INT 21H

    INC SI                ; Next element...1 KOR KORE INCREASE
    LOOP PRINT_LOOP

    ; Print newline
    MOV AH, 9
    LEA DX, NEWLINE
    INT 21H

    RET
PRINT_ARRAY ENDP

  
  
PRINT_INTEGER PROC
          
   ;;LETS PRINT A OUTPUT STATEMENT       
    MOV AH,9
    LEA DX,MSG2 
    INT 21H 
    

    MOV AH, 2
    MOV DL, BL      ; DL = '5' (ASCII)
    INT 21H    
    
    MOV AH,9
    LEA DX,NEWLINE 
    INT 21H 
          
                       
    RET                  
PRINT_INTEGER ENDP 




        
END MAIN
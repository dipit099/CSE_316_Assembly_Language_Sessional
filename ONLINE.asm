

.MODEL SMALL
.STACK 100H

.DATA 
NEWLINE DB 13, 10, '$'
ARRAY DW 9 DUP(0)

SIZE DW ?
SEARCH DW ?



.CODE
MAIN PROC   
    
    MOV AX,@DATA
    MOV DS,AX    
    
    

    ;;INT INPUT
    MOV AH,1
    INT 21H     
    
    ;; AL E INPUT ASHBE
    SUB AL,30H
    
    XOR AH,AH     
    MOV SIZE,AX
    
    ;;NEWLINE              
                  
    MOV AH,9
    LEA DX,NEWLINE 
    INT 21H 
    
    
    
    CALL TAKE_INPUT  
    
    MOV AH,9
    LEA DX,NEWLINE 
    INT 21H 
    
    ;TAKE ANOTHER INPUT FOR SEARCH
    ;;INT INPUT
    MOV AH,1
    INT 21H     
    
    ;; AL E INPUT ASHBE
    SUB AL,30H
    
    XOR AH,AH  
    MOV SEARCH,AX
    
    
    
    CALL FIND_TIMES  ;;WILL HAVE DX . PRINT IT
    
    
                  
    
   ;;CHECKOUT THE DEBUG CONSOLE FOR DL VALUE TO FIND THE ANS
    
    
    
    ;;GET OUT OF BOX
    MOV AH,4CH    
    
    INT 21H

    
    
    
MAIN ENDP


TAKE_INPUT PROC
    
     MOV SI,0
     
     ;; INPUT TAKE USING JUMP
     
     L1:
        CMP SI,SIZE
        JNE L2   
        JE L3
       
       
     L2:
        MOV AH,1
        INT 21H     
        
        ;; AL E INPUT ASHBE
        SUB AL,30H
        
        XOR AH,AH  
        MOV ARRAY[SI],AX  ;;ARRAY[SI] R MODDHE CHAR DUKHSE
        INC SI
        JMP L1
        
    
     L3:
        RET
    
    
      
  
  
  
TAKE_INPUT ENDP 
 
 
 
 
FIND_TIMES PROC 
    
     MOV SI,0 
     MOV DX,0
     
     
     L4: 
        CMP SI,SIZE
        JNE L5
        JE L7
       
       
     L5:
        
        MOV CX,SEARCH     
        MOV BX,ARRAY[SI] 
        XOR BH,BH
     
        
        CMP CX,BX
        JE L6  ;; TO INCREASE COUNT  
        INC SI  
        JMP L4
        
        
        
     L6:
        INC DX  ;; INCREASING COUNT
        INC SI
        JMP L4
    
     L7:
        RET
    
    
FIND_TIMES ENDP
 
 
 
 
 
 
 

END MAINAIN
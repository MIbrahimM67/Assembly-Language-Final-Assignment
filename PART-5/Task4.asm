dosseg
.model small
.stack 100h

.data
series db '1','2','3','4','5','$'
st1 db 'The sum of even numbers is : $'
st2 db 'The sum of odd number is : $'
evensum db 0
oddsum db 0
.code 
    main proc 
    mov ax,@data
    mov ds,ax
    lea si,series
    repeat:
    mov bl,[si]
    cmp bl,'$'
    je endprog
    sub bl,48
    test bl, 1   ; it  Performs bitwise AND with 1 (i studied this function from internet)
    jz even1  ; it checks if the least significant bit is zero, if it is zero then it the number is even else its odd
    add oddsum,bl
    inc si 
    jmp repeat
    even1:
    add evensum,bl
    inc si 
    jmp repeat  

    endprog:
    mov dx,offset st1 
    mov ah,9
    int 21h 

    mov dl,evensum 
    add dl,48
    mov ah,2
    int 21h 

    mov dl,10
    mov ah,2
    int 21h 

    mov dx,offset st2
    mov ah,9
    int 21h 

    mov dl,oddsum
    add dl,48
    mov ah,2
    int 21h 

    mov dl,10
    mov ah,2
    int 21h 

    mov ah,4ch
    int 21h 
     main endp

     end main 




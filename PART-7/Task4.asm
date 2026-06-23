dosseg
.model small
.stack 100h
.data
st1 db 'Enter first number: $'
st2 db 'Enter Second Numbder: $'
st3 db "lcm Of these 2 Numbers is : $"
num1 db ?
num2 db ?
hcf db ?
lcm db ?
.code 

    main proc 
    mov ax,@data
    mov ds,ax

    mov dx,offset st1 ; displaying first string
    mov ah,9
    int 21h 

    mov ah,1 ; taking input
    int 21H
    sub al,48 ; handling ascii
    mov num1,al  

    mov dl,10
    mov ah,2
    int 21h


    mov dx,offset st2 ; displaying 2nd string 
    mov ah,9
    int 21h 

    mov ah,1 ;taking 2nd input 
    int 21H
    sub al,48 ; handling ascii
    mov num2,al  

    mov dl,10
    mov ah,2
    int 21h
    mov ax,0
    mov al,num1 ; moving num1 into al
    mov bl,num2 ; moving num2 into bl

    repeatme:
    mov hcf,al ; storing the quotient in gcd
    cmp bl,0
    je endprog
    xor dx, dx   ; Clear DX for division
    div bl  ; dividing 
    mov al,0    ; clearing al to avoid garbage values
    mov al, bl ; 2nd number becomes first number 
    mov bl, ah ; remainder becomes the 2nd number 
    mov ah,0 ; clearing ah to avoid garbage values
    jmp repeatme

    endprog:
    mov al,0
    mov bl,0
    mov al,num1
    mov bl,num2
    mul bl     ; AX = num1 * num2
    mov bl,hcf
    div bl      ; AX = (num1 * num2) / GCD
    mov lcm,al
   mov dx,offset st3
    mov ah,9
    int 21h 
    mov dl,lcm ; moving the result into dl for display
   add dl,48
    mov ah,2
    int 21H

    mov ah,4ch
    int 21h 

    main endp 

    
    end main 

    

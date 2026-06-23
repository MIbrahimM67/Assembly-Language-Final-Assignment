dosseg
.model small
.stack 100h
.data
st1 db 'Enter the number: $'
st2 db 'Number of ones are: $'
st3 db 'Number of Zeros are: $'
num db ?

numofones db 0 
numofzeros db 0
.code  
    main proc 
    mov ax,@data
    mov ds,ax
    mov dx,offset st1
    mov ah,9
    int 21h 

        mov ah,1 ; taking the input 
        int 21H
        mov num,al
        sub num,48
        mov cl,8
        repeat:
        shr num,1 ; shifting one bit to right
        jc onedetected ; if carry flag is one, it means one is detected so we jump to onesdetected section
        inc numofzeros ; otherwise its zero
        dec cl
        cmp cl,0 ; repeating the processs 8 times
        jg repeat
        je endprog
        onedetected:
        inc numofones
        dec cl
        cmp cl,0
        jg repeat
        je endprog
        
        endprog:
        mov dl,10
        mov ah,2
        int 21h

    mov dx, offset st2
    mov ah,9
    int 21h 

    mov dl,numofones
    add dl,48
    mov ah,2
    int 21h



    mov dl,10
    mov ah,2
     int 21h
    mov dx,offset st3
    mov ah,9
    int 21h 

    mov dl,numofzeros
    add dl,48
    mov ah,2
    int 21h



        mov ah,4ch
        int 21h
        main endp 
    end main

        
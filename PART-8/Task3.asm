dosseg
.model small
.stack 100h
.data
Array1 db '1','3','5','$'
st1 db 'Enter the number : $'
st2 db "Number found at position: $"
st3 db "not found $"
num db ?
count db 0
.code

    main proc 
    mov ax,@data
    mov ds,ax

    mov dx,offset st1
    mov ah,9
    int 21h
    mov ah,1
    int 21h
    mov num,al
    sub num,48
    mov dl,10
    mov ah,2
    int 21h
   lea dx,array1
   mov si,dx
   mov bl,0
   mov ax,0

   repeat:
    mov al,[si]
    cmp al,'$'
    je skip
    sub al,48
    cmp al,num
    je found
    inc si
    inc bl
    inc count 
    jmp repeat
    found:
    mov dx,offset st2
    mov ah,9
    int 21h
    mov dl,bl
    add dl,49 ; adding 1 to the index position so it starts with 1 instead of 0
    mov ah,2
    int 21h
    jmp endprog
    skip:
    mov dx,offset st3
    mov ah,9
    int 21h
    endprog:
    mov ah,4ch
    int 21h

    main endp
end main


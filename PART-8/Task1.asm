dosseg
.model small
.stack 100h
.data
Array1 db '1','2','5','$'
st1 db 'The sum of the array is: $'
.code

    main proc 
    mov ax,@data
    mov ds,ax

    mov dx,offset st1
    mov ah,9
    int 21h

   lea dx,array1
   mov si,dx
   mov bl,0
   mov ax,0

   repeat:
    mov al,[si]
    cmp al,'$'
    je endprog
    sub al,48
    add bl,al
    inc si 
    jmp repeat

    endprog:
    mov dl,bl
    add dl,48
    mov ah,2
    int 21h
    mov ah,4ch
    int 21h

    main endp
end main


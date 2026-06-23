dosseg
.model small
.stack 100h
.data
Array1 db '1','3','5','$'
st1 db 'The Average of the array is: $'
count db 0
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
    inc count 
    jmp repeat

    endprog:
    mov al,bl
    mov bl,count
    div bl 
    add al,48
    mov dl,al
    mov ah,2
    int 21h
    mov ah,4ch
    int 21h

    main endp
end main


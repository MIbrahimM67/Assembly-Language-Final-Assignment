dosseg
.model small
.stack 100h

.data
st1 db "Enter the character string: $"

.code 
    main proc
    mov ax,@data
    mov ds,ax
    mov dx, offset st1
    mov ah,9
    int 21h
    mov bl,0
    mov cl,0
    mov ax,0
    repeat:
    mov ah,1
    int 21h
    mov bl,al
    cmp bl,13
    je endprog
    sub bl,48
   
    push bx
    inc cl
    jmp repeat

    endprog:
    mov dl,10
    mov ah,2
    int 21h

    pop bx
    mov dl,bl
    add dl,48
    mov ah,2
    int 21h

    repeat2:
    pop bx
    mov dl,bl
    add dl,48
    cmp cl,2
    jne skip
    mov ah,2
    int 21h
    skip:
    dec cl
    cmp cl,0
    jg repeat2

    mov ah,4ch
    int 21h

    main endp 
end main 

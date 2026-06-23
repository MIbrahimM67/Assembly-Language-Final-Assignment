dosseg
.model small
.stack 100h

.data
st1 db "Enter A Character: $"
.code
    main proc
    mov ax,@data
    mov ds,ax
    mov dx,offset st1
    mov ah,9
    int 21h

    mov ah,1
    int 21h
    mov bl,al
    cmp bl,65
    jl endprog
    
    cmp bl,90
    jg endprog

    mov dl,10
    mov ah,2
    int 21h

    mov dl,bl
    mov ah,2
    int 21h


    endprog:
    mov ah,4ch
    int 21h

    main endp 

    end main 
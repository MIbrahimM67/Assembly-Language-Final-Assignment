dosseg
.model small
.stack 100h

.data
st1 db "Enter A Nnumber: $"
var1 db 1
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
    sub bl,48

    mov dl,10
    mov ah,2
    int 21h
    mov cl,var1
    inner:
    mov dl,'*'
    mov ah,2
    int 21h

    dec cl
    cmp cl,0
    jg inner
    jle outer

    outer:
    mov dl,10
    mov ah,2
    int 21h
    dec bl
    cmp bl,0
    jle endprog
    inc var1
    mov cl,var1
    jmp inner

    endprog:
    mov ah,4ch
    int 21h

    main endp
    end main



    


    
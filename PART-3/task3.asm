dosseg
.model small
.stack 100h

.data
var1 db ?
var2 db ?
var3 db ?
var4 db 11
.code

    main proc 
    mov ax,@data
    mov ds,ax

    mov dl,'?'
    mov ah,2
    int 21h

    mov ah,1
    int 21h
    mov var1,al

    mov ah,1
    int 21h
    mov var2,al


    mov ah,1
    int 21h
    mov var3,al

    mov dl,10
    mov ah,2
    int 21h

    mov cl,var4
    mov bl,11

    inner:
    cmp bl,6
    je print
    jmp skip
    print:
    cmp cl,8
    jne skip
    mov dl,var1
    mov ah,2
    int 21h
    mov dl,var2
    mov ah,2
    int 21h
    mov dl,var3
    mov ah,2
    int 21h
    sub cl,3
    skip:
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
    mov cl,var4
    jmp inner

     endprog:
    mov ah,4ch
    int 21h

    main endp
    end main


        


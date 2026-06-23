dosseg
.model small
.stack 100h

.data
st1 db "Enter A hex Digit: $"
st2 db "In Decimal it is : $ "
st3 db "Do you want to enter again?: $"
.code
    main proc
    mov ax,@data
    mov ds,ax 
    restart:
    mov dl,10
    mov ah,2
    int 21h
    mov dx,offset st1
    mov ah,9
    int 21h

    mov ah,1
    int 21h
    mov bl,al
    
    mov dl,10
    mov ah,2
    int 21h

    cmp bl,65
    jl print
    sub bl,17
    cmp bl,53
    jg endprog
    mov dx,offset st2
    mov ah,9
    int 21h

    mov dl,49
    mov ah,2
    int 21h
    print:
    mov dl,bl
    mov ah,2
    int 21h
    
    endprog:
    mov dl,10
    mov ah,2
    int 21h
    mov dx,offset st3
    mov ah,9
    int 21h
    mov ah,1
    int 21h
    mov bl,al
    cmp bl,'y'
    je restart
    cmp bl,'Y'
    je restart
    mov ah,4ch
    int 21h

    main endp
end main
    
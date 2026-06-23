dosseg
.model small
.stack 100h

.data

.code

main proc
    mov bl,0
    mov cx,127
newline:
    inc cx
    mov dl,cl
    mov ah,2
    int 21h

    mov dl,32
    mov ah,2
    int 21h
    inc bl
    cmp cx,256
    je endprog
    cmp bl,10
    je further
    jne newline

further:
    mov dl,10
    mov ah,2
    int 21h
    mov bl,0
    jmp newline

endprog:
    mov ah,4ch
    int 21h

main endp
end main

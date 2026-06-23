dosseg
.model small
.stack 100h
.data
.code 
    main proc 
    call PRINTSTAR ; call the procedure

        mov ah,4ch
        int 21h
    main endp

    PRINTSTAR proc
    mov bl,10
    newline: ; outer loop
    mov cx,10
    mov ah,2
    mov dl,'*'
    print:
    int 21h
    loop print ; runs 10 times as cx is 10
    mov dl,10 ; for new line
    mov ah,2
    int 21h
    dec bl ; decrements the bl
    cmp bl,0
    jg newline
    ret

    PRINTSTAR endp

    end main

dosseg
.model small
.stack 100h
.data
.code 
    main proc 
    call PRINTSTAR

        mov ah,4ch
        int 21h
    main endp

    PRINTSTAR proc
    mov cx,10
    mov ah,2
    mov dl,'*'
    print:
    int 21h
    loop print
    ret

    PRINTSTAR endp

    end main

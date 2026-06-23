dosseg
.model small
.stack 100h

.data
st1 db "Enter the line: $"
st2 db "The number of characters $"
st3 db " Are : $ "
line db 128 dup('$')
counter db 48
.code
    main proc
    mov ax,@data
    mov ds,ax
    mov dx,offset st1
    mov ah,9
    int 21h

    mov dx,offset line
    mov ah,0ah ; we can also use 0, but using oah for proper input handling
    int 21h


    mov si,offset line + 2 ; moving 2 digits forward to access the string properly
    looop:
    mov al,[si]
    cmp al,'$'
    je endprog
    inc si
    inc counter
    jmp looop

    endprog:
    mov dl,10
    mov ah,2
    int 21h
    dec counter
    mov dx,offset st2
    mov ah,9
    int 21h


    mov dx,offset st3
    mov ah,9
    int 21h

    mov dl,counter
    mov ah,2
    int 21h


    mov ah,4ch
    int 21h

    main endp 
    end main

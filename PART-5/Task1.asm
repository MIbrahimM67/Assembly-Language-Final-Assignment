dosseg
.model small
.stack 100h

.data
    st1 db " is even possitive $"
    st2 db " is even negative $"
    st3 db " is Odd possitive $"
    st4 db " is odd Negative $"
    numbers  db '1','2','4','$'

.code

    main proc 

    mov ax,@data
    mov ds,ax
    lea si,numbers 
    repeat:
    mov bl,[si]
    cmp bl,'$'
    je endprog
    sub bl,48
    mov dl,bl
    add dl,48 
    mov ah,2
    int 21h
    test bl, 1   ; it  Performs bitwise AND with 1 to check if the number is even or odd
    jz even1
    mov bl,[si]
    sub bl,48
    shr bl,1 
    JS  oddnegative
    mov dx,offset st3
    mov ah,9
    int 21h 
    inc si
     mov bl,0
     mov dl,10
     mov ah,2
     int 21h
    jmp repeat 
    oddnegative:
    mov dx,offset st4
    mov ah,9
    int 21h 
    inc si 
     mov dl,10
     mov ah,2
     int 21h
    jmp repeat

    even1:
    mov bl,[si]
    sub bl,48
    shr bl,1 
    JS  evennegative
    mov dx,offset st1
    mov ah,9
    int 21h 
    inc si
    mov bl,0
     mov dl,10
     mov ah,2
     int 21h
    jmp repeat 
    evennegative:
    mov dx,offset st2
    mov ah,9
    int 21h 
    inc si 
     mov bl,0
      mov dl,10
     mov ah,2
     int 21h
    jmp repeat


    endprog:
    mov ah,4ch
    int 21h

    main endp

    end main

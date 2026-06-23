dosseg
.model small
.stack 100h
.data
Array1 db '1','3','3','4','5','6','$'
st1 db 'Smallest num is: $'
st2 db "largest num is: $"
smallnum db ?
largenum db ?
count db 0
.code

    main proc 
    mov ax,@data
    mov ds,ax




     lea dx,array1
   mov si,dx
   mov bl,0
   mov ax,0
    mov al,[si]
 mov smallnum,al
 sub smallnum,48
 mov largenum,al
 sub largenum,48
   repeat:
    mov al,[si]
    cmp al,'$'
    je endprog
    sub al,48
    cmp al,smallnum
    jl less
    cmp al,largenum
    jg greater
    inc si
    jmp repeat
        

    less:
    mov smallnum,al
    inc si
    jmp repeat
    greater:
    mov largenum,al
    inc si
    jmp repeat 

    endprog:
    mov dx,offset st1
    mov ah,9
    int 21h
    mov dl,smallnum
    add dl,48 
    mov ah,2
    int 21h

    mov dl,10
    mov ah,2
    int 21h

    mov dx,offset st2
    mov ah,9
    int 21h
    mov dl,largenum
    add dl,48 
    mov ah,2
    int 21h

    mov ah,4ch
    int 21h

    main endp
end main
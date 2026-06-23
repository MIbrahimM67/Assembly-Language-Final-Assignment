dosseg
.model small
.stack 100h
.data
Array1 db '1','3','3','4','5','6','$'
st1 db 'Enter the number : $'
st2 db "Number of occurences: $"
num db ?
count db 0
.code

    main proc 
    mov ax,@data
    mov ds,ax

    mov dx,offset st1
    mov ah,9
    int 21h
    mov ah,1
    int 21h
    mov num,al
    sub num,48
    mov dl,10
    mov ah,2
    int 21h
   lea dx,array1
   mov si,dx
   mov bl,0
   mov ax,0

   repeat:
    mov al,[si]
    cmp al,'$'
    je endprog
    sub al,48
    cmp al,num
    jne skip
    inc bl
    skip:
    inc si
    inc count 
    jmp repeat
        
    endprog:
    mov dx,offset st2
    mov ah,9
    int 21h
    mov dl,bl
    add dl,48 ;
    mov ah,2
    int 21h
    mov ah,4ch
    int 21h

    main endp
end main


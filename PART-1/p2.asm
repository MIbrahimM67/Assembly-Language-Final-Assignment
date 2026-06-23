dosseg
.model small
.stack 100h
.data
st1 db "Enter the Character: $"
st2 db "You Entered: $"
.code
 main proc
    mov ax,@data
    mov ds,ax
    mov dx,offset st1 ; printing first string
    mov ah,9
    int 21h
    
    mov ah,1 ; taking the input
    int 21h
    mov bl,al ; storing it in bl
    mov dl,10
    mov ah,2
    int 21h

   

    mov dx,offset  st2  ; printing st2
    mov ah,9
    int 21h
    
    mov dl,bl ; moving the entered digit into dl
    mov ah,2 
    int 21h

    mov ah,4ch
    int 21h

    main endp
end main

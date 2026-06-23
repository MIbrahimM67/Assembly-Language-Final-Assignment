dosseg
.model small
.stack 100h
.data
st1 db "Enter the first three inititals: $"
var db ?
.code 
main proc 

mov ax,@data
    mov ds,ax
    mov dx,offset st1 ; printing first string
    mov ah,9
    int 21h

        mov ah,1 ; taking first input
        int 21h
        mov bl,al

        mov ah,1 ; taking 2nd input
        int 21h
        mov cl,al

        mov ah,1 ; taking third input
        int 21h
        mov var,al

        mov dl,10 ; inserting space
        mov ah,2
        int 21h

        mov dl,bl ; to display first initial
        mov ah,2
        int 21h

        mov dl,10
        mov ah,2
        int 21h

        mov dl,cl ; to display 2wnd initial
        mov ah,2
        int 21h

         mov dl,10
        mov ah,2
        int 21h

        mov dl,var ; to display third initial
        mov ah,2
        int 21h

        mov ah,4ch
        int 21h

    main endp
end main
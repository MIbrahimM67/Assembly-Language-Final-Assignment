dosseg
.model small
.stack 100h
.data
st1 db "Enter a Number:  $"
st2 db "Enter A Number Again: $"
st3 db "Sum =  $"
st4 db "sub =  $"
sum db ?
subb db ?
.code

        main proc 
         mov ax,@data
        mov ds,ax
        mov dx,offset st1 ; printing the first string
        mov ah,9
        int 21h

       

        mov ah,1 ; taking input 
        int 21h
        mov bl,al
        sub bl,48
        
        mov dl,10
        mov ah,2
        int 21h


        mov dx,offset st2
        mov ah,9
        int 21h

        mov ah,1 ; taking 2nd input 
        int 21h
        mov cl,al
        sub cl,48
        
        mov dl,10
        mov ah,2
        int 21h

        mov sum,bl
        add sum,cl

        mov subb,bl
        sub subb,cl

        mov dx,offset st3
        mov ah,9
        int 21h

        mov dl,sum
        add dl,48
        mov ah,2
        int 21h

        mov dl,10
        mov ah,2
        int 21h


        mov dx,offset st4
        mov ah,9
        int 21h

        mov dl,subb
        add dl,48
        mov ah,2
        int 21h

        mov ah,4ch
        int 21h

        main endp

    end main
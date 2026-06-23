dosseg
.model small
.stack 100h
.data

.code
    main proc
        mov dl,'I' ; printing first letter
        mov ah,2
        int 21h
        
        mov dl,10 ; next line
        mov ah,2
        int 21h

        mov dl,32 ; space
        mov ah,2
        int 21h

        mov dl,'B' ; 2nd letter
        mov ah,2
        int 21h

        mov dl,10
        mov ah,2
        int 21h

        mov dl,32
        mov ah,2
        int 21h
        mov dl,32
        mov ah,2
        int 21h

        mov dl,'R'  ; 3rd letter
        mov ah,2
        int 21h

        mov dl,10
        mov ah,2
        int 21h

        mov dl,32
        mov ah,2
        int 21h
        mov dl,32
        mov ah,2
        int 21h
        mov dl,32
        mov ah,2
        int 21h

        mov dl,'A' ; 4th letter
        mov ah,2
        int 21h

        mov dl,10
        mov ah,2
        int 21h

        mov dl,32
        mov ah,2
        int 21h
        mov dl,32
        mov ah,2
        int 21h

        mov dl,'H' ; 5th letter
        mov ah,2
        int 21h

        mov dl,10
        mov ah,2
        int 21h

        mov dl,32
        mov ah,2
        int 21h

        mov dl,'I' ; 6th letter
        mov ah,2
        int 21h

        mov dl,10
        mov ah,2
        int 21h

        mov dl,'M' ; 7th letter
        mov ah,2
        int 21h

        mov ah,4ch
        int 21h

     main endp
 end main

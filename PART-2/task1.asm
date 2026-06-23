dosseg
.model small
.stack 100h
.data
st1 db "Enter a Hex Digit: $"
st2 db "IN Decimal: $"
st3 db "Invalid Input! $"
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
        
        mov dl,10
        mov ah,2
        int 21h

        cmp bl,65 ; comparison to check if the input is valid or not
        jl invalid
        jge further
        further:
        cmp bl,70
        jg invalid
        jle process

        invalid:
        mov dx,offset st3
        mov ah,9
        int 21h
        jmp endprog ; if the input is invalid, we end the program

        process:
        mov dx,offset st2
        mov ah,9
        int 21h
        
        mov dl,49
        mov ah,2
        int 21h

        sub bl,17 ; correcting the ascii
        mov dl,bl
        mov ah,2
        int 21h
        
        endprog:
        mov ah,4ch
        int 21h

        main endp
        end main

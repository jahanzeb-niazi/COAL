.386
.model flat, stdcall
.stack 4096

.code

modifyRegisters PROC
    push eax
    push ebx

 
    mov eax, 30h    
    mov ebx, 40h    
    add eax, ebx     

 
    pop ebx           
    pop eax          

    ret
modifyRegisters ENDP

main PROC
    mov eax, 10
    mov ebx, 20
    call modifyRegisters

    
main ENDP
END main
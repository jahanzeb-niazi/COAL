.386
.model flat, stdcall
.stack 4096
.data
score DWORD 50

.code
main PROC
    lea esi, score     
    mov eax, 30        

    call addMixed

    mov eax, score    
    ret
main ENDP

addMixed PROC
    mov ebx, [esi]     
    add ebx, eax      
    mov [esi], ebx     
addMixed ENDP

END main
.386
.model flat, stdcall
.code

main PROC
    push 150  ;score         
    push 5    ;level     
    push 42    ;key        
    call check_unlock
    ret
main ENDP

check_unlock PROC
    push ebp
    mov ebp, esp
    
    mov eax, [ebp+16]   
    cmp eax, 100
    jl failed
    
    mov eax, [ebp+8]   
    cmp eax, 42
    jne failed
    
    mov eax, 1  
    jmp done
    
failed:
    mov eax,0
    
done:
    pop ebp
    ret
check_unlock ENDP

END main
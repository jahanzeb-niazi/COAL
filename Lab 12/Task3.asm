.386
.model flat, stdcall
.stack 4096

.code

funcB PROC
push ebp
mov ebp,esp

mov eax,[ebp+16]
add eax,[ebp+12]
pop ebp
ret
funcB ENDP

funcA PROC
call funcB
ret
funcA ENDP


main PROC
mov eax,10
mov ebx,20
push eax
push ebx
call funcA
add esp,8
main ENDP
END main
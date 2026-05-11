.386
.model flat, stdcall
.stack 4096
.code

addFunc PROC
push ebp
mov ebp,esp

mov eax,[ebp+12]
add eax,[ebp+8]

pop ebp
ret
addFunc ENDP

main PROC
mov eax,8
mov ebx,10
push eax
push ebx
call addFunc
add esp,8
main ENDP
END main
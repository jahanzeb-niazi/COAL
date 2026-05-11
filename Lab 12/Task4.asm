.386
.model flat, stdcall
.stack 4096

.data
health  DWORD 50
damage DWORD 10
heal DWORD 5

.code
applyHeal PROC
push ebp
mov ebp,esp

mov eax,[ebp+16]
add eax,[ebp+8]
mov health,eax
mov [ebp+16],eax

pop ebp
ret
applyHeal ENDP

applyDamage PROC
push ebp
mov ebp,esp

mov eax,[ebp+16]
sub eax,[ebp+12]
mov health,eax
mov [ebp+16],eax

pop ebp
ret
applyDamage ENDP

main PROC

push health
push damage 
push heal
call applyDamage
call applyHeal
add esp,12
main ENDP
END main
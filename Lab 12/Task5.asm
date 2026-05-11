.386
.model flat,stdcall
.stack 4096

.data
attack DWORD 100
defence DWORD 50
bonus DWORD 20

.code

applyDefence PROC
sub eax,[esp+16]
ret
applyDefence ENDP

applyBonus PROC
add eax,[esp+8]
call applyDefence
ret
applyBonus ENDP

baseAttack PROC
mov eax,[esp+12]
call applyBonus
ret
baseAttack ENDP

main PROC
push attack
push defence
push bonus
call baseAttack
add esp,12
main ENDP
END main

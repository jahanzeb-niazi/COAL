.386
.model flat, stdcall
.stack 4096

.data
score DWORD 100
key DWORD 6
level DWORD 5


.code

unlockLevel PROC
push ebp
mov ebp,esp
mov ebx, [ebp+24]
add ebx,1
mov [ebp+24],ebx
mov level,ebx
mov eax,1
pop ebp
ret
unlockLevel ENDP

checkKey PROC
push ebp
mov ebp,esp
mov ebx,[ebp+20]
cmp ebx,6
jne end_key
call unlockLevel
jmp eend_key
end_key:
mov eax,0
eend_key:
pop ebp
ret
checkKey ENDP

checkScore PROC
push ebp
mov ebp,esp
mov ebx,[ebp+16]
cmp ebx,100
jl end_score
call checkKey
jmp eend_score
end_score:
mov eax ,0
eend_score:
pop ebp
ret
checkScore ENDP

main PROC
push score
push key
push level

call checkScore

main ENDP
END main
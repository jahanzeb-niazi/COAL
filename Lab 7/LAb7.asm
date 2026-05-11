.386
.model flat, stdcall
.stack 4096
.data
shield DB 75
power DB 10,15,25,30,40
treasure DW 1000,2000,3000
.code
main proc
;TASK 1
;mov AL , shield
;add al,30
;mov shield,al


;TASK 2
;mov esi,offset power
;mov ecx,5
;lop:
;mov al,[esi]
;add al,5
;mov [esi],al
;inc esi
;LOOP lop
;mov bl,[power+2]

;TASK 3
mov ebx,offset treasure
mov ecx,3
mov edx,0
lop:
mov ax,[ebx]
add dx,ax
add ebx,2
LOOP lop

main endp
end main
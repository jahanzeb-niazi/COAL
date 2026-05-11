.386
.model flat, stdcall
.stack 4096
.data

yourHealth DW 120
enemyHealth DW 95
noOfAttacks DW 7
task2enemyHealth DW 100

.code
main PROC

;TASK 1
mov ax,yourHealth
mov bx,enemyHealth
;cmp ax,bx
;jge VictoryAdvantage
;jl DangerZone

;VictoryAdvantage:
;sub bx,ax
;neg bx
;mov AX,1
;jmp next

;DangerZone:
;sub bx,ax
;mov ax,2

;next:

;OV = 0 UP = 0 EI = 1 PL = 0 ZR = 0 AC = 1 PE = 0 CY = 1 




;TASK 2
mov AX,task2enemyHealth
mov cx,noOfAttacks

lop:
sub ax,8
LOOP lop

mov bx,ax

cmp bx,0
jle EnemyDefeated
jmp done

EnemyDefeated:


done :

main endp
end main
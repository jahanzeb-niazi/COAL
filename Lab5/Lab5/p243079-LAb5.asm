.386
.model flat, stdcall
.stack 4096
.data


Your_Strength DW 45
Enemy_Strength DW 78
Your_Speed DB 92
Enemy_Speed DB 67

.code
main PROC

;TASK1
;mov cx, Your_Strength
;mov dx, Enemy_strength
;XCHG cx,dx

;mov al, Your_Speed
;mov ah,0
;mov bl, Enemy_Speed
;mov bh,0
;XCHG al,bl

;add cx,ax
;TASK2
mov al,180
add al,85

;OV = 0 UP = 0 EI = 1 PL = 0 ZR = 0 AC = 0 PE = 1 CY = 1 

lahf
mov bl,ah
mov al,50
sub al,50
add al,100

;OV = 0 UP = 0 EI = 1 PL = 0 ZR = 0 AC = 0 PE = 0 CY = 0 

;sahf
;mov cl,127
;add cl,50
;OV = 1 UP = 0 EI = 1 PL = 1 ZR = 0 AC = 1 PE = 1 CY = 0 

;mov al,8
;mov dl,3
;mul dl,al

;div dl,al
main ENDP
END main

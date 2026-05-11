.386
.model flat,stdcall
.stack 4096

.data
VAR1 DB 'a'
msg DB “ASSEMBLY”,'$'


.code

main PROC

;Task 1
;mov AX, 6
;mov CX,4
;add AX,CX
;5+4 = 10


;mov bx,6
;mov dx,8
;sub bx,dx
;6-8 =-2 but 2's complement is 65534

;mov al,30
;mov cl,40
;add al,cl
;30+40 = 70

;mov ah,11
;mov ch,9
;add ah,ch
;11 +9 =20

;mov bl,78
;mov dl,7
;sub bl,dl
;78-7 =71

;mov bh,255
;mov dh,90
;sub bh,dh
;255 - 90 =165


;TAsk 2

;mov ax,2
;mov cx,7
;add ax,cx ;
;ax=9
;add ax,1 ;
;ax=10
;sub ax,1 
;ax=9

;mov al,8
;mov cl,5
;add al,cl 
;al=13
;add al,1 
;al=14
;sub al,1 
;al=13

;mov ah,10
;mov ch,5
;add ah,ch 
;ah=15
;add ah,1 
;ah=16
;sub ah,1 
;ah=15

;mov bx,20
;mov dx,23
;sub bx,dx 
;-3 2's complement is bx=65533 
;sub bx,1 
;bx=65532 2's complement form

;mov bl,10
;mov dl,5
;sub bl,dl 
;bl=5
;sub bl,1 
;bl=4

;mov bh,10
;mov dh,2
;sub bh,dh 
;bh=8
;sub bh,1 
;bh=7



;task 3

;mov ax,0000000000001010b
;mov cx,0Bh
;add ax,cx
; 10(in binary) + 11(in Hex) = 21 because register always store binary values so it doesn't bother either we store hexa decimal decimal or whatever so no error

;Task 4
mov al,VAR1 
;al=97
inc al ; al=98



;Task 5
mov al,type msg
mov bx,lengthof msg
mov cx,sizeof msg


main ENDP
END main
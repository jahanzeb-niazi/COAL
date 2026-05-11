.386
.model flat,stdcall
.stack 4096

.code
main PROC
;Exercise 1
;mov al, 0FFh
;add al,1

;mov al, 07Fh
;add al,1

;mov al, 00h
;sub al,1



;Exercise 2
mov al, 10110101b

;or al,00000010b

;and al,10100101b

;xor al,00000100b



;exercise 3
;task 1

;mov al,200
;add al,100

;mov al,255
;add al,1

;mov al,128
;add al,64

;task 2
;mov al,100
;add al,50

;mov al,-100
;add al,-50

;mov al,127
;add al,1

;Exercise 4
;task 1

;mov al,20
;shl al,2

;mov al,80
;shr al,3

;TASK 2

;mov al,11000001b
;shr al,1

;mov al, 11000001b
;ror al,1
;Task 3

;mov al,200
;add al,100

;mov bl,127
;add bl,5

;mov cl,50
;sub cl,50

mov al, 1001b
add al ,01b

main ENDP
END main
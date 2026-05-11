.386
.model flat,stdcall
.stack 4096

.code
main PROC
;mov AL,257
;give error because AL can store numbers lie btw bits 0 to 7

;mov AX,567
;The HEX of 567 is 237 so by dividing 567 back to two decimals we get  AL 55 AH 2


;mov AL,0
;mov AH,255
;The AH (255) bits 8 to 15 is 11111111b and AL (0) 0 to 7 bits is 00000000b so AX will be 65280 But if we do not do AL 0 it will fill AL to garbage and AX will be accordinf to that


;mov AL,254
;mov AH,0
;we have do AH (0) 7 to 15 bits  00000000b and AL (254) 0 to 7 bits 11111110b so AX will be 254


;mov BX,0FF4h
; 0FF4h into decimal is 4084d and then binary of 4084 is 111111110100b and then 0 to 7 bits for BL gives 244 and remainig 8 to 11 bits for BH is 15


;mov CX,1237o
;1237o into binary is 1010011111b and so CL (10011111b) is 159 and CH (10b) is 2


;mov DL,01001001b
;mov DH,0
; so both DH and DL will be 00000000 01001001b so DL is 73 and DH is 0


;mov DH,0Ah
;mov DL,0
;0Ah into binary is 1010 and DL(0) is 00000000b so DL is 0 and DX is 2560


;mov AL,25h
;mov AX,70ABh
;mov AH,10011000b
;mov AL,20o
;mov BX,11111111b
;mov CX,1237h
;mov DL,0FFh
;mov DH,217
;mov AX,
main ENDP
END main
.386
.model flat, stdcall
.stack 4096
.data
arr BYTE 10, 20, 30, 40, 50
arr2 BYTE 20, 30, 40, 50, 60
arr3 BYTE 10, 20, 30, 40, 50, 60
.code
main PROC

;Task 1
;mov ebx, OFFSET arr
;mov esi, 4
;mov al, [ebx + esi]

;Task 2
;mov ebx,OFFSET arr2
;mov esi,0                 
;mov ecx,5                   
;loop1:
;mov al,[ebx+esi]         
;add al,3                  
;mov [ebx+esi], al
;inc  esi                       
;LOOP loop1   



;Task 3
;mov  ebx,OFFSET arr
;mov  esi,2 
;mov  al,[ebx + esi + 1]
main ENDP
END main

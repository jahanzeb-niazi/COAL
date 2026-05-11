.386 
.model flat,stdcall
.stack 4096 
.data

oxygen_level DB 95
pwr_units DW 25
alert_signal DB 'A'
normal_status DB 'N'
mission_code DB "ORBITAL" ,'$'
.code
main PROC

;task1
;mov ax,75
;mov bx,ax
;mov cx,2500


;task2

add pwr_units,30  ;Solar panels activated
add pwr_units,15  ; Backup generator engaged
sub oxygen_level,15  ;Life support malfunction
sub oxygen_level,25  ;Meteor impact damage
add oxygen_level,1   ;Emergency oxygen boost
sub pwr_units,1  ;System power drain
sub pwr_units,1  ;Cooling system failure
sub pwr_units,1   ;Navigation system boot


;task3
;mov al,alert_signal
;mov ah,0
;mov bl,normal_status
;mov ah,0

;task4
mov ax, TYPE mission_code
mov bx, LENGTHOF mission_code
mov cx, SIZEOF mission_code
mov edx, OFFSET mission_code

main ENDP
END main

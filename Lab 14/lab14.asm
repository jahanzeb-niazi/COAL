INCLUDE Irvine32.inc ; Include the Irvine32 library

.data ; Data segment
myName BYTE "Jahanzeb", 0 ; Define the name and end with null terminator

.code 
main PROC

mov dh,10 ; row 10
mov dl,20 ; column 20
call Gotoxy ; locate cursor
mov edx, OFFSET myName ; Move the address of the string into EDX
call WriteString ; Call the WriteString procedure to print the string
call CrLf ; Move to the next line after printing
exit ; Exit the program
main ENDP
END main
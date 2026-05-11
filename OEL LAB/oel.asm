INCLUDE Irvine32.inc
.data
ballX BYTE 40 ; Ball X position (column), starts at center
ballY BYTE 12 ; Ball Y position (row), starts at center
dirX SBYTE 1 ; Horizontal direction: +1 = right, -1 = left
dirY SBYTE 1 ; Vertical direction: +1 = down, -1 = up
ballChar BYTE 'O', 0 ; Ball character
gameSpeed DWORD 80 ; Delay in milliseconds
colorIdx BYTE 0 ; Index to cycle through colors

farewellMsg BYTE "Game Over! Thanks for playing.", 0 ; Exit message
.code
main PROC

call Clrscr
GameLoop:
; --- Step 1: Erase old ball position ---
mov dh, ballY
mov dl, ballX
call Gotoxy
mov al, ' '
call WriteChar
; --- Step 2: TODO: Update ballX using dirX ---
; Add dirX to ballX
movsx eax, dirX    ; Sign-extend the signed byte dirX into Eax
mov bl, ballX      ; Load the current X coordinate into BL
add bl, al         ; Add the direction to BL
mov ballX, bl      ; Store the updated x coordinate back into memory
; Hint: Use movsx to sign-extend SBYTE, then add to ballX
; --- Step 3: TODO: Update ballY using dirY ---
; Add dirY to ballY
movsx eax,dirY       ; Sign-extend the signed byte diry into Eax
mov bl,ballY         ; Load the current y coordinate into BL
add bl,al            ; Add the direction to BL
mov ballY,bl         ; Store the updated Y coordinate back into memory


; --- Step 4: TODO: Boundary check for X axis ---
; If ballX >= 79, reverse dirX (set dirX = -1) and call ChangeColor
; If ballX <= 0, reverse dirX (set dirX = +1) and call ChangeColor

CheckX:
    mov al, ballX
    cmp al, 79
    jge ReverseXLeft       ; If ballX >= 79, go to reverse left
    cmp al, 0
    jle ReverseXRight      ; If ballX <= 0, go to reverse right
    jmp CheckY             ; If neither, skip to Y-axis checks

ReverseXLeft:
    mov dirX, -1           ; Set horizontal direction to left
    call ChangeColor       ; Change the ball's color
    jmp CheckY             ; Proceed to Y-axis checks

ReverseXRight:
    mov dirX, 1            ; Set horizontal direction to right
    call ChangeColor       ; Change the ball's color

; --- Step 5: TODO: Boundary check for Y axis ---
; If ballY >= 24, reverse dirY (set dirY = -1) and call ChangeColor
; If ballY <= 0, reverse dirY (set dirY = +1) and call ChangeColor

CheckY:
    mov al, ballY
    cmp al, 24
    jge ReverseYUp         ; If ballY >= 24, go to reverse up
    cmp al, 0
    jle ReverseYDown       ; If ballY <= 0, go to reverse down
    jmp DoneBounds         ; If neither, skip to the drawing step

ReverseYUp:
    mov dirY, -1           ; Set vertical direction to up
    call ChangeColor       ; Change the ball's color
    jmp DoneBounds         ; Proceed to drawing the ball

ReverseYDown:
    mov dirY, 1            ; Set vertical direction to down
    call ChangeColor       ; Change the ball's color

DoneBounds:



; --- Step 6: Draw ball at new position ---
mov dh, ballY
mov dl, ballX
call Gotoxy
mov al, ballChar
call WriteChar
; --- Step 7: Delay ---
; --- Step 7: Delay ---
mov eax, gameSpeed
call Delay

; --- Step 8: Non-blocking Input Check ---
call ReadKey           ; Check keyboard buffer without pausing
jz GameLoop            ; If Zero Flag is set (ZF=1), no key pressed. Loop back.

; If we get here, a key WAS pressed. The ASCII code is in AL.
cmp al, 27             ; 27 is the ASCII code for the ESC key
je ExitGame
cmp al, 'Q'            ; Check for uppercase Q
je ExitGame
cmp al, 'q'            ; Check for lowercase q
je ExitGame

jmp GameLoop           ; If it was some other key, ignore and continue loop

ExitGame:
; Jump down here to break out of the loop cleanly

main ENDP
; TODO: Implement ChangeColor procedure
; This procedure should cycle the ball through at least 4 different colors
; using SetTextColor. Use colorIdx to track the current color.ChangeColor PROC
; Your implementation here


ChangeColor PROC
    ; 1. Increment the color index
    inc colorIdx
    
    ; 2. Check if it's out of bounds (> 3)
    cmp colorIdx, 4
    jne CheckColor0
    mov colorIdx, 0       ; Reset to 0 if it reached 4

CheckColor0:
    cmp colorIdx, 0
    jne CheckColor1
    mov eax, red          ; Irvine32 constant for Red
    jmp ApplyColor

CheckColor1:
    cmp colorIdx, 1
    jne CheckColor2
    mov eax, green        ; Irvine32 constant for Green
    jmp ApplyColor

CheckColor2:
    cmp colorIdx, 2
    jne CheckColor3
    mov eax, blue         ; Irvine32 constant for Blue
    jmp ApplyColor

CheckColor3:
    ; If it's not 0, 1, or 2, it must be 3
    mov eax, yellow       ; Irvine32 constant for Yellow

ApplyColor:
    call SetTextColor     ; Irvine32 function to change console text color
    ret
ChangeColor ENDP





END main
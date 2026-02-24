org 100h

mov ax, 0B800h
mov ds, ax

mov ax, 5
mov bx, 3
add ax, bx      ; AX = 8

mov cx, ax      ; copy result into CX
mov dx, 2
sub cx, dx      ; CX = 6


mov byte ptr [0], 'A'
mov byte ptr [1], 07h

mov byte ptr [2], 'X'
mov byte ptr [3], 07h

mov byte ptr [4], '='
mov byte ptr [5], 07h

; Convert AX (8) to ASCII
add ax, 30h

mov [6], al
mov byte ptr [7], 07h

mov byte ptr [8], ' '
mov byte ptr [9], 07h

mov byte ptr [10], 'C'
mov byte ptr [11], 07h

mov byte ptr [12], 'X'
mov byte ptr [13], 07h

mov byte ptr [14], '='
mov byte ptr [15], 07h

; Convert CX (6) to ASCII
add cx, 30h

mov [16], cl
mov byte ptr [17], 07h

mov ah, 0
int 16h

ret
[ORG 0x7C00]

_start:
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    mov ah, 0x0E
    mov al, dl
    int 10h

    mov ah, 0x00
    mov dl, 0x00
    int 0x13

    mov ax, 0x07E0
    mov es, ax
    mov bx, 0x0000
    mov ah, 0x02
    mov al, 1
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, 0x00
    int 0x13
    jnc .success

    mov al, ah
    add al, '0'
    mov ah, 0x0E
    int 10h
    jmp .error

.success:
    mov ah, 0x0E
    mov al, 'K'
    int 10h
    jmp 0x7E00

.error:
    mov si, msg
    call _print_string
    cli
    hlt

_print_string:
    mov ah, 0x0E
.loop:
    lodsb
    cmp al, 0
    je .done
    int 10h
    jmp .loop
.done:
    ret

drive db 0
msg db 'Error reading disk', 0

times 510 - ($ - $$) db 0
dw 0xAA55
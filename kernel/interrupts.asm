interrupts_init:
    cli

    mov ax, 0x0000
    mov es, ax

    mov word [es:0x08*4],   timer_handler     ; offset
    mov word [es:0x08*4+2], cs                ; segment

    mov word [es:0x09*4], keyboard_handler    ; offset
    mov word [es:0x09*4+2], cs                ; segment
    
    mov word [es:0x0D*4], gpf                 ; offset
    mov word [es:0x0D*4+2], cs                ; segment

    sti
    ret

gpf:
    mov si, gpf_msg
    call print_string
    cli
    hlt

pic_eoi:
    mov al, 0x20
    out 0x20, al
    ret

timer_handler:
    pusha
    mov al, '.'
    call print_char
    call pic_eoi
    popa
    iret

scancode_map:
    db 0, 0, '1','2','3','4','5','6','7','8','9','0','-','=', 'b', 0
    db 'q','w','e','r','t','y','u','i','o','p','[',']', 0, 0
    db 'a','s','d','f','g','h','j','k','l',';', 0x27,'`', 0, 0x5c
    db 'z','x','c','v','b','n','m',',','.','/', 0, 0, 0,' '

keyboard_handler:
    pusha
    in al, 0x60
    test al, 0x80
    jnz .done
    movzx bx, al
    mov al, [scancode_map + bx]
    test al, al
    jz .done
    call print_char
.done:
    call pic_eoi
    popa
    iret

gpf_msg db "A gpf has occurred!", 0

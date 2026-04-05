[ORG 0x7E00]

main:
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7E00
    
    call interrupts_init

    mov ah, 0x88
    int 0x15
    call newline
    call print_ax_decimal
    call newline
    jmp hlt_loop
    
    

hlt_loop:
    hlt
    jmp hlt_loop

msg db "Hello world!", 0

%include "screen.asm"
%include "interrupts.asm"
section .text
    global ft_strcpy

ft_strcpy:
    xor rax, rax
.loop:
    mov bl, [rsi + rax]
    mov [rdi + rax], bl

    cmp bl, 0
    je .end

    inc rax
    jmp .loop
.end:
    mov rax, rdi
    ret

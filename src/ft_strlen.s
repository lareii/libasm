section .text
    global ft_strlen

ft_strlen:
    xor rax, rax
.loop:
    cmp byte [rdi], 0 ; memory-to-immediate requires explicit size
    je .end

    inc rax
    inc rdi
    jmp .loop
.end:
    ret

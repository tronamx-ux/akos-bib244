.intel_syntax noprefix
.text
.globl diagonals
.type diagonals, @function
diagonals:
    mov r8, rdi                 # n
    mov rdi, rsi                # адрес для stosd
    xor edx, edx                # i = 0
    lea r9, [r8 - 1]            # n - 1 - i
    xor eax, eax
row:
    mov rsi, rdi                # сохранить начало строки
    mov rcx, r8
    rep stosd                   # обнулить n ячеек, RDI сдвинется
    mov dword ptr [rsi + rdx*4], 1
    mov dword ptr [rsi + r9*4], 1
    inc rdx
    dec r9
    cmp rdx, r8
    jb row
    ret
.size diagonals, .-diagonals
.section .note.GNU-stack,"",@progbits

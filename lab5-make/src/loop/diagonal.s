.intel_syntax noprefix
.text
.globl diagonals
.type diagonals, @function
diagonals:
    # RDI = n, RSI указывает на текущую ячейку.
    xor ecx, ecx                # i = 0
    lea r8, [rdi - 1]           # столбец побочной диагонали
row:
    xor edx, edx                # j = 0
cell:
    xor eax, eax
    cmp rdx, rcx                # j == i
    sete al
    cmp rdx, r8                 # j == n - 1 - i
    sete r9b
    or al, r9b
    mov dword ptr [rsi], eax
stored:
    add rsi, 4
    inc rdx
    cmp rdx, rdi
    jb cell

    inc rcx
    dec r8
    cmp rcx, rdi
    jb row
    ret
.size diagonals, .-diagonals
.section .note.GNU-stack,"",@progbits

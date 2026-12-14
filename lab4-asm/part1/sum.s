.intel_syntax noprefix

.data
values:
    .word 12, 7, 0, 4095, 18, 3, 4096, 25, 2, 1
.equ count, (. - values) / 2
result:
    .word 0

.bss
buffer:
    .skip 6                     # пять цифр и перевод строки

.text
.globl _start
_start:
    lea rsi, [rip + values]
    xor ecx, ecx                # индекс i
    xor edx, edx                # сумма
next_word:
    movzx eax, word ptr [rsi + rcx*2]
    test al, 1
    jz checked
    add edx, eax
checked:
    inc rcx
    cmp rcx, count
    jb next_word
    mov word ptr [rip + result], dx

sum_ready:
    movzx eax, word ptr [rip + result]
    lea rsi, [rip + buffer + 5]
    mov byte ptr [rsi], 10
    mov ecx, 10
digit:
    xor edx, edx
    div ecx                     # EAX = частное, EDX = остаток
    add dl, '0'
    dec rsi
    mov byte ptr [rsi], dl
    test eax, eax
    jnz digit

    lea rdx, [rip + buffer + 6]
    sub rdx, rsi
    mov edi, 1                  # stdout
    mov eax, 1                  # write
    syscall
    xor edi, edi
    mov eax, 60                 # exit(0)
    syscall

.section .note.GNU-stack,"",@progbits

section .data
        .msg db "Hello", 0

section .bss
        .result  resb 1
section .text
global _start 
_start:
   
    mov rax, 4
    add rax, 6
    add al , '0'
    mov [result], al

    mov rax, 1
    mov rdi, 1
    mov rsi, .result
    mov rdx, 6
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, .msg
    mov rdx, 6
    syscall


    mov rax, 60
    mov rdi, 0
    syscall

    
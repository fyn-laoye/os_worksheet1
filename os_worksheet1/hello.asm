; Worksheet 1 Task 1: Hello World in 64-bit NASM

section .data
    msg db "Hello, OS World!", 10    ; Store string with newline (\n)
    len equ $ - msg                  ; Calculate string length automatically

section .text
    global main

main:
    ; Print message to terminal screen
    mov rax, 1                       ; sys_write
    mov rdi, 1                       ; stdout
    mov rsi, msg                     ; Address of msg
    mov rdx, len                     ; Number of bytes
    syscall                          ; Call Linux kernel

    ; Exit program cleanly
    mov rax, 60                      ; sys_exit
    mov rdi, 0                       ; Return code 0
    syscall                          ; Call Linux kernel
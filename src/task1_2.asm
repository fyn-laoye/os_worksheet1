; UFCFWK-15-2 Operating Systems - Task 1 Part 2 (Slide 22)
%include "asm_io.inc"

section .data
    prompt1 db "Enter a number: ", 0
    prompt2 db "Enter another number: ", 0
    outmsg  db "You entered ", 0
    outmsg2 db " and ", 0
    outmsg3 db ", the sum of these is ", 0

section .bss
    input1 resd 1                   ; Reserve 4 bytes for integer 1
    input2 resd 1                   ; Reserve 4 bytes for integer 2

section .text
    global asm_main

asm_main:
    enter 0, 0
    pusha

    ; Prompt and read first integer
    mov eax, prompt1
    call print_string
    call read_int
    mov [input1], eax

    ; Prompt and read second integer
    mov eax, prompt2
    call print_string
    call read_int
    mov [input2], eax

    ; Output strings and values
    mov eax, outmsg
    call print_string
    mov eax, [input1]
    call print_int

    mov eax, outmsg2
    call print_string
    mov eax, [input2]
    call print_int

    mov eax, outmsg3
    call print_string

    ; Compute sum and print
    mov eax, [input1]
    add eax, [input2]
    call print_int
    call print_nl

    popa
    leave
    ret
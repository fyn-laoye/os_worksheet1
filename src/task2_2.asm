; UFCFWK-15-2 Operating Systems - Task 2.2: Array Initialization & Sum (1 to 100)
%include "asm_io.inc"

section .data
    out_msg db "The sum of the array (1 to 100) is: ", 0

section .bss
    array resd 100                   ; Reserve space for 100 integers (400 bytes total)

section .text
    global asm_main

asm_main:
    enter 0, 0
    pusha

    ; --- 1. Populate Array with numbers 1 to 100 ---
    mov ecx, 100                     ; Loop counter (100 down to 1)
    mov ebx, 0                       ; Array index pointer offset (0, 4, 8, ... 396)
    mov eax, 1                       ; Value to store (1 up to 100)

init_loop:
    mov [array + ebx], eax           ; Store current number into array[ebx]
    add ebx, 4                       ; Advance byte offset by 4 bytes per integer
    inc eax                          ; Increment integer value for next iteration
    loop init_loop                   ; Loop until ECX = 0

    ; --- 2. Calculate Sum of Array Elements ---
    mov ecx, 100                     ; Reset loop counter
    mov ebx, 0                       ; Reset array index offset
    mov edx, 0                       ; EDX will hold the running sum accumulator

sum_loop:
    add edx, [array + ebx]           ; Add array[ebx] to running total in EDX
    add ebx, 4                       ; Move to next 4-byte integer
    loop sum_loop                    ; Loop until ECX = 0

    ; --- 3. Output Result ---
    mov eax, out_msg
    call print_string
    mov eax, edx                     ; Move total sum from EDX to EAX for printing
    call print_int
    call print_nl

    popa
    leave
    ret
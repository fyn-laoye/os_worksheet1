; UFCFWK-15-2 Operating Systems - Task 2.1: Input Validation & Loop
%include "asm_io.inc"

section .data
    prompt_name db "Enter your name: ", 0
    prompt_num  db "Enter number of times to print (between 51 and 99): ", 0
    err_msg     db "Error: Number must be strictly greater than 50 and less than 100!", 10, 0
    welcome_msg db "Welcome, ", 0

section .bss
    name_buf resb 64                 ; Reserve 64 bytes for name string
    count    resd 1                  ; Reserve 4 bytes for count N

section .text
    global asm_main

asm_main:
    enter 0, 0
    pusha

    ; --- 1. Prompt and Read Name Character-by-Character ---
    mov eax, prompt_name
    call print_string

    mov edi, name_buf                ; EDI points to current position in buffer
    mov ebx, 0                       ; EBX counts string length

read_name_loop:
    call read_char                   ; Character returned in AL (EAX)
    cmp al, 10                       ; Check if user pressed Enter (\n)
    je finish_name
    mov [edi], al                    ; Store character in buffer
    inc edi                          ; Move buffer pointer forward
    inc ebx
    cmp ebx, 63                      ; Prevent buffer overflow (max 63 chars)
    jl read_name_loop

finish_name:
    mov byte [edi], 0                ; Null-terminate string

    ; --- 2. Prompt and Read Integer Count N ---
    mov eax, prompt_num
    call print_string
    call read_int
    mov [count], eax

    ; --- 3. Range Validation: 50 < N < 100 ---
    cmp eax, 50
    jle invalid_input

    cmp eax, 100
    jge invalid_input

    ; --- 4. Print Welcome Message N Times ---
    mov ecx, [count]                 ; ECX acts as loop counter

print_loop:
    push ecx                         ; Preserve ECX across function calls
    mov eax, welcome_msg
    call print_string
    mov eax, name_buf
    call print_string
    call print_nl
    pop ecx                          ; Restore ECX

    loop print_loop                  ; Decrement ECX and repeat if ECX != 0
    jmp end_program

invalid_input:
    mov eax, err_msg
    call print_string

end_program:
    popa
    leave
    ret
; UFCFWK-15-2 Operating Systems - Task 2.3: Custom Range Array Summation
%include "asm_io.inc"

section .data
    prompt_start db "Enter start index (1 to 100): ", 0
    prompt_end   db "Enter end index (1 to 100): ", 0
    err_msg      db "Error: Invalid range! Ensure 1 <= Start <= End <= 100.", 10, 0
    out_msg1     db "The sum of elements from index ", 0
    out_msg2     db " to ", 0
    out_msg3     db " is: ", 0

section .bss
    array     resd 100               ; Reserve 100 integers
    start_idx resd 1                 ; User start range (1-based)
    end_idx   resd 1                 ; User end range (1-based)

section .text
    global asm_main

asm_main:
    enter 0, 0
    pusha

    ; --- 1. Populate Array (1 to 100) ---
    mov ecx, 100
    mov ebx, 0
    mov eax, 1

init_loop:
    mov [array + ebx], eax
    add ebx, 4
    inc eax
    loop init_loop

    ; --- 2. Read Range Inputs ---
    mov eax, prompt_start
    call print_string
    call read_int
    mov [start_idx], eax

    mov eax, prompt_end
    call print_string
    call read_int
    mov [end_idx], eax

    ; --- 3. Validate Range (1 <= Start <= End <= 100) ---
    ; Check start_idx >= 1
    cmp dword [start_idx], 1
    jl invalid_range

    ; Check end_idx <= 100
    cmp dword [end_idx], 100
    jg invalid_range

    ; Check start_idx <= end_idx
    mov eax, [start_idx]
    cmp eax, [end_idx]
    jg invalid_range

    ; --- 4. Calculate Sub-Array Sum ---
    ; Calculate starting byte offset: offset = (start_idx - 1) * 4
    mov eax, [start_idx]
    dec eax                          ; Convert 1-based index to 0-based offset
    shl eax, 2                       ; Multiply by 4 (bit-shift left by 2)
    mov ebx, eax                     ; EBX now holds initial byte offset

    ; Calculate number of elements to sum: count = (end_idx - start_idx) + 1
    mov ecx, [end_idx]
    sub ecx, [start_idx]
    inc ecx                          ; ECX = loop count

    mov edx, 0                       ; EDX accumulator

range_sum_loop:
    add edx, [array + ebx]
    add ebx, 4
    loop range_sum_loop

    ; --- 5. Print Formatted Output ---
    mov eax, out_msg1
    call print_string
    mov eax, [start_idx]
    call print_int
    mov eax, out_msg2
    call print_string
    mov eax, [end_idx]
    call print_int
    mov eax, out_msg3
    call print_string
    mov eax, edx                     ; Display sum
    call print_int
    call print_nl
    jmp end_prog

invalid_range:
    mov eax, err_msg
    call print_string

end_prog:
    popa
    leave
    ret
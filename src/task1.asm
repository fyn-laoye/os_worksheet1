; Operating Systems - Task 1.1
%include "asm_io.inc"

section .data
    num1 dd 15              ; First integer (4 bytes)
    num2 dd 27              ; Second integer (4 bytes)

section .text
    global asm_main

asm_main:
    enter 0, 0              ; Setup stack frame
    pusha                   ; Save generalpurpose registers

    mov eax, [num1]         ; Move value of num1 into EAX register
    add eax, [num2]         ; Add value of num2 into EAX register
    call print_int          ; Print integer value in EAX to stdout
    call print_nl           ; Print newline

    popa                    ; Restore general purpose registers
    leave                   ; Teardown stack frame
    ret                     ; Return to driver.c main()
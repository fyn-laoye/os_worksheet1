# Operating Systems – Worksheet 1

**Student Name:** Fiyinfoluwa Laoye.  
**Student ID:** 25024759 <br>
**Module:**  UFCFWK-15-2 Operating Systems. <br>
**Collaborators:** None (Completed individually <br>) 
**Architecture:** x86 (32-bit) <br>
**Toolchain:** NASM (Netwide Assembler), GCC (-m32), GNU Make

## Overview
This file contains all the completed tasks for worksheet 1. The worksheet is about learning how to write basic 32-bit assembly code using NASM and then making it work alongside C programs and we use GNU Make to automate the building and compiling of the code.

## Prerequisites

To build and execute this project on a 64-bit Linux environment, I had to ensure all the 32-bit development libraries needed are firstly installed using:

sudo apt-get install gcc-multilib nasm make
Build Commands
# Clean previous build artifacts
make clean

# Compile and link all task binaries
make all

# Run individual task binaries
./task1
./task1_2
./task2_1
./task3

### Task 1 – C Linkage and Assembly

In Task 1, we explored how C and NASM object files link together. Generally, when interfacing C with NASM assembly, both code files need to be compiled into object files and then linked together for them to run. The `cdecl` calling convention provides the method for both of them to communicate and pass arguments between functions.

In Task 1, we implemented an assembly program that contains a function called `asm_main`, which adds two integers stored in global memory and outputs the result using the `print_int` function.

When a function is called, the arguments are pushed onto the stack, and the return address is stored so that the program knows where to return after the function finishes executing. The assembly function then performs the required operations stores the result in the `EAX` register and returns to the function. During compilation, because GCC does not know the final memory address of the assembly function, it leaves a placeholder address in the object file and records the location that needs to be updated in the relocation table.

During the linking phase, the linker combines all the object files into a single executable file. Once this is done, the linker inspects the relocation table and calculates the correct address of the assembly routine relative to the call site. It then overwrites the placeholder address with the correct address, allowing the program to successfully call the assembly function when executed.
# File Path :![Task 1 Output](./screenshots/task1.png)

# CODE SNIPPETS
#### Key Code Snippet (`task1.asm`)
```nasm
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
```

### Task1.2 
### Task 1.2 – Memory Allocation & Pointer Dereferencing

In Task 1.2, we explored memory organization in assembly, static data sections, and pointer dereferencing between C and NASM.

We used data allocation directives such as `db`, `dw` and `dd` to allocate memory for bytes, 16-bit words and 32-bit values respectively. We also placed strings that would not change as we need it static as now we have prompts for the person behind the screen to input their values to use the `print_int` function f in other words storing them in memory in the `.rodata` section while the mutable data was stored in the `.data` section. When working with arrays and strings, we passed their memory addresses from C into assembly through the stack, accessed them using stack offsets such as `[ebp + 8]`and then loaded the addresses into registers. We then used pointer dereferencing, such as `[esi]`, to access the actual data stored in memory.
# File Path : ![Task 1.2 Output](./screenshots/task1_2.png)
# CODE SNIPPETS
#### Key Code Snippet (`task1_2.asm`)
```nasm
section .data
    prompt1 db "Enter a number: ", 0        ; Null-terminated string literal

section .bss
    input1 resd 1                           ; Reserve 4 uninitialized bytes in .bss

section .text
    ; Prompt user, read input, and store in memory variable
    mov eax, prompt1
    call print_string
    call read_int
    mov [input1], eax                       ; Store returned value in input1 memory location

    ; Retrieve from memory and calculate sum
    mov eax, [input1]
    add eax, [input2]                       ; Add value stored at input2 memory location
    call print_int
```

# TASK 2 - Loops and Conditionals
In assembly, instructions like `if`, `else`, `for` and `while` loops have to be created manually rather than being built into the language. This is done using cmp to compare two values and conditional jumps to decide what happens next. The comparison sets flags in the CPU, which the jump instructions use to determine whether to jump to a specific label. For example, `je` (jumps if the values are equal), while `jg` and `jl` jump if one value is greater or less than the other. Repeating this process allows us to create loops, where a section of code continues to run until a particular condition is met.
# File Path : os_worksheet1/screenshots/task 2_!.png
# CODE SNIPPETS
# Key Code Snippet (`task2_1.asm`)
```nasm
    ; --- Range Validation: 50 < N < 100 ---
    cmp eax, 50
    jle invalid_input                       ; Branch to error if count <= 50

    cmp eax, 100
    jge invalid_input                       ; Branch to error if count >= 100

    ; --- Print Welcome Message N Times ---
    mov ecx, [count]                        ; Load iteration count into ECX loop counter

print_loop:
    push ecx                                ; Preserve ECX across output calls
    mov eax, welcome_msg
    call print_string
    mov eax, name_buf
    call print_string
    call print_nl
    pop ecx                                 ; Restore ECX counter

    loop print_loop                         ; Decrement ECX and jump if ECX != 0
```
; Array indexing (4 bytes per 32-bit int element)
mov eax, [array + ecx * 4]

In task 2, this knowledge was applied as well. One of the tasks was to ask for an input (their name) and loop the users input. We used the `cmp` and jumps to firstly verify it was within the range of 50-100 as instruction specified. And either it displays an error message for invalid inputs or it just runs and prints the amount of times needed.
    In the second and third part of this task, we reserved memory for an array containing 100 elements and used a loop to populate it with numbers from 1 to 100, using scaled index addressing such as [array + ecx * 4] to access each element. We then used a second loop to go through the array and calculate the total, which came to 5050. We also extended the program to allow the user to enter a start and end position, checking that both values were within the range of 1 to 100. The program then looped through only the selected range of the array and calculated and outputted its sum.
# File Path :![Task 2.2 Output](./screenshots/task2_2.png)
# File Path : ![Task 2.3 Output](./screenshots/task2_3.png)
# Key Code Snippet (`task2_3.asm`)
```nasm
    ; --- Validate Range (1 <= Start <= End <= 100) ---
    cmp dword [start_idx], 1
    jl invalid_range
    cmp dword [end_idx], 100
    jg invalid_range

    ; --- Calculate Sub-Array Sum ---
    mov eax, [start_idx]
    dec eax                          ; Convert 1-based index to 0-based offset
    shl eax, 2                       ; Multiply by 4 (bit-shift left by 2) to get byte offset
    mov ebx, eax                     ; EBX = initial memory offset

    mov ecx, [end_idx]
    sub ecx, [start_idx]
    inc ecx                          ; ECX = number of elements to sum

    mov edx, 0                       ; EDX accumulator

range_sum_loop:
    add edx, [array + ebx]           ; Add array element at offset EBX
    add ebx, 4                       ; Advance offset to next 32-bit double-word
    loop range_sum_loop              ; Iterate ECX times
```

# TASK 3 - Build Automation using Make
To run our assembly programs, we first need to compile and link them with our C files. In Task 3, we used make to automate this process instead of having to compile and link each program individually. We created a Makefile in the root directory of our repository, which contains rules specifying all the requirements needed to run the program. Essentially, this saves time as we wont need to recompile and link for all the programs only the ones that have changed. The `all` target also ensures that the previous files are also affected by this function saving time od recompiling and linking for unchanged files and power for the user.
```
global asm_main
extern print_int

section .text
asm_main:
    push ebp
    mov ebp, esp
    mov eax, [ebp + 8]    ; Access first parameter from stack
    add eax, [ebp + 12]   ; Add second parameter; return result in EAX
    mov esp, ebp
    pop ebp
    ret
```
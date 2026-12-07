%include "asm_io.inc"

segment .data
    msg1    db  "Enter the first number: ", 0
    msg2    db  "Enter the second number: ", 0
    msg3    db  "The sum of ", 0
    msg4    db  " and ", 0
    msg5    db  " is: ", 0

segment .bss
    integer1    resd    1       ; first integer
    integer2    resd    1       ; second integer
    result      resd    1       ; result

segment .text
    global  asm_main
    
asm_main:
        pusha                       ; Save all registers

        mov     eax, msg1           ; is a pointer
        call    print_string        ; prints msg 
        call    read_int            ; user input
        mov     [integer1], eax     ; stores it in memory

        mov     eax, msg2           ; pointer to msg 2
        call    print_string        ; prints msg 
        call    read_int            ; reads the second integer
        mov     [integer2], eax     ; stores it in memory

        mov     eax, [integer1]     ; eax = first int1
        add     eax, [integer2]     ; add secont int in eax 
        mov     [result], eax       ; stores the result

        mov     eax, msg3           ; this is a pointer
        call    print_string
        mov     eax, [integer1]     ; this is a value
        call    print_int

        mov     eax, msg4            
        call    print_string
        mov     eax, [integer2]     
        call    print_int

        mov     eax, msg5           
        call    print_string

        mov     eax, [result]        
        call    print_int
        call    print_nl               ; prints new line

        popa                           ; Restore all registers
        mov     eax, 0                 ; Return 0 to C driver
        ret                            ; Returns instruction

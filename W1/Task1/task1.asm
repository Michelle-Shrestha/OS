%include "asm_io.inc"

segment .data
    integer1    dd  15      ; first int
    integer2    dd  2       ; second int

segment .bss
    result      resd 1      ; result

segment .text
    global  asm_main
    
asm_main:
        pusha                   ; Save all registers

        mov     eax, [integer1] ; eax = int1  # moves one register to another register
        add     eax, [integer2] ; eax = int1 + int2
        mov     [result], eax   ; result = int1 + int2
        call    print_int       ; print result
        call print_nl           ; prints new line

        popa                    ; Restore all registers
        mov     eax, 0          ; Return 0 to C driver
        ret                     ; Return instruction

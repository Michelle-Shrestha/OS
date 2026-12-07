%include "asm_io.inc"

segment .data
    msg1    db  "Enter your name: ", 0
    msg2    db  "Enter the number of times to loop: ", 0
    msg3    db  "Number of times to loop should be greather than 50!!! ", 0
    msg4    db  " Number of times to loop should be less than 100!!! ", 0
    msg5    db  " Welcome to terminal !!!" , 0 

    msg6    db  "Enter a range to sum: ",0 
    msg7    db  "Please Enter a Valid Number!!!",0 
    msg8    db  "The sum till ",0
    msg9    db  "is", 0

segment .bss
    range2    resd    1   ; num of range to sum
    result      resd    1   ; result

segment .text
    global asm_main

asm_main:
    Enter 0,0               ; setting up stack frame
    pusha                   ; Saving all register (pushing into the register)

    mov eax, 0              ; summing the val 
    mov eax,10              ; ecx means the current index

loop_start:
    add eax, ecx 
    loop loop_start

    mov[result], eax        ; storing the summation into Memory
    call print_int          ; printing the integer in the current EAX 
    call print_nl           ; prints new line


    popa                    ; Restores all  the register by poping the value
    mov     eax,0           ; returns 0 to C driver
    leave                   ; cleans the stack frame
    ret                     ; returns the instruction
%include "asm_io.inc"

; formula: sum = n(n+1)/2

%define arr_len 100            ; defining const array length to 100

segment .data
    msg1    db  "The sum element  1 to 100 is ",0
    
segment .bss
    arr     resd    arr_len     ; reserving 100*4 bytes of memory for the array
    sum     resd    1           ; the result after summing

segment .text
    global  asm_main

asm_main:
    pusha                       ; saving the register 

    mov     ecx, arr_len        ; loop counter ==100

loop_start: 

    mov     ebx, arr_len        ; loads 100 into eax
    sub     ebx, ecx            ; ebx = 100-ecx  (100-100 =0, ... [0 - 99]) array indexing

    mov     eax, arr_len            ; load 101 into eax
    add     eax,1
    sub     eax, ecx            ; eax = 101 - ecx ([1-100], storing value)

    mov     [arr + ebx*4], eax  ; storing value in array given index arr[ebx] = eax
    loop    loop_start          ; ecx--, if ecx!=0 keeps jumping to loop_start

    mov     eax, 0              ; sum = 0
    mov     ecx, arr_len        ; setting loop conter (for summation)

summation_loop:
    mov     ebx, arr_len        ;  ebx =100
    sub     ebx, ecx            ; array index [0-99]
    add     eax, [arr+ ebx*4]   ; eax+= arr[ebx]
    loop    summation_loop      ; ecx--, loops here until ecx!=0


    mov     [sum], eax          ; stores sum in memory
    mov     eax, msg1     ; points to msg1
    call    print_string        ; prints msg1

    mov     eax, [sum]          ; point to sum var
    call    print_int           ; prints int sum
    call    print_nl            ; Newline

    popa                        ; restores all the registers
    mov     eax, 0              ; return 0 to driver.C
    ret                         ; return from asm_main



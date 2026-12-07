%include "asm_io.inc"

segment .data
    msg1            db  "Enter your name: ", 0
    msg2            db  "Enter the number of times to print welcome message (51-99): ", 0
    msg3            db  ". Welcome, " , 0 
    error_msg1      db  "Error: Number of times should be greather than 50!!! ", 0
    error_msg2      db  "Error: Number of times should be less than 100!!! ", 0
    

    msg6            db  "Enter a range to sum: ",0 
    msg7            db  "Please Enter a Valid Number!!!",0 
    msg8            db  "The sum till ",0
    msg9            db  "is", 0

    welcome_count   dd  1

segment .bss
    name           resb    50  ; allocates 50 bytes for name (chars)
    loop_count     resd    1   ; variable to store int loop_count 

segment .text
    global asm_main

asm_main:
    pusha                       ; Saving all register (pushing into the register)

    mov     eax, msg1           ; pointer to msg1 address
    call    print_string        ; prints the msg1
    mov     ebx, name           ; points to the address of name buffer into EBX

reading_char:                   ; name reading loop entry point
    call    read_char           ; reads the character
    cmp     al, 10              ; sets FLAGS
    je      read_string_done    ; jumps here if ZF is true (1)
    mov     [ebx], al           ; stores the input char
    inc     ebx                 ; points to next byte (char)
    jmp     reading_char        ; jumps back to the read_char (loops here until ZF=1 (read_string_done))


read_string_done: 
    mov     byte [ebx], 0        ; writes 0 in current ebx

    mov     eax, msg2           ; points to msg2 address
    call    print_string        ; prints msg
    call    read_int            ; reads the input
    mov     [loop_count], eax       ; stores eax in the variable loop_count

    cmp     eax, 50             ; compares eax with 50 and updates flag acc to it
    jle     invalid_number_1      ; jumps to invalid_number_1 if input (eax) is less than or equal to 50

    cmp     eax, 100            ; jumps to invalid_number_2 if the input(eax) is more than or equal to 100
    jge     invalid_number_2

    mov     ecx, [loop_count]   ; set ecx to valid loop_count
    jmp     print_welcome_loop  ; prints loop if successfu;


print_welcome_loop:
    push    ecx                 ; push ecx into the stack

    mov     eax,[welcome_count] ; points to welcome_count address
    call    print_int           ; prints the number (welcome_count)
    
    

    mov     eax, msg3           ; points to msg 3 address
    call    print_string        ; prints eax (msg3)

    mov     eax, name           ; points to name address
    call    print_string        ; prints eax (name)
    call    print_nl            ; prints new line

    inc     dword [welcome_count]


    pop     ecx                 ; pops top of the stack back to ecx 
    loop    print_welcome_loop  ; decrement ecx (ecx-=1) and repeat unti ecx!=0
    jmp     loop_done

invalid_number_1: 
    mov     eax, error_msg1     ; points to msg 1
    call    print_string        
    call    print_nl
    jmp     loop_done

invalid_number_2: 
    mov     eax, error_msg2     ; points to msg 1
    call    print_string        
    call    print_nl
    jmp     loop_done

loop_done:
    popa                        ; clears the stack
    mov     eax, 0              ; sets eax =0 for driver.c
    ret                         ; returns addres and jumps to driver.c
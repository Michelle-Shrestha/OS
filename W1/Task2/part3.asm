%include "asm_io.inc" 

%define arr_len 100                     ; defining arr len =100

segment .data   
    msg1        db      "Enter the start of the range to sum (1-100): ",0 
    msg2        db      "Enter the end of the range to sum (1-100): ",0
    msg3        db      "The sum of ", 0
    msg4        db      " till ", 0
    msg5        db      " is : ", 0
    error_msg1  db      "Invalid range: start<=end!!!", 0
    error_msg2  db      "Error: Starting point must be greater than 0 and less than 100!!!", 0
    error_msg3  db      "Error: Ending point must be less than 101!!!" , 0

segment .bss
    start_r     resd    1               ; store the starting value of range
    end_r       resd    1               ; stores the ending value of range
    sum        resd    1                ; stores the sum of the user defined range value


segment .text
    global      asm_main

asm_main:
    pusha                               ; saving the register

    mov         eax, msg1               ; setting loop counter to 100
    call        print_string            ; printing the msg1
    call        read_int                ; reading user val
    mov         [start_r], eax          ; storing it in variable start_r: start_r-> starting point of the range

    mov         eax, msg1               ; setting loop counter to 100
    call        print_string            ; printing the msg2
    call        read_int                ; reading user val
    mov         [end_r], eax          ; storing it in variable end_r: end_r-> ending point of the range


    mov         eax, [start_r]          ; checking starting point
    cmp         eax, 1
    jl          start_error             ; if invalid starting point

    cmp         eax, arr_len            
    jg          start_error             ; if out of range 

    mov         ebx, [end_r]            ; checking the end point
    cmp         ebx, 101    
    jge         range_error             ; if end<start point

    sub         ebx, eax                ; ebx-=eax: end val - start val
    inc             ebx                 ; counts the elements to sum
    mov         ecx, ebx                ; setting loopcounter

    dec         eax                     ; eax = start_r -1, 0 based indexing
    mov         ebx, eax                ; ebx = curr index
    xor         eax, eax                ; eax = 0



user_sum_loop:
    inc         ebx                     ; index+=1
    add         eax, ebx                ; add eax+=curr_num
    loop        user_sum_loop           ; ecx -- until ecx!=0

    mov         [sum], eax             ; sum2 = sum of the range

    mov         eax, msg3
    call        print_string

    mov         eax, [start_r]
    call        print_int

    mov         eax, msg4
    call        print_string

    mov         eax, [end_r]
    call        print_int

    mov         eax, msg5
    call        print_string


    mov         eax, [sum]
    call        print_int
    call        print_nl
    jmp         loop_done


range_error:
    mov         eax, error_msg1
    call        print_string
    call        print_nl
    jmp         loop_done

start_error:
    mov         eax, error_msg2
    call        print_string
    call        print_nl
    jmp         loop_done

end_error:
    mov         eax, error_msg3
    call        print_string
    call        print_nl
    jmp         loop_done


loop_done:
    popa                                ; restoring the register
    mov         eax, 0                  ; returns 0 to the driver.C
    ret                                 ; returns from asm_main
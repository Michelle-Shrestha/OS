%include "asm_io.inc" 

%define arr_len 100                     ; defining arr len =100

segment .data   
    msg1        db      "The sum of element 1 to 100 is: ", 0
    msg2        db      "Enter the start of the range to sum (1-100): ",0 
    msg3        db      "Enter the end of the range to sum (1-100): ",0
    msg4        db      "The sum of ", 0
    msg5        db      " till ", 0
    msg6        db      " is : ", 0
    error_msg1  db      "Invalid range: start<=end!!!", 0
    error_msg2  db      "Error: Starting point must be greater than 0 and less than 100!!!", 0
    error_msg3  db      "Error: Ending point must be less than 101!!!" , 0

segment .bss
    arr         resd    arr_len         ; reserving memory for the array 
    sum         resd    1               ; var to store sum
    start_r     resd    1               ; store the starting value of range
    end_r       resd    1               ; stores the ending value of range
    sum2        resd    1               ; stores the sum of the user defined range value


segment .text
    global      asm_main

asm_main:
    pusha                               ; saving the register

    mov         ecx, arr_len            ; setting loop counter to 100



loop_start:
    mov         ebx, arr_len            ; loads 100 into ebx
    sub         ebx, ecx                ; ebx = 100-ecx [0-99] for indexing

    mov         eax, arr_len
    add         eax, 1                  ; eax = 101 for array value
    sub         eax,ecx                 ; eax = 101- ecx [1-100]

    mov         [arr + ebx*4], eax      ; storing vlaue of eax into array: arr[ebx]=eax
    loop        loop_start              ; ecx-- , loops until ecx!=0

    mov         eax, 0                  ; sum = 0
    mov         ecx, arr_len            ; setting loop counter for summation loop

summation_loop:
    mov         ebx, arr_len            ; setting ebx =100
    sub         ebx, ecx                ; for array index [0-99]
    add         eax, [arr+ebx*4]        ; eax+= arr[ebx]
    loop        summation_loop          ; ecx--, until ecx!=0

    mov         [sum], eax              ; stores the eax (sum) value in sum variable

    mov         eax, msg1
    call        print_string

    mov         eax, [sum]
    call        print_int               ; prints sum of the range 1-100
    call        print_nl
    call        print_nl

    ; now for summing user defined range
    mov         eax, msg2          
    call        print_string
    call        read_int
    mov         [start_r], eax            ; sets the starting range eg: start = 10 

    mov         eax, msg3               
    call        print_string
    call        read_int
    mov         [end_r], eax            ; sets the ending range eg: end = 99



    mov         eax, [start_r]          ; # checking starting point
    cmp         eax, 1                  
    jl         start_error             ; if invalid start

    cmp         eax, arr_len            ; if eax out of array range
    jg         start_error              ; print error msg if start range> 100



    mov         ebx, [end_r]            ; # checking for end range point
    cmp         ebx, 101                ; if end range more than 100
    jge         end_error               ; print msg if end range >100 


    cmp         ebx, eax                ; # checks if ending is more than starting range val (range validity)
    jle         range_error             ; prints msg if end < start || start> end val




    sub         ebx, eax                ; ebx = end-val - start val
    inc         ebx                     ; counts the elements to sum 
    mov         ecx, ebx                ; ecx = loop counter

    dec         eax                     ; eax = start val -1: 0 based indexing
    mov         ebx, eax                ; ebx = curr index
    xor         eax, eax                ; eax = 0 


user_sum_loop:
    add         eax, [arr+ ebx*4]       ; add eax+=arr[ebx]
    inc         ebx                     ; index+=1
    loop        user_sum_loop           ; ecx -- until ecx!=0

    mov         [sum2], eax             ; sum2 = sum of the range

    mov         eax, msg4
    call        print_string

    mov         eax, [start_r]
    call        print_int

    mov         eax, msg5
    call        print_string

    mov         eax, [end_r]
    call        print_int

    mov         eax, msg6
    call        print_string


    mov         eax, [sum2]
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
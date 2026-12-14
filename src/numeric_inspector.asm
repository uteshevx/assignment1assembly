MULTIPLIER equ 3

section .data
  
    byte_value   db 0x2A
    word_value   dw 0x1234
    dword_value  dd 0x12345678
    qword_value  dq 0x1122334455667788
    first_number  dq 125
    second_number dq 8
    signed_number dq -37

section .bss
    byte_copy       resq 1
    word_copy       resq 1
    dword_copy      resq 1
    qword_copy      resq 1
    first_copy      resq 1
    second_copy     resq 1
    sum_result      resq 1
    difference_result resq 1
    product_result  resq 1
    quotient_result resq 1
    remainder_result resq 1
    signed_result   resq 1

section .text
    global main

main:
    movzx rax, byte [byte_value]
    mov   [byte_copy], rax

    movzx rax, word [word_value]
    mov   [word_copy], rax

    mov   eax, dword [dword_value]
    mov   [dword_copy], rax

    mov   rax, qword [qword_value]
    mov   [qword_copy], rax

    mov   rax, qword [first_number]
    mov   [first_copy], rax
    mov   r10, qword [second_number]
    mov   [second_copy], r10

    mov   rax, qword [first_number]
    add   rax, qword [second_number]
    mov   [sum_result], rax

    mov   rax, qword [first_number]
    sub   rax, qword [second_number]
    mov   [difference_result], rax

    mov   rax, qword [first_number]
    imul  rax, qword [second_number]
    mov   [product_result], rax

    xor   edx, edx
    mov   rax, qword [first_number]
    mov   r10, qword [second_number]
    div   r10
    mov   [quotient_result], rax
    mov   [remainder_result], rdx

    ; Add 8 to the signed value -37.
    mov   rax, qword [signed_number]
    add   rax, qword [second_number]
    mov   [signed_result], rax

    ret

; Module 01: NASM source anatomy.
; A minimal Linux x86-64 program using direct system calls.

global _start

section .data
message db "NASM source becomes an executable.", 10
message_len equ $ - message

section .text
_start:
    ; write(1, message, message_len)
    mov eax, 1                  ; Linux x86-64 SYS_write
    mov edi, 1                  ; file descriptor: stdout
    lea rsi, [rel message]      ; address of the first message byte
    mov edx, message_len        ; number of bytes to write
    syscall

    ; exit(0)
    mov eax, 60                 ; Linux x86-64 SYS_exit
    xor edi, edi                ; status = 0
    syscall

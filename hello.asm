; hello.asm - Hand-written NASM x86-64 Linux assembly routine
; This file implements `print_arken` entirely in assembly.
; It demonstrates Linux syscall usage, RIP-relative data access, and
; non-executable stack metadata in a minimal assembly project.

global print_arken       ; export symbol for the C driver
section .data
    ; Define the message to be printed
    msg db "Hello, World!", 0xA

    ; Calculate the length of the message
    len equ $ - msg

section .text
print_arken:
    mov rax, 1          ; tell the kernel we want to write (syscall number for sys_write)
    mov rdi, 1          ; tell the kernel we want to write to stdout (file descriptor 1)
    lea rsi, [rel msg]  ; load the address of the message into rsi
    mov rdx, len        ; tell the kernel the length of the message
    syscall             ; invoke the kernel to perform the write operation
    ret                 ; return to caller

; Tell the linker that this object does not require an executable stack.
; This avoids the `/usr/bin/ld: missing .note.GNU-stack section` warning.
; The GNU stack note is a special empty section used by the linker to infer
; whether the object needs an executable stack.
section .note.GNU-stack

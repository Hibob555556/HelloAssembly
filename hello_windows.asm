extern GetStdHandle
extern WriteFile
extern ExitProcess

; This code defines a simple Windows application in x86-64 assembly using NASM syntax.
; It demonstrates how to call Windows API functions to write a message to the console.
section .data
    ; Define the message as bytes.
    ; The string is followed by 0xA
    ; which is the newline character.
    msg db "Hello, World!", 0xA

    ; Calculate the length of the message
    msg_len equ $ - msg

; The .bss section is used for uninitialized data. Here we reserve space for a variable `written` 
; that will hold the number of bytes written by WriteFile. We use `resd 1` to reserve space for 
; one double word (4 bytes) since WriteFile expects a pointer to a DWORD to store the number of bytes written.
section .bss
    written resd 1

; The .text section contains the executable code. We define the `main` function as the entry point of the program.
section .text
    global main


; The main function is the entry point of the program.
; It will call GetStdHandle to get the handle for standard output,
; then call WriteFile to write the message to standard output,
; and finally call ExitProcess to exit the program.
main:
    sub rsp, 40              ; Reserve shadow space and maintain 16-byte stack alignment

    mov rcx, -11             ; GetStdHandle(STD_OUTPUT_HANDLE) where STD_OUTPUT_HANDLE is -11.
                             ;      Note: -11 is STD_OUTPUT_HANDLE, -10 is STD_INPUT_HANDLE
                             ;            and -12 is STD_ERROR_HANDLE.

    call GetStdHandle        ; Get the handle for standard output, result is in rax

    mov rbx, rax             ; Save the handle in rbx for later use

    mov rcx, rbx             ; Set the handle as the first argument for WriteFile
    lea rdx, [rel msg]       ; Load the address of the message into rdx
    mov r8, msg_len          ; Set the length of the message as the third argument
    lea r9, [rel written]    ; Load the address of the variable to receive the number of bytes written

    mov qword [rsp + 32], 0  ; Set the lpOverlapped parameter to NULL (0) for synchronous operation
    call WriteFile           ; Call WriteFile to write the message to standard output

    mov ecx, 0               ; Set the exit code to 0
    call ExitProcess         ; Call ExitProcess to exit the program

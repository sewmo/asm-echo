; ----------------------------------------------------------------------------------------
; Reads the user's first argument, then prints it back to them. Runs on 64-bit Linux only.
; To assemble and run:
;
;     nasm -felf64 echo.asm && ld echo.o -o echo && ./echo <arg>
; ----------------------------------------------------------------------------------------

global _start

section .text
; Program entry point.
_start:
    pop rdi       ; Pops argc from the top of the stack, loads it into RDI.

    cmp rdi, 2
    jne .argc_err

    pop rsi       ; Pops argv[0] from the top of the stack, loads into RSI.
    pop rsi       ; Pops argv[1] from the top of the stack, loads into RSI.

    call get_len     ; Get string of length, fills RDX.
    call add_newline ; Appends a newline.
    call write

    mov rdi, 0
    call exit

.argc_err:
    mov rdi, 2
    call exit

; Invokes the write system call.
; Parameters:
; RSI: Pointer to the first byte of the message.
; RDX: Number of bytes in the message.
write:
    mov rax, 1      ; System call.
    mov rdi, 1      ; File descriptor 1.
    syscall
    ret

; Invokes the exit system call.
; Parameters:
; RDI: Exit code to return.
exit:
    mov rax, 60     ; System call.
    syscall
    ret

; Retrieves the length of the string.
; Parameters:
; RSI: Pointer to the first byte of the string.
; Returns:
; RDX: Length of the string.
get_len:
    xor rdx, rdx               ; Counter.

.loop:
    cmp byte [rsi + rdx], 0    ; Check if is the null terminator.
    je .done                   ; If it is, we're done. Otherwise:
    inc rdx                    ; Increment counter.
    jmp .loop                  ; If not, jump to the label.

.done:
    ret

; Appends a newline to the end of the string.
; Parameters:
; RSI: Pointer to the first byte of the string.
; RDX: Length of the string.
add_newline:
    mov byte [rsi + rdx], 10
    inc rdx
    ret

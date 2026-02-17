; **************************************************************************** ;
; ft_write                                                                     ;
; ssize_t ft_write(int fd, const void *buf, size_t nbyte);                     ;
; Syscall wrapper for write(2) with errno handling.                            ;
; **************************************************************************** ;

global ft_write
extern __errno_location
default rel
section .text

ft_write:
    ; Linux x86_64 syscall convention:
    ; rax = syscall number, rdi/rsi/rdx = arg1/arg2/arg3
    mov rax, 1                  ; SYS_write = 1
    syscall

    ; On error, syscall returns negative value: -errno
    test rax, rax
    jns .ok                     ; if rax >= 0, success

    neg eax                     ; eax = errno value (positive)
    mov edi, eax                ; keep errno in edi for storing
    sub rsp, 8                  ; align stack before function call
    call __errno_location wrt ..plt       ; returns int *errno in rax
    add rsp, 8
    mov [rax], edi              ; *errno = saved errno
    mov rax, -1                 ; libc-style return on error

.ok:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

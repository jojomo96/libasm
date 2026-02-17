; **************************************************************************** ;
; ft_read                                                                      ;
; ssize_t ft_read(int fd, void *buf, size_t nbyte);                            ;
; Syscall wrapper for read(2) with errno handling.                             ;
; **************************************************************************** ;

global ft_read
extern __errno_location
default rel
section .text

ft_read:
    mov rax, 0                  ; SYS_read = 0
    syscall

    test rax, rax
    jns .ok                     ; success if rax >= 0

    neg eax                     ; eax = errno value
    mov edi, eax
    sub rsp, 8                  ; align stack before function call
    call __errno_location wrt ..plt       ; rax = &errno
    add rsp, 8
    mov [rax], edi              ; set errno
    mov rax, -1                 ; return -1 on failure

.ok:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

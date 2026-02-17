; **************************************************************************** ;
; ft_strlen                                                                    ;
; size_t ft_strlen(const char *s);                                             ;
; Returns number of bytes before the first '\0'.                               ;
; **************************************************************************** ;

global ft_strlen
section .text

ft_strlen:
    ; rdi = s
    xor rax, rax                ; rax will be our length counter (start at 0)

.loop:
    cmp byte [rdi + rax], 0     ; reached terminating '\0'?
    je .done
    inc rax                     ; length++
    jmp .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
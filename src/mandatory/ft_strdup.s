; **************************************************************************** ;
; ft_strdup                                                                    ;
; char *ft_strdup(const char *s);                                              ;
; Allocates and duplicates a C string.                                         ;
; **************************************************************************** ;

global ft_strdup
extern malloc
extern ft_strlen
extern ft_strcpy
default rel
section .text

ft_strdup:
    ; Save source pointer on stack so we can reuse it after malloc.
    ; Entry alignment is 8 mod 16; pushing once makes calls 16-byte aligned.
    push rdi                    ; [rsp] = s

    ; size = ft_strlen(s) + 1 for final '\0'
    call ft_strlen
    lea rdi, [rax + 1]
    call malloc wrt ..plt                 ; rax = allocated buffer or NULL

    test rax, rax
    je .malloc_fail

    ; ft_strcpy(dst=rax, src=original_s)
    mov rdi, rax
    mov rsi, [rsp]
    call ft_strcpy              ; returns dst in rax

    add rsp, 8
    ret

.malloc_fail:
    ; rax already NULL from malloc
    add rsp, 8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

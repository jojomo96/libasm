; **************************************************************************** ;
; ft_strcmp                                                                    ;
; int ft_strcmp(const char *s1, const char *s2);                               ;
; Lexicographically compares s1 and s2 like libc strcmp.                       ;
; **************************************************************************** ;

global ft_strcmp
section .text

ft_strcmp:
    ; rdi = s1, rsi = s2
.loop:
    movzx eax, byte [rdi]       ; eax = (unsigned char)*s1
    movzx edx, byte [rsi]       ; edx = (unsigned char)*s2
    cmp eax, edx
    jne .diff                   ; first differing byte decides the result

    test eax, eax               ; both equal here: if '\0', strings are equal
    je .equal

    inc rdi
    inc rsi
    jmp .loop

.diff:
    sub eax, edx                ; return ((unsigned char)s1[i] - (unsigned char)s2[i])
    ret

.equal:
    xor eax, eax                ; return 0
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

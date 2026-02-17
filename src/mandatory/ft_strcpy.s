; **************************************************************************** ;
; ft_strcpy                                                                    ;
; char *ft_strcpy(char *dst, const char *src);                                 ;
; Copies src (including '\0') into dst and returns dst.                         ;
; **************************************************************************** ;

global ft_strcpy
section .text

ft_strcpy:
    ; rdi = dst, rsi = src
    mov rax, rdi                ; function return value must be original dst

.copy:
    mov dl, [rsi]               ; read one byte from src
    mov [rdi], dl               ; write it to dst
    inc rsi
    inc rdi
    test dl, dl                 ; was that byte '\0'?
    jne .copy                   ; if not, continue copying

    ret

section .note.GNU-stack noalloc noexec nowrite progbits

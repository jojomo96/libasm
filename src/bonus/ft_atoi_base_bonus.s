; **************************************************************************** ;
; ft_atoi_base                                                                 ;
; int ft_atoi_base(char *str, char *base);                                     ;
; Converts str from arbitrary base to int (Piscine-like behavior).             ;
; **************************************************************************** ;

global ft_atoi_base
section .text

ft_atoi_base:
    ; rdi = str, rsi = base
    test rdi, rdi
    je .ret_zero
    test rsi, rsi
    je .ret_zero

    ; -------------------------------------------------------------------------
    ; 1) Validate base and compute base_len in r8d.
    ; Conditions: length >= 2, no '+', '-', whitespace, and no duplicates.
    ; -------------------------------------------------------------------------
    xor r8d, r8d                 ; r8d = base_len

.base_len_loop:
    mov al, [rsi + r8]
    test al, al
    je .base_len_done

    cmp al, '+'
    je .ret_zero
    cmp al, '-'
    je .ret_zero
    cmp al, 32                   ; space
    je .ret_zero
    cmp al, 9                    ; '\t'
    jb .check_dup
    cmp al, 13                   ; '\r'
    jbe .ret_zero

.check_dup:
    xor ecx, ecx
.dup_scan:
    cmp ecx, r8d
    jge .no_dup
    mov dl, [rsi + rcx]
    cmp dl, al
    je .ret_zero                 ; duplicate character in base
    inc ecx
    jmp .dup_scan

.no_dup:
    inc r8d
    jmp .base_len_loop

.base_len_done:
    cmp r8d, 2
    jl .ret_zero

    ; -------------------------------------------------------------------------
    ; 2) Skip leading whitespaces in str.
    ; -------------------------------------------------------------------------
.skip_ws:
    mov al, [rdi]
    cmp al, 32
    je .inc_str_ws
    cmp al, 9
    jb .sign_part
    cmp al, 13
    jbe .inc_str_ws
    jmp .sign_part

.inc_str_ws:
    inc rdi
    jmp .skip_ws

    ; -------------------------------------------------------------------------
    ; 3) Parse sign sequence ('+' / '-'). Every '-' toggles sign.
    ; -------------------------------------------------------------------------
.sign_part:
    mov r9d, 1                   ; sign = +1

.sign_loop:
    mov al, [rdi]
    cmp al, '+'
    je .sign_plus
    cmp al, '-'
    je .sign_minus
    jmp .parse_digits

.sign_plus:
    inc rdi
    jmp .sign_loop

.sign_minus:
    neg r9d                      ; toggle sign
    inc rdi
    jmp .sign_loop

    ; -------------------------------------------------------------------------
    ; 4) Parse digits in given base.
    ; result = result * base_len + digit_index
    ; -------------------------------------------------------------------------
.parse_digits:
    xor eax, eax                 ; result = 0

.digit_loop:
    mov dl, [rdi]
    test dl, dl
    je .apply_sign

    ; find dl in base => index in ecx, or not found
    xor ecx, ecx
.find_in_base:
    cmp ecx, r8d
    jge .apply_sign              ; char not in base => stop parsing
    mov r10b, [rsi + rcx]
    cmp r10b, dl
    je .digit_found
    inc ecx
    jmp .find_in_base

.digit_found:
    imul eax, r8d                ; result *= base_len
    add eax, ecx                 ; result += digit value
    inc rdi
    jmp .digit_loop

.apply_sign:
    imul eax, r9d                ; apply +1 / -1
    ret

.ret_zero:
    xor eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

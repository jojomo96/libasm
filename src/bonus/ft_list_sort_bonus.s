; **************************************************************************** ;
; ft_list_sort                                                                 ;
; void ft_list_sort(t_list **begin_list, int (*cmp)());                        ;
; Sorts list in-place by swapping node data pointers (bubble sort).            ;
; **************************************************************************** ;

global ft_list_sort
section .text

ft_list_sort:
    ; rdi = begin_list **, rsi = cmp function pointer
    test rdi, rdi
    je .ret
    test rsi, rsi
    je .ret

    mov rax, [rdi]
    test rax, rax
    je .ret                     ; empty list

    ; Preserve callee-saved regs used across cmp calls.
    ; 3 pushes keep stack aligned for calls.
    push rbx
    push r12
    push r13
    push r14
    sub rsp, 8

    mov r12, rdi                ; r12 = begin_list **
    mov r13, rsi                ; r13 = cmp

.outer_pass:
    xor r14d, r14d              ; swapped = 0
    mov rbx, [r12]              ; current = *begin_list

.inner_loop:
    mov rcx, [rbx + 8]          ; next = current->next
    test rcx, rcx
    je .end_pass

    ; if (cmp(current->data, next->data) > 0) swap the data pointers
    mov rdi, [rbx]              ; arg1 = current->data
    mov rsi, [rcx]              ; arg2 = next->data
    call r13
    cmp eax, 0
    jle .no_swap

    mov rdx, [rbx]              ; tmp = current->data
    mov r8, [rcx]               ; tmp2 = next->data
    mov [rbx], r8
    mov [rcx], rdx
    mov r14d, 1                 ; swapped = 1

.no_swap:
    mov rbx, rcx                ; current = next
    jmp .inner_loop

.end_pass:
    test r14d, r14d
    jne .outer_pass             ; keep sorting while swaps happen

    add rsp, 8
    pop r14
    pop r13
    pop r12
    pop rbx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

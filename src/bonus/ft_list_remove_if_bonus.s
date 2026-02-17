; **************************************************************************** ;
; ft_list_remove_if                                                            ;
; void ft_list_remove_if(t_list **begin_list, void *data_ref, int (*cmp)(),   ;
;                        void (*free_fct)(void *));                            ;
; Removes every node whose data matches data_ref according to cmp.             ;
; **************************************************************************** ;

global ft_list_remove_if
extern free
default rel
section .text

ft_list_remove_if:
    ; rdi = begin_list **, rsi = data_ref, rdx = cmp, rcx = free_fct
    test rdi, rdi
    je .ret
    test rdx, rdx
    je .ret
    test rcx, rcx
    je .ret

    ; Save persistent arguments in callee-saved registers
    push rbx
    push r12
    push r13
    push r14
    push r15

    mov r12, rdi                ; begin_list **
    mov r13, rsi                ; data_ref
    mov r14, rdx                ; cmp
    mov r15, rcx                ; free_fct

; ----- Remove matching nodes at the head -----
.remove_head_loop:
    mov rbx, [r12]              ; head = *begin_list
    test rbx, rbx
    je .after_head

    mov rdi, [rbx]              ; head->data
    mov rsi, r13                ; data_ref
    call r14                    ; cmp(head->data, data_ref)
    test eax, eax
    jne .after_head

    ; matched head: advance list first
    mov rax, [rbx + 8]
    mov [r12], rax

    ; free_fct(head->data)
    mov rdi, [rbx]
    call r15

    ; free(head)
    mov rdi, rbx
    call free wrt ..plt
    jmp .remove_head_loop

.after_head:
    mov rbx, [r12]              ; current = *begin_list

.main_loop:
    test rbx, rbx
    je .done

    mov rax, [rbx + 8]          ; next = current->next
    test rax, rax
    je .done

    ; if (cmp(next->data, data_ref) == 0) remove next
    mov rdi, [rax]              ; next->data
    mov rsi, r13
    call r14
    test eax, eax
    jne .advance

    ; unlink victim node (rax currently clobbered by cmp, reload from current->next)
    mov rdx, [rbx + 8]          ; victim = current->next
    mov rcx, [rdx + 8]          ; victim_next
    mov [rbx + 8], rcx          ; current->next = victim_next

    ; free victim->data then victim
    sub rsp, 16                 ; keep alignment + save victim pointer
    mov [rsp], rdx
    mov rdi, [rdx]
    call r15
    mov rdi, [rsp]
    add rsp, 16
    call free wrt ..plt
    jmp .main_loop              ; stay on same current (could have multiple matches)

.advance:
    mov rbx, [rbx + 8]          ; current = current->next
    jmp .main_loop

.done:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

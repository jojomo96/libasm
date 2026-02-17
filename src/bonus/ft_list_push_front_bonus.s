; **************************************************************************** ;
; ft_list_push_front                                                           ;
; void ft_list_push_front(t_list **begin_list, void *data);                    ;
; Creates a new node and inserts it at list head.                              ;
; **************************************************************************** ;

global ft_list_push_front
extern malloc
default rel
section .text

ft_list_push_front:
    ; rdi = begin_list (t_list **), rsi = data
    test rdi, rdi
    je .ret                      ; if begin_list is NULL, nothing to do

    ; Keep inputs on stack and preserve 16-byte alignment before call
    sub rsp, 24                  ; [rsp]=begin_list, [rsp+8]=data, +padding
    mov [rsp], rdi
    mov [rsp + 8], rsi

    mov rdi, 16                  ; sizeof(t_list) = 16 (data ptr + next ptr)
    call malloc wrt ..plt
    test rax, rax
    je .cleanup                  ; malloc failed => keep original list unchanged

    mov rdx, [rsp]               ; begin_list **
    mov rcx, [rsp + 8]           ; data

    mov [rax], rcx               ; new_node->data = data
    mov rcx, [rdx]               ; old head
    mov [rax + 8], rcx           ; new_node->next = old head
    mov [rdx], rax               ; *begin_list = new_node

.cleanup:
    add rsp, 24
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

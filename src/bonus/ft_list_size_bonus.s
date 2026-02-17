; **************************************************************************** ;
; ft_list_size                                                                 ;
; int ft_list_size(t_list *begin_list);                                        ;
; Counts nodes in a singly linked list.                                        ;
; **************************************************************************** ;

global ft_list_size
section .text

ft_list_size:
    ; rdi = begin_list
    xor eax, eax                ; count = 0

.loop:
    test rdi, rdi
    je .done
    inc eax
    mov rdi, [rdi + 8]          ; node = node->next
    jmp .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

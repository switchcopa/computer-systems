
/* start */
    .pos 0
    irmovq  stack, %rsp
    call main
    halt

   .align 8
node1:
    .quad 0x000a
    .quad node2
node2:
    .quad 0x0014
    .quad node3
node3:
    .quad 0x001e
    .quad node4
node4:
    .quad 0x0028
    .quad 0

main:
    irmovq node1, %rdi
    call reverse_list
    ret 

/* node_t *reverse_list(node_t *head) */
reverse_list:
    xorq    %rax, %rax
    rrmovq  %rdi, %rcx
    andq    %rcx, %rcx
    je done
loop:
    mrmovq  8(%rcx), %rsi
    rmmovq  %rax, 8(%rcx)
    rrmovq  %rcx, %rax
    rrmovq  %rsi, %rcx
    andq    %rcx, %rcx
    jne done
done:
    ret


/* stack setup */
.pos 0x200
stack:

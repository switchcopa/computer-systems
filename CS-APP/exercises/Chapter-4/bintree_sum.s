
    .pos 0
    irmovq  stack, %rsp
    call main
    halt

    .align 8
root:
    .quad 0x1
    .quad l1
    .quad r1
l1:
    .quad 0x2
    .quad l2
    .quad r2
r1:
    .quad 0x3
    .quad l3
    .quad 0x0
l2:
    .quad 0x4
    .quad 0
    .quad 0
r2:
    .quad 0xa
    .quad 0
    .quad 0
l3:
    .quad 0x0
    .quad 0x0
    .quad 0x0

main:
    irmovq root, %rdi
    call tree_sum
    ret

/*
typedef struct tree_node {
    long val;
    struct tree_node *left;
    struct tree_node *right;
} tree_t;
*/

/* long tree_sum(tree_t *root) */
tree_sum:
    xorq    %rax, %rax
    andq    %rdi, %rdi
    je done
    pushq   %rbx
    pushq   %r12
    rrmovq  %rdi, %rbx
    mrmovq  (%rbx), %r12
    mrmovq  8(%rbx), %rdi
    call tree_sum
    addq    %rax, %r12
    mrmovq  16(%rbx), %rdi
    call tree_sum
    addq    %rax, %r12
    rrmovq  %r12, %rax
    popq    %r12
    popq    %rbx
done:
    ret

.pos 0x200
stack:


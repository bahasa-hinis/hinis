/* Runtime tipis bare-metal (G5 residual) — bump heap + ARC header.
 *
 * Layout header = pustaka/internal/runtime/runtime.hi:
 *   magic(u64)=0x524541524331  refcount(u64)  size(u64)  | payload…
 * Tidak memakai heuristik addr>=0x7000… (Linux heap); bare heap di low VMA.
 *
 * free = no-op (bump). realloc = alloc + memcpy(n). OOM → null.
 */
.section .bss
.align 16
heap_area:
    .space 65536
heap_area_end:

.section .data
.align 8
heap_cur:
    .quad heap_area

.section .text

.global __internal_hinis_alloc
.global __internal_hinis_free
.global __internal_hinis_realloc
.global __internal_hinis_arc_alloc
.global __internal_hinis_arc_retain
.global __internal_hinis_arc_release
.global __internal_hinis_bounds_check
.global __internal_hinis_amankan
.global __internal_hinis_strdup_checked

.set HINIS_ARC_HDR, 24

/* void *__internal_hinis_alloc(size_t n)  rdi=n → rax */
__internal_hinis_alloc:
    test %rdi, %rdi
    jz 1f
    add $7, %rdi
    and $~7, %rdi
    lea heap_cur(%rip), %rcx
    mov (%rcx), %rax
    mov %rax, %rdx
    add %rdi, %rdx
    lea heap_area_end(%rip), %rsi
    cmp %rsi, %rdx
    ja 1f
    mov %rdx, (%rcx)
    ret
1:
    xor %rax, %rax
    ret

__internal_hinis_free:
    ret

/* void *__internal_hinis_realloc(void *p, size_t n)  rdi=p rsi=n → rax */
__internal_hinis_realloc:
    push %rbx
    push %r12
    mov %rdi, %rbx            /* old */
    mov %rsi, %r12            /* n */
    mov %rsi, %rdi
    call __internal_hinis_alloc
    test %rax, %rax
    jz 2f
    test %rbx, %rbx
    jz 2f
    test %r12, %r12
    jz 2f
    mov %rax, %rdi            /* dst */
    mov %rbx, %rsi            /* src */
    mov %r12, %rcx            /* n */
    rep movsb
    /* rax still = new (rep movsb clobbers rdi/rsi/rcx, not rax) */
2:
    pop %r12
    pop %rbx
    ret

/* void *__internal_hinis_arc_alloc(size_t n)  rdi=n → payload */
__internal_hinis_arc_alloc:
    push %rbx
    mov %rdi, %rbx            /* size */
    add $HINIS_ARC_HDR, %rdi
    call __internal_hinis_alloc
    test %rax, %rax
    jz 3f
    mov $0x524541524331, %rdx
    mov %rdx, (%rax)
    movq $1, 8(%rax)
    mov %rbx, 16(%rax)
    add $HINIS_ARC_HDR, %rax
3:
    pop %rbx
    ret

/* void __internal_hinis_arc_retain(void *payload) */
__internal_hinis_arc_retain:
    test %rdi, %rdi
    jz 4f
    lea -HINIS_ARC_HDR(%rdi), %rax
    mov $0x524541524331, %rdx
    cmp %rdx, (%rax)
    jne 4f
    addq $1, 8(%rax)
4:
    ret

/* void __internal_hinis_arc_release(void *payload) */
__internal_hinis_arc_release:
    test %rdi, %rdi
    jz 5f
    lea -HINIS_ARC_HDR(%rdi), %rax
    mov $0x524541524331, %rdx
    cmp %rdx, (%rax)
    jne 5f
    subq $1, 8(%rax)
    jnz 5f
    movq $0, (%rax)
5:
    ret

/* void __internal_hinis_bounds_check(i64 idx, i64 len) */
__internal_hinis_bounds_check:
    cmp %rsi, %rdi
    jae 6f
    ret
6:
    hlt
    jmp 6b

/* void *__internal_hinis_amankan(void *p) */
__internal_hinis_amankan:
    test %rdi, %rdi
    jz 7f
    lea -HINIS_ARC_HDR(%rdi), %rax
    mov $0x524541524331, %rdx
    cmp %rdx, (%rax)
    jne __internal_hinis_strdup_checked
    addq $1, 8(%rax)
    mov %rdi, %rax
    ret
7:
    xor %rax, %rax
    ret

/* char *__internal_hinis_strdup_checked(const char *s) */
__internal_hinis_strdup_checked:
    test %rdi, %rdi
    jz 9f
    push %rbx
    mov %rdi, %rbx            /* src */
    /* strlen */
    xor %rcx, %rcx
8:
    cmpb $0, (%rbx, %rcx)
    je 10f
    inc %rcx
    jmp 8b
10:
    mov %rcx, %rdi
    inc %rdi                  /* +NUL */
    push %rcx                 /* len without NUL */
    call __internal_hinis_arc_alloc
    pop %rcx                  /* len */
    test %rax, %rax
    jz 11f
    inc %rcx                  /* copy NUL */
    mov %rax, %rdi
    mov %rbx, %rsi
    push %rax
    rep movsb
    pop %rax
11:
    pop %rbx
    ret
9:
    xor %rax, %rax
    ret

.global __internal_hinis_string_len
__internal_hinis_string_len:
    test %rdi, %rdi
    jz 1f
    mov (%rdi), %rax
    ret
1:
    xor %rax, %rax
    ret

.section .note.GNU-stack,"",@progbits

/* hinis_clone_x86_64.s — clone + trampoline thread tanpa libc/pthread.
 *
 * long __internal_hinis_clone_thread(void *start, void *arg, void *stack_top)
 *   rdi=start, rsi=arg, rdx=stack_top (16-byte aligned, 16 bytes free below for [start][arg])
 * Returns child tid in parent; child runs start(arg) then SYS_exit(0).
 */
.global __internal_hinis_clone_thread

.section .text
__internal_hinis_clone_thread:
    /* Simpan start/arg di stack anak: [top-16]=start, [top-8]=arg */
    movq %rdi, -16(%rdx)
    movq %rsi, -8(%rdx)
    leaq -16(%rdx), %rsi          /* stack pointer anak */
    /* flags: CLONE_VM|FS|FILES|SIGHAND|THREAD|SYSVSEM = 0x50f00 */
    mov $0x50f00, %edi
    xor %edx, %edx                /* ptid */
    xor %r10, %r10                /* ctid */
    xor %r8, %r8                  /* tls */
    mov $56, %eax                 /* SYS_clone */
    syscall
    test %rax, %rax
    jnz 1f
    /* child */
    movq (%rsi), %rax             /* start */
    movq 8(%rsi), %rdi            /* arg */
    callq *%rax
    mov $60, %eax                 /* SYS_exit */
    xor %edi, %edi
    syscall
1:
    ret

.section .note.GNU-stack,"",@progbits

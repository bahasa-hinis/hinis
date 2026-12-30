/* hinis_clone_aarch64.s — clone + trampoline thread tanpa libc/pthread.
 *
 * long __internal_hinis_clone_thread(void *start, void *arg, void *stack_top)
 *   x0=start, x1=arg, x2=stack_top (16-byte aligned; 16B bebas di bawahnya)
 * A64 clone: clone(flags=x0, stack=x1, parent_tid=x2, tls=x3, child_tid=x4),
 * __NR_clone = 220. Child berjalan start(arg) lalu SYS_exit(0).
 */
.global __internal_hinis_clone_thread

.section .text
__internal_hinis_clone_thread:
    /* Simpan [start][arg] di [top-16]: [x2-16]=start, [x2-8]=arg */
    stp x0, x1, [x2, #-16]
    movz x0, #0xf00
    movk x0, #0x5, lsl #16    /* flags: CLONE_VM|FS|FILES|SIGHAND|THREAD|SYSVSEM */
    sub x1, x2, #16            /* stack pointer anak (16-aligned) */
    mov x2, xzr                /* parent_tid */
    mov x3, xzr                /* tls */
    mov x4, xzr                /* child_tid */
    mov x8, #220               /* __NR_clone */
    svc #0
    cbnz x0, 1f                /* parent: kembalikan tid */
    /* child: sp = x1 (stack anak); [sp]=start, [sp+8]=arg */
    ldp x9, x0, [sp]
    blr x9
    mov x8, #93                /* __NR_exit */
    mov x0, xzr
    svc #0
1:
    ret

.section .note.GNU-stack,"",@progbits

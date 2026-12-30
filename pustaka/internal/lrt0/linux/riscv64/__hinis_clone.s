/* hinis_clone_riscv64.s — clone + trampoline thread tanpa libc/pthread.
 *
 * long __internal_hinis_clone_thread(void *start, void *arg, void *stack_top)
 *   a0=start, a1=arg, a2=stack_top (16-aligned; 16B bebas di bawahnya)
 * RV64 clone: clone(flags=a0, stack=a1, ptid=a2, tls=a3, ctid=a4), __NR_clone=220.
 */
.global __internal_hinis_clone_thread

.section .text
__internal_hinis_clone_thread:
    addi t0, a2, -16
    /* [top-16] = start */
    sd a0, 0(t0)
    /* [top-8]  = arg */
    sd a1, 8(t0)
    /* CLONE_VM|FS|FILES|SIGHAND|THREAD|SYSVSEM */
    li a0, 0x50f00
    /* stack anak */
    mv a1, t0
    /* ptid */
    li a2, 0
    /* tls */
    li a3, 0
    /* ctid */
    li a4, 0
    /* __NR_clone */
    li a7, 220
    ecall
    /* parent: kembalikan tid */
    bnez a0, 1f
    /* child: sp = a1 (stack anak); [sp]=start, [sp+8]=arg */
    ld t1, 0(sp)
    ld a0, 8(sp)
    jalr ra, t1
    /* __NR_exit */
    li a7, 93
    li a0, 0
    ecall
1:
    ret

.section .note.GNU-stack,"",@progbits

/* hinis_exit_zero_riscv64.s — penutup zero-runtime (--tanpa-runtime) */
.global __internal_hinis_exit

.section .text
__internal_hinis_exit:
    li a7, 94            /* __NR_exit_group */
    ecall
    li a7, 93            /* __NR_exit (fallback) */
    ecall
    j .

.section .note.GNU-stack,"",@progbits

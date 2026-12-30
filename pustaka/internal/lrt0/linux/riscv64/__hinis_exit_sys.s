/* hinis_exit_sys_riscv64.s — penutup tanpa libc (atexit internal + exit_group)
 * asm-generic: __NR_exit_group = 94, __NR_exit = 93.
 */
.global __internal_hinis_exit
.extern __internal_hinis_run_atexit

.section .text
__internal_hinis_exit:
    addi sp, sp, -16
    sd ra, 0(sp)
    call __internal_hinis_run_atexit
    ld ra, 0(sp)
    addi sp, sp, 16
    li a7, 94            /* __NR_exit_group */
    ecall
    li a7, 93            /* __NR_exit (fallback) */
    ecall
    j .

.section .note.GNU-stack,"",@progbits

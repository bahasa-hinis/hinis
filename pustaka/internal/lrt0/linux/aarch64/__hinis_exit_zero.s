/* hinis_exit_zero_aarch64.s — penutup zero-runtime (--tanpa-runtime)
 *
 * Tanpa runtime: langsung syscall exit_group (94), fallback exit (93).
 */
.global __internal_hinis_exit

.section .text
__internal_hinis_exit:
    mov x8, #94            /* __NR_exit_group */
    svc #0
    mov x8, #93            /* __NR_exit (fallback) */
    svc #0
    b .

.section .note.GNU-stack,"",@progbits

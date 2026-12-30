/* hinis_exit_zero_x86_64.s — penutup zero-runtime (--tanpa-runtime)
 *
 * Tanpa runtime sama sekali: TIDAK memanggil __internal_hinis_run_atexit
 * (milik runtime.hi) — langsung syscall exit_group. Program zero-runtime
 * bawa seluruh kebutuhannya; atexit runtime tak tersedia (by design).
 */
.global __internal_hinis_exit

.section .text
__internal_hinis_exit:
    movl $231, %eax            /* __NR_exit_group */
    syscall
    movl $60, %eax             /* __NR_exit (fallback) */
    syscall
    hlt

.section .note.GNU-stack,"",@progbits

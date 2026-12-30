/* hinis_exit_sys_aarch64.s — penutup tanpa libc (atexit internal + exit_group)
 *
 * Dipakai saat program TIDAK memakai luar fs "C" (butuh_libc=false).
 * Memanggil __internal_hinis_run_atexit (runtime.hi) lalu syscall.
 * AArch64 asm-generic: __NR_exit_group = 94, __NR_exit = 93.
 */
.global __internal_hinis_exit
.extern __internal_hinis_run_atexit

.section .text
__internal_hinis_exit:
    stp x29, x30, [sp, #-16]!
    bl __internal_hinis_run_atexit
    ldp x29, x30, [sp], #16
    mov x8, #94            /* __NR_exit_group */
    svc #0
    mov x8, #93            /* __NR_exit (fallback) */
    svc #0
    b .

.section .note.GNU-stack,"",@progbits
.section .text
/* Stub run_atexit — definisi asli dari runtime.hi (source) jika ada;
 * linker --allow-multiple-definition pilih pertama. */
.global __internal_hinis_run_atexit
__internal_hinis_run_atexit:
    ret

.section .note.GNU-stack,"",@progbits

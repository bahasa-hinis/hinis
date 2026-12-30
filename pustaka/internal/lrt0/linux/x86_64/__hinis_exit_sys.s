/* hinis_exit_sys_x86_64.s — penutup tanpa libc (atexit internal + exit_group)
 *
 * Dipakai saat program TIDAK memakai luar fs "C" (butuh_libc=false).
 * Memanggil __internal_hinis_run_atexit (runtime.hi) lalu syscall — tidak ada exit(3)/stdio C.
 */
.global __internal_hinis_exit
.extern __internal_hinis_run_atexit

.section .text
__internal_hinis_exit:
    /* SysV: saat entry, rsp ≡ 8 (mod 16). Simpan status lalu call atexit. */
    pushq %rdi                 /* status; rsp ≡ 0 (mod 16) */
    subq $8, %rsp              /* rsp ≡ 8 (mod 16) sebelum call */
    call __internal_hinis_run_atexit
    addq $8, %rsp
    popq %rdi                  /* restore kode keluar */
    movl $231, %eax            /* __NR_exit_group */
    syscall
    /* fallback */
    movl $60, %eax             /* __NR_exit */
    syscall
    hlt

.section .note.GNU-stack,"",@progbits


.section .text

.section .text
/* Stub run_atexit — definisi asli dari runtime.hi (source) jika ada;
 * linker --allow-multiple-definition pilih pertama. */
.global __internal_hinis_run_atexit
__internal_hinis_run_atexit:
    ret

.section .note.GNU-stack,"",@progbits

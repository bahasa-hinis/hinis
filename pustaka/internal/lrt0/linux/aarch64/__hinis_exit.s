/* hinis_exit_aarch64.s — penutup normal (libc exit)
 *
 * Dipakai HANYA bila program memakai luar fs "C" (butuh_libc=true).
 * Meneruskan kode keluar ke exit(3) libc (flush stdio + atexit).
 */
.global __internal_hinis_exit
.extern exit

.section .text
__internal_hinis_exit:
    b exit

.section .note.GNU-stack,"",@progbits

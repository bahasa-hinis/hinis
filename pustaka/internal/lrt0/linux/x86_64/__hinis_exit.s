/* hinis_exit_x86_64.s — penutup normal eksekusi Hinis (libc exit)
 *
 * Dipakai HANYA bila program memakai luar fs "C" (butuh_libc=true).
 * Meneruskan kode keluar ke exit(3) libc sehingga stdio libc (printf FFI "C",
 * puts, dsb.) ter-flush dan atexit diproses sebelum proses berhenti.
 */
.global __internal_hinis_exit
.extern exit

.section .text
__internal_hinis_exit:
    jmp exit

.section .note.GNU-stack,"",@progbits

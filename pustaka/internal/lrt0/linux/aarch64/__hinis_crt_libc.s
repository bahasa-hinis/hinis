/* __hinis_crt_libc.s — shim main untuk taut FFI-C glibc statis (aarch64)
 *
 * glibc statis menuntut startup-nya sendiri: crt1.o memberi _start yang
 * memanggil __libc_start_main(main, ...). Hinis punya entry `utama()`
 * (tanpa argumen), jadi kita sediakan `main` tipis yang meneruskan
 * argc/argv/envp ke __internal_hinis_set_args lalu memanggil utama.
 * Nilai balik utama dikembalikan sebagai exit code (kontrak Hinis).
 *
 * AAPCS64 ABI: sp harus ter-align 16-byte pada saat call.
 * Dipakai HANYA pada jalur taut statis FFI-C; program tanpa FFI tetap
 * memakai __hinis_lrt0.s (_start sendiri, tanpa crt glibc).
 */
.global main
.extern __internal_hinis_set_args
.extern utama

.section .text
main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    bl __internal_hinis_set_args
    bl utama
    ldp x29, x30, [sp], #16
    ret

.section .note.GNU-stack,"",@progbits

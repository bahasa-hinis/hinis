/* __hinis_crt_libc.s — shim main untuk taut FFI-C glibc statis (x86_64)
 *
 * glibc statis menuntut startup-nya sendiri: crt1.o memberi _start yang
 * memanggil __libc_start_main(main, ...). Hinis punya entry `utama()`
 * (tanpa argumen), jadi kita sediakan `main` tipis yang meneruskan
 * argc/argv/envp ke __internal_hinis_set_args lalu memanggil utama.
 * Nilai balik utama dikembalikan sebagai exit code (kontrak Hinis).
 *
 * Dipakai HANYA pada jalur taut statis FFI-C; program tanpa FFI tetap
 * memakai __hinis_lrt0.s (_start sendiri, tanpa crt glibc).
 */
.global main
.extern __internal_hinis_set_args
.extern utama

.section .text
main:
    /* main dipanggil __libc_start_main dengan rdi=argc, rsi=argv,
     * rdx=envp — teruskan apa adanya ke set_args, lalu panggil utama.
     * SysV x86_64 ABI: (%rsp + 8) adalah kelipatan 16 pada entry `main`.
     * Menyelamatkan %rbp memastikan %rsp ter-align 16-byte sebelum `call`. */
    push %rbp
    mov %rsp, %rbp
    call __internal_hinis_set_args
    call utama
    leave
    ret

.section .note.GNU-stack,"",@progbits
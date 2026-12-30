/* __hinis_crt_libc.s — shim main untuk taut FFI-C glibc statis (riscv64)
 *
 * glibc statis menuntut startup-nya sendiri: crt1.o memberi _start yang
 * memanggil __libc_start_main(main, ...). Hinis punya entry `utama()`
 * (tanpa argumen), jadi kita sediakan `main` tipis yang meneruskan
 * argc/argv/envp ke __internal_hinis_set_args lalu memanggil utama.
 * Nilai balik utama dikembalikan sebagai exit code (kontrak Hinis).
 *
 * RISC-V psABI: sp harus ter-align 16-byte pada saat call.
 * Dipakai HANYA pada jalur taut statis FFI-C; program tanpa FFI tetap
 * memakai __hinis_lrt0.s (_start sendiri, tanpa crt glibc).
 */
.global main
.extern __internal_hinis_set_args
.extern utama

.section .text
main:
    addi sp, sp, -16
    sd ra, 8(sp)
    sd s0, 0(sp)
    addi s0, sp, 16
    call __internal_hinis_set_args
    call utama
    ld ra, 8(sp)
    ld s0, 0(sp)
    addi sp, sp, 16
    ret

.section .note.GNU-stack,"",@progbits

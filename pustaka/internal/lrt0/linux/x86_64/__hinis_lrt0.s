/* lrt0 — Hinis hosted Linux entry (x86_64)
 *
 * Kernel menyerahkan argc/argv di stack. lrt0 menyimpannya via __internal_hinis_set_args,
 * lalu memanggil utama() tanpa argumen. Kode keluar = nilai balik utama.
 *
 * Kontrak Hinis: fs utama() := b64  (tanpa argc/argv)
 * Catatan: codegen_decl menghasilkan 'utama' sebagai nama entry point.
 *
 * Keluar: nilai balik utama diteruskan ke __internal_hinis_exit (libc exit) agar
 * buffer stdio libc (mis. printf FFI "C") ter-flush sebelum proses berhenti.
 */
.global _start
.extern utama
.extern __internal_hinis_set_args
.extern __internal_hinis_exit

.section .text
_start:
    xor %rbp, %rbp
    mov (%rsp), %rdi
    lea 8(%rsp), %rsi
    call __internal_hinis_set_args
    call utama
    mov %rax, %rdi
    call __internal_hinis_exit

.halt:
    hlt
    jmp .halt

.section .note.GNU-stack,"",@progbits

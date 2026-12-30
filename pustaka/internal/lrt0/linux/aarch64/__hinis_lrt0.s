/* lrt0 — Hinis hosted Linux entry (AArch64)
 *
 * Kernel A64 (Linux ABI): saat _start, argc di [sp], argv di [sp+8] —
 * BUKAN di x0/x1 (paritas lrt0 x86_64: mov argc, [rsp]; lea argv, 8(rsp)).
 * lrt0 menyimpannya via __internal_hinis_set_args, lalu memanggil utama().
 * Kode keluar = nilai balik utama → __internal_hinis_exit (libc exit).
 */
.global _start
.extern utama
.extern __internal_hinis_set_args
.extern __internal_hinis_exit

.section .text
_start:
    mov x29, xzr          /* frame pointer 0 */
    mov x30, xzr
    ldr x0, [sp]          /* argc = [sp] */
    add x1, sp, #8        /* argv = sp + 8 */
    bl __internal_hinis_set_args
    bl utama
    bl __internal_hinis_exit
.halt:
    b .halt

.section .note.GNU-stack,"",@progbits

/* lrt0 — Hinis hosted Linux entry (RISC-V RV64)
 *
 * Linux RISC-V ABI: saat _start, argc di [sp], argv di [sp+8] — BUKAN
 * di a0/a1 (R49-b: komentar lama keliru → stdargumen selalu 0; paritas
 * lrt0 x86_64/aarch64: ld argc, 0(sp); addi argv, sp, 8).
 * lrt0 menyimpannya via __internal_hinis_set_args, lalu memanggil utama().
 */
.global _start
.extern utama
.extern __internal_hinis_set_args
.extern __internal_hinis_exit

.section .text
_start:
    ld a0, 0(sp)
    addi a1, sp, 8
    call __internal_hinis_set_args
    call utama
    call __internal_hinis_exit
.halt:
    j .halt

.section .note.GNU-stack,"",@progbits

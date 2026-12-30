/* crt0 — Hinis bare-metal entry (AArch64, tanpa OS)
 *
 * Alur: _start → __internal_hinis_serial_init → salin .data → nolkan .bss
 *       → call utama → halt
 */
.global _start
.extern utama
.extern __internal_hinis_serial_init

.extern _sidata
.extern _sdata
.extern _edata
.extern _sbss
.extern _ebss

.section .text
_start:
    bl __internal_hinis_serial_init

    /* Salin .data dari LMA ke VMA: _sidata → _sdata.._edata */
    ldr x1, =_sidata
    ldr x0, =_sdata
    ldr x2, =_edata
1:
    cmp x0, x2
    b.hs 2f
    ldrb w3, [x1], #1
    strb w3, [x0], #1
    b 1b

    /* Nolkan .bss */
2:
    ldr x0, =_sbss
    ldr x2, =_ebss
3:
    cmp x0, x2
    b.hs 4f
    strb wzr, [x0], #1
    b 3b

    /* Entry bahasa */
4:
    mov x29, xzr
    mov x30, xzr
    bl utama

5:
    b 5b

.section .note.GNU-stack,"",@progbits

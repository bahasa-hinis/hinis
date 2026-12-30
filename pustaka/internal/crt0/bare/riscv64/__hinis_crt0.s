/* crt0 — Hinis bare-metal entry (RISC-V RV64, tanpa OS)
 *
 * Alur: _start → __internal_hinis_serial_init → salin .data → nolkan .bss
 *       → call utama → loop halt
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
    call __internal_hinis_serial_init

    /* Salin .data dari LMA ke VMA */
    lla t0, _sidata
    lla t1, _sdata
    lla t2, _edata
1:
    bgeu t1, t2, 2f
    lb t3, 0(t0)
    sb t3, 0(t1)
    addi t0, t0, 1
    addi t1, t1, 1
    j 1b

    /* Nolkan .bss */
2:
    lla t1, _sbss
    lla t2, _ebss
3:
    bgeu t1, t2, 4f
    sb zero, 0(t1)
    addi t1, t1, 1
    j 3b

    /* Entry bahasa */
4:
    call utama

5:
    j 5b

.section .note.GNU-stack,"",@progbits

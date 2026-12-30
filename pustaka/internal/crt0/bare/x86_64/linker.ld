/* Linker script bare-metal x86_64 — freestanding Hinis */
ENTRY(_start)

SECTIONS
{
    . = 0x1000;

    .multiboot : {
        KEEP(*(.multiboot*))
    }

    .text : {
        . = ALIGN(16);
        *(.text*)
    }

    .rodata : {
        . = ALIGN(16);
        *(.rodata*)
    }

    .data : {
        . = ALIGN(16);
        _sdata = .;
        *(.data*)
        _edata = .;
    }

    _sidata = LOADADDR(.data);

    /* Tabel paging (diisi stub 32-bit; NOLOAD dan DI LUAR [sbss,ebss)
     * agar penol .bss tak menghapusnya). */
    .pgtable (NOLOAD) : {
        . = ALIGN(4096);
        _spgtable = .;
        *(.pgtable*)
        _epgtable = .;
    }

    .bss (NOLOAD) : {
        . = ALIGN(16);
        _sbss = .;
        *(.bss*)
        *(COMMON)
        _ebss = .;
    }

    .stack (NOLOAD) : {
        . = ALIGN(16);
        . = . + 0x4000;
        stack_top = .;
    }
}

/* crt0 — Hinis bare-metal entry (x86_64, tanpa OS)
 *
 * Dua tahap:
 *   _start   (32-bit, multiboot2): stack → isi tabel paging (identitas 1GB,
 *              512× halaman 2MB) → GDT → PAE/LME/PG → lompat-jauh ke _start64
 *   _start64 (64-bit): serial_init → salin .data → nolkan .bss →
 *              call utama → halt
 *
 * Boot yang didukung: multiboot2 (GRUB, `qemu -kernel`). Tabel paging di
 * section .pgtable (NOLOAD, di luar [sbss,ebss) agar tidak terhapus
 * penol .bss). LMA == VMA (tidak ada AT terpisah).
 *
 * Kontrak Hinis: fs utama() := b64  (tanpa argc/argv)
 */

/* --- Header multiboot2 (wajib dalam 32KB pertama; di-KEEP di linker.ld) --- */
.set MB2_MAGIC, 0xE85250D6
.set MB2_ARCH,  0
.set MB2_LEN,   24

.section .multiboot,"a",@progbits
.align 8
mb_hdr:
    .long MB2_MAGIC
    .long MB2_ARCH
    .long MB2_LEN
    /* -(MAGIC+ARCH+LEN) mod 2^32 = 0x17ADAF12; literal agar clang+as sepakat
     * (clang menolak .long -(ekspresi) di luar jangkauan literal). */
    .long 0x17ADAF12
    .word 0             /* tag akhir: type = 0 */
    .word 0             /* flags = 0 */
    .long 8             /* size = 8 */

/* Header multiboot1 (kompatibilitas loader lama: magic 0x1BADB002).
 * Entry sama (_start 32-bit); EAX/EBX diabaikan stub.
 * Flag bit16 (aout-kludge): image flat-binary, alamat muat eksplisit. */
.align 4
mb1_hdr:
    .long 0x1BADB002
    .long 0x00010000
    /* -(MAGIC+FLAGS) = 0xE4514FFE; literal (alasan sama di atas). */
    .long 0xE4514FFE
    .long mb1_hdr        /* header_addr */
    .long 0x1000         /* load_addr (awal image) */
    .long _edata         /* load_end_addr (akhir PROGBITS) */
    .long _ebss          /* bss_end_addr (diharapkan nol oleh loader) */
    .long _start         /* entry_addr */

.global _start
.extern _start64
.extern stack_top

.code32
.section .text
_start:
    cli
    /* Multiboot: EAX=0x36D76289, EBX=ptr info (diabaikan utk saat ini).
     * Stack 32-bit = stack_top (di bawah 4GB, dari linker.ld). */
    mov $stack_top, %esp
    mov $stack_top, %ebp

    /* PML4[0] = PDPT | P|RW */
    mov $pdpt_t, %eax
    or $0x3, %eax
    mov %eax, pml4_t

    /* PDPT[0] = PD | P|RW */
    mov $pd_t, %eax
    or $0x3, %eax
    mov %eax, pdpt_t

    /* PD[i] = (i << 21) | P|RW|PS — identitas 1GB via 512 halaman 2MB.
     * (Halaman 1GB butuh pdpe1gb yang tak selalu ada; 2MB selalu aman.) */
    mov $pd_t, %edi
    mov $0x83, %eax
    mov $512, %ecx
1:
    mov %eax, (%edi)
    add $0x200000, %eax
    add $8, %edi
    dec %ecx
    jnz 1b

    /* GDT 64-bit + masuk long mode */
    lgdt (gdtr)
    mov %cr4, %eax
    or $0x20, %eax
    mov %eax, %cr4
    mov $0xC0000080, %ecx
    rdmsr
    or $0x100, %eax
    wrmsr
    mov $pml4_t, %eax
    mov %eax, %cr3
    mov %cr0, %eax
    or $0x80000001, %eax
    mov %eax, %cr0
    ljmp $0x08, $_start64

/* GDT: null, code64 (L=1), data — dibaca pra-copy, LMA == VMA. */
.align 8
gdt64:
    .quad 0x0000000000000000
    .quad 0x00AF9A000000FFFF
    .quad 0x00CF92000000FFFF
gdtr:
    .word 23
    .long gdt64

/* Tabel paging 4K-sejajar — NOLOAD, di luar jangkauan nol-.bss. */
.section .pgtable,"aw",@nobits
.align 4096
pml4_t:
    .space 4096
pdpt_t:
    .space 4096
pd_t:
    .space 4096

/* --- Tahap 64-bit --- */
.code64
.section .text
.global _start64
.extern utama
.extern serial_init

.extern _sidata
.extern _sdata
.extern _edata
.extern _sbss
.extern _ebss

_start64:
    /* Segmen data + stack 64-bit (CS sudah 0x08 via ljmp). */
    mov $0x10, %ax
    mov %ax, %ds
    mov %ax, %es
    mov %ax, %ss
    mov $stack_top, %rsp
    xor %rbp, %rbp

    call serial_init

    /* Salin .data dari LMA (flash/load image) ke VMA (RAM) */
    lea _sidata(%rip), %rsi
    lea _sdata(%rip), %rdi
    lea _edata(%rip), %rcx
1:
    cmp %rdi, %rcx
    jge 2f
    movb (%rsi), %al
    movb %al, (%rdi)
    inc %rsi
    inc %rdi
    jmp 1b

    /* Nolkan .bss */
2:
    lea _sbss(%rip), %rdi
    lea _ebss(%rip), %rcx
3:
    cmp %rdi, %rcx
    jge 4f
    movb $0, (%rdi)
    inc %rdi
    jmp 3b

    /* Entry bahasa */
4:
    xor %rbp, %rbp
    call utama

5:
    hlt
    jmp 5b

.section .note.GNU-stack,"",@progbits

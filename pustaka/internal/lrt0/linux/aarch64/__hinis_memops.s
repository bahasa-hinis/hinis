/* hinis_memops_aarch64.s — isi/salin memori tanpa libc.
 *
 * L0-SIMD: chunk 8-byte (LDR/STR) bila kedua pointer selaras-8, ekor byte.
 * 8-byte aman di Linux (SCTLR.A=0); tak-selaras jatuh ke loop byte
 * (semantik = loop lama). ABI A64: x0=dst, x1=src/c, x2=n (balik x0=dst).
 * Alias memset/memcpy tetap diekspor untuk residual LoopIdiom.
 */
.global __internal_hinis_memset
.global __internal_hinis_memcpy
.global memset
.global memcpy

.section .text

/* void *__internal_hinis_memset(void *dst, int c, size_t n) */
__internal_hinis_memset:
memset:
    mov x3, x0
    cbz x2, 2f
    and x4, x1, #0xff
    orr x4, x4, x4, lsl #8
    orr x4, x4, x4, lsl #16
    orr x4, x4, x4, lsl #32   /* x4 = 8 salinan byte c */
    tst x0, #7
    b.ne 3f
1:
    subs x2, x2, #8
    b.cc 4f
    str x4, [x0], #8
    cbz x2, 2f
    b 1b
4:
    add x2, x2, #8
3:
    cbz x2, 2f
5:
    strb w1, [x0], #1
    subs x2, x2, #1
    b.ne 5b
2:
    mov x0, x3
    ret

/* void *__internal_hinis_memcpy(void *dst, const void *src, size_t n) */
__internal_hinis_memcpy:
memcpy:
    mov x3, x0
    cbz x2, 2f
    orr x4, x0, x1
    tst x4, #7
    b.ne 3f
1:
    subs x2, x2, #8
    b.cc 4f
    ldr x4, [x1], #8
    str x4, [x0], #8
    cbz x2, 2f
    b 1b
4:
    add x2, x2, #8
3:
    cbz x2, 2f
5:
    ldrb w4, [x1], #1
    strb w4, [x0], #1
    subs x2, x2, #1
    b.ne 5b
2:
    mov x0, x3
    ret

.section .note.GNU-stack,"",@progbits

/* hinis_memops_x86_64.s — isi/salin memori tanpa libc.
 *
 * L0-SIMD: rep movsb/stosb (ERMSB — cepat di CPU modern, benar di semua
 * x86-64; tanpa syarat alignment, semantik forward = loop byte lama).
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
    push %rdi
    mov %esi, %eax      /* c -> %al */
    mov %rdx, %rcx
    cld
    rep stosb
    pop %rax
    ret

/* void *__internal_hinis_memcpy(void *dst, const void *src, size_t n) */
__internal_hinis_memcpy:
memcpy:
    mov %rdi, %rax
    mov %rdx, %rcx
    cld
    rep movsb
    ret

.section .note.GNU-stack,"",@progbits

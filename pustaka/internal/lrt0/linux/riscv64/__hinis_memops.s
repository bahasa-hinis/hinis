# hinis_memops_riscv64.s - isi/salin memori tanpa libc.
#
# L0: chunk 8-byte (LD/SD) bila kedua pointer selaras-8, ekor byte.
# LD/SD tak-selaras bisa fault di hw ketat - karenanya fallback loop
# byte (semantik = loop lama). ABI RV64: a0=dst, a1=src/c, a2=n
# (balik a0 = dst). Alias memset/memcpy tetap diekspor.
.global __internal_hinis_memset
.global __internal_hinis_memcpy
.global memset
.global memcpy

.section .text

# void *__internal_hinis_memset(void *dst, int c, size_t n) 
__internal_hinis_memset:
memset:
    mv t0, a0
    beqz a2, 2f
    andi t1, a1, 0xff
    slli t2, t1, 8
    or t1, t1, t2
    slli t2, t1, 16
    or t1, t1, t2
    slli t2, t1, 32
    or t1, t1, t2      # t1 = 8 salinan byte c 
    andi t2, a0, 7
    bnez t2, 3f
1:
    li t2, 8
    bltu a2, t2, 3f
    sd t1, 0(a0)
    addi a0, a0, 8
    addi a2, a2, -8
    j 1b
3:
    beqz a2, 2f
4:
    sb a1, 0(a0)
    addi a0, a0, 1
    addi a2, a2, -1
    bnez a2, 4b
2:
    mv a0, t0
    ret

# void *__internal_hinis_memcpy(void *dst, const void *src, size_t n) 
__internal_hinis_memcpy:
memcpy:
    mv t0, a0
    beqz a2, 2f
    or t2, a0, a1
    andi t2, t2, 7
    bnez t2, 3f
1:
    li t2, 8
    bltu a2, t2, 3f
    ld t3, 0(a1)
    sd t3, 0(a0)
    addi a1, a1, 8
    addi a0, a0, 8
    addi a2, a2, -8
    j 1b
3:
    beqz a2, 2f
4:
    lb t3, 0(a1)
    sb t3, 0(a0)
    addi a1, a1, 1
    addi a0, a0, 1
    addi a2, a2, -1
    bnez a2, 4b
2:
    mv a0, t0
    ret

.section .note.GNU-stack,"",@progbits

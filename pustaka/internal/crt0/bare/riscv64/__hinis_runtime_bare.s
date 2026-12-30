/* Runtime tipis bare-metal (G5 residual) — bump heap + ARC header (RV64).
 *
 * Layout header (sama runtime.hi):
 *   magic(u64)=0x524541524331  refcount(u64)  size(u64)  | payload…
 * free = no-op (bump). realloc = alloc + memcpy(n). OOM → null.
 * Callee-saved dipakai: s0-s2 (disimpan sendiri di stack).
 */
.section .bss
.align 16
heap_area:
    .space 65536
heap_area_end:

.section .data
.align 8
heap_cur:
    .quad heap_area

.section .text

.global __internal_hinis_alloc
.global __internal_hinis_free
.global __internal_hinis_realloc
.global __internal_hinis_arc_alloc
.global __internal_hinis_arc_retain
.global __internal_hinis_arc_release
.global __internal_hinis_bounds_check
.global __internal_hinis_amankan
.global __internal_hinis_strdup_checked

.equ HINIS_ARC_HDR, 24

/* void *__internal_hinis_alloc(size_t n)  a0=n → a0 */
__internal_hinis_alloc:
    beqz a0, 1f
    addi a0, a0, 7
    andi a0, a0, -8
    lla t0, heap_cur
    ld t1, 0(t0)
    add t2, t1, a0
    lla t3, heap_area_end
    bgtu t2, t3, 1f
    sd t2, 0(t0)
    mv a0, t1
    ret
1:
    li a0, 0
    ret

__internal_hinis_free:
    ret

/* void *__internal_hinis_realloc(void *p, size_t n)  a0=p a1=n → a0 */
__internal_hinis_realloc:
    addi sp, sp, -32
    /* old */
    sd s0, 0(sp)
    /* n */
    sd s1, 16(sp)
    sd ra, 24(sp)
    mv s0, a0
    mv s1, a1
    mv a0, a1
    call __internal_hinis_alloc
    beqz a0, 2f
    beqz s0, 2f
    beqz s1, 2f
    /* dst */
    mv s2, a0
    /* src */
    mv a1, s0
    /* n */
    mv a2, s1
    call __internal_hinis_memcpy
    mv a0, s2
2:
    ld s0, 0(sp)
    ld s1, 16(sp)
    ld ra, 24(sp)
    addi sp, sp, 32
    ret

/* void *__internal_hinis_arc_alloc(size_t n)  a0=n → payload */
__internal_hinis_arc_alloc:
    addi sp, sp, -16
    sd s0, 0(sp)
    sd ra, 8(sp)
    /* size */
    mv s0, a0
    addi a0, a0, HINIS_ARC_HDR
    call __internal_hinis_alloc
    beqz a0, 3f
    li t0, 0x524541524331
    sd t0, 0(a0)
    li t0, 1
    sd t0, 8(a0)
    sd s0, 16(a0)
    addi a0, a0, HINIS_ARC_HDR
3:
    ld s0, 0(sp)
    ld ra, 8(sp)
    addi sp, sp, 16
    ret

/* void __internal_hinis_arc_retain(void *payload) */
__internal_hinis_arc_retain:
    beqz a0, 4f
    addi a0, a0, -HINIS_ARC_HDR
    li t0, 0x524541524331
    ld t1, 0(a0)
    bne t0, t1, 4f
    ld t1, 8(a0)
    addi t1, t1, 1
    sd t1, 8(a0)
4:
    ret

/* void __internal_hinis_arc_release(void *payload) */
__internal_hinis_arc_release:
    beqz a0, 5f
    addi a0, a0, -HINIS_ARC_HDR
    li t0, 0x524541524331
    ld t1, 0(a0)
    bne t0, t1, 5f
    ld t1, 8(a0)
    addi t1, t1, -1
    sd t1, 8(a0)
    bnez t1, 5f
    sd zero, 0(a0)
5:
    ret

/* void __internal_hinis_bounds_check(i64 idx, i64 len) */
__internal_hinis_bounds_check:
    bgeu a0, a1, 6f
    ret
6:
    j 6b

/* void *__internal_hinis_amankan(void *p) */
__internal_hinis_amankan:
    beqz a0, 7f
    addi a0, a0, -HINIS_ARC_HDR
    li t0, 0x524541524331
    ld t1, 0(a0)
    bne t0, t1, __internal_hinis_strdup_checked
    ld t1, 8(a0)
    addi t1, t1, 1
    sd t1, 8(a0)
    addi a0, a0, HINIS_ARC_HDR
    ret
7:
    li a0, 0
    ret

/* char *__internal_hinis_strdup_checked(const char *s) */
__internal_hinis_strdup_checked:
    beqz a0, 9f
    addi sp, sp, -32
    /* src */
    sd s0, 0(sp)
    /* len */
    sd s1, 16(sp)
    sd ra, 24(sp)
    mv s0, a0
    li s1, 0
8:
    add t0, s0, s1
    lbu t1, 0(t0)
    beqz t1, 10f
    addi s1, s1, 1
    j 8b
10:
    /* +NUL */
    addi a0, s1, 1
    call __internal_hinis_arc_alloc
    beqz a0, 11f
    mv s2, a0
    /* salin NUL */
    addi a2, s1, 1
    mv a1, s0
    call __internal_hinis_memcpy
    mv a0, s2
11:
    ld s0, 0(sp)
    ld s1, 16(sp)
    ld ra, 24(sp)
    addi sp, sp, 32
    ret
9:
    li a0, 0
    ret

.global __internal_hinis_string_len
__internal_hinis_string_len:
    beqz a0, 1f
    ld a0, 0(a0)
    ret
1:
    li a0, 0
    ret

.global __internal_hinis_memcpy
.global __internal_hinis_memset

/* void *memcpy(dst:a0, src:a1, n:a2) — loop byte, tanpa dependensi. */
__internal_hinis_memcpy:
    mv t0, a0
    beqz a2, 1f
0:
    lbu t1, 0(a1)
    sb t1, 0(a0)
    addi a1, a1, 1
    addi a0, a0, 1
    addi a2, a2, -1
    bnez a2, 0b
1:
    mv a0, t0
    ret

/* void *memset(dst:a0, c:a1, n:a2) — loop byte, tanpa dependensi. */
__internal_hinis_memset:
    mv t0, a0
    beqz a2, 1f
0:
    sb a1, 0(a0)
    addi a0, a0, 1
    addi a2, a2, -1
    bnez a2, 0b
1:
    mv a0, t0
    ret

.section .note.GNU-stack,"",@progbits

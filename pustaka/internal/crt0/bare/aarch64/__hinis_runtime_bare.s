/* Runtime tipis bare-metal (G5 residual) — bump heap + ARC header (A64).
 *
 * Layout header (sama runtime.hi):
 *   magic(u64)=0x524541524331  refcount(u64)  size(u64)  | payload…
 * free = no-op (bump). realloc = alloc + memcpy(n). OOM → null.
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

.set HINIS_ARC_HDR, 24

/* void *__internal_hinis_alloc(size_t n)  x0=n → x0 */
__internal_hinis_alloc:
    cbz x0, 1f
    add x0, x0, #7
    and x0, x0, #~7
    adrp x1, heap_cur
    ldr x2, [x1, #:lo12:heap_cur]
    mov x3, x2
    add x3, x3, x0
    adrp x4, heap_area_end
    ldr x4, [x4, #:lo12:heap_area_end]
    cmp x3, x4
    b.hi 1f
    str x3, [x1, #:lo12:heap_cur]
    mov x0, x2
    ret
1:
    mov x0, xzr
    ret

__internal_hinis_free:
    ret

/* void *__internal_hinis_realloc(void *p, size_t n)  x0=p x1=n → x0 */
__internal_hinis_realloc:
    stp x19, x20, [sp, #-32]!
    stp x21, x30, [sp, #16]
    mov x19, x0              /* old */
    mov x20, x1              /* n */
    mov x0, x1
    bl __internal_hinis_alloc
    cbz x0, 2f
    cbz x19, 2f
    cbz x20, 2f
    mov x21, x0              /* dst */
    mov x1, x19              /* src */
    mov x2, x20              /* n */
    bl __internal_hinis_memcpy
    mov x0, x21
2:
    ldp x21, x30, [sp, #16]
    ldp x19, x20, [sp], #32
    ret

/* void *__internal_hinis_arc_alloc(size_t n)  x0=n → payload */
__internal_hinis_arc_alloc:
    stp x19, x30, [sp, #-16]!
    mov x19, x0              /* size */
    add x0, x0, #HINIS_ARC_HDR
    bl __internal_hinis_alloc
    cbz x0, 3f
    movz x1, #0x4331
    movk x1, #0x4152, lsl #16
    movk x1, #0x5245, lsl #32
    str x1, [x0]
    mov x1, #1
    str x1, [x0, #8]
    str x19, [x0, #16]
    add x0, x0, #HINIS_ARC_HDR
3:
    ldp x19, x30, [sp], #16
    ret

/* void __internal_hinis_arc_retain(void *payload) */
__internal_hinis_arc_retain:
    cbz x0, 4f
    sub x0, x0, #HINIS_ARC_HDR
    movz x1, #0x4331
    movk x1, #0x4152, lsl #16
    movk x1, #0x5245, lsl #32
    ldr x2, [x0]
    cmp x1, x2
    b.ne 4f
    ldr x2, [x0, #8]
    add x2, x2, #1
    str x2, [x0, #8]
4:
    ret

/* void __internal_hinis_arc_release(void *payload) */
__internal_hinis_arc_release:
    cbz x0, 5f
    sub x0, x0, #HINIS_ARC_HDR
    movz x1, #0x4331
    movk x1, #0x4152, lsl #16
    movk x1, #0x5245, lsl #32
    ldr x2, [x0]
    cmp x1, x2
    b.ne 5f
    ldr x2, [x0, #8]
    sub x2, x2, #1
    str x2, [x0, #8]
    cbnz x2, 5f
    str xzr, [x0]
5:
    ret

/* void __internal_hinis_bounds_check(i64 idx, i64 len) */
__internal_hinis_bounds_check:
    cmp x0, x1
    b.hs 6f
    ret
6:
    b 6b

/* void *__internal_hinis_amankan(void *p) */
__internal_hinis_amankan:
    cbz x0, 7f
    sub x0, x0, #HINIS_ARC_HDR
    movz x1, #0x4331
    movk x1, #0x4152, lsl #16
    movk x1, #0x5245, lsl #32
    ldr x2, [x0]
    cmp x1, x2
    b.ne __internal_hinis_strdup_checked
    ldr x2, [x0, #8]
    add x2, x2, #1
    str x2, [x0, #8]
    add x0, x0, #HINIS_ARC_HDR
    ret
7:
    mov x0, xzr
    ret

/* char *__internal_hinis_strdup_checked(const char *s) */
__internal_hinis_strdup_checked:
    cbz x0, 9f
    stp x19, x20, [sp, #-32]!
    stp x21, x30, [sp, #16]
    mov x19, x0              /* src */
    mov x20, xzr             /* len */
8:
    ldrb w2, [x19, x20]
    cbz w2, 10f
    add x20, x20, #1
    b 8b
10:
    mov x0, x20
    add x0, x0, #1           /* +NUL */
    bl __internal_hinis_arc_alloc
    cbz x0, 11f
    mov x21, x0
    add x2, x20, #1          /* salin NUL */
    mov x1, x19
    bl __internal_hinis_memcpy
    mov x0, x21
11:
    ldp x21, x30, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
9:
    mov x0, xzr
    ret

.global __internal_hinis_string_len
__internal_hinis_string_len:
    cbz x0, 1f
    ldr x0, [x0]
    ret
1:
    mov x0, xzr
    ret

.global __internal_hinis_memcpy
.global __internal_hinis_memset

/* void *memcpy(dst:x0, src:x1, n:x2) — loop byte, tanpa dependensi. */
__internal_hinis_memcpy:
    mov x3, x0
    cbz x2, 1f
0:
    ldrb w4, [x1], #1
    strb w4, [x0], #1
    subs x2, x2, #1
    b.ne 0b
1:
    mov x0, x3
    ret

/* void *memset(dst:x0, c:x1, n:x2) — loop byte, tanpa dependensi. */
__internal_hinis_memset:
    mov x3, x0
    cbz x2, 1f
0:
    strb w1, [x0], #1
    subs x2, x2, #1
    b.ne 0b
1:
    mov x0, x3
    ret

.section .note.GNU-stack,"",@progbits

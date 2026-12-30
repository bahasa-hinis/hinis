/* hinis_sig_riscv64.s — graceful shutdown (port Fase 2 webserver)
 *
 * Cermin __hinis_sig.s x86_64: SIGINT/SIGTERM → penangan asm menyalakan
 * bendera (memori .data), lalu ret; kernel melompat ke
 * __hinis_sigreturn_stub (SA_RESTORER) yang menjalankan rt_sigreturn
 * (nr 139). Hinis membaca bendera lewat __hinis_sigflag_hentikan() dan
 * memasang penangan lewat __hinis_sig_pasang(sig) — struct
 * kernel_sigaction generik disusun di sini (handler, SA_RESTORER,
 * restorer, mask=0), syscall rt_sigaction nr 134.
 *
 * Konvensi: argumen a0, balik a0; t0-t1 bebas dipakai penangan
 * (kernel menyimpan/memulihkan semua register di sekitar penangan).
 */

.global __hinis_sig_pasang
.global __hinis_sigflag_hentikan
.global __hinis_penangan_sig_henti
.global __hinis_sigreturn_stub

.text

/* penangan sinyal: cukup nyalakan bendera lalu kembali (async-signal-safe). */
__hinis_penangan_sig_henti:
    la t0, __hinis_sig_bendera
    li t1, 1
    sd t1, 0(t0)
    ret

/* restorer wajib utk rt_sigaction (SA_RESTORER). */
__hinis_sigreturn_stub:
    li a7, 139              /* __NR_rt_sigreturn */
    ecall

/* b64 __hinis_sigflag_hentikan() — baca bendera. */
__hinis_sigflag_hentikan:
    la a0, __hinis_sig_bendera
    ld a0, 0(a0)
    ret

/* b64 __hinis_sig_pasang(sig) — pasang penangan utk satu sinyal. */
__hinis_sig_pasang:
    addi sp, sp, -64
    sd ra, 56(sp)
    sd s0, 48(sp)
    sd a0, 40(sp)           /* simpan sig */
    /* struct kernel_sigaction generik di sp+0: handler, flags, restorer, mask */
    la t0, __hinis_penangan_sig_henti
    sd t0, 0(sp)            /* handler  */
    li t0, 0x04000000       /* SA_RESTORER */
    sd t0, 8(sp)            /* flags    */
    la t0, __hinis_sigreturn_stub
    sd t0, 16(sp)           /* restorer */
    sd zero, 24(sp)         /* mask = kosong */
    /* syscall4(134, sig, act, 0, 8) */
    ld a0, 40(sp)           /* sig */
    addi a1, sp, 0          /* act */
    li a2, 0                /* lama = nihil */
    li a3, 8                /* sigsetsize */
    li a7, 134              /* __NR_rt_sigaction */
    ecall
    ld ra, 56(sp)
    ld s0, 48(sp)
    addi sp, sp, 64
    ret

.data
.globl __hinis_sig_bendera
__hinis_sig_bendera:
    .quad 0

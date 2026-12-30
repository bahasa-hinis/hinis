# runtime — Linux AArch64

`__hinis_runtime.hi` + `__hinis_formatter.hi` — varian aarch64
(file per-target terpisah: tanpa f128/f64, atomic non-atomic untuk
single-thread, call_worker dengan align SP via vreg + and).

- `__hinis_runtime.hi` — runtime inti: call_worker A64
  (mov save,sp; and sp,sp,#mask; blr fn; mov sp,save),
  syscall gettid=178, futex=98, epoll_pwait=75 (read=63, write=64, exit=93)
- `__hinis_formatter.hi` — format; %f (float) menulis '?' + tlen=1
  (tanpa f64_to_str/bitcast — A64 float menyusul)

Status: `__hinis_runtime.o` + `__hinis_formatter.o` TERKOMPILASI
(codegen aarch64 — GLOBAL_ADDR adrp+add + movz/movk) dan diverifikasi
end-to-end qemu-aarch64 (Tahap 6): stdio::cetak + exit 42.

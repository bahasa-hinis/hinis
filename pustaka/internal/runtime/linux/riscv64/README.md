# runtime — Linux RISC-V 64

`__hinis_runtime.hi` + `__hinis_formatter.hi` = SAMA untuk semua arch
(branch `@@jika target.arch` di dalam file). Branch riscv64: atomic
(amoadd.d.aqrl / amoswap.d.aqrl), gettid=178, futex=98, read=63,
write=64, exit=93, epoll_pwait=75, call_worker (andi sp + jalr).

Status: `__hinis_runtime.o` MENUNGGU Tahap 4 codegen riscv64.

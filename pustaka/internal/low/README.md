# Pustaka Internal Low: Hardware & OS Abstraction Layer (HAL)

Direktori ini menyediakan abstraksi tingkat rendah untuk seluruh target OS dan arsitektur yang didukung Hinis:

| Lokasi / Berkas | Target / Peran |
|---|---|
| [`osport.hi`](./osport.hi) | **L2 HAL Master Dispatcher (tunggal)** — satu-satunya `osport.hi`; target-aware lewat `@@jika` di dalam berkas |
| [`linux/<arch>/sis.hi`](./linux/x86_64/sis.hi) | Binding syscall Linux per-ars (`syscall` / `svc` / `ecall`) |
| [`linux/<arch>/nosis.hi`](./linux/x86_64/nosis.hi) | Konstanta & nomor syscall Linux per-ars |
| [`linux/<arch>/mem.hi`](./linux/x86_64/mem.hi) | Alokator tier-menengah per-ars Linux |
| [`bare/`](./bare/) | Backend freestanding / bare-metal (UART / serial port) |
| [`freebsd/`](./freebsd/) | Backend FreeBSD libc (hosted) |
| [`darwin/`](./darwin/) | Backend macOS Darwin libSystem (hosted) |
| [`windows/`](./windows/) | Backend Windows Win32 / MinGW (hosted) |

Aturan: TIDAK ada `mem.hi`/`nosis.hi`/`sis.hi` di akar `low/`
selain `osport.hi` — backend hidup di folder `<os>/<arch>/` masing-masing
dan dipilih resolver target-low (fallback agnostik bila target-file
tak ada). `mem.hi` per-ars mengimpor `../../osport` (arah satu arah;
`osport.hi` tidak mengimpor `mem` agar tak siklus).

Batasan diketahui (blastoma eksplisit per-ars):
impor multi-ars se-basename dgn alias berbeda di SATU berkas
(mis. 3× `sis.hi` sebagai `sis_linux_*`) ditolak checker bentrok-namespace
— edit `osport.hi` 09-2026 membuktikannya (4 galat; akar belum dipetakan).
Selama itu, resolusi per-ars lewat injeksi target (`sis::`/`nosis::`
telanjang di `osport.hi` dialihkan ke file ars target). Jangan
menambahkan impor ber-alias multi-ars tanpa memperbaiki checker dulu.

> **Catatan Arsitektur:** Struktur di dalam `pustaka/internal/low/` bersifat **identik dan dibekukan** di seluruh paket distribusi target untuk mendukung *cross-compilation* via flag `--target=` dan `--arch=`.

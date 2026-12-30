<div align="center">

# Hinis

**Bahasa pemrograman sistem dan kompilator *self-hosted* dalam Bahasa Indonesia.**

Menghasilkan biner statis mandiri tanpa ketergantungan `libc` — cepat, ramping, dan dirancang dari nol untuk Linux serta sistem *freestanding/baremetal*.

[![Rilis](https://img.shields.io/badge/rilis-0.5.0-blue.svg)](https://hinis.dev/unduh)
[![Lisensi](https://img.shields.io/badge/lisensi-Apache--2.0-green.svg)](LICENSE.txt)
[![Platform](https://img.shields.io/badge/platform-Linux%20x86__64%20%7C%20aarch64%20%7C%20riscv64-lightgrey.svg)](#dukungan-platform)
[![Self-Hosted](https://img.shields.io/badge/kompilator-self--hosted-orange.svg)](#alur-kompilasi)

[Situs Resmi](https://hinis.dev) · [Dokumentasi](https://hinis.dev/docs) · [Unduh](https://hinis.dev/unduh) · [Paket](https://paket.hinis.dev) · [X (@bahasa_hinis)](https://x.com/bahasa_hinis)

</div>

---

## Mengapa Hinis?

- **Self-hosted penuh** — Kompilator (`62` berkas sumber di `sumber/`) dan pustaka standar ditulis sepenuhnya dalam bahasa Hinis.
- **Biner statis tanpa `libc`** — Rantai kompilasi native menghasilkan executable statis yang ringkas melalui perakit/penaut native `lancah`.
- **Keamanan memori terstruktur** — Pemeriksaan *ownership*/*borrow*, pembatasan operasi penunjuk di dalam blok `riskan`, dan penangkapan penunjuk fungsi `nihil` sejak waktu kompilasi.
- **Pustaka standar luas** — `91` modul di `pustaka/std/`, mencakup I/O, jaringan TCP/UDP, `epoll`, HTTP/HTTPS, TLS, X.509, kriptografi (SHA/HMAC/AES-GCM), JSON/TOML, ZIP/tar, Unicode/UTF-8, dan sinkronisasi utas.
- **Sintaks akrab & ekspresif** — Dirancang agar kode sistem terasa jelas dan nyaman dibaca dalam bahasa Indonesia.

## Alur Kompilasi

```mermaid
flowchart LR
    A["Kode Sumber (.hi)"] --> B["Lexer & Parser (AST)"]
    B --> C["Analisis Semantik"]
    C --> D["HinisIR & Optimasi"]
    D --> E["MachIR & Alokasi Register"]
    E --> F["Assembly / Objek ELF"]
    F --> G["Biner Statis (lancah)"]
```

## Contoh: Halo, Dunia!

Simpan sebagai `halo.hi`:

```hinis
butuh "std/stdio"

fs utama() := b64 {
    stdio::cetak("Halo, dunia!")

    kembalikan 0
}
```

Kompilasi dan jalankan:

```bash
hinis halo.hi -ke halo && ./halo
```

## Memulai

Pasang rilis biner **`0.5.0`** (29-12-2026) dengan skrip installer resmi:

```bash
curl -sSfL https://hinis.dev/pasang.sh | sh
```

Atau unduh paket `.tar.gz`, file tanda tangan `.sig`, dan verifikasi `SHA-256`/GPG di [hinis.dev/unduh](https://hinis.dev/unduh).

Panduan belajar lengkap, referensi kata kunci, tipe data, CLI, dan pustaka standar tersedia di [hinis.dev/docs](https://hinis.dev/docs).

## Dukungan Platform

| Target | `x86_64` | `aarch64` | `riscv64` |
| --- | :---: | :---: | :---: |
| **Linux** | Didukung | Didukung | Didukung |
| **Freestanding / Baremetal** | Didukung | Didukung | Didukung |

> OS dan arsitektur lain belum didukung saat ini.

## Tata Letak Repositori

| Jalur | Deskripsi |
| --- | --- |
| `sumber/` | Kode sumber kompilator (`lexer`, `parser`, `ast`, `semantik`, `ir`, `backend`, `taut`, `cache`, `cli`) |
| `pustaka/std/` | Pustaka standar (`91` modul `.hi`) |
| `pustaka/internal/` | Runtime, `lrt0`, `crt0` baremetal, dan lapisan low-level per arsitektur |
| `uji/` | Suite pengujian terkelompok (`uji_std`, `uji_galat`, `uji_instruksi`, `uji_tipe`, `uji_regresi`, `uji_fitur`, `uji_backend`, `uji_rilis`, `uji_negatif_milik`, `uji_audit_memori`, `uji_perakit`, `uji_silang`, `uji_probe_memori`) |
| `Makefile` | Otomasi mandiri: `bangun`, `pasang`, `bersihkan`, `hapus`, `uji`, dan `uji_<nama>` |
| `VERSI` | Informasi versi rilis saat ini (`hinis 0.5.0`) |
| `LICENSE.txt` | Teks lisensi Apache License 2.0 |
| `KONTRIBUSI.md` | Pedoman kontribusi kode dan pelaporan bug |
| `KEAMANAN.md` | Kebijakan pelaporan kerentanan keamanan |
| `MEREK_DAGANG.md` | Ketentuan penggunaan nama dan tanda dagang Hinis |

## Membangun dari Kode Sumber

> **Peringatan:** Membangun dari kode sumber **tidak direkomendasikan** untuk penggunaan umum. Gunakan paket biner siap pakai dari [hinis.dev/unduh](https://hinis.dev/unduh) kecuali Anda ingin mengembangkan atau menguji kompilator.

Karena Hinis bersifat *self-hosted*, proses build mewajibkan kompilator *bootstrap* (`$HOME/.hinis/bin/hinis`) dan perakit/penaut native (`$HOME/.hinis/bin/lancah`, proyek terpisah) yang sudah terpasang di mesin Anda.

```bash
make bangun       # bangun berkas .o pustaka/internal/ dan build/hinis
make pasang       # salin biner hasil build & .o pustaka/ ke $HOME/.hinis
make bersihkan    # hapus artefak build (build/ dan pustaka/**/*.o)
make hapus        # hapus seluruh instalasi di $HOME/.hinis
```

Opsi kustomisasi:

```bash
make bangun ARCH=riscv64        # lintas arsitektur (x86_64 | aarch64 | riscv64)
make pasang PREFIX=/opt/hinis   # lokasi instalasi kustom
```

Jalankan `make bantu` untuk melihat seluruh target dan variabel yang tersedia.

## Pengujian

Target pengujian otomatis memakai biner hasil `make bangun` (`build/hinis`), atau jatuh kembali ke kompilator terpasang (bisa dioverride dengan `HINIS=/jalur/bin/hinis`):

```bash
make uji                 # jalankan seluruh suite pengujian di dalam folder uji/
make uji_std             # uji pustaka standar (uji/uji_std)
make uji_galat           # uji diagnostik kesalahan kompilasi (uji/uji_galat)
make uji_rilis           # uji mode debug dan --rilis (uji/uji_rilis)
make uji_negatif_milik   # uji penolakan aturan kepemilikan memori
make uji_audit_memori    # audit ownership, borrow, batas indeks, dan riskan
```

Setiap subfolder di dalam `uji/` dapat dijalankan langsung dengan pola `make <nama_folder>`.

## Komunitas & Kontribusi

Kontribusi sangat diterima. Sebelum membuka perubahan, silakan baca:

- [Pedoman Kontribusi](KONTRIBUSI.md)
- [Kebijakan Keamanan](KEAMANAN.md)
- [Ketentuan Merek Dagang](MEREK_DAGANG.md)

Ikuti perkembangan terbaru di [GitHub `bahasa-hinis`](https://github.com/bahasa-hinis) dan [X `@bahasa_hinis`](https://x.com/bahasa_hinis).

## Lisensi

Copyright 2026 The Hinis Authors.  
Hinis dilisensikan di bawah [Apache License 2.0](LICENSE.txt).

# PUSTAKA STANDAR HINIS — Inventaris, Idiom & Changelog

> Terakhir diperbarui: 10-10-2026 (siap rilis 0.7.5) · Baseline: `linux-x86_64/`
> · Status terukur 10-10-2026 (sesudah `8501c61`, perbaikan codec a32):
> `uji.sh` **157/157** (0 gagal) · `uji_semua` **421/421** (0 gagal kompilasi,
> 410 eksekusi) · silang aarch64+riscv64 **191/198** (0 gagal, 7 lewati-qemu)
> · hosted **4/4** · bootstrap dua-langkah **konvergen**
> · **gate penuh 15 tahap 15/0** (1629s)
>
> Gate penuh kini menutup seluruh verifikasi rilis: bootstrap, uji silang,
> hosted, dan sinkron 8 distro. Cacat gate yang dulu membuat `uji_semua`
> keluar 0 meski ada kegagalan sudah ditutup (45d4dae): `uji_semua` kini
> `exit 1` bila ada kegagalan kompilasi, dan gate memanggilnya apa adanya.
>
> Sisa 11 exit non-nol pada `uji_semua` adalah **kode sinyal yang disengaja**
> (`smoke_*`, `apung.hi`, `ec_*`), bukan kegagalan. Tidak ada kegagalan
> runtime tersisa.
>
> Angka `uji_std`/`uji_error`/`negatif_milik` tidak dicantumkan di sini karena
> tidak diukur ulang pada putaran ini; ketiganya tetap dijalankan sebagai
> tahap gate dan hijau.
>
> Dokumen ini adalah SSOT untuk pustaka standar **Hinis** (`.hi`, Gen3).
> Revisi terdahulu era Hinis (`.hi`, tag P1/Rxx, BE-77) sudah tidak berlaku;
> isi dokumen ini ditulis ulang dari kondisi kode saat ini.
> Setiap penambahan/perbaikan modul wajib memperbarui inventaris (§4) dan
> changelog (§5).
>
> Uji pustaka: `uji/uji_std/*.hi` (109 berkas aktif; berkas `_` = manual) — jalankan
> `make uji_std`.

---

## 1. Konvensi Umum

- **Bahasa**: Hinis (`.hi`), gaya Indonesia: `fs`, `fana`, `kekal`, `kembalikan`, dst.
- **Impor**: `butuh "std/<modul>"`; pemanggilan `modul::fungsi(...)`.
- **Visibilitas**: default publik; `rahasia` = internal modul (tidak untuk konsumen).
- **Tanda tangan publik yang sudah ada JANGAN diubah** (kompatibilitas);
  perbaikan = tambah fungsi baru / perbaiki isi.
- **Lapisan**:
  - `source/pustaka/std/*.hi` — API publik platform-agnostik.
  - `source/pustaka/internal/low/<os>/<arch>/*.hi` — HAL + syscall per-target.
- **Error**: kode negatif (-errno), `b8` 0/1, atau `lempar` + `coba`/`tangkap` (§3b).
- **Memori**: milik pemanggil untuk string hasil fungsi std; pola tunda-bebas
  (`tunda stdmemori::bebaskan(buf)`) adalah idiom resmi.

### 1b. Peta jalan lapisan (disepakati 10-10-2026)

Pustaka sudah lebar (82 modul: HTTP, TLS 1.3, WebSocket, JSON/TOML, crypto,
ZIP, kanal, sinkronisasi, penjadwal). Kekurangan Hinis bukan lebih banyak API,
tetapi **satu lapisan perekat** yang membuat 82 modul itu bisa dipakai
bersama untuk program nyata yang kompleks. `async`/`await` **sengaja tidak
diadopsi** (keputusan 10-10-2026): Hinis memakai model aktor + kanal dan memori
manual tanpa GC; coroutine bertumpuk bertabrakan dengan keduanya. Penggantinya
adalah userland di atas primitif yang sudah ada.

| # | Usulan | Alasan prioritas | Status |
|---|---|---|---|
| 1 | `Hasil<T, E>` — nilai *atau* galat dalam satu nilai | Hari ini galat sempit (b8 / -errno / `lempar`), jadi setiap API yang bisa gagal memaksa caller punya variabel keluar terpisah (`stdkanal::kanal_terima(k, keluar)`). Prereq kompos untuk semua modul. | dikerjakan |
| 2 | Iterasi/HOF seragam (`untuk_setiap`) | Pola "konsumsi sekumpulan data" diulang dengan bentuk berbeda di tiap modul; satu HOF menyatukan | **selesai** |
| 3 | `desimal` presisi-tetap (fixed-point) | Uang/nilai tidak boleh `a32`/`a64` (0.1+0.2 != 0.3). Bukti di Hinis: `0.1 + 0.2 == 0.3` bernilai **salah** | **selesai** |
| 4 | Terminal raw mode + key input | Pintu masuk program interaktif (REPL, editor, progress bar) | terjadwal |
| 5 | Socket non-blocking + `pemilih` (userland) | Fondasi jaringan real-world (server banyak koneksi, proxy) tanpa menambah coroutine | terjadwal |

Butir 2-5 adalah **userland** — tidak butuh parser, backend, atau
perubahan model memori.

Butir 1 awalnya dianggap userland juga, dan ternyata tidak: `Hasil<T, E>`
adalah struktur generic pertama di std, sementara generic Hinis hanya jalan
di dalam satu berkas. Dua cacat compiler harus diperbaiki lebih dulu:

1. **Generic lintas modul.** Registry nama generic di parser dibuat
   per-berkas lalu dibuang, sementara berkas utama diparse sebelum modul
   di-merge. Registry kini bertahan lintas berkas; closure `butuh` di
   pre-pan supaya generic std terlihat sebelum berkas utama diparse.
2. **Inferensi param tip bersarang.** Dulu hanya bentuk `x: T` yang
   terinferensi; `h: Hasil<T, E>` tidak. Ditambah unifier struktural di
   semantik.hi.

---

## 2. Cara memakai dokumen ini

- Ingin contoh idiomatik fitur bahasa → **§3 (matriks idiom → modul)**.
- Ingin daftar API modul → baca sumber modul + `uji_std/<modul>_uji.hi`.
- Mengubah std → ikuti alur: ubah → bangun ulang compiler bila perlu (`make bangun`) →
  `make uji_regresi` + `make uji_std` hijau → catat di §5.

---

## 3. Matriks idiom → modul (cakupan fitur Hinis di std)

Setiap fitur bahasa WAJIB punya minimal satu pemakaian idiomatik di std
(bukan hanya di uji). Status per 24-09-2026:

### 3a. Fitur nilai & abstraksi

| Fitur | Status | Idiom di std | Uji |
|---|---|---|---|
| `hof` (fungsi sbg nilai/param) | ✅ | `stdidiom::{tiap,lipat,hitung}_b64`, `stddaftar::{urut,tiap}`, `stdhimpun::himpun_tiap`, `stdreguler::reg_pisah` (param `f: fs`); `stdhttp::layani(port, penangan: fs)`; `stduji::ukur_kosong(nama, n, fn: fs)` | `stdidiom_uji`, `stddaftar_uji`, `stdhimpun_uji`, `stdreguler_uji`, `hof_test`, `hof_closure` |
| `desimal` (fixed-point) | ✅ | `stddesimal::{desimal_dari_teks, ke_teks, tambah, kali, bagi, banding, ...}` — `b64` diskalakan 10^4, tanpa floating point. `a64` tidak bisa dipakai: `0.1+0.2 == 0.3` bernilai salah | `stddesimal_uji` |
| HOF seragam | ✅ | `stdidiom::{untuk_setiap,untuk_sampai,untuk_cari,untuk_lipat}` — SATU bentuk untuk semua tipe elemen (`[b64]`, `[rangkaian]`, ...), menggantikan kebutuhan varian `*_b64` per tipe | `stdidiom_uji` |
| `fs` bertipe `fs(T)->R` | ✅ | `f: fs(b64) -> kosong`, `banding: fs(b64,b64) -> b64`, `fn: fs() -> kosong`. Dicek dua arah: (1) panggilan tak-langsung `f(args)` vs signature yang dideklarasikan, (2) fungsi konkret yang dialirkan ke parameter bertipe (arity + tipe param). Bentuk salah kini DITOLAK saat kompilasi, bukan core-dump saat jalan | `hof_signature`, `fs_arity_salah`, `fs_tipe_salah`, `fs_panggil_salah` |
| `fs` polos (DITOLAK) | ❌ | `f: fs` tanpa signature kini galat kompilasi:
  "tipe fs polos ditiadakan". Semua titik sudah dimigrasi: `jejak_alamat`
  menerima alamat `b64` langsung (pemanggil me-cast), pekerja kolam me-cast
  ke `fs(b64)->b64`, dan `untuk_*` memakai `fs(T)->..` penuh (lambda jalan
  setelah batas monomorph `label` diangkat). Tidak ada sisa. | — |
| HOF generik + lambda | ✅ | `f: fs(T)->..` pada fungsi generik BISA di-parse dan dicek, TETAPI mematikan pemanggil lambda: sintesis monomorph tak bisa mengklon closure yang dialirkan ke fungsi generik. Karena lambda adalah bentuk callback utama, `untuk_*` SENGAJA tetap pada `fs` polos sampai batas monomorph itu diangkat. Bentuk bernama tetap jalan. UPDATE: `label`/`pergike` kini masuk allowlist klon monomorph, jadi `untuk_*` kembali berssignature penuh dan lambda maupun bernama jalan. | | — |
| `fs` polos | ⚠️ | `f: fs` tanpa signature tetap didukung tapi TIDAK diperiksa (perilaku belum diverifikasi). Dipakai di titik yang belum dimigrasi. Bentuk salah tetap lolos lalu meledak saat jalan | — |
| `lambda` (`(x: t) -> expr`) | ✅ | argumen inline: `lipat_b64(d, 0, (ak: b64, e: b64) -> ak + e)` | `stdidiom_uji`, `hof_closure` |
| `perilaku` (trait/mixin) | ✅ | `stdbentuk::{Gambar, KotakG}` — adopsi lintas modul oleh user | `stdbentuk_uji` |
| `gabungan` (union bertag) | ✅ | varian pesan di `stdhttp`, `stdarsip`, `stdungkit` | suite kepemilikan |
| `enum` | ✅ SEBAGIAN (tanpa alias b64; koersi implisit di posisi baca) | `stdlog::TingkatLog`, varian di `stdreguler`, `stdselidik` | `stdlog_uji` |
| `semai` (spawn aktor) | ✅ | pool pekerja `stdhttp` (`pekerja_pool[i] = semai pekerja_http(i)`) | `mem_uji` (asing) |

### 3b. Penanganan galat

| Fitur | Status | Idiom di std | Uji |
|---|---|---|---|
| `coba` / `tangkap` | ✅ | `stdsalut`, `stdhttp` (pola: `coba { ... } tangkap e { ... }`) | `stdsalut_uji` (via `uji_std`) |
| `lempar <kode>` | ✅ | `stdberkas` (lempar 1/2 utk I/O gagal + `tunda tutup(fd)` di sisi baca) | `stdberkas_uji`, `ec_*` (pola exit-nilai) |

### 3c. Instruksi kontrol alir

| Instruksi | Status | Idiom di std | Uji |
|---|---|---|---|
| `singkap` / `ketika` | ✅ | `stdberkas` (dispatch mode/karakter) | `kontrol_alir` |
| `label` / `pergike` | ✅ | `stdidiom::cari_2d` — lompat-**maju** keluar 2 aras loop (`hentikan` hanya 1 aras) | `stdidiom_uji`, `kontrol_alir`, `label` |
| `kepada` (match) | ✅ | dispatch di `stdmtk` | `test_kepada_*`, `kepada` |
| `ulangi` (+ `hentikan`/`lanjutkan`) | ✅ | loop baca-ulang di `stdberkas` | `loop_*`, `ulangi` |
| `tunda` (defer LIFO) | ✅ | `tunda tutup(fd)`, `tunda stdmemori::bebaskan(buf)` di `stdberkas` | `stdberkas_uji` |
| `lakukan`–`selagi` (do-while) | ✅ | `stdrangkaian`, `stdpeta`, `stdhash`, `stdepoll`, `stdreguler` | `test_instruksi_lakukan_selagi`, `kontrol_alir` |

Catatan desain:
- `hentikan` keluar SATU aras (dengan unwinding EC + `tunda` yang benar);
  keluar-banyak-aras = `pergike` ke `label` (§3c, `cari_2d`).
- Jangan salin nama param `target` (kata kunci, hanya `target.*` di `@@jika`).

---

## 4. Inventaris Modul (80 modul aktif + 1 internal)

| # | Modul | Baris | Ringkas |
|---|-------|-------|---------|
| 81 | `stdhasil` | 222 | `Hasil<T,E>` nilai-atau-galat (satu nilai ber-tag + muatan), `Maybe<T>`; akseso `hasil_ada`/`hasil_nilai`/`hasil_galat` (+`_b64` tanpa instansiasi), rantai `hasil_lanjut_*`, `hasil_desimal_b64`, `hasil_teks_b64`; tanpa alokasi heap |
| 1 | `stdio` | 220 | cetak/baca, keluar_kode, cetak_f |
| 2 | `stdmemori` | 188 | allocator free-list + utilitas memori |
| 3 | `stdrangkaian` | 857 | pisah/gabung/trim/pad/ganti, parser basis 2–36, interpolasi, balik (byte), ulang |
| 4 | `stdberkas` | 1554 | fopen-style, tulis atomik, path helper, statx, daftar, salin/potong/salin_semua pohon, cocok_pola, berkas_sementara, glob_setiap (HOF); S_IFLNK di stat; idiom `tunda`/`ulangi`/`singkap`/`lempar` |
| 5 | `stdwaktu` | 483 | epoch/urai dua arah, ISO, hari, durasi, monotonik, tidur_mundur (backoff) |
| 6 | `stdmtk` | 903 | integer math, statistik & vektor; dispatch `kepada` |
| 7 | `stdacak` | 200 | LCG, getrandom_ke, xorshift |
| 8 | `stdhash` | 171 | djb2, sdbm, CRC32/Adler32 |
| 9 | `stdpeta` | 375 | peta hash + iterator |
| 10 | `stdargumen` | 80 | argc/argv dengan guard indeks |
| 11 | `stdlingkungan` | 118 | env vars, HOME/TMPDIR |
| 13 | `stdperpus` | 148 | predikat karakter + konversi huruf/digit |
| 14 | `stdnet` | 772 | parse IP/IPv6, TCP connect, UDP, soket Unix, tcpsambung_batas + tcpbatas_waktu |
| 15 | `stdepoll` | 189 | epoll create/ctl/wait |
| 16 | `stdhttp` | 1243 | server keep-alive + klien; pool `semai`; `coba`/`tangkap`; hof `layani`; mock transport (`http_mock_*`) |
| 17 | `stdjson` | 1110 | parser DOM + serializer |
| 18 | `stddaftar` | 291 | daftar dinamis b64 + cari/berisi/urut (HOF komparator)/tiap |
| 19 | `stdhashkripto` | 1175 | SHA-1/256/512 + HMAC-SHA256/512 + PBKDF2-HMAC-SHA256 |
| 20 | `stdkode` | 248 | heksa & base64 ketat |
| 21 | `stdproses` | 444 | fork/execve/wait4/pipe/dup + jalankan_status/tangkap + tangkap_di (cwd anak, chdir gagal → 126 + pesan) |
| 22 | `stdsinkron` | 498 | spinlock atomik per-arch + futex + penghalang rendezvous siklik (tunggu/batas) |
| 23 | `stdreguler` | 1884 | regex subset + ganti/ganti_semua/pisah (HOF) + kompilasi (`reg_kompilasi/lepas/cocok/cari/dari/panjang/tangkap_himpun`; token stride-4, VM backtracking trail+pagu) |
| 24 | `stdutf8` | 226 | codepoint, glif |
| 25 | `stdopsi` | 741 | argparse + bantuan otomatis; daftar (`opsi_nilai_semua`); eksklusif (`opsi_eksklusif` + langgar/pesan); galat konsisten (`opsi: <jenis>: <detail>`, `opsi_takdikenal`) |
| 26 | `stdbiner` | 487 | codec TLV |
| 27 | `stduji` | 356 | asersi + subuji + byte/buffer; benchmark; mock jam; fuzz deterministik; tabel-driven (`tabel_jalankan`) |
| 28 | `stdbentuk` | 26 | perilaku `Gambar` + `KotakG` (mixin) |
| 29 | `stduuid` | 89 | UUID v4 |
| 30 | `stdsistem` | 190 | uname, arsitektur, jumlah_cpu |
| 31 | `stdwarna` | 120 | SGR ECMA-48 |
| 32 | `stdsari` | 186 | CSV RFC 4180 |
| 33 | `stdalamat` | 227 | URI urai/bangun |
| 34 | `stdresolv` | 363 | resolver DNS UDP minimal |
| 35 | `stddayaguna` | 239 | ring buffer FIFO SPSC |
| 36 | `stdterm` | 106 | ukuran terminal via ioctl |
| 37 | `stdhak` | 197 | izin POSIX + format/urai mode |
| 38 | `stdkunci` | 63 | flock antar-proses |
| 39 | `stdarsip` | 402 | TAR ustar baca/tulis |
| 40 | `stdungkit` | 922 | DEFLATE dua-arah + gzip/zlib |
| 41 | `stdkemas` | 213 | perakit `.tar.gz` |
| 42 | `stdalur` | 373 | buffer ber-jajak LE+BE |
| 43 | `stdlog` | 323 | log bertingkat; `enum TingkatLog`; sink berkas+putar+fd; bidang terstruktur (`catat_bidang` + `catat_json` via stdjson); zona waktu; cap; spinlock |
| 44 | `stdselidik` | 157 | errno → nama/pesan Indonesia |
| 45 | `stdsandi` | 2362 | ChaCha20 (array + pointer-byte), Poly1305, HKDF, X25519, Ed25519 (sign/verify, vektor openssl), AES-128/256-GCM (vektor silang) |
| 46 | `stdbejana` | 226 | bejana pesan aktor |
| 47 | `stdsalut` | 377 | AEAD ChaCha20-Poly1305 (heap pointer-byte) + kanal PSK; `coba`/`tangkap` |
| 49 | `stddesimal` | 334 | desimal presisi-tetap untuk uang: `b64` diskalakan 10^4 (tanpa floating point); tambah/kurang/kali/bagi (potong 4 desimal), persen, banding, format penuh & ringkas, parse + validasi teks |
| 48 | `stdidiom` | 194 | hof (`tiap/lipat/hitung_bila`), lambda, `cari_2d` (`label`/`pergike`), **HOF seragam generic** (`untuk_setiap`/`untuk_sampai`/`untuk_cari`/`untuk_lipat`) |
| 49 | `stdhimpun` | 130 | himpunan rangkaian di atas `stdpeta`: tambah/ada/hapus/jumlah/gabung/iris/tiap |
| 50 | `stdantrean` | 123 | antrean prioritas (binary heap) atas `stddaftar`: dorong/keluar/intip + komparator HOF |
| 51 | `stdtemplat` | 140 | substitusi `{{nama}}` via HOF + peta nilai; escape string literal; tak-dikenal/tak-tertutup = literal |
| 52 | `stdjwt` | 158 | JWT HS256/HS512: buat + verifikasi (alg dari argumen, anti gonta-alg); muatan via keluar |
| 53 | `stdsoketweb` | 200 | WebSocket RFC 6455 klien: kunci-terima (SHA-1), bingkai bertopeng + urai |
| 54 | `stdtls` | 1102 | TLS 1.3: CH/SH bangun+urai, EE/sertifikat/tiket framing, rahasia handshake-PSK, transkrip, jadwal handshake/Finished, master/aplikasi, rekaman ChaCha20-Poly1305 |
| 55 | `stdx509` | 622 | X.509 Ed25519: parser DER/TLV, urai tbs/kunci/tanda, SAN hostname (wildcard + case-insensitive), masa berlaku/waktu, konteks/verifikasi CertificateVerify, rantai trust |
| 56 | `stdpem` | 172 | PEM: jenis label, blok ke-DER, muat berkas per jenis/indeks |
| 57 | `stdial` | 122 | dial TCP host/port+timeout (literal/DNS), baca/tulis batas waktu |
| 58 | `stdtrust` | 206 | trust store: tambah DER, muat direktori PEM/DER, ambil per indeks |
| 59 | `stdtls_conn` | 1530 | driver klien+server TLS 1.3: hubung penuh/PSK (fallback), NST drain, tiket AES-GCM stateless, blob_resume; server: flight penuh/singkat, gema-SID, tiket kunci-eksplisit |
| 60 | `stdtoml` | 309 | TOML subset di atas `Konfig`: tabel, kunci-bernoktah, string/int/float/bool/larik, muat berkas |
| 61 | `stdform` | 197 | form-urlencoded enkode/dekode + multipart builder |
| 62 | `stdcookie` | 117 | cookie jar (simpan respons/ambil/kepala) + token CSRF acak |
| 63 | `stdsesi_http` | 162 | sesi server-side: buat/hidup/taruh/ambil/hapus/bersihkan + cookie keluar |
| 64 | `stdkanal` | 114 | kanal bertipe di atas bejana: kirim/terima/coba/tutup + terima-batas |
| 65 | `stdkolam` | 159 | worker pool aktor: mulai/kirim/ambil/tutup (fungsi tugas via pesan) |
| 66 | `stdatomik` | 136 | atomik spinlock: baca/tulis/tambah/banding-tukar + pagar memori per-arsip (lfence/sfence/mfence, dmb, fence) |
| 67 | `stdgalat` | 308 | error berantai + jejak-balik nyata: rantai bungkus/lacak, `jejak_daftarkan/ambil/nama/tulis/alamat/jumlah` (fp-walk x86_64/aarch64/riscv64 + pagar), `galat_jejak_balik`; registrasi otomatis compiler saat impor |
| 68 | `stdunicode` | 683 | Unicode: lipat-kasus + lebar terminal + sama_lipat + normalisasi NFC/NFD penuh (`norm_nfd/nfc`, `sama_norm`; Hangul algoritmik; byte rusak disalin) |
| 79 | `stdnormdata` | 1270 | DATA bangkitan (unicodedata 15.1): D1/D2/CMP/CCC chunk ≤250 + lookup `*_cari/kelas` |
| 69 | `stdsinyal` | 106 | sinyal POSIX: pasang/abaikan/atur_ulang/diterima + konstanta SINT_* (linux x86_64/aarch64/riscv64) |
| 70 | `stdpantau` | 91 | inotify: mulai/tambah/hapus/baca + urai kejadian |
| 72 | `stdjadwal` | 111 | cron 5-medan + tenggat/deadline di `stdwaktu` |
| 73 | `stdhttps` | 464 | glue klien+server HTTPS: klien (`baru/tutup/lepas/hubung/.../ambil`) + server (`server_baru/tutup/lepas/hubung/dilanjutkan/kirim/terima`); kini/tiket-eksplisit |
| 74 | `stdtelemetri` | 612 | telemetri minimum: counter/gauge + render teks; token bucket (`kini_ms` eksplisit); backpressure antrean terbatas; access log via stdlog; span jejak minimum (`span_*`, jam eksplisit) |
| 75 | `stdzip` | 1368 | arsip ZIP interop (unzip/python): simpan+deflate via stdungkit, CRC32, mode/mtime unix, symlink/dir; penulis bertahap ke berkas (`zip_berkas_*`, puncak = satu entri); tolak enkripsi/deskriptor/zip64 |
| 76 | `stdzona` | 201 | zona IANA via TZif sistem: `zona_info` (geser/DST/singkatan); buffer mentah (bukan rangkaian); abaikan leap/POSIX-footer |
| 77 | `stdsemver` | 390 | semver ketat: urai (tolak nol-pendahulu/pengenal-kosong), banding penuh pra (numerik<alfanumerik), syarat tunggal (=,>=,<=,>,<,^,~,exact,*) |
| 78 | `stdpaket` | 179 | lockfile `nama==versi` (tulis/baca ketat, komentar/#, maks 256 baris) + resolver lokal (`pilih_terbaik`, lewati-entri-rusak) |
| 82 | `stdurl` | 287 | URL RFC 3986: percent-encode (lengkap/path/segmen/nilai), percent-decode, query string builder & parser |
| 83 | `stdhtml` | 168 | HTML aman anti-XSS: `html_escape` (&, <, >, ", '), atribut escape, validator URL aman, `html_tautan_aman`, pembangun elemen |
| 84 | `stdmultipart` | 224 | Multipart server-side (RFC 7578): `multipart_urai`, batas aman 32MB/16MB, ekstraktor nama, filename, MIME type, dan payload |
| 85 | `stdmail` | 202 | SMTP client (RFC 5321): EHLO, AUTH LOGIN (Base64), MAIL FROM, RCPT TO, DATA, QUIT dengan transport decoupled |

---

## 5. Changelog

- **20-10-2026 — Integrasi Pustaka Standar Lekar_IO (stdurl, stdhtml, stdmultipart, stdmail, perluasan stdkunci/stdhttp/stdjson/stdsandi).**
  Penambahan 4 modul resmi baru dan ekspansi stdlib:
  1. `stdurl`: Percent-encoding dan percent-decoding RFC 3986 untuk path dan query string HTTP.
  2. `stdhtml`: Pembersihan XSS dan pembuatan markup HTML aman (`html_escape`, `html_atribut`, `html_tautan_aman`, `html_elemen`).
  3. `stdmultipart`: Pemurai body `multipart/form-data` sisi server (RFC 7578) untuk unggahan berkas hingga 32 MB.
  4. `stdmail`: Klien protokol SMTP (RFC 5321) decoupled-transport (EHLO, AUTH LOGIN, MAIL FROM, RCPT TO, DATA, QUIT).
  5. `stdkunci`: Perluasan mutual exclusion berbasis jalur berkas (`kunci_ambil`, `kunci_lepas`, `kunci_raii`) di samping primitif `flock(2)` yang sudah ada.
  6. `stdsandi`: Penambahan fungsi perbandingan waktu-tetap `sama_waktu_tegas(a, b)` anti timing-attack.
  7. `stdjson`: Penambahan pembuat JSON ergonomis `json_objek_dari_teks` dan `json_arik_dari_teks`.
  8. `stdhttp`: Penambahan `http_kepala_ambil`, `http_query_ambil`, `http_cookie_ambil`, serta peningkatan batas muatan/respons ke 32 MB (`MAKS_BODY_BAJT = 33554432`).
  Uji unit aktif di `uji/uji_std/`: `stdurl_uji.hi`, `stdhtml_uji.hi`, `stdmultipart_uji.hi`, `stdmail_uji.hi`, serta perluasan `stdkunci_uji.hi`, `stdjson_uji.hi`, `stdhttp_uji.hi`, `stdsandi_uji.hi`. Seluruhnya lulus 100%.

- **28-09-2026 — Tutup Fase 1: server TLS + sesi + server HTTPS.**
  `TlsServer` (flight penuh EE/Cert/CV/Fin + singkat-PSK, gema-SID
  RFC 4.1.3, tiket stateless AES-GCM kunci-eksplisit, fallback-penuh,
  CCS toleran) + klien PSK (`hubung_psk`, binder, NST drain ≤2,
  blob resume) + glue `https_server_*`. Gate `stdtls_server_uji`
  fork-hermetik (penuh/PSK/gagal-tiket/kedaluwarsa + gema data).
  Interop dua arah vs openssl terverifikasi (chain + s_client/
  s_server). Perbaikan nyata: `https_tutup` ganda-bebas; fixture
  kunci-UJI bertanda. Pelajaran: stride indeks array-b8 global.
  Gate `uji_std` 97→98/98.
- **27-09-2026 — Tutup Fase 4 Error: backtrace nyata.**
  `stdgalat::jejak_*` + `galat_jejak_balik`: tangkap PC via rantai
  frame-pointer (x86_64 rbp terbukti; aarch64 x29/riscv64 s0
  mengikuti rekaman-frame backend + pagar kewarasan) + nama via
  registrasi. Compiler (`hinisir_lower` + root DCE `pakai_dce`)
  mendaftarkan otomatis tiap fungsi saat stdgalat diimpor
  (panggilan di init; selamat DCE via tepi GLOBAL_ADDR; tanpa
  impor NOL perubahan objek — identik-bit terverifikasi).
  Manual via `jejak_alamat` (slot-0 deskriptor). Pelajaran:
  `&array-global` tak-langsung (pakai buffer lokal). Gate
  `stdgalat_uji` +6 asersi (urutan bingkai + render + "utama"
  otomatis). Diketahui: emit-obj silang stdgalat_uji panik RA
  aarch64/riscv64 — PRE-EXISTING (identik compiler lama).
  Gate `uji_std` tetap 97/97.
- **27-09-2026 — Tutup Fase 4 Teks: kompilasi regex.**
  `reg_kompilasi` (parse-sekali → token stride-4 + bitmap kelas;
  tolak pola rusak, >15 grup, `^$` tengah) + VM backtracking
  (trail tangkapan, guard progres loop-kosong, pagu
  frame/trail/langkah → tak-cocok bersih) + driver paritas
  (`cocok/cari/dari/panjang/tangkap_himpun`, jangkar tepi).
  Diferensial vs mesin lama 2400 pola: paritas + 2 false-negative
  lama DIPERBAIKI (verifikasi Python `re`). Kuirk paritas:
  grup-`?` tak-terbatas (k_maks=te-ti), `+` wajib konsumsi,
  kuantor-bertumpuk ditolak. Pelajaran: fixup sisip `a`=konten
  (`>=`) vs `b`=posisional (`>`). Gate `uji_std` tetap 97/97.
- **27-09-2026 — Tutup Fase 4 Teks: normalisasi NFC/NFD penuh.**
  `stdunicode::norm_nfd/nfc` + `sama_norm` (Unicode 15.1,
  canonical-only; NFKC/D disengaja tidak). Data `stdnormdata`
  dibangkitkan otomatis dari UnicodeData 15.1 (D1 1035, D2 1026,
  CMP 941 filter-empiris-NFC, CCC 388; chunk ≤250 literal +
  lookup generated). Hangul algoritmik; susun starter-starter
  (41 pasang Indic/dll) + pindai-mundur anti-blokir; sentinel
  byte-rusak. Diferensial vs unicodedata: 4014+1514 string cocok
  100%; gate 18 vektor. Pelajaran: slot global `susunan`
  tak-langsung (dereferensi sekali); koma-ekor sebelum `]` ilegal.
  Gate `uji_std` tetap 97/97.
- **27-09-2026 — Tutup Fase 4 kecil: tabel-driven + barrier + mock.**
  `stduji::tabel_jalankan` (fn(i)→kode, gagal-pertama, tanpa ABI
  generik — batas jujur). `stdatomik::atomik_pagar_baca/tulis/penuh`
  (asm per arsip, terbukti kompilasi x86_64 + emit silang).
  `stdsinkron::penghalang_*` (rendezvous siklik sense-reversing +
  varian batas; kedaluwarsa batalkan-ronde, tak-boleh-pakai-ulang;
  rendezvous 2 pihak × 2 ronde + kepemimpinan-tepat-satu + saksi
  happens-before via kolam, 5× stabil). `stdhttp::http_mock_*`
  (respons kaleng global, hitung presisi, lepas→nyata).
  Reklamasi epoch/hazard dinyatakan tak-tercakup (tanpa struktur
  lock-free; pagar adalah primitifnya). Gate `uji_std` tetap 97/97.
- **27-09-2026 — Tutup butir paket Fase 5: `stdsemver` + `stdpaket`.**
  `stdsemver`: urai ketat (nol-pendahulu, pengenal kosong, charset
  ditolak), banding penuh (rilis>pra, numerik<alfanumerik,
  panjang-lalu-leksikal, bangun diabaikan), syarat tunggal
  (exact,=,>=,<=,>,<,^0/0.x/1.x,~,*; majemuk ditolak).
  `stdpaket`: lockfile `nama==versi` tulis/baca ketat (-22 baris
  rusak, lewati kosong/komentar) + `paket_pilih_terbaik` (maks
  memenuhi dari daftar koma, entri rusak dilewati). Keputusan
  DITUNDA-dulu dicabut: konsumen pertama adalah gate ini sendiri.
  Gate `uji_std` 95→97/97.
- **27-09-2026 — Tutup sisa Fase 3 besar: cwd anak + zona IANA.**
  `stdproses::jalankan_tangkap_di` (refaktor impl bersama; anak
  chdir sebelum exec, gagal → tulis pesan + keluar 126; orang tua
  utuh — diuji via `/bin/pwd` di `/tmp`). `__chdir` baru di `sis`
  linux ×3 + dispatcher. Modul baru `stdzona`: parse TZif sistem
  murni-Hinis (`zona_info` → geser/DST/singkatan; blok v1/v2,
  absolut-atau-relatif, batas 1 MiB; 20 asersi termasuk tepi DST
  8 Mar 2026 07:00Z). Pelajaran: `rangkaian` berhenti di NUL —
  biner wajib buffer mentah. Gate `uji_std` 94→95/95.
- **27-09-2026 — Tutup sisa Fase 2: opsi daftar + eksklusif + YAML.**
  `stdopsi::opsi_nilai_semua` (semua kemunculan urut argv, salinan,
  total vs tertulis), `opsi_eksklusif` (grup "a,b", tolak >16 nama
  saat daftar) + `opsi_eksklusif_langgar/pesan`, pesan konsisten
  `opsi: <jenis>: <detail>` (`opsi_wajib_pesan`, `opsi_takdikenal`
  yang lewati nilai termakan + `--`). YAML: DIPUTUSKAN tidak
  didukung (TOML/JSON cukup; ambiguitas tanpa konsumen).
  Gate `uji_std` tetap 94/94.
- **27-09-2026 — Tutup sisa Fase 3 kecil: sinyal + salin pohon.**
  `stdsinyal::atur_ulang` (pulihkan SIG_DFL; latch basi tetap terbaca
  sekali — diuji via CHLD yang bawaan-abaikan). `stdberkas::salin_semua`
  (pohon rekursif: isi + mode + symlink-tak-diikuti + dir kosong;
  baca entri-per-entri tanpa batas kapasitas; rekursi-diri karena
  mutual menggantung compiler). Perbaikan nyata: `info_stat` kini
  kenal S_IFLNK (`tautan=1` saat lstat) — sebelumnya symlink
  dilaporkan bukan-apa-apa; `hapus_semua` terima argumen symlink.
  Batas compiler baru di §29 roadmap (`\"` dalam `%{}`, mutual).
  Gate `uji_std` tetap 94/94.
- **26-09-2026 — Fase 5c: modul baru `stdzip` (arsip ZIP interop).**
  Tulis (`zip_tulis_*`, builder salin-isi) + baca (`zip_valid/jumlah/
  nama_ke/jenis_ke/info_ke/baca_ke` dengan verifikasi CRC dan batas
  kapasitas). Metode 0/8, mode/mtime unix bolak-balik tepat, symlink dan
  direktori. Batas: tanpa enkripsi/deskriptor/zip64/multi-disk.
  `uji_std/stdzip_uji.hi` 79 asersi hermetik (termasuk penulis bertahap
  `zip_berkas_*`: roundtrip berkas nyata + mode/mtime, batal hapus
  keluaran); validasi silang manual: tulisan lolos `unzip -t` +
  `zipinfo`, bacaan lolos arsip python-zipfile dan Info-ZIP — termasuk
  keluaran penulis bertahap. Gate `uji_std` 92→93/93; layanan 93→94/94.
- **26-09-2026 — Fase 5b: modul baru `stdtelemetri` (telemetri minimum).**
  Counter/gauge bernama + render teks; token bucket dengan `kini_ms`
  eksplisit (mili-token, deterministik); backpressure `Tekanan`
  (terima/buang + hitung jatuh); `akses_format` deterministik +
  `akses_catat` via `stdlog`. `uji_std/stdtelemetri_uji.hi` 45 asersi
  tanpa jam dinding/jaringan; gate `uji_std` 91→92/92.
- **26-09-2026 — Fase 5e/5f/5g: span, rate-limit layanan, log JSON.**
  `stdtelemetri` tambah span jejak minimum (`span_mulai/selesai/
  durasi/id/nama/lepas`, jam eksplisit, id unik monoton; +13 asersi
  di `stdtelemetri_uji`). `stdlog` tambah `catat_json` (objek
  pesan/aras/cap/bidang via `stdjson`, nilai bidang string; +7 asersi
  di `stdlog_uji`). Layanan contoh tambah rute `/terbatas`
  (ember 2 tanpa isi-ulang → 200,200,429; jendela-tetap, terdokumentasi)
  dan span per permintaan (`span="N"` di log akses); gate
  `stdlayanan_uji` kini 6 permintaan (hit tepat 6) + tegas 429 +
  span + rotasi. Gate `uji_std` tetap 94/94.
- **26-09-2026 — Fase 5a: `stdlog` serap `stdcatatan`, modul lama dihapus.**
  `stdlog` tambah `zona_set/zona_get` (default "utc") dan `ke_fd` (sink
  fd pinjaman — tak ditutup modul; hanya sink milik `ke_berkas`/`ke_putar`
  yang ditutup saat diganti). `pustaka/std/stdcatatan.hi` dan
  `uji/uji_std/stdcatatan_uji.hi` dihapus;
  cakupannya pindah ke `stdlog_uji.hi` (zona + fd pinjaman). Gate
  `uji_std` 92→91/91. Pra-1.0 tanpa pustaka pihak ketiga: penghapusan
  tanpa shim kompatibilitas.
- **26-09-2026 — Modul baru `stdhttps` (glue klien HTTPS).**
  API: `https_baru/tutup/lepas/hubung/hubung_trust/kirim/terima` dan
  `https_minta/minta_trust/ambil`. Port di luar 1–65535 dinormalisasi ke
  443. `uji_std/stdhttps_uji.hi` memeriksa 16 kondisi argumen, sumber daya,
  dan kegagalan koneksi tanpa jaringan luar; gate `uji_std` dari 91/91
  menjadi 92/92. Uji native LULUS; emit-obj aarch64 dan riscv64 LULUS.
  Jalur sukses tervalidasi manual terhadap
  server TLS lokal sementara (HTTP 200 + body tak kosong), tidak masuk
  gate. Sisi server tetap DITUNDA karena `stdtls_conn` hanya sisi klien.
- **25-09-2026 — RA stats, self-host cross, dan sisa Fase 4 feasible.**
  `HINIS_RA_PROF=1` kini mencetak `[RA-FN]` per fungsi + `[RA-SUM]`
  untuk aarch64/riscv64. Compiler target dibang di bawah QEMU dan
  dikompilasi balik ke `sumber/utama.hi` (aarch64 214,156 s; riscv64
  325,366 s). `stdtemplat` tambah escape literal + peta nilai;
  `stduji` tambah subuji dan asersi byte/buffer; `stdgalat` tambah
  konteks lokasi. Tabel-driven, backtrace, dan mock net tetap DITUNDA.
- **25-09-2026 — Meter eksklusif + hot spot semantik + jadwal mingguan.**
  `TIMER sem eksp_NN` diubah dari inklusif jadi eksklusif (wrapper + akumulator
  jalur) sehingga akhirnya bisa dipakai atribusi: **`semantic_wajib_anotasi_terdaftar` = 56,5 dtk (75% analisis_tubuh)** — memindai semua modul × semua
  ekspor per anotasi tipe. Type resolution cuma 2,1 dtk, memo 96,7% hit.
  Percobaan komparasi tanpa-alokasi tidak memberi keuntungan dan dibuang. RA dapat
  assert keras kalau buffer rewrite meluap. Gate RA dijadwalkan Mingguan 04:17
  lewat `jadwal_gate_ra.sh`.
- **25-09-2026 — Gate fase RA + audit alokasi + diagnosis semantik.**
  `uji_ra_fase.sh` (opt-in `HINIS_RA_GATE=1`) mengunci agar fase sort dan
  lintas-call tidak naik lagi; logikanya sudah difalsifikasi. Audit
  `semantik.hi` + `hinisir_opt.hi` bersih (tidak ada bug hidup baru).
  `HINIS_SEM_PROF=1` baru: `sem analisis_tubuh` = 70,4 dtk (43% compile),
  967 µs per instruksi — diagnosis, belum diperbaiki karena timer
  per-jenis-ekspresi yang ada ternyata inklusif. Daftar sparse
  `tulis_mask` dicoba dan **ditolak** (lebih lambat: 258→328 ms).
- **25-09-2026 — RA aarch64: instrumentasi fase + port dua perbaikan.**
  `HINIS_RA_FASE=1` kini juga untuk aarch64; langsung menunjukkan `1b-loop` 6,23 s dan `2-lintas-call` 5,10 s. Keduanya
  dipindahkan dari riscv64 (tabel label FNV-1a + prefix-sum call):
  RA total 17,7 s → 7,3 s, compile self-host 190,9 s → 182,9 s. Object
  identik bit-per-bit.
- **25-09-2026 — Prefix-sum deteksi vreg lintas-call (riscv64).**
  Fase `2-lintas-call` dari O(calls × vregs) jadi O(inst + vreg):
  4,50 s → 0,14 s, RA total 10,1 s → 5,0 s, compile self-host riscv64
  222,1 s → 186,3 s. Object hasil kompilasi identik bit-per-bit.
  Saran "pecah hinisir_lower_ekspresi per ekspresi AST" ditolak setelah
  diukur: 115 lengan, lengan terbesar hanya 10% fungsi.
- **25-09-2026 — Counting sort + tabel label RA, dan fix `tulis_mask`.**
  Sort linear scan riscv64 diganti counting sort O(n+k) (sebelumnya O(n²)
  = 126,8 s dari 137,4 s RA), lookup label back-edge diganti tabel hash
  FNV-1a. `hinisir_lower_ekspresi` 37,2 s → 1,80 s. Sekalian ditemukan bug
  lama: `tulis_mask` dibaca tanpa inisialisasi sehingga alokasi register
  berubah dan output riscv64 tidak stabil antar-jalankan; kini `alokasi_nol`
  di aarch64 + riscv64 dan determinisme pulih (3× object identik).
- **25-09-2026 — Perbaikan bubble-sort linear scan RA (aarch64/riscv64).**
  Pass bubble yang diulang `vreg_maks` kali (O(n³)) diganti satu pass +
  henti-early-swap di linux/aarch64 dan linux/riscv64 (x86_64 sudah
  quicksort). `__internal_hinis_init_globals` 324,4 ms → 18,0 ms (aarch64)
  dan 304,0 ms → 37,9 ms (riscv64); object hasil kompilasi tetap identik
  bit-per-bit. Backend freebsd/aarch64 sengaja tidak disentuh (dead code).
- **25-09-2026 — Fase 4 susulan: regex tangkapan, unicode, fuzz, contoh server.**
  `stdreguler` tambah `reg_cari_semua` + `reg_tangkap` (tangkapan grup
  0-15; grup berkuantor = rentang keseluruhan; array `_cap_*` sengaja
  publik agar lolos guard array-`rahasia`). Modul baru `stdunicode`
  (lipat-kasus minimum + `lebar_cp/rangkaian` gaya wcwidth +
  `sama_lipat`; tanpa NFC penuh). `stduji` tambah mock jam
  (`jam_bekukan/majukan/bebaskan/sekarang`) dan fuzz deterministik
  (`fuzz_jalankan` di atas `stdacak`, `acak_rentang`). Contoh manual
  `_contoh_kolam_server_uji.hi`: antrean kanal → dispatcher → kolam
  (8/8 + timeout/tutup bersih).
- **25-09-2026 — Fase 4 (konkurensi/error/uji): kanal, pool, atomik, galat.**
  Modul baru `stdkanal`, `stdkolam` (worker pool aktor), `stdatomik`,
  `stdgalat` (error berantai). `stduji` tambah `lewati`,
  `asersi_sama_b64/rangkaian`, dan `ukur` (ns/op). Guard compiler baru:
  array global `rahasia` tanpa inisialisasi ditolak saat kompilasi
  (sebelumnya lolos jadi biner segfault).
- **25-09-2026 — susulan: live otomatis, AES-GCM, sesi HTTP.**
  Pengujian live menyalakan `openssl s_server`
  lokal lalu menjalankan uji manual TLS (3/3 LULUS). `stdsandi` tambah
  AES-128/256-GCM (`aes_gcm_kemas/buka`, vektor silang `cryptography`).
  Modul baru `stdsesi_http` + demo login-cookie di contoh CLI
  (`/masuk` Set-Cookie, `/profil` 401/200). Gate `uji_error.sh` kini
  mencetak bukti output saat header posisi hilang (investigasi flake
  `lainnya_tanpa_jika`: tidak terreproduksi 20x + 2 gate penuh).
- **25-09-2026 — Fase 3 (OS/proses/berkas/waktu): sinyal, proses, FS, jadwal.**
  HAL tambah `__getpid/__getppid/__kill/__fsync/__symlinkat/__linkat/
  __faccessat/__getcwd/__inotify_*` di tiga target Linux. Modul baru
  `stdsinyal`, `stdpantau`, `stdjadwal` (mmap kini di `stdmemori`). `stdproses` tambah
  pid/ppid, `kirim_sinyal`, wait nonblokir, dan `jalankan_tangkap`
  (stdin/stdout/timeout).   `stdberkas` tambah `mkdir -p`, hapus rekursif,
  `fsinkron`, symlink/hardlink, access check, cwd, kanonikalisasi, dan
  direktori sementara. `stdwaktu` tambah tenggat/deadline (`tenggat_ms`,
  `tenggat_lewat/sisa`, `tidur_sampai`).
- **25-09-2026 — Fase 2 (ergonomi aplikasi): opsi, konfig, TOML, form, JSON, HTTP, cookie, log.**
  `stdopsi` tambah subperintah (`opsi_perintah`), getter bertipe
  (`b64/a64/bensal`), opsi wajib + validasi, dan fallback env.
  `stdlingkungan` tambah override dalam-proses (`tetapkan/hapus`).
  `stdkonfig` tambah getter `a64/bensal`, `ambil_env`, interpolasi
  `${VAR}`, `gabung`, `simpan_berkas`, dan setter publik `konfig_taruh`.
  Modul baru `stdtoml`, `stdform`, `stdcookie`. `stdjson` tambah akses
  aman bertipe, pretty-print, dan file helper. `stdsari` tambah
  `indeks_kolom`; `stdalamat` tambah `kueri_ambil`. `stdhttp` tambah
  `status_dari_respons`, `kepala_ambil`, dan `http_minta_opsi`
  (timeout + ikuti-alih). `stdlog` tambah `catat_bidang` dan rotasi
  `ke_putar`. `stdwaktu` tambah `urai_durasi`.
- **25-09-2026 — Fase 1 (jaringan aman): PEM, dial, trust, driver TLS.**
  Modul baru: `stdpem` (`pem_jenis/ke_der/ke_der_indeks/muat_der`),
  `stdial` (`dial/baca_batas/tulis_batas`), `stdtrust`
  (`trust_baru/tambah/muat_dir/ambil/lepas`), `stdtls_conn`
  (`tls_klien_baru/hubung/kirim/terima/tutup`). `stdx509` tambah SAN
  wildcard + case-insensitive serta `x509_masa_berlaku/periksa_waktu`.
  Perbaikan: `tls13_rahasia_master` kini memakai `hs32` (RFC 8446) +
  vektor fixture dimutakhirkan; klien mengirim CCS sebelum Finished dan
  mengenkripsi pesan Finished utuh. Handshake live melawan
  `openssl s_server` LULUS end-to-end (verifikasi rantai/SAN/waktu,
  CertificateVerify, Finished, HTTP app-data).
- **25-09-2026 — compiler: pengetatan pointer + X.509/TLS lanjutan.**
  Semantic kini menolak assignment pointer↔numerik implisit dan argumen
  pointer beda depth; cast eksplisit tetap sah. Kasus pemicu: output
  `tbs/tanda` X.509 yang dulu ter-lower jadi store 1 byte lalu segfault.
  Regression: `pointer_numeric_assignment`, `pointer_depth_argument`,
  `pointer_output_width`; kontrak pointer output X.509 diperbaiki ke
  `penunjuk<penunjuk<b8>>`. `stdtls` tambah bangun Finished klien +
  rahasia master/aplikasi. Modul baru `stdx509` untuk DER/Ed25519, SAN,
  CertificateVerify, dan rantai trust. Uji live soket manual (`_`) tidak
  masuk gate otomatis karena membutuhkan server OpenSSL.
- **24-09-2026 — TLS 1.3 v2: hello, X25519, transkrip, Finished.**
  `stdtls` bertambah `tls13_clienthello`, `tls13_serverhello_urai`,
  `tls13_rah_berbagi`, transkrip SHA-256 inkremental, jadwal
  `c/s hs traffic` + `finished`, dan `tls13_periksa_finished`. Vektor
  diambil dari `openssl s_server` (suite 0x1303, X25519/Ed25519) lalu
  dihitung ulang dengan Python; fixture dipisah agar frame uji kecil.
  `stdsandi` bertambah `chacha20_alir_ptr` untuk buffer heap byte-kontigu;
  `stdsalut` memakai jalur pointer tersebut. Gate `uji_std` 58→63/63;
  x86_64+aarch64+riscv64(qemu) hijau. Program uji monolitik yang
  menggabungkan banyak helper memicu gangguan frame/register compiler
  pada x86_64; fixture minimal dipilih sementara.
- **24-09-2026 — TLS 1.3 v1: jadwal kunci + rekaman.**
  Modul baru `stdtls`: `tls13_label_kembang/ekstrak/kunci_trafik`,
  `tls13_rekaman_lindung/buka` (ChaCha20-Poly1305 via `stdsalut::aead`,
  lempar→kode). Vektor dicek-silang Python `cryptography`
  (kunci/iv/rekaman penuh; buka/tolak rusak/seq-salah/header-cacat).
  Aturan: `label` kata kunci → param `nama_label`. Gate `uji_std`
  57→58/58; x86_64+aarch64+riscv64(qemu) hijau.
- **24-09-2026 — antrean/JWT/soketweb/templat.**
  Modul baru: `stdantrean` (heap atas `stddaftar`, min+max via HOF),
  `stdtemplat` (`{{nama}}` via HOF, literal-bila-asing; HOF polos
  kembalian-b64 → cast `sebagai rangkaian` ala `http_penangan`),
  `stdjwt` (HS256/HS512; sig HS256 dicek-silang Python hmac; alg dari
  argumen), `stdsoketweb` (Accept RFC 6455 §1.3 + bingkai/urai;
  `ws_bingkai` lapor panjang biner via out-param sebab `prangkaian`
  berhenti di NUL). Aturan tipe: `penunjuk<Daftar>` lintas-modul wajib
  `stddaftar::Daftar`; API `stdmemori` hanya dalam blok `riskan`.
  Gate `uji_std` 53→57/57; x86_64+aarch64+riscv64(qemu) hijau.
- **24-09-2026 — Ed25519 + fix CMP-overflow riscv64.**
  `ed_kunci_publik/tanda/periksa` (RFC 8032; Hisil; silang-openssl dua
  arah). Menemukan bug backend: banding bertanda rv64 via uji-tanda
  `sub` salah saat overflow → op baru `MACH_INST_SLT` + routing isel
  (nilai/cabang), x86_64/aarch64 tak tersentuh. Gate natif rv64 sandi OK.
- **24-09-2026 — SHA-512/HMAC/PBKDF2 + 2 fix compiler koherensi.**
  `sha512_{mulai,proses,selesai,satu,rangkaian}`, `hmac_sha512`,
  `pbkdf2_hmac_sha256` (vektor NIST/RFC 4231/6070); `hmac_sha256` warisan
  diperbaiki (tak pernah teruji; pola `&`-stack salah + kini heap).
  Fix compiler: (a) pak `&arr` ikut skala elemen (b8 stride-8 merusak
  byte); (b) tulis-indeks-konstan via home-blok sebelum slot-malas
  (koherensi tulis-konstan/baca-variabel). Kontrak `&` di §6.
- **24-09-2026 — lengkapi API: daftar/regex/himpun/rangkaian.**
  `stddaftar`: `daftar_cari/berisi/tiap/urut` (urut = sisip stabil +
  komparator HOF). `stdreguler`: `_siap_cocok` (unifikasi jangkar),
  `reg_ganti/ganti_semua/pisah` (pisah = HOF; ekor-kosong & cocokan-kosong
  didefinisikan). Modul baru `stdhimpun` (set atas `stdpeta` + gabung/iris).
  `stdrangkaian`: `balik_rangkaian` (per code point UTF-8 sejak perbaikan BUG-11), `ulang`. Gate `uji_std`
  50→51/51; silang aarch64+riscv64 hijau.
- **24-09-2026 — stdidiom + matriks idiom + doc rewrite.**
  Modul baru `stdidiom.hi` (`tiap_b64`, `lipat_b64`, `hitung_bila`,
  `cari_2d`) + `uji_std/stdidiom_uji.hi`; dokumen ini ditulis ulang dari
  era Hinis ke realitas Hinis + matriks §3. Menemukan & memperbaiki bug
  compiler: RA x86_64 lupa `MACH_INST_CALL_REG` (isel aarch64/riscv64 sudah
  benar) → deskriptor `fs`-param korup setelah `call_ind` dalam loop
  (SEGV/hasil-nol pada HOF). Gate: `uji_std` 49→50/50; `uji.sh` 138/138.
- **24-09-2026 — SKIP loopback6 `stdnet_ipv6_uji`.** Connect `::1` yang
  ditolak sandbox (rc=-111) kini SKIP, bukan galat. `uji_std` 48/49 → 49/49.
- **24-09-2026 — soket Unix + timeout konek + berkas/glob + backoff.**
  `stdnet`: `uxstopkontak/uxjalin/uxsambung`, `tcpsambung_batas`
  (nonblock + epoll + verifikasi SO_ERROR via `__getsockopt` baru di
  sis/osport linux x86_64+aarch64+riscv64), `tcpbatas_waktu`
  (SO_RCVTIMEO/SNDTIMEO) + `uji_std/stdnet_ux_uji.hi`. `stdberkas`:
  `cocok_pola` (glob `*?`), `berkas_sementara` (mkstemp murni),
  `glob_setiap` (HOF; jerat loop ke kembalian tertulis, bukan total).
  `stdwaktu`: `tidur_mundur` (backoff eksponensial + cap) +
  `uji_std/stdberkas_tambahan_uji.hi`. Gate `uji_std` 51→53/53;
  x86_64+aarch64+riscv64(qemu) hijau.
- *Riwayat pra-Hinis (era `.hi`) diarsipkan — modul diwarisi, dokumen ditulis
  ulang; detail lama tidak lagi acuan.*

---

### 6b. Audit memcpy-dari-skalar (SELESAI)

Pola bug: nilai skalar dipakai sebagai sumber memcpy ke field
bertipe struct. Ditemukan saat `Hasil<Desimal,b64>` segfault, ditelusuri
sampai ke lowering literal struct yang mengkompilasi `nilai: 0` jadi
memcpy DARI alamat 0. Audit semua 9 situs memcpy di lowering:

- literal struct + `0` untuk field struct -> DIPERBAIKI (memset
  sebesar field). Regression: `uji_campur/struct_nol.hi`.
- literal struct + skalar non-nol untuk field struct -> DITOLAK saat
  kompilasi ("nilai skalar tak nol..."). Regression:
  `error-tests/struct_nilai_skalar.hi`.
- assignment, return, gabungan dengan skalar-vs-struct -> SUDAH
  ditolak semantik sebelumnya (terverifikasi, tak diubah).
- elemen array struct berisi `0` -> panic bersih saat akses
  ("nil base"), bukan korupsi diam-diam. Dibiarkan (fail-loud aman).

### 6b-lama. Dua batasan yang ditemukan sambil menambah stddesimal

Ditemukan saat mengerjakan butir 3 peta jalan, keduanya dicek ulang
terhadap oracle sebelum sesi ini (jadi bukan regresi).

**1. `%` telanjang merusak interpolasi string (sudah diperbaiki).**
Interpolasi di-lowering menjadi format string ala printf, lalu
`__internal_hinis_formatter` memakainya. Akibatnya `%` di teks biasa
di baca sebagai awal specifier: `"10% dari 3 = %{a}"` menghasilkan
`"103ari 3 = 0"`. Bagian literal kini di-escape jadi `%%`
sebelum disusun. Kasus ini sangat umum di teks Indonesia
("diskon 10%", "bunga 5%"). Regression: `uji_campur/interpolasi_persen.hi`.

**2. `b128` tak punya pembagian/modulo runtime (sudah diperbaiki;
lihat butir 6c.2).**
Hanya pembagian konstanta yang di-fold kompilator; pembagian runtime
gagal dengan "B128: bag/modul dua-kata belum didukung". Karena
pembagian wajib ada di fixed-point, `stddesimal` memakai `b64`
diskalakan 10^4 (rentang +/-922 triliun) alih-alih `b128`.


### 6c. Peta celah yang sudah dipetakan (butir 1–2 selesai; sisa butir 3)

Hasil selidiki 11-10-2026 saat mengerjakan butir 3 peta jalan, untuk
membantu percakapan soal generic dan aritmetika lebar. Semuanya dicek
ulang dengan repro minimal; tidak ada yang lolos.

**1. Generic struct dari modul + argumen bertipe struct -> segfault.**
Argumen generic BERKUALIFIKASI sudah bisa di-parse dengan baik
(`Hasil<stddesimal::Desimal, b64>` lolos parse). Yang rusak adalah
SETELAH parse: tata letak field salah, program core-dump.

| generic struct | argumen struct | hasil |
|---|---|---|
| lokal | lokal | jalan |
| lokal | dari modul lain | jalan |
| dari modul lain | lokal | core dump (layout salah) |
| dari modul lain | dari modul lain | core dump (layout salah) |

Perkembangan (SELESAI): dua akar terpisah, keduanya diperbaiki.
(1) Nama generic luar berkualifikasi (`stdhasil::Hasil<..>` di posisi
tipe) kini di-parse (fix `nama_adalah_template`: cek segmen setelah
`::`, bukan hanya `__`).
(2) Akar sebenarnya BUKAN tabel-tipe, melainkan lowering literal
struct: field bertipe struct yang diisi literal `0` (pola
`nilai: 0` pada `Hasil<T,E>` generik) dikompilasi jadi memcpy DARI
alamat 0 -- nilai skalar diperlakukan sebagai pointer sumber.
Hasilnya segfault tanpa galat kompilasi. Sekarang nilai 0 untuk
field struct di-nol-kan sebesar field (memset). Regression:
`uji_campur/struct_nol.hi` (lokal + lintas-modul + qualified).

**2. `b128` tidak bisa dibagi/dimodulo saat runtime (SELESAI).**
Dulu hanya pembagian konstanta yang di-fold kompilator; pembagian
runtime gagal ("B128: bag/modul dua-kata belum didukung"). Sekarang
restoring division di lowering (`hinisir_lower_wide_bagi_mod`): loop
HIR 128 iterasi murni dari op 64-bit, tanpa ketergantungan arsitektur
-- Knuth D tidak diperlukan karena loop bit-per-bit tidak memakai
`idivq` sama sekali.

Semantik: bagi membulat ke nol dan sisa ikut tanda dividen (paritas
idiv); bagi-nol dan MIN/-1 menjebak fatal via `__internal_hinis_panic`
(paritas SIGFPE b64). Terverifikasi diferensial vs aritmetika Python
392 vektor signed + 114 unsigned di x86_64, aarch64, riscv64; semua
identik. Regression: `uji_campur/b128_bagi_modulo.hi`.

`stddesimal` tetap memakai `b64` diskalakan 10^4. Itu keputusan
desain yang tidak diubah: rentang +/-922 triliun jauh melebihi
kebutuhan uang, dan `b64` lebih murah di semua arsitektur.

**3. `fs` tak membawa signature (lihat §3a).** Callback bertipe
salah lolos kompilasi lalu core-dump saat jalan.

**4. Rantai langsung di atas basis FIELD majemuk.** Bentuk dengan lokal
antara bekerja, tetapi rantai langsung masih salah: `t.0[i].x`
(tupel berisi susunan struktur) dan `u.w.P.x` (struct berisi union).
Pola sama seperti Gap 1 yang sudah diperbaiki (basis non-VAR kehilangan
penanganan), tetapi di jalur indeks/field generik yang berbeda.

**5. Batasan parser tipe majemuk.** Susunan bertipe tupel
(`[(b64,b64) :> 2]`) dan varian union bertipe susunan
(`Daftar | [b64 :> 2]`) ditolak parser. Batas maksimum yang ditegakkan
(tupel 16 elemen, susunan 4D) sudah di-gate di `error-tests/`.

## 6. Perilaku desain yang wajib diketahui (bukan bug)

1. **`susunan[b8]` = slot 8-byte per elemen, BUKAN byte contiguous.**
   `susunan[b8 :> 16]` menempati 16 slot × 8 byte. Buffer yang wajib
   bersebelahan per-byte (mis. `sockaddr_in` 16 byte, header protokol)
   HARUS `stdmemori::alokasi_nol(n)` + aritmetika `penunjuk` — jangan
   `susunan[b8]`. (Rujukan: `LESI_COMPILER_HINIS.txt` #7.)
2. **`penunjuk<b8> + n` = aritmetika BYTE-based.** `*(sa + 4)` = byte ke-4,
   bukan slot ke-4 — berbeda dari `susunan[b8][i]` (= slot i). Keduanya
   benar dan terkonfirmasi via konstruksi `sockaddr_in` (`LESI #8`).
3. **`sisa_dari` hanya prefiks** — untuk pemisah di tengah pakai
   `sisa_setelah` (`LESI #4`). **`hapus_spasi_ujung` = trim kedua ujung**;
   untuk kanan saja pakai `hapus_spasi_akhir` (`LESI #5`).
4. **`&arr` statis = potret slot saat diambil.** Tulis-via-pointer tak
    menulis-balik ke slot (baca ulang via `&` melihat state tulis-elemen,
    bukan tulis-pointer). Buffer scratch campur-baca-tulis (HMAC dkk.)
    WAJIB heap (`alokasi_nol`), bukan `susunan` lokal + `&`.
5. **Pointer output bertingkat wajib `penunjuk<penunjuk<T>>`.**
    Assignment pointer↔numerik implisit dan argumen beda depth ditolak
    compiler; konversi kasar hanya lewat cast eksplisit. Mailbox aktor
    boleh bertukar pointer/numerik karena payload selebar pointer.

## Arsip gap lowering agregat (ditemukan uji `uji/uji_tipe/`)

Lima gap bernomor di bawah ini sudah diperbaiki. Keterbatasan lain dan
perilaku desain di bagian lain dokumen bukan bagian dari daftar ini;
misalnya butir 6c.3 (`fs` tanpa signature) serta §6 tentang perilaku
desain, termasuk `&arr` statis.

Sudah diperbaiki: `gabungan` by-value sebagai nilai kembalian fungsi — callee
mengembalikan TAG (load ptr+0) bukan pointer blok, sehingga caller memcpy
dari alamat 0 → SIGSEGV. Fix: path `KEMBALIKAN` mengambil pointer blok VAR
`GABUNGAN` (coba `cari_lokal` lalu `cari_param`).

Sudah diperbaiki: varian `gabungan` berisi `struktur` — `hinisir_lower_alamat_field`
tak punya cabang untuk base VAR bertipe `GABUNGAN` (jatuh ke `lainnya` → -1),
lalu R34 (field bertipe-abadi) memuat dari alamat tak valid → SIGSEGV. Fix: cabang
baru mengembalikan alamat payload varian (`penunjuk blok + 8*(k+1)`); R34 di
pemanggil lalu LOAD dulu → ptr blok data, + off field. Sekaligus memperbaiki
assignment varian skalar (`w.P = x` sebelumnya tak menulis ke blok union).

Sudah diperbaiki: field `struktur` bertipe `a16` — lowering HIR sudah benar
(memancarkan `HIR_OP_FCVT_F64_TO_F16` saat store dan `HIR_OP_FCVT_F16_TO_F64`
saat load), tetapi backend x86_64 tidak pernah mengemitted kedua op itu;
hanya `F32_TO_F64`/`F64_TO_F32` yang ditangani. Instruksi jatuh-through tanpa
satu baris pun, sehingga store menulis 16 bit pertama bit f64 dan load
membuang nilai yang baru dibaca. Fix: pola ISel untuk kedua op ditambahkan di
`machir_isel_fungsi_vreg` (wajib lewat `%rax` karena emulasi memakai
`%rcx/%rdx/%rsi/%r8/%r9`) plus emulasi binary16 di `machir_emit_asm` — f64→f32
memakai `cvtsd2ss` lalu potong sign/exponent/mantissa eksplisit (eksponen
dijembatankan `−112`), f16→f64 dik-balik dan digeser ke separuh atas 64-bit.
`a32` tidak terpengaruh karena `cvtsd2ss` punya pasangan native di x86; `a16`
butuh AVX512-FP16 yang tidak diasumsikan. Gate `uji_campur/a16_sempit_struktur`.

Sudah diperbaiki: susunan statik elemen `gabungan` — varian struktur pada indeks
varian k>=1 memakai `f_off` dari tabel field union, yang memakai layout
*mangled* (varian k → offset `8*k`, tag di 0) sementara payload nyata ada di
`8*(k+1)`. Karena `hinisir_lower_alamat_field` sudah menghitung
`base_addr = blok + 8*(k+1)`, menambahkan `f_off` lagi menghitung dua kali → alamat
di luar blok → SIGSEGV. Varian indeks 0 tidak terlihat karena `f_off`-nya nol.
Fix: `f_off = 0` setelah slot payload dipatok.

Sudah diperbaiki: tupel dengan elemen `b128`/`tb128` — backend menyimpan wide
sebagai DUA kata (lo+hi), jadi elemen wide menempati 16 bajt, bukan 8. Layout
lama memakai ukuran blok `N*8` dan offset elemen `i*8`, yang hanya benar bila
semua elemen 8 bajt — itulah sebabnya gap ini tak terlihat pada tupel skalar.
Pada `(b128, b64)` kata `hi` ditulis di +8 dan menimpa elemen ke-1;
pembacaan `.0` lalu mengambil `hi` milik elemen 1 sehingga nilainya korup.
Fix: stride per-elemen (8 atau 16, `hinisir_lower_tupel_stride`) dipakai
konsisten di sisi tulis (`bangun literal`, stride diturunkan dari tipe tiap
argumen) dan sisi baca (`hinisir_lower_alamat_field`, dari nama tupel pada
simbol); kata `hi` wide ditulis eksplisit. Gate `uji_campur/tupel_wide`.
Catatan historis: sebelum butir 3 diperbaiki, elemen wide harus ditulis
dengan anotasi eksplisit (`100 sebagai b128`); kini literal polos
mewarisi tipe dari anotasi tupel (lihat butir 3).

1. **Akses rantai langsung pada elemen susunan gabungan** — SUDAH
   DIPERBAIKI. Akar masalahnya bukan gate `gb_valid`, melainkan urutan
   cabang di `hinisir_lower_alamat_field`: node indeks `sa[0]` bertipe
   resolve "Wujud" tetapi `tipe_data`-nya jatuh ke STRUKTUR, sehingga
   cabang STRUKTUR terjangkau SEBELUM cabang INDEKS. Jalur struct
   menghitung alamat dari nilai base + offset field biasa — padahal nilai
   base elemen union adalah penunjuk blok `[tag, payload ...]`, dan field
   `.P` adalah varian pada slot payload `8*(k+1)`, bukan field struct.
   Hasilnya payload struct dibaca dari blok+0 (TAG): baca mengembalikan
   tag, dan rantai `.P.x` memuat tag sebagai pointer lalu di-deref →
   SIGSEGV. Varian skalar lolos karena jalur baca `gb_via` memang memakai
   `8*(k+1)`; yang salah hanya jalur ALAMAT (rantai `.P.x`, tulis, `&`).
   Fix: intersep union di awal cabang STRUKTUR `alamat_field` (base INDEKS
   yang resolve ke union + field adalah varian) dan di Case 4 address-of
   untuk base INDEKS dan VAR; payload abadi di-LOAD mengikuti konvensi
   R37, payload skalar memakai alamat slot. Gate
   `uji_campur/rantai_union_indeks` (13 kasus: baca/tulis rantai struct
   dan skalar, tetangga utuh, `&sa[i].V`, `&w.V`, kontrol lokal-antara).
2. **`gabungan<T>` generik** — SUDAH DIPERBAIKI. Deklarasi generik memakai
   bentuk `gabungan Kotak<T>`, paritas `struktur Wadah<T>`: parser menyimpan
   nama penuh `Kotak<T>` beserta `generik_csv`, mendaftarkan tip bare dan
   penuh, serta mencatat varian di bawah pemilik templat penuh. Tabel tipe
   memakai jalur instansiasi generik yang sama untuk substitusi payload
   (`T` ke `Titik`, `A`/`B` ke tipe konkret), lalu pencocokan varian
   `ketika` dapat menyelesaikan pemilik konkret seperti `Kotak<Titik>`
   ke templat yang bare dan jumlah argumennya cocok. Gate
   `uji_campur/gabungan_generik` mencakup instantiate skalar dan struktur,
   dua parameter, dua templat dalam satu berkas, varian `Kosong` yang
   namanya sama pada dua union, serta pembacaan payload. Ketidakcocokan
   jumlah argumen tetap gagal eksplisit.

3. **Literal polos di dalam tupel tak mewarisi tipe anotasi** —
   SUDAH DIPERBAIKI. Sisi tulis menurunkan STRIDE tiap elemen dari tipe
   hasil inferensi argumen, bukan dari tipe yang dideklarasikan, sehingga
   `t: (b128, b64) = (100, 7)` memberi `100` tipe b64 dan stride 8: blok
   hanya 16 bajt (harusnya 24) dan elemen ke-1 ditulis di +8 — tepat di
   kata `hi` milik elemen ke-0. Yang salah justru elemen SEBELAHNYA, bukan
   elemen yang ditulis polos, sehingga lolos sebagai nilai yang tampak
   wajar; bentuk "aman" `100 sebagai b128` menutupi cacat ini sepenuhnya.
   Fix: nama tipe tupel dari anotasi deklarasi diteruskan ke node literal
   (diformat `tupel(T0, T1, …)`), lalu sisi tulis memakai
   `hinisir_lower_tupel_stride_indeks` yang iterate dari tipe DEKLARASI;
   jalur argumen yang sudah wide tetap sbg cadangan untuk tupel tanpa
   anotasi. Gate `uji_campur/tupel_literal_tipe`. Catatan: biner tak
   punya cara trustworthy membaca kata atas b128 — `x >> 64` tidak
   mengembalikan kata `hi` (bentuk eksplisit yang sudah benar pun hasilnya
   sama salahnya) — jadi gate memverifikasi stride dan elemen tetangga.
4. **Penunjuk ke float sempit** (`a16`/`a32`) — SUDAH DIPERBAIKI.
   Akar masalahnya bukan alokasi terpisah, melainkan dua konvensi
   penyimpanan yang bertentangan pada slot yang sama. Slot variabel lokal
   `a16`/`a32` tidak pernah menyimpan format sempit: inisialisasi dan
   penugasan biasa memakai jalur polos 8-bajt (`store %const_f64, %slot`).
   Field struktur dan elemen susunan memang memakai layout C padat, jadi di
   sana jalur sempit (`fcvt` + `store_mem.b32`) benar. Tapi `&v`
   mengembalikan alamat slot 8-bajt itu apa adanya, dan jalur deref
   (`*p`) tanpa syarat selalu memilih cabang sempit. Akibatnya baca
   (`load_mem.b32` + `fcvt`) mengambil 4 byte pertama bit f64 sebagai f32,
   sementara tulis menimpa hanya 4 byte rendah dan meninggalkan 4 byte atas
   berisi nilai lama — jadi `*p = 9.5` "berhasil" tanpa error tetapi `v`
   berisi gabungan byte, bukan 9.5. Rusak senyap, tanpa trap atau
   diagnostik. `a64`/`b64` tidak terpengaruh karena slot 8-bajt-nya memang
   format penuh sehingga kedua cabang selalu cocok.
   Fix: penunjuk yang diinisialisasi dari `&varlokal` dicatat sebagai
   ptr_id (vreg alloca-nya) saat deklarasi maupun penugasan, lalu `*p`
   untuk penunjuk tsb memakai jalur i64 polos — konvensi yang benar-benar
   dipakai slot tersebut. Field dan indeks tetap memakai jalur sempit
   karena memang layout padat. Gate `uji_campur/pointer_sempit_lokal`
   (11 kasus: tulis, baca, `a16`, dua penunjuk ke variabel sama, alias ke
   field `a32`/`a16`, kontrol `b64`). Catatan: `&arr` statis tetap
   potret-slot (lihat LESI #4), tak terkait fix ini.
5. **Baca literal susunan nested bertipe sempit/wide** — SUDAH
   DIPERBAIKI. Pembangun literal menurunkan skala elemen dari tipe hasil
   inferensi tiap literal; literal polos (`[1, 2]`) tidak membawa tipe
   sehingga jatuh ke default B64 (skala 8). Jalur baca/tulis rantai memakai
   skala tipe DEKLARASI — bila beda (mis. `[b16 :> 2]`), baca indeks
   non-nol salah alamat. Tulis-lalu-baca konsisten satu sama lain (jalur
   yang sama), hanya baca atas nilai literal yang rusak; literal 8-bajt
   dan byte-packed tidak terpengaruh karena skala inferensi sama dengan
   deklarasi. Bahkan anotasi eksplisit (`[1, 2] sebagai [b16 :> 2]`)
   diabaikan pembangun untuk skala. Fix: tipe deklarasi diteruskan ke
   pohon literal (`hinisir_lower_terapkan_tipe_elemen_susunan`, pola
   Gap-3) pada deklarasi lokal dan global, sehingga pembangun memakai
   skala deklarasi; hanya menimpa default UNKNOWN/B64 dengan primitif
   yang diketahui dan bukan B64. Gate: kasus-16 di berkas `rapih/`
   numerik. Catatan: penugasan ulang literal nested (`a2 = [[...]]`)
   masih memakai baris heap lama (di luar fix ini).

  .text
  .file ""

  .weak tes_alamat
  .type tes_alamat, @function
tes_alamat:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.tes_alamat_entry:
  movq $0, -24(%rbp)
  movq $55, %rdi
  movq %rdi, -24(%rbp)
  movq $0, %rdi
  leaq -24(%rbp), %rsi
  movq %rsi, %rdi
  movq $0, %rbx
  movq %rdi, %rsi
  movq %rsi, %rdi
  movq %rdi, %rbx
  movq %rbx, %rdi
  movq $55, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .tes_alamat_pastikan_pass_0
  jmp .tes_alamat_pastikan_fail_0
.tes_alamat_pastikan_fail_0:
  call __internal_hinis_panic
  jmp .epilog_tes_alamat
.tes_alamat_pastikan_pass_0:
  movq $0, %rdi
  leaq g_val(%rip), %rsi
  movq %rsi, %rdi
  movq $0, %r12
  movq %rdi, %rsi
  movq %rsi, %rdi
  movq %rdi, %r12
  movq %r12, %rdi
  movq $0, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .tes_alamat_pastikan_pass_1
  jmp .tes_alamat_pastikan_fail_1
.tes_alamat_pastikan_fail_1:
  call __internal_hinis_panic
  jmp .epilog_tes_alamat
.tes_alamat_pastikan_pass_1:
  movq %rbx, %rdi
  movq %r12, %rsi
  movq %rdi, %r8
  addq %rsi, %r8
  movq %r8, %rax
  jmp .epilog_tes_alamat
.epilog_tes_alamat:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak utama
  .type utama, @function
utama:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.utama_entry:
  movq $0, %rbx
  call tes_alamat
  movq %rax, %rdi
  movq %rdi, %rbx
  movq %rbx, %rdi
  movq $55, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .utama_pastikan_pass_0
  jmp .utama_pastikan_fail_0
.utama_pastikan_fail_0:
  call __internal_hinis_panic
  jmp .epilog_utama
.utama_pastikan_pass_0:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_utama
.epilog_utama:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__kunci
  .type stdmemori__kunci, @function
stdmemori__kunci:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__kunci_entry:
  movq $0, %rdi
  movq $1, %rsi
  movq %rsi, %rdi
  jmp .stdmemori__kunci_lakukan_body_0
.stdmemori__kunci_lakukan_body_0:
  movq $0, %rsi
  movq $1, %r8
  movq %r8, %rsi
  lock xchgq %rsi, (%rdi)
  movq %rsi, %r8
  leaq kunci_memori(%rip), %r8
  movq %rsi, %r8
  movq %rsi, %r8
  movq %r8, %rdi
  jmp .stdmemori__kunci_lakukan_cond_0
.stdmemori__kunci_lakukan_cond_0:
  movq %rdi, %rsi
  movq $1, %rdi
  cmpq %rdi, %rsi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__kunci_lakukan_body_0
  jmp .stdmemori__kunci_lakukan_exit_0
.stdmemori__kunci_lakukan_exit_0:
.epilog_stdmemori__kunci:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__buka_kunci
  .type stdmemori__buka_kunci, @function
stdmemori__buka_kunci:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__buka_kunci_entry:
  movq $0, %rdi
.epilog_stdmemori__buka_kunci:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__meta_baca_ukuran
  .type stdmemori__meta_baca_ukuran, @function
stdmemori__meta_baca_ukuran:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__meta_baca_ukuran_entry:
  movq %rdi, %rdi
  movq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__meta_baca_ukuran
.epilog_stdmemori__meta_baca_ukuran:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__meta_baca_bebas
  .type stdmemori__meta_baca_bebas, @function
stdmemori__meta_baca_bebas:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__meta_baca_bebas_entry:
  movq %rdi, %rdi
  movq $0, %rsi
  movq $8, %r8
  movq %rdi, %r9
  addq %r8, %r9
  movq %r9, %rsi
  movq %rsi, %rdi
  movq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__meta_baca_bebas
.epilog_stdmemori__meta_baca_bebas:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__meta_baca_berikutnya
  .type stdmemori__meta_baca_berikutnya, @function
stdmemori__meta_baca_berikutnya:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__meta_baca_berikutnya_entry:
  movq %rdi, %rdi
  movq $0, %rsi
  movq $16, %r8
  movq %rdi, %r9
  addq %r8, %r9
  movq %r9, %rsi
  movq $0, %rdi
  movq %rsi, %r8
  movq %r8, %rsi
  movq %rsi, %rdi
  movq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__meta_baca_berikutnya
.epilog_stdmemori__meta_baca_berikutnya:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__meta_tulis_ukuran
  .type stdmemori__meta_tulis_ukuran, @function
stdmemori__meta_tulis_ukuran:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__meta_tulis_ukuran_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
.epilog_stdmemori__meta_tulis_ukuran:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__meta_tulis_bebas
  .type stdmemori__meta_tulis_bebas, @function
stdmemori__meta_tulis_bebas:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__meta_tulis_bebas_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq $0, %rsi
  movq $8, %r8
  movq %rdi, %r9
  addq %r8, %r9
  movq %r9, %rsi
.epilog_stdmemori__meta_tulis_bebas:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__meta_tulis_berikutnya
  .type stdmemori__meta_tulis_berikutnya, @function
stdmemori__meta_tulis_berikutnya:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__meta_tulis_berikutnya_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq $0, %rsi
  movq $16, %r8
  movq %rdi, %r9
  addq %r8, %r9
  movq %r9, %rsi
.epilog_stdmemori__meta_tulis_berikutnya:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__meta_ke_ptr
  .type stdmemori__meta_ke_ptr, @function
stdmemori__meta_ke_ptr:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__meta_ke_ptr_entry:
  movq %rdi, %rdi
  movq $0, %rsi
  leaq META_SZ(%rip), %r8
  movq %r8, %r9
  movq %rdi, %r8
  addq %r9, %r8
  movq %r8, %rsi
  movq %rsi, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__meta_ke_ptr
.epilog_stdmemori__meta_ke_ptr:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__ptr_ke_meta
  .type stdmemori__ptr_ke_meta, @function
stdmemori__ptr_ke_meta:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__ptr_ke_meta_entry:
  movq %rdi, %rdi
  movq $0, %rsi
  leaq META_SZ(%rip), %r8
  movq %r8, %r9
  movq %rdi, %r8
  subq %r9, %r8
  movq %r8, %rsi
  movq %rsi, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__ptr_ke_meta
.epilog_stdmemori__ptr_ke_meta:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__alokasi
  .type stdmemori__alokasi, @function
stdmemori__alokasi:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  pushq %r15
  subq $520, %rsp
.stdmemori__alokasi_entry:
  movq %rdi, %rbx
  movq $0, %rdi
  cmpq %rdi, %rbx
  setle %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_0
  jmp .stdmemori__alokasi_jika_merge_0
.stdmemori__alokasi_jika_then_0:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi
.stdmemori__alokasi_jika_merge_0:
  leaq MAKS_UKURAN_ALOKASI(%rip), %rdi
  movq %rdi, %rsi
  cmpq %rsi, %rbx
  setg %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_1
  jmp .stdmemori__alokasi_jika_merge_1
.stdmemori__alokasi_jika_then_1:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi
.stdmemori__alokasi_jika_merge_1:
  call stdmemori__kunci
  movq %rax, %rdi
  leaq hitung_alokasi(%rip), %rdi
  movq %rdi, %rsi
  movq $1, %rdi
  movq %rsi, %r8
  addq %rdi, %r8
  movq $0, %r12
  movq $0, %rdi
  movq %rdi, %r12
  movq $0, %r13
  leaq ALINYEMEN(%rip), %rdi
  movq %rdi, %rsi
  movq %rbx, %rdi
  addq %rsi, %rdi
  movq $1, %rsi
  movq %rdi, %r8
  subq %rsi, %r8
  leaq ALINYEMEN(%rip), %rdi
  movq %rdi, %rsi
  movq $1, %rdi
  movq %rsi, %r9
  subq %rdi, %r9
  movq %r9, %rdi
  notq %rdi
  movq %r8, %rsi
  andq %rdi, %rsi
  movq %rsi, %r13
  movq $0, %r14
  leaq pos_scan(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %r14
  movq %r14, %rdi
  movq $0, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_2
  jmp .stdmemori__alokasi_jika_merge_2
.stdmemori__alokasi_jika_then_2:
  leaq kepala_memori(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %r14
  jmp .stdmemori__alokasi_jika_merge_2
.stdmemori__alokasi_jika_merge_2:
  movq $0, %r15
  movq %r14, %rdi
  movq %rdi, %r15
  movq %rbx, -48(%rbp)
  movq $0, %rbx
  movq $0, %rdi
  movq %rdi, %rbx
  jmp .stdmemori__alokasi_selagi_hdr_3
.stdmemori__alokasi_selagi_hdr_3:
  movq %r15, %rdi
  movq $0, %rsi
  cmpq %rsi, %rdi
  setne %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_selagi_body_3
  jmp .stdmemori__alokasi_selagi_exit_3
.stdmemori__alokasi_selagi_body_3:
  movq %rbx, %r9
  leaq BATAS_SCAN(%rip), %r10
  movq %rdi, -88(%rbp)
  movq %r10, %rdi
  cmpq %rdi, %r9
  setge %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_4
  jmp .stdmemori__alokasi_jika_merge_4
.stdmemori__alokasi_jika_then_4:
  jmp .stdmemori__alokasi_selagi_exit_3
.stdmemori__alokasi_jika_merge_4:
  leaq hitung_scan(%rip), %rdi
  movq %rdi, %r9
  movq $1, %rdi
  movq %r9, %r10
  addq %rdi, %r10
  movq %r15, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_bebas
  movq %rax, %rdi
  movq $1, %r9
  cmpq %r9, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_5
  jmp .stdmemori__alokasi_jika_merge_5
.stdmemori__alokasi_jika_then_5:
  movq %r15, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, %rdi
  movq %r13, %r9
  cmpq %r9, %rdi
  setge %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_6
  jmp .stdmemori__alokasi_jika_merge_6
.stdmemori__alokasi_jika_then_6:
  movq %r15, %rdi
  movq %rdi, %r12
  jmp .stdmemori__alokasi_selagi_exit_3
.stdmemori__alokasi_jika_merge_6:
  jmp .stdmemori__alokasi_jika_merge_5
.stdmemori__alokasi_jika_merge_5:
  movq %r13, -64(%rbp)
  movq $0, %r13
  movq %r15, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, %rdi
  movq %rdi, %r13
  movq %r13, %rdi
  movq $0, %r9
  cmpq %r9, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_dan_rhs_7
  movq %rdi, %r9
.stdmemori__alokasi_dan_rhs_7:
  movq %r14, %rdi
  leaq kepala_memori(%rip), %r10
  movq %r14, -72(%rbp)
  movq %r10, %r14
  cmpq %r14, %rdi
  setne %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %r9
.stdmemori__alokasi_dan_merge_7:
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_8
  jmp .stdmemori__alokasi_jika_merge_8
.stdmemori__alokasi_jika_then_8:
  leaq kepala_memori(%rip), %rdi
  movq %rdi, %r9
  movq %r9, %r13
  leaq kepala_memori(%rip), %rdi
  movq %rdi, %r9
  movq %r9, -72(%rbp)
  jmp .stdmemori__alokasi_jika_merge_8
.stdmemori__alokasi_jika_merge_8:
  movq %r13, %rdi
  movq %rdi, %r15
  movq %rbx, %rdi
  movq $1, %r9
  movq %rdi, %r10
  addq %r9, %r10
  movq %r10, %rbx
  jmp .stdmemori__alokasi_selagi_hdr_3
.stdmemori__alokasi_selagi_exit_3:
  movq %r12, %rdi
  movq $0, %r9
  cmpq %r9, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %r10
  movq %r10, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_9
  jmp .stdmemori__alokasi_jika_merge_9
.stdmemori__alokasi_jika_then_9:
  movq $0, %rbx
  jmp .stdmemori__alokasi_jika_merge_9
.stdmemori__alokasi_jika_merge_9:
  movq %r12, %rbx
  movq $0, %r13
  cmpq %r13, %rbx
  setne %al
  movzbq %al, %rax
  movq %rax, %r14
  movq %r14, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_10
  jmp .stdmemori__alokasi_jika_merge_10
.stdmemori__alokasi_jika_then_10:
  movq %r8, -104(%rbp)
  movq %r12, %r8
  movq %r15, -80(%rbp)
  movq $0, %r15
  movq %r8, %rdi
  movq %r15, %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, %r8
  movq $0, %r15
  movq %r12, %r8
  movq %r8, %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, %r8
  movq %rsi, -96(%rbp)
  movq -64(%rbp), %rsi
  movq %rdi, -112(%rbp)
  movq %r8, %rdi
  subq %rsi, %rdi
  movq %rdi, %r15
  movq %r15, %rdi
  leaq META_SZ(%rip), %rsi
  movq %rsi, %r8
  leaq ALINYEMEN(%rip), %rsi
  movq %r9, -120(%rbp)
  movq %rsi, %r9
  movq %r8, %rsi
  addq %r9, %rsi
  cmpq %rsi, %rdi
  setge %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_11
  jmp .stdmemori__alokasi_jika_else_11
.stdmemori__alokasi_jika_then_11:
  movq %rbx, -136(%rbp)
  movq $0, %rbx
  movq %r12, %rdi
  leaq META_SZ(%rip), %rsi
  movq %rsi, %r8
  movq %rdi, %rsi
  addq %r8, %rsi
  movq -64(%rbp), %rdi
  movq %rsi, %r8
  addq %rdi, %r8
  movq %r8, %rbx
  movq %r13, -144(%rbp)
  movq $0, %r13
  movq %rbx, %rdi
  movq %rdi, %r13
  movq %r14, -152(%rbp)
  movq $0, %r14
  movq %r12, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, %rdi
  movq %rdi, %r14
  movq %r13, %rdi
  movq %r15, %rsi
  leaq META_SZ(%rip), %r8
  movq %r8, %r9
  movq %rsi, %r8
  subq %r9, %r8
  movq %rdi, %rdi
  movq %r8, %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, %rdi
  movq %r13, %rdi
  movq $1, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, %rdi
  movq %r13, %rdi
  movq %r14, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, %rdi
  movq %r12, %rdi
  movq -64(%rbp), %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, %rdi
  movq %r12, %rdi
  movq %r13, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, %rdi
  movq %r14, %rdi
  movq $0, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_12
  jmp .stdmemori__alokasi_jika_merge_12
.stdmemori__alokasi_jika_then_12:
  movq %r13, %rdi
  jmp .stdmemori__alokasi_jika_merge_12
.stdmemori__alokasi_jika_merge_12:
  movq %r13, %rdi
  movq $0, %rdi
  jmp .stdmemori__alokasi_jika_merge_11
.stdmemori__alokasi_jika_else_11:
  movq $0, %r14
  movq %r12, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, %rdi
  movq %rdi, %r14
  movq %r14, %rdi
  movq $0, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_13
  jmp .stdmemori__alokasi_jika_merge_13
.stdmemori__alokasi_jika_then_13:
  leaq kepala_memori(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %r14
  jmp .stdmemori__alokasi_jika_merge_13
.stdmemori__alokasi_jika_merge_13:
  movq %r14, %rdi
  jmp .stdmemori__alokasi_jika_merge_11
.stdmemori__alokasi_jika_merge_11:
  call stdmemori__buka_kunci
  movq %rax, %rdi
  movq %r12, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_ke_ptr
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi
.stdmemori__alokasi_jika_merge_10:
  movq $0, %rdi
  leaq META_SZ(%rip), %rsi
  movq %rsi, %r8
  movq -64(%rbp), %r9
  movq %r8, %r14
  addq %r9, %r14
  movq %r14, %rdi
  movq $0, %r15
  movq %r12, -56(%rbp)
  movq %rdi, %r12
  movq %r10, -128(%rbp)
  leaq UKURAN_HALAMAN(%rip), %r10
  movq %rdi, -160(%rbp)
  movq %r10, %rdi
  movq %rsi, -168(%rbp)
  movq %r12, %rsi
  addq %rdi, %rsi
  movq %r8, -176(%rbp)
  movq $1, %r8
  movq %r9, -184(%rbp)
  movq %rsi, %r9
  subq %r8, %r9
  movq %r14, -192(%rbp)
  leaq UKURAN_HALAMAN(%rip), %r14
  movq %r12, -208(%rbp)
  movq %r14, %r12
  movq %r10, -216(%rbp)
  movq $1, %r10
  movq %rdi, -224(%rbp)
  movq %r12, %rdi
  subq %r10, %rdi
  movq %rsi, -232(%rbp)
  movq %rdi, %rsi
  notq %rsi
  movq %r8, -240(%rbp)
  movq %r9, %r8
  andq %rsi, %r8
  movq %r8, %r15
  movq %r14, -256(%rbp)
  movq $0, %r14
  movq %r9, -248(%rbp)
  movq $0, %r9
  movq %r12, -264(%rbp)
  movq %r15, %r12
  movq %r10, -272(%rbp)
  movq $3, %r10
  movq %rdi, -280(%rbp)
  movq $34, %rdi
  movq %rsi, -288(%rbp)
  movq $0, %rsi
  movq %r8, -296(%rbp)
  movq %rsi, %r8
  subq -48(%rbp), %r8
  movq %rsi, -344(%rbp)
  movq $0, %rsi
  movq %r9, %rdi
  movq %r12, %rsi
  movq %r10, %rdx
  movq %rdi, %rcx
  movq %r8, %r8
  movq %rsi, %r9
  call osport____mmap
  movq %r9, -312(%rbp)
  movq %rax, %r9
  movq %r9, %r14
  movq %r12, -320(%rbp)
  leaq hitung_mmap(%rip), %r12
  movq %r10, -328(%rbp)
  movq %r12, %r10
  movq %rdi, -336(%rbp)
  movq $1, %rdi
  movq %r8, -352(%rbp)
  movq %r10, %r8
  addq %rdi, %r8
  movq %r14, %r8
  movq %rsi, -360(%rbp)
  movq $0, %rsi
  movq %r9, -368(%rbp)
  movq %rsi, %r9
  subq -48(%rbp), %r9
  cmpq %r9, %r8
  sete %al
  movzbq %al, %rax
  movq %r12, -376(%rbp)
  movq %rax, %r12
  movq %r12, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_14
  jmp .stdmemori__alokasi_jika_merge_14
.stdmemori__alokasi_jika_then_14:
  call stdmemori__buka_kunci
  movq %r10, -384(%rbp)
  movq %rax, %r10
  movq $0, %r10
  movq %r10, %rax
  jmp .epilog_stdmemori__alokasi
.stdmemori__alokasi_jika_merge_14:
  movq %r12, -424(%rbp)
  movq $0, %r12
  movq %r14, %r10
  movq %r10, %r12
  movq %r14, -304(%rbp)
  movq %r12, %r14
  movq %r15, -200(%rbp)
  movq -200(%rbp), %r15
  movq %rdi, -392(%rbp)
  leaq META_SZ(%rip), %rdi
  movq %r8, -400(%rbp)
  movq %rdi, %r8
  movq %rsi, -408(%rbp)
  movq %r15, %rsi
  subq %r8, %rsi
  movq %r14, %rdi
  movq %rsi, %rsi
  call stdmemori__meta_tulis_ukuran
  movq %r9, -416(%rbp)
  movq %rax, %r9
  movq %r12, %r9
  movq %r10, -432(%rbp)
  movq $0, %r10
  movq %r9, %rdi
  movq %r10, %rsi
  call stdmemori__meta_tulis_bebas
  movq %r14, -440(%rbp)
  movq %rax, %r14
  movq %r12, %r14
  movq %r15, -448(%rbp)
  movq $0, %r15
  movq %r14, %rdi
  movq %r15, %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rdi, -456(%rbp)
  movq %rax, %rdi
  leaq kepala_memori(%rip), %rdi
  movq %r8, -464(%rbp)
  movq %rdi, %r8
  movq %rsi, -472(%rbp)
  movq $0, %rsi
  cmpq %rsi, %r8
  sete %al
  movzbq %al, %rax
  movq %r9, -480(%rbp)
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_atau_merge_15
  movq %r10, -488(%rbp)
  movq %r9, %r10
  jmp .stdmemori__alokasi_atau_rhs_15
.stdmemori__alokasi_atau_rhs_15:
  movq %r14, -496(%rbp)
  leaq ekor_memori(%rip), %r14
  movq %r15, -504(%rbp)
  movq %r14, %r15
  movq %rdi, -512(%rbp)
  movq $0, %rdi
  cmpq %rdi, %r15
  sete %al
  movzbq %al, %rax
  movq %r8, -520(%rbp)
  movq %rax, %r8
  movq %r8, %r10
.stdmemori__alokasi_atau_merge_15:
  movq %r10, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_16
  jmp .stdmemori__alokasi_jika_else_16
.stdmemori__alokasi_jika_then_16:
  movq %r12, %r10
  movq %r12, %r10
  jmp .stdmemori__alokasi_jika_merge_16
.stdmemori__alokasi_jika_else_16:
  leaq ekor_memori(%rip), %r10
  movq %rsi, -528(%rbp)
  movq %r10, %rsi
  movq %r12, %r10
  movq %rsi, %rdi
  movq %r10, %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, %rsi
  movq %r12, %rsi
  jmp .stdmemori__alokasi_jika_merge_16
.stdmemori__alokasi_jika_merge_16:
  movq %r14, -544(%rbp)
  movq $0, %r14
  movq %r12, %rsi
  movq %rsi, %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, %rsi
  movq -64(%rbp), %r10
  movq %r9, -536(%rbp)
  movq %rsi, %r9
  subq %r10, %r9
  movq %r9, %r14
  movq %r14, %rsi
  leaq META_SZ(%rip), %r9
  movq %r9, %r10
  leaq ALINYEMEN(%rip), %r9
  movq %r8, -552(%rbp)
  movq %r9, %r8
  movq %r10, %r9
  addq %r8, %r9
  cmpq %r9, %rsi
  setge %al
  movzbq %al, %rax
  movq %rax, %rsi
  movq %rsi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_17
  jmp .stdmemori__alokasi_jika_else_17
.stdmemori__alokasi_jika_then_17:
  movq $0, %rsi
  movq %r12, %r8
  leaq META_SZ(%rip), %r9
  movq %r9, %r10
  movq %r8, %r9
  addq %r10, %r9
  movq -64(%rbp), %r8
  movq %r9, %r10
  addq %r8, %r10
  movq %r10, %rsi
  movq $0, %rsi
  movq %rbx, %r8
  movq %r8, %rsi
  movq %r13, %rsi
  movq %r14, %r8
  leaq META_SZ(%rip), %r9
  movq %r9, %r10
  movq %r8, %r9
  subq %r10, %r9
  movq %rsi, %rdi
  movq %r9, %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, %rsi
  movq %r13, %rsi
  movq $1, %r8
  movq %rsi, %rdi
  movq %r8, %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, %rsi
  movq %r13, %rsi
  movq $0, %r8
  movq %rsi, %rdi
  movq %r8, %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, %rsi
  movq %r12, %rsi
  movq -64(%rbp), %r8
  movq %rsi, %rdi
  movq %r8, %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, %rsi
  movq %r12, %rsi
  movq %r13, %r8
  movq %rsi, %rdi
  movq %r8, %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, %rsi
  movq %r13, %rsi
  movq %r13, %rsi
  movq $0, %rsi
  jmp .stdmemori__alokasi_jika_merge_17
.stdmemori__alokasi_jika_else_17:
  leaq kepala_memori(%rip), %rsi
  movq %rsi, %r8
  jmp .stdmemori__alokasi_jika_merge_17
.stdmemori__alokasi_jika_merge_17:
  call stdmemori__buka_kunci
  movq %rax, %rsi
  movq %r12, %rsi
  movq %rsi, %rdi
  call stdmemori__meta_ke_ptr
  movq %rax, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__alokasi
.epilog_stdmemori__alokasi:
  addq $520, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__alokasi_nol
  .type stdmemori__alokasi_nol, @function
stdmemori__alokasi_nol:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.stdmemori__alokasi_nol_entry:
  movq %rdi, %rbx
  movq $0, %r12
  movq %rbx, %rdi
  call stdmemori__alokasi
  movq %rax, %rdi
  movq %rdi, %r12
  movq %r12, %rdi
  movq $0, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_nol_jika_then_0
  jmp .stdmemori__alokasi_nol_jika_merge_0
.stdmemori__alokasi_nol_jika_then_0:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi_nol
.stdmemori__alokasi_nol_jika_merge_0:
  movq %r12, %rdi
  movq $0, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rbx, %rdx
  call __internal_hinis_memset
  movq %rax, %rdi
  movq %r12, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi_nol
.epilog_stdmemori__alokasi_nol:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__bebaskan
  .type stdmemori__bebaskan, @function
stdmemori__bebaskan:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  pushq %r15
  subq $24, %rsp
.stdmemori__bebaskan_entry:
  movq %rdi, %rbx
  movq $0, %rdi
  cmpq %rdi, %rbx
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_0
  jmp .stdmemori__bebaskan_jika_merge_0
.stdmemori__bebaskan_jika_then_0:
  jmp .epilog_stdmemori__bebaskan
  jmp .stdmemori__bebaskan_jika_merge_0
.stdmemori__bebaskan_jika_merge_0:
  movq $0, %rdi
  movq %rbx, %rdi
  movq %rdi, %rsi
  leaq META_SZ(%rip), %rdi
  movq %rdi, %r8
  cmpq %r8, %rsi
  setl %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_1
  jmp .stdmemori__bebaskan_jika_merge_1
.stdmemori__bebaskan_jika_then_1:
  jmp .epilog_stdmemori__bebaskan
  jmp .stdmemori__bebaskan_jika_merge_1
.stdmemori__bebaskan_jika_merge_1:
  call stdmemori__kunci
  movq %rax, %rdi
  movq $0, %r12
  movq %rbx, %rdi
  call stdmemori__ptr_ke_meta
  movq %rax, %rdi
  movq %rdi, %r12
  movq %r12, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_bebas
  movq %rax, %rdi
  movq $1, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_2
  jmp .stdmemori__bebaskan_jika_merge_2
.stdmemori__bebaskan_jika_then_2:
  call stdmemori__buka_kunci
  movq %rax, %rdi
  jmp .epilog_stdmemori__bebaskan
  jmp .stdmemori__bebaskan_jika_merge_2
.stdmemori__bebaskan_jika_merge_2:
  movq %r12, %rdi
  movq $1, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, %rdi
  movq $0, %rbx
  movq %r12, %rdi
  movq %rdi, %rbx
  movq $0, %r13
  movq %r12, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, %rdi
  movq %rdi, %r13
  jmp .stdmemori__bebaskan_selagi_hdr_3
.stdmemori__bebaskan_selagi_hdr_3:
  movq %r13, %rdi
  movq $0, %rsi
  cmpq %rsi, %rdi
  setne %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_selagi_body_3
  jmp .stdmemori__bebaskan_selagi_exit_3
.stdmemori__bebaskan_selagi_body_3:
  movq $0, %r14
  movq %rbx, %r9
  leaq META_SZ(%rip), %r10
  movq %r10, %r15
  movq %r12, -48(%rbp)
  movq %r9, %r12
  addq %r15, %r12
  movq %rbx, %r9
  movq %r9, %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, %r9
  movq %r12, %r10
  addq %r9, %r10
  movq %r10, %r14
  movq %r13, %r9
  movq %r9, %rdi
  call stdmemori__meta_baca_bebas
  movq %rax, %r9
  movq $1, %r10
  cmpq %r10, %r9
  sete %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_4
  jmp .stdmemori__bebaskan_jika_else_4
.stdmemori__bebaskan_jika_then_4:
  movq %r14, %r9
  movq %r13, %r10
  cmpq %r10, %r9
  sete %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_5
  jmp .stdmemori__bebaskan_jika_else_5
.stdmemori__bebaskan_jika_then_5:
  leaq pos_scan(%rip), %r9
  movq %r9, %r10
  movq %r13, %r9
  cmpq %r9, %r10
  sete %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_6
  jmp .stdmemori__bebaskan_jika_merge_6
.stdmemori__bebaskan_jika_then_6:
  movq %rbx, %r9
  jmp .stdmemori__bebaskan_jika_merge_6
.stdmemori__bebaskan_jika_merge_6:
  movq %rbx, %r12
  movq %rbx, %r9
  movq %r9, %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, %r9
  leaq META_SZ(%rip), %r10
  movq %r10, %r14
  movq %r9, %r15
  addq %r14, %r15
  movq %r13, %r9
  movq %r9, %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, %r9
  movq %r15, %r10
  addq %r9, %r10
  movq %r12, %rdi
  movq %r10, %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, %r9
  movq %rbx, %r12
  movq %r13, %r9
  movq %r9, %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, %r9
  movq %r12, %rdi
  movq %r9, %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, %r9
  movq %rbx, %r9
  movq %r9, %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, %r9
  movq %r9, %r13
  jmp .stdmemori__bebaskan_jika_merge_5
.stdmemori__bebaskan_jika_else_5:
  movq $0, %r9
  movq %r9, %r13
  jmp .stdmemori__bebaskan_jika_merge_5
.stdmemori__bebaskan_jika_merge_5:
  jmp .stdmemori__bebaskan_jika_merge_4
.stdmemori__bebaskan_jika_else_4:
  movq $0, %r9
  movq %r9, %r13
  jmp .stdmemori__bebaskan_jika_merge_4
.stdmemori__bebaskan_jika_merge_4:
  jmp .stdmemori__bebaskan_selagi_hdr_3
.stdmemori__bebaskan_selagi_exit_3:
  movq %rbx, %r9
  movq %r9, %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, %r10
  movq $0, %r12
  cmpq %r12, %r10
  sete %al
  movzbq %al, %rax
  movq %rax, %r14
  movq %r14, %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_7
  jmp .stdmemori__bebaskan_jika_merge_7
.stdmemori__bebaskan_jika_then_7:
  movq %rbx, %r15
  jmp .stdmemori__bebaskan_jika_merge_7
.stdmemori__bebaskan_jika_merge_7:
  movq -48(%rbp), %r15
  movq $0, %r15
  call stdmemori__buka_kunci
  movq %rax, %r15
.epilog_stdmemori__bebaskan:
  addq $24, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__alokasi_ulang
  .type stdmemori__alokasi_ulang, @function
stdmemori__alokasi_ulang:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  pushq %r15
  subq $24, %rsp
.stdmemori__alokasi_ulang_entry:
  movq %rdi, %rbx
  movq %rsi, %r12
  movq $0, %rdi
  cmpq %rdi, %rbx
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_0
  jmp .stdmemori__alokasi_ulang_jika_merge_0
.stdmemori__alokasi_ulang_jika_then_0:
  movq %r12, %rdi
  call stdmemori__alokasi
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.stdmemori__alokasi_ulang_jika_merge_0:
  movq $0, %rdi
  cmpq %rdi, %r12
  setle %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_1
  jmp .stdmemori__alokasi_ulang_jika_merge_1
.stdmemori__alokasi_ulang_jika_then_1:
  movq %rbx, %rdi
  call stdmemori__bebaskan
  movq %rax, %rdi
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.stdmemori__alokasi_ulang_jika_merge_1:
  call stdmemori__kunci
  movq %rax, %rdi
  movq $0, %r13
  movq %rbx, %rdi
  call stdmemori__ptr_ke_meta
  movq %rax, %rdi
  movq %rdi, %r13
  movq $0, %r14
  movq %r13, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, %rdi
  movq %rdi, %r14
  movq $0, %r15
  movq %r13, %rdi
  movq %rdi, %rdi
  call stdmemori__meta_baca_bebas
  movq %rax, %rdi
  movq %rdi, %r15
  call stdmemori__buka_kunci
  movq %rax, %rdi
  movq %r15, %rdi
  movq $1, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_2
  jmp .stdmemori__alokasi_ulang_jika_merge_2
.stdmemori__alokasi_ulang_jika_then_2:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.stdmemori__alokasi_ulang_jika_merge_2:
  movq $0, %rdi
  leaq ALINYEMEN(%rip), %rsi
  movq %rsi, %r8
  movq %r12, %rsi
  addq %r8, %rsi
  movq $1, %r8
  movq %rsi, %r9
  subq %r8, %r9
  leaq ALINYEMEN(%rip), %rsi
  movq %rsi, %r8
  movq $1, %rsi
  movq %r8, %r10
  subq %rsi, %r10
  movq %r10, %rsi
  notq %rsi
  movq %r9, %r8
  andq %rsi, %r8
  movq %r8, %rdi
  movq %r14, %rsi
  movq %rdi, %r8
  cmpq %r8, %rsi
  setge %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_3
  jmp .stdmemori__alokasi_ulang_jika_merge_3
.stdmemori__alokasi_ulang_jika_then_3:
  movq %rbx, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.stdmemori__alokasi_ulang_jika_merge_3:
  movq $0, %r13
  movq %r12, %rdi
  call stdmemori__alokasi
  movq %rax, %rdi
  movq %rdi, %r13
  movq %r13, %rdi
  movq $0, %rsi
  cmpq %rsi, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_4
  jmp .stdmemori__alokasi_ulang_jika_merge_4
.stdmemori__alokasi_ulang_jika_then_4:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.stdmemori__alokasi_ulang_jika_merge_4:
  movq $0, %rdi
  movq %r14, %rsi
  movq %rsi, %rdi
  movq %rdi, %rsi
  cmpq %rsi, %r12
  setl %al
  movzbq %al, %rax
  movq %rax, %rsi
  movq %rsi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_5
  jmp .stdmemori__alokasi_ulang_jika_merge_5
.stdmemori__alokasi_ulang_jika_then_5:
  movq %r12, %rdi
  jmp .stdmemori__alokasi_ulang_jika_merge_5
.stdmemori__alokasi_ulang_jika_merge_5:
  movq %r13, %rsi
  movq %rdi, %r8
  movq %rsi, %rdi
  movq %rbx, %rsi
  movq %r8, %rdx
  call stdmemori__salin_memori
  movq %rax, %rdi
  movq %rbx, %rdi
  call stdmemori__bebaskan
  movq %rax, %rdi
  movq %r13, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.epilog_stdmemori__alokasi_ulang:
  addq $24, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__salin_memori
  .type stdmemori__salin_memori, @function
stdmemori__salin_memori:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.stdmemori__salin_memori_entry:
  movq %rdi, %rbx
  movq %rsi, %rsi
  movq %rdx, %rdi
  movq $0, %r8
  cmpq %r8, %rbx
  sete %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__salin_memori_jika_then_0
  jmp .stdmemori__salin_memori_jika_merge_0
.stdmemori__salin_memori_jika_then_0:
  movq $0, %r8
  movq %r8, %rax
  jmp .epilog_stdmemori__salin_memori
.stdmemori__salin_memori_jika_merge_0:
  movq $0, %r8
  cmpq %r8, %rsi
  sete %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__salin_memori_jika_then_1
  jmp .stdmemori__salin_memori_jika_merge_1
.stdmemori__salin_memori_jika_then_1:
  movq %rbx, %rax
  jmp .epilog_stdmemori__salin_memori
.stdmemori__salin_memori_jika_merge_1:
  movq $0, %r8
  cmpq %r8, %rdi
  setle %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__salin_memori_jika_then_2
  jmp .stdmemori__salin_memori_jika_merge_2
.stdmemori__salin_memori_jika_then_2:
  movq %rbx, %rax
  jmp .epilog_stdmemori__salin_memori
.stdmemori__salin_memori_jika_merge_2:
  movq %rbx, %rdi
  movq %rsi, %rsi
  movq %rdi, %rdx
  call __internal_hinis_memcpy
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__salin_memori
  movq %rbx, %rax
  jmp .epilog_stdmemori__salin_memori
.epilog_stdmemori__salin_memori:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__pindah_memori
  .type stdmemori__pindah_memori, @function
stdmemori__pindah_memori:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  pushq %r15
  subq $24, %rsp
.stdmemori__pindah_memori_entry:
  movq %rdi, %rbx
  movq %rsi, %rsi
  movq %rdx, %rdi
  movq $0, %r8
  cmpq %r8, %rbx
  sete %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_0
  jmp .stdmemori__pindah_memori_jika_merge_0
.stdmemori__pindah_memori_jika_then_0:
  movq $0, %r8
  movq %r8, %rax
  jmp .epilog_stdmemori__pindah_memori
.stdmemori__pindah_memori_jika_merge_0:
  movq $0, %r8
  cmpq %r8, %rsi
  sete %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_1
  jmp .stdmemori__pindah_memori_jika_merge_1
.stdmemori__pindah_memori_jika_then_1:
  movq %rbx, %rax
  jmp .epilog_stdmemori__pindah_memori
.stdmemori__pindah_memori_jika_merge_1:
  movq $0, %r8
  cmpq %r8, %rdi
  setle %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_2
  jmp .stdmemori__pindah_memori_jika_merge_2
.stdmemori__pindah_memori_jika_then_2:
  movq %rbx, %rax
  jmp .epilog_stdmemori__pindah_memori
.stdmemori__pindah_memori_jika_merge_2:
  movq $0, %r8
  movq %rbx, %r8
  movq $0, %r9
  movq %rsi, %r9
  movq %r8, %r10
  movq %r9, %r12
  cmpq %r12, %r10
  setg %al
  movzbq %al, %rax
  movq %rax, %r10
  movq %r10, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_3
  jmp .stdmemori__pindah_memori_jika_merge_3
.stdmemori__pindah_memori_jika_then_3:
  movq $0, %r10
  movq %r8, %r12
  movq %r9, %r8
  movq %r12, %r9
  subq %r8, %r9
  movq %r9, %r10
  movq %r10, %r8
  cmpq %rdi, %r8
  setl %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_4
  jmp .stdmemori__pindah_memori_jika_merge_4
.stdmemori__pindah_memori_jika_then_4:
  movq $0, %r8
  movq $1, %r9
  movq %rdi, %r10
  subq %r9, %r10
  movq %r10, %r8
  jmp .stdmemori__pindah_memori_selagi_hdr_5
.stdmemori__pindah_memori_selagi_hdr_5:
  movq %r8, %r9
  movq $0, %r10
  cmpq %r10, %r9
  setge %al
  movzbq %al, %rax
  movq %rax, %r12
  movq %r12, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_selagi_body_5
  jmp .stdmemori__pindah_memori_selagi_exit_5
.stdmemori__pindah_memori_selagi_body_5:
  movq %r8, %r13
  movq %rsi, %r14
  addq %r13, %r14
  movq %r14, %r13
  movq %r8, %r13
  movq $1, %r14
  movq %r13, %r15
  subq %r14, %r15
  movq %r15, %r8
  jmp .stdmemori__pindah_memori_selagi_hdr_5
.stdmemori__pindah_memori_selagi_exit_5:
  movq %rbx, %rax
  jmp .epilog_stdmemori__pindah_memori
.stdmemori__pindah_memori_jika_merge_4:
  jmp .stdmemori__pindah_memori_jika_merge_3
.stdmemori__pindah_memori_jika_merge_3:
  movq %rbx, %rdi
  movq %rsi, %rsi
  movq %rdi, %rdx
  call __internal_hinis_memcpy
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__pindah_memori
  movq %rbx, %rax
  jmp .epilog_stdmemori__pindah_memori
.epilog_stdmemori__pindah_memori:
  addq $24, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__isi_memori
  .type stdmemori__isi_memori, @function
stdmemori__isi_memori:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.stdmemori__isi_memori_entry:
  movq %rdi, %rbx
  movq %rsi, %rsi
  movq %rdx, %rdi
  movq $0, %r8
  cmpq %r8, %rbx
  sete %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__isi_memori_jika_then_0
  jmp .stdmemori__isi_memori_jika_merge_0
.stdmemori__isi_memori_jika_then_0:
  movq $0, %r8
  movq %r8, %rax
  jmp .epilog_stdmemori__isi_memori
.stdmemori__isi_memori_jika_merge_0:
  movq $0, %r8
  cmpq %r8, %rdi
  setle %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__isi_memori_jika_then_1
  jmp .stdmemori__isi_memori_jika_merge_1
.stdmemori__isi_memori_jika_then_1:
  movq %rbx, %rax
  jmp .epilog_stdmemori__isi_memori
.stdmemori__isi_memori_jika_merge_1:
  movq $255, %r8
  movq %rsi, %r9
  andq %r8, %r9
  movq %rbx, %rdi
  movq %r9, %rsi
  movq %rdi, %rdx
  call __internal_hinis_memset
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__isi_memori
  movq %rbx, %rax
  jmp .epilog_stdmemori__isi_memori
.epilog_stdmemori__isi_memori:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__bandingkan_memori
  .type stdmemori__bandingkan_memori, @function
stdmemori__bandingkan_memori:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  subq $16, %rsp
.stdmemori__bandingkan_memori_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq $0, %r9
  cmpq %r9, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_jika_then_0
  jmp .stdmemori__bandingkan_memori_jika_merge_0
.stdmemori__bandingkan_memori_jika_then_0:
  movq $0, %r9
  movq %r9, %r10
  subq %rdi, %r10
  movq %r10, %rax
  jmp .epilog_stdmemori__bandingkan_memori
.stdmemori__bandingkan_memori_jika_merge_0:
  movq $0, %r9
  cmpq %r9, %rsi
  sete %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_jika_then_1
  jmp .stdmemori__bandingkan_memori_jika_merge_1
.stdmemori__bandingkan_memori_jika_then_1:
  movq $0, %r9
  movq %r9, %r10
  subq %rdi, %r10
  movq %r10, %rax
  jmp .epilog_stdmemori__bandingkan_memori
.stdmemori__bandingkan_memori_jika_merge_1:
  movq $0, %r9
  cmpq %r9, %r8
  setle %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_jika_then_2
  jmp .stdmemori__bandingkan_memori_jika_merge_2
.stdmemori__bandingkan_memori_jika_then_2:
  movq $0, %r9
  movq %r9, %rax
  jmp .epilog_stdmemori__bandingkan_memori
.stdmemori__bandingkan_memori_jika_merge_2:
  movq $0, %r9
  movq $0, %r10
  movq %r10, %r9
  jmp .stdmemori__bandingkan_memori_selagi_hdr_3
.stdmemori__bandingkan_memori_selagi_hdr_3:
  movq %r9, %r10
  cmpq %r8, %r10
  setl %al
  movzbq %al, %rax
  movq %rax, %rbx
  movq %rbx, %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_selagi_body_3
  jmp .stdmemori__bandingkan_memori_selagi_exit_3
.stdmemori__bandingkan_memori_selagi_body_3:
  movq $0, %r12
  movq %r9, %r13
  movq %rdi, %r14
  addq %r13, %r14
  movq %r14, %rdi
  movq %rdi, %r12
  movq $0, %rdi
  movq %r9, %r13
  movq %rsi, %r14
  addq %r13, %r14
  movq %r14, %rsi
  movq %rsi, %rdi
  movq %r12, %rsi
  movq %rdi, %r13
  cmpq %r13, %rsi
  setne %al
  movzbq %al, %rax
  movq %rax, %rsi
  movq %rsi, %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_jika_then_4
  jmp .stdmemori__bandingkan_memori_jika_merge_4
.stdmemori__bandingkan_memori_jika_then_4:
  movq %r12, %rsi
  movq %rdi, %r12
  movq %rsi, %rdi
  subq %r12, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__bandingkan_memori
.stdmemori__bandingkan_memori_jika_merge_4:
  movq %r9, %rdi
  movq $1, %rsi
  movq %rdi, %r12
  addq %rsi, %r12
  movq %r12, %r9
  jmp .stdmemori__bandingkan_memori_selagi_hdr_3
.stdmemori__bandingkan_memori_selagi_exit_3:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__bandingkan_memori
.epilog_stdmemori__bandingkan_memori:
  addq $16, %rsp
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__profil_alokasi
  .type stdmemori__profil_alokasi, @function
stdmemori__profil_alokasi:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__profil_alokasi_entry:
  leaq hitung_alokasi(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__profil_alokasi
.epilog_stdmemori__profil_alokasi:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__profil_scan
  .type stdmemori__profil_scan, @function
stdmemori__profil_scan:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__profil_scan_entry:
  leaq hitung_scan(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__profil_scan
.epilog_stdmemori__profil_scan:
  addq $16, %rsp
  popq %rbp
  ret

  .weak stdmemori__profil_mmap
  .type stdmemori__profil_mmap, @function
stdmemori__profil_mmap:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.stdmemori__profil_mmap_entry:
  leaq hitung_mmap(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__profil_mmap
.epilog_stdmemori__profil_mmap:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____openat
  .type osport____openat, @function
osport____openat:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____openat_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  call sis____openat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____openat
.epilog_osport____openat:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____close
  .type osport____close, @function
osport____close:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____close_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call sis____close
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____close
.epilog_osport____close:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____read
  .type osport____read, @function
osport____read:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____read_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____read
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____read
.epilog_osport____read:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____write
  .type osport____write, @function
osport____write:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____write_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____write
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____write
.epilog_osport____write:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____mkdirat
  .type osport____mkdirat, @function
osport____mkdirat:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____mkdirat_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____mkdirat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____mkdirat
.epilog_osport____mkdirat:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____unlinkat
  .type osport____unlinkat, @function
osport____unlinkat:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____unlinkat_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____unlinkat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____unlinkat
.epilog_osport____unlinkat:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____renameat
  .type osport____renameat, @function
osport____renameat:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____renameat_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  call sis____renameat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____renameat
.epilog_osport____renameat:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____lseek
  .type osport____lseek, @function
osport____lseek:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____lseek_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____lseek
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____lseek
.epilog_osport____lseek:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____fcntl
  .type osport____fcntl, @function
osport____fcntl:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____fcntl_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____fcntl
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____fcntl
.epilog_osport____fcntl:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____mmap
  .type osport____mmap, @function
osport____mmap:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.osport____mmap_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %r8, %r10
  movq %r9, %rbx
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  movq %r10, %r8
  movq %rbx, %r9
  call sis____mmap
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____mmap
.epilog_osport____mmap:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak osport____munmap
  .type osport____munmap, @function
osport____munmap:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____munmap_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call sis____munmap
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____munmap
.epilog_osport____munmap:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____epochtime
  .type osport____epochtime, @function
osport____epochtime:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____epochtime_entry:
  call sis____epochtime
  movq %rdi, %rax
  jmp .epilog_osport____epochtime
.epilog_osport____epochtime:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____clock_gettime
  .type osport____clock_gettime, @function
osport____clock_gettime:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____clock_gettime_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call sis____clock_gettime
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____clock_gettime
.epilog_osport____clock_gettime:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____tidurdetik
  .type osport____tidurdetik, @function
osport____tidurdetik:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____tidurdetik_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call sis____tidurdetik
  movq %rax, %rdi
.epilog_osport____tidurdetik:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____tidurmilidetik
  .type osport____tidurmilidetik, @function
osport____tidurmilidetik:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____tidurmilidetik_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call sis____tidurmilidetik
  movq %rax, %rdi
.epilog_osport____tidurmilidetik:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____exit
  .type osport____exit, @function
osport____exit:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____exit_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call sis____exit
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____exit
.epilog_osport____exit:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____getrandom
  .type osport____getrandom, @function
osport____getrandom:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____getrandom_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____getrandom
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____getrandom
.epilog_osport____getrandom:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____readlinkat
  .type osport____readlinkat, @function
osport____readlinkat:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____readlinkat_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  call sis____readlinkat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____readlinkat
.epilog_osport____readlinkat:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____prangkaian
  .type osport____prangkaian, @function
osport____prangkaian:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____prangkaian_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call sis____prangkaian
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____prangkaian
.epilog_osport____prangkaian:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____cetak
  .type osport____cetak, @function
osport____cetak:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____cetak_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call sis____cetak
  movq %rax, %rdi
.epilog_osport____cetak:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____cetakmasalah
  .type osport____cetakmasalah, @function
osport____cetakmasalah:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____cetakmasalah_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call sis____cetakmasalah
  movq %rax, %rdi
.epilog_osport____cetakmasalah:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____socket
  .type osport____socket, @function
osport____socket:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____socket_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____socket
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____socket
.epilog_osport____socket:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____bind
  .type osport____bind, @function
osport____bind:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____bind_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____bind
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____bind
.epilog_osport____bind:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____listen
  .type osport____listen, @function
osport____listen:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____listen_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call sis____listen
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____listen
.epilog_osport____listen:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____accept
  .type osport____accept, @function
osport____accept:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____accept_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call sis____accept
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____accept
.epilog_osport____accept:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____shutdown
  .type osport____shutdown, @function
osport____shutdown:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____shutdown_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call sis____shutdown
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____shutdown
.epilog_osport____shutdown:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____setsockopt
  .type osport____setsockopt, @function
osport____setsockopt:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____setsockopt_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %r8, %r10
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  movq %r10, %r8
  call sis____setsockopt
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____setsockopt
.epilog_osport____setsockopt:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____sendto
  .type osport____sendto, @function
osport____sendto:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.osport____sendto_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %r8, %r10
  movq %r9, %rbx
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  movq %r10, %r8
  movq %rbx, %r9
  call sis____sendto
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____sendto
.epilog_osport____sendto:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak osport____recvfrom
  .type osport____recvfrom, @function
osport____recvfrom:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.osport____recvfrom_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %r8, %r10
  movq %r9, %rbx
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  movq %r10, %r8
  movq %rbx, %r9
  call sis____recvfrom
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____recvfrom
.epilog_osport____recvfrom:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak osport____epollcreate1
  .type osport____epollcreate1, @function
osport____epollcreate1:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____epollcreate1_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call sis____epollcreate1
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____epollcreate1
.epilog_osport____epollcreate1:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____epollctl
  .type osport____epollctl, @function
osport____epollctl:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____epollctl_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  call sis____epollctl
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____epollctl
.epilog_osport____epollctl:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport____epollpwait
  .type osport____epollpwait, @function
osport____epollpwait:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.osport____epollpwait_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rcx, %r9
  movq %r8, %r10
  movq %r9, %rbx
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  movq %r9, %rcx
  movq %r10, %r8
  movq %rbx, %r9
  call sis____epollpwait
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____epollpwait
.epilog_osport____epollpwait:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak osport__keluar
  .type osport__keluar, @function
osport__keluar:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport__keluar_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call osport____exit
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__keluar
.epilog_osport__keluar:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport__tulis
  .type osport__tulis, @function
osport__tulis:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport__tulis_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call osport____write
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__tulis
.epilog_osport__tulis:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport__baca
  .type osport__baca, @function
osport__baca:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport__baca_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %r8, %rdx
  call osport____read
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__baca
.epilog_osport__baca:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport__berkas_buka
  .type osport__berkas_buka, @function
osport__berkas_buka:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport__berkas_buka_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r8
  leaq __AT_FDCWD(%rip), %r9
  movq %r9, %r10
  movq %r10, %rdi
  movq %rdi, %rsi
  movq %rsi, %rdx
  movq %r8, %rcx
  call osport____openat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__berkas_buka
.epilog_osport__berkas_buka:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport__berkas_tutup
  .type osport__berkas_tutup, @function
osport__berkas_tutup:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport__berkas_tutup_entry:
  movq %rdi, %rdi
  movq %rdi, %rdi
  call osport____close
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__berkas_tutup
.epilog_osport__berkas_tutup:
  addq $16, %rsp
  popq %rbp
  ret

  .weak osport__mem_petakan
  .type osport__mem_petakan, @function
osport__mem_petakan:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport__mem_petakan_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq $0, %r8
  movq $34, %r9
  movq $0, %r10
  movq $1, %rbx
  movq %r10, %r12
  subq %rbx, %r12
  movq $0, %r10
  movq %r8, %rdi
  movq %rdi, %rsi
  movq %rsi, %rdx
  movq %r9, %rcx
  movq %r12, %r8
  movq %r10, %r9
  call osport____mmap
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__mem_petakan
.epilog_osport__mem_petakan:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport__mem_lepas
  .type osport__mem_lepas, @function
osport__mem_lepas:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport__mem_lepas_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  call osport____munmap
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__mem_lepas
.epilog_osport__mem_lepas:
  addq $16, %rsp
  popq %rbp
  ret

  .weak sis_windows__utf8_ke_lebar
  .type sis_windows__utf8_ke_lebar, @function
sis_windows__utf8_ke_lebar:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.sis_windows__utf8_ke_lebar_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %rdi
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_sis_windows__utf8_ke_lebar
.epilog_sis_windows__utf8_ke_lebar:
  addq $16, %rsp
  popq %rbp
  ret

  .weak sis_windows__flag_ke_akses
  .type sis_windows__flag_ke_akses, @function
sis_windows__flag_ke_akses:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.sis_windows__flag_ke_akses_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %rsi
  movq $0, %rsi
  leaq GENERIC_READ(%rip), %r8
  movq %r8, %r9
  movq %r9, %rsi
  leaq WIN_O_RDWR(%rip), %r8
  movq %r8, %r9
  movq %rdi, %r8
  andq %r9, %r8
  movq $0, %r9
  cmpq %r9, %r8
  setne %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .sis_windows__flag_ke_akses_jika_then_0
  jmp .sis_windows__flag_ke_akses_jika_else_0
.sis_windows__flag_ke_akses_jika_then_0:
  leaq GENERIC_READ(%rip), %r8
  movq %r8, %r9
  leaq GENERIC_WRITE(%rip), %r8
  movq %r8, %r10
  movq %r9, %r8
  orq %r10, %r8
  movq %r8, %rsi
  jmp .sis_windows__flag_ke_akses_jika_merge_0
.sis_windows__flag_ke_akses_jika_else_0:
  leaq WIN_O_WRONLY(%rip), %r8
  movq %r8, %r9
  movq %rdi, %r8
  andq %r9, %r8
  movq $0, %r9
  cmpq %r9, %r8
  setne %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .sis_windows__flag_ke_akses_jika_then_1
  jmp .sis_windows__flag_ke_akses_jika_merge_1
.sis_windows__flag_ke_akses_jika_then_1:
  leaq GENERIC_WRITE(%rip), %r8
  movq %r8, %r9
  movq %r9, %rsi
  jmp .sis_windows__flag_ke_akses_jika_merge_1
.sis_windows__flag_ke_akses_jika_merge_1:
  jmp .sis_windows__flag_ke_akses_jika_merge_0
.sis_windows__flag_ke_akses_jika_merge_0:
  movq $0, %r8
  leaq OPEN_EXISTING(%rip), %r9
  movq %r9, %r10
  movq %r10, %r8
  leaq WIN_O_CREAT(%rip), %r9
  movq %r9, %r10
  movq %rdi, %r9
  andq %r10, %r9
  movq $0, %r10
  cmpq %r10, %r9
  setne %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .sis_windows__flag_ke_akses_jika_then_2
  jmp .sis_windows__flag_ke_akses_jika_else_2
.sis_windows__flag_ke_akses_jika_then_2:
  leaq WIN_O_EXCL(%rip), %r9
  movq %r9, %r10
  movq %rdi, %r9
  andq %r10, %r9
  movq $0, %r10
  cmpq %r10, %r9
  setne %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .sis_windows__flag_ke_akses_jika_then_3
  jmp .sis_windows__flag_ke_akses_jika_else_3
.sis_windows__flag_ke_akses_jika_then_3:
  leaq CREATE_NEW(%rip), %r9
  movq %r9, %r10
  movq %r10, %r8
  jmp .sis_windows__flag_ke_akses_jika_merge_3
.sis_windows__flag_ke_akses_jika_else_3:
  leaq WIN_O_TRUNC(%rip), %r9
  movq %r9, %r10
  movq %rdi, %r9
  andq %r10, %r9
  movq $0, %r10
  cmpq %r10, %r9
  setne %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .sis_windows__flag_ke_akses_jika_then_4
  jmp .sis_windows__flag_ke_akses_jika_else_4
.sis_windows__flag_ke_akses_jika_then_4:
  leaq CREATE_ALWAYS(%rip), %r9
  movq %r9, %r10
  movq %r10, %r8
  jmp .sis_windows__flag_ke_akses_jika_merge_4
.sis_windows__flag_ke_akses_jika_else_4:
  leaq OPEN_ALWAYS(%rip), %r9
  movq %r9, %r10
  movq %r10, %r8
  jmp .sis_windows__flag_ke_akses_jika_merge_4
.sis_windows__flag_ke_akses_jika_merge_4:
  jmp .sis_windows__flag_ke_akses_jika_merge_3
.sis_windows__flag_ke_akses_jika_merge_3:
  jmp .sis_windows__flag_ke_akses_jika_merge_2
.sis_windows__flag_ke_akses_jika_else_2:
  leaq WIN_O_TRUNC(%rip), %r9
  movq %r9, %r10
  movq %rdi, %r9
  andq %r10, %r9
  movq $0, %rdi
  cmpq %rdi, %r9
  setne %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .sis_windows__flag_ke_akses_jika_then_5
  jmp .sis_windows__flag_ke_akses_jika_merge_5
.sis_windows__flag_ke_akses_jika_then_5:
  leaq TRUNCATE_EXISTING(%rip), %rdi
  movq %rdi, %r9
  movq %r9, %r8
  leaq GENERIC_WRITE(%rip), %rdi
  movq %rdi, %r9
  movq %r9, %rsi
  jmp .sis_windows__flag_ke_akses_jika_merge_5
.sis_windows__flag_ke_akses_jika_merge_5:
  jmp .sis_windows__flag_ke_akses_jika_merge_2
.sis_windows__flag_ke_akses_jika_merge_2:
  movq %rsi, %rdi
  movq %r8, %rdi
.epilog_sis_windows__flag_ke_akses:
  addq $16, %rsp
  popq %rbp
  ret

  .weak sis_windows__buka_berkas_utf8
  .type sis_windows__buka_berkas_utf8, @function
sis_windows__buka_berkas_utf8:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.sis_windows__buka_berkas_utf8_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  leaq INVALID_HANDLE(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_sis_windows__buka_berkas_utf8
.epilog_sis_windows__buka_berkas_utf8:
  addq $16, %rsp
  popq %rbp
  ret

  .weak sis_windows__tulis_handle
  .type sis_windows__tulis_handle, @function
sis_windows__tulis_handle:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.sis_windows__tulis_handle_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %rdi
  movq $0, %rdi
  movq $1, %rsi
  movq %rdi, %r8
  subq %rsi, %r8
  movq %r8, %rax
  jmp .epilog_sis_windows__tulis_handle
.epilog_sis_windows__tulis_handle:
  addq $16, %rsp
  popq %rbp
  ret

  .weak sis_windows__baca_handle
  .type sis_windows__baca_handle, @function
sis_windows__baca_handle:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.sis_windows__baca_handle_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %rdi
  movq $0, %rdi
  movq $1, %rsi
  movq %rdi, %r8
  subq %rsi, %r8
  movq %r8, %rax
  jmp .epilog_sis_windows__baca_handle
.epilog_sis_windows__baca_handle:
  addq $16, %rsp
  popq %rbp
  ret

  .weak sis_windows__handle_stdio
  .type sis_windows__handle_stdio, @function
sis_windows__handle_stdio:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.sis_windows__handle_stdio_entry:
  movq %rdi, %rdi
  leaq INVALID_HANDLE(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_sis_windows__handle_stdio
.epilog_sis_windows__handle_stdio:
  addq $16, %rsp
  popq %rbp
  ret


  .bss
  .comm g_val, 8, 8
  .comm kunci_memori, 8, 8
  .comm META_SZ, 8, 8
  .comm MAKS_UKURAN_ALOKASI, 8, 8
  .comm hitung_alokasi, 8, 8
  .comm ALINYEMEN, 8, 8
  .comm pos_scan, 8, 8
  .comm kepala_memori, 8, 8
  .comm BATAS_SCAN, 8, 8
  .comm hitung_scan, 8, 8
  .comm UKURAN_HALAMAN, 8, 8
  .comm hitung_mmap, 8, 8
  .comm ekor_memori, 8, 8
  .comm __AT_FDCWD, 8, 8
  .comm GENERIC_READ, 8, 8
  .comm WIN_O_RDWR, 8, 8
  .comm GENERIC_WRITE, 8, 8
  .comm WIN_O_WRONLY, 8, 8
  .comm OPEN_EXISTING, 8, 8
  .comm WIN_O_CREAT, 8, 8
  .comm WIN_O_EXCL, 8, 8
  .comm CREATE_NEW, 8, 8
  .comm WIN_O_TRUNC, 8, 8
  .comm CREATE_ALWAYS, 8, 8
  .comm OPEN_ALWAYS, 8, 8
  .comm TRUNCATE_EXISTING, 8, 8
  .comm INVALID_HANDLE, 8, 8

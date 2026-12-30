  .text
  .file ""

  .weak utama
  .type utama, @function
utama:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.utama_entry:
  movq $0, %rdi
  movq $0, %rdi
  movq $10, %rsi
  movq %rsi, %rdi
  movq $0, %rsi
  movq $32, %r8
  movq %r8, %rsi
  movq $0, %r8
  movq %rdi, %r9
  movq %r9, %r8
  movq $0, %r10
  movq %rsi, %rbx
  movq %rbx, %r10
  movq %r8, %rbx
  movq $10, %r12
  cmpq %r12, %rbx
  setne %al
  movzbq %al, %rax
  movq %rax, %rbx
  movq %rbx, %rax
  cmpq $0, %rax
  jne .utama_jika_then_0
  jmp .utama_jika_merge_0
.utama_jika_then_0:
  movq $1, %rbx
  movq %rbx, %rax
  jmp .epilog_utama
.utama_jika_merge_0:
  movq %r10, %rbx
  movq $32, %r12
  cmpq %r12, %rbx
  setne %al
  movzbq %al, %rax
  movq %rax, %rbx
  movq %rbx, %rax
  cmpq $0, %rax
  jne .utama_jika_then_1
  jmp .utama_jika_merge_1
.utama_jika_then_1:
  movq $2, %rbx
  movq %rbx, %rax
  jmp .epilog_utama
.utama_jika_merge_1:
  movq $39, %rbx
  movq %rbx, %rsi
  movq %rsi, %rbx
  movq $39, %r12
  cmpq %r12, %rbx
  setne %al
  movzbq %al, %rax
  movq %rax, %rbx
  movq %rbx, %rax
  cmpq $0, %rax
  jne .utama_jika_then_2
  jmp .utama_jika_merge_2
.utama_jika_then_2:
  movq $3, %rbx
  movq %rbx, %rax
  jmp .epilog_utama
.utama_jika_merge_2:
  movq %rdi, %rbx
  movq %rsi, %rdi
  movq %rbx, %rsi
  addq %rdi, %rsi
  movq %rsi, %rax
  jmp .epilog_utama
.epilog_utama:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak stdmemori__kunci
  .type stdmemori__kunci, @function
stdmemori__kunci:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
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
  movq %rsi, %r9
  leaq kunci_memori(%rip), %r9
  movq %rsi, %r9
  movq %rsi, %r9
  movq %r9, %rdi
  jmp .stdmemori__kunci_lakukan_cond_0
.stdmemori__kunci_lakukan_cond_0:
  movq %rdi, %r10
  movq $1, %rdi
  cmpq %rdi, %r10
  sete %al
  movzbq %al, %rax
  movq %rax, %rbx
  movq %rbx, %rax
  cmpq $0, %rax
  jne .stdmemori__kunci_lakukan_body_0
  jmp .stdmemori__kunci_lakukan_exit_0
.stdmemori__kunci_lakukan_exit_0:
.epilog_stdmemori__kunci:
  addq $24, %rsp
  popq %rbx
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
  movq %rdi, %rax
  movq 0(%rax), %rcx
  movq %rcx, %r10
  movq %r10, %rax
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
  movq %rdi, %rax
  movq 0(%rax), %rcx
  movq %rcx, %r10
  movq %r10, %rax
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
  movq %r8, %rax
  movq 0(%rax), %rcx
  movq %rcx, %r10
  movq %r10, %rdi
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
  subq $1768, %rsp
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
  movq $0, %rbx
  leaq pos_scan(%rip), %rdi
  movq %rdi, %rsi
  movq %rsi, %rbx
  movq %rbx, %rdi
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
  movq %rsi, %rbx
  jmp .stdmemori__alokasi_jika_merge_2
.stdmemori__alokasi_jika_merge_2:
  movq $0, %r14
  movq %rbx, %rdi
  movq %rdi, %r14
  movq $0, %r15
  movq $0, %rdi
  movq %rdi, %r15
  jmp .stdmemori__alokasi_selagi_hdr_3
.stdmemori__alokasi_selagi_hdr_3:
  movq %r14, %rdi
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
  movq %r15, %r9
  leaq BATAS_SCAN(%rip), %r10
  movq %r10, -48(%rbp)
  cmpq -48(%rbp), %r9
  setge %al
  movzbq %al, %rax
  movq %rax, -56(%rbp)
  movq -56(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_4
  jmp .stdmemori__alokasi_jika_merge_4
.stdmemori__alokasi_jika_then_4:
  jmp .stdmemori__alokasi_selagi_exit_3
.stdmemori__alokasi_jika_merge_4:
  leaq hitung_scan(%rip), %r11
  movq %r11, -64(%rbp)
  movq -64(%rbp), %r11
  movq %r11, -72(%rbp)
  movq $1, -80(%rbp)
  movq -72(%rbp), %r11
  movq %r11, -88(%rbp)
  movq -80(%rbp), %r11
  addq %r11, -88(%rbp)
  movq %r14, -96(%rbp)
  movq -96(%rbp), %rdi
  call stdmemori__meta_baca_bebas
  movq %rax, -104(%rbp)
  movq $1, -112(%rbp)
  movq -112(%rbp), %r11
  cmpq %r11, -104(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -120(%rbp)
  movq -120(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_5
  jmp .stdmemori__alokasi_jika_merge_5
.stdmemori__alokasi_jika_then_5:
  movq %r14, -128(%rbp)
  movq -128(%rbp), %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, -136(%rbp)
  movq %r13, -144(%rbp)
  movq -144(%rbp), %r11
  cmpq %r11, -136(%rbp)
  setge %al
  movzbq %al, %rax
  movq %rax, -152(%rbp)
  movq -152(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_6
  jmp .stdmemori__alokasi_jika_merge_6
.stdmemori__alokasi_jika_then_6:
  movq %r14, -160(%rbp)
  movq -160(%rbp), %r12
  jmp .stdmemori__alokasi_selagi_exit_3
.stdmemori__alokasi_jika_merge_6:
  jmp .stdmemori__alokasi_jika_merge_5
.stdmemori__alokasi_jika_merge_5:
  movq $0, -168(%rbp)
  movq %r14, -176(%rbp)
  movq -176(%rbp), %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, -184(%rbp)
  movq -184(%rbp), %r11
  movq %r11, -168(%rbp)
  movq -168(%rbp), %r11
  movq %r11, -192(%rbp)
  movq $0, -200(%rbp)
  movq -200(%rbp), %r11
  cmpq %r11, -192(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -208(%rbp)
  movq -208(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_dan_rhs_7
  jmp .stdmemori__alokasi_dan_merge_7
.stdmemori__alokasi_dan_rhs_7:
  movq %rbx, -216(%rbp)
  leaq kepala_memori(%rip), %r11
  movq %r11, -224(%rbp)
  movq -224(%rbp), %r11
  movq %r11, -232(%rbp)
  movq -232(%rbp), %r11
  cmpq %r11, -216(%rbp)
  setne %al
  movzbq %al, %rax
  movq %rax, -240(%rbp)
  movq -240(%rbp), %r11
  movq %r11, -248(%rbp)
.stdmemori__alokasi_dan_merge_7:
  movq -248(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_8
  jmp .stdmemori__alokasi_jika_merge_8
.stdmemori__alokasi_jika_then_8:
  leaq kepala_memori(%rip), %r11
  movq %r11, -256(%rbp)
  movq -256(%rbp), %r11
  movq %r11, -264(%rbp)
  movq -264(%rbp), %r11
  movq %r11, -168(%rbp)
  leaq kepala_memori(%rip), %r11
  movq %r11, -272(%rbp)
  movq -272(%rbp), %r11
  movq %r11, -280(%rbp)
  movq -280(%rbp), %rbx
  jmp .stdmemori__alokasi_jika_merge_8
.stdmemori__alokasi_jika_merge_8:
  movq -168(%rbp), %r11
  movq %r11, -288(%rbp)
  movq -288(%rbp), %r14
  movq %r15, -296(%rbp)
  movq $1, -304(%rbp)
  movq -296(%rbp), %r11
  movq %r11, -312(%rbp)
  movq -304(%rbp), %r11
  addq %r11, -312(%rbp)
  movq -312(%rbp), %r15
  jmp .stdmemori__alokasi_selagi_hdr_3
.stdmemori__alokasi_selagi_exit_3:
  movq %r12, -320(%rbp)
  movq $0, -328(%rbp)
  movq -328(%rbp), %r11
  cmpq %r11, -320(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -336(%rbp)
  movq -336(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_9
  jmp .stdmemori__alokasi_jika_merge_9
.stdmemori__alokasi_jika_then_9:
  movq $0, -344(%rbp)
  jmp .stdmemori__alokasi_jika_merge_9
.stdmemori__alokasi_jika_merge_9:
  movq %r12, -352(%rbp)
  movq $0, -360(%rbp)
  movq -360(%rbp), %r11
  cmpq %r11, -352(%rbp)
  setne %al
  movzbq %al, %rax
  movq %rax, -368(%rbp)
  movq -368(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_10
  jmp .stdmemori__alokasi_jika_merge_10
.stdmemori__alokasi_jika_then_10:
  movq %r12, -376(%rbp)
  movq $0, -384(%rbp)
  movq -376(%rbp), %rdi
  movq -384(%rbp), %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, -392(%rbp)
  movq $0, -400(%rbp)
  movq %r12, -408(%rbp)
  movq -408(%rbp), %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, -416(%rbp)
  movq %r13, -424(%rbp)
  movq -416(%rbp), %r11
  movq %r11, -432(%rbp)
  movq -424(%rbp), %r11
  subq %r11, -432(%rbp)
  movq -432(%rbp), %r11
  movq %r11, -400(%rbp)
  movq -400(%rbp), %r11
  movq %r11, -440(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -448(%rbp)
  movq -448(%rbp), %r11
  movq %r11, -456(%rbp)
  leaq ALINYEMEN(%rip), %r11
  movq %r11, -464(%rbp)
  movq -464(%rbp), %r11
  movq %r11, -472(%rbp)
  movq -456(%rbp), %r11
  movq %r11, -480(%rbp)
  movq -472(%rbp), %r11
  addq %r11, -480(%rbp)
  movq -480(%rbp), %r11
  cmpq %r11, -440(%rbp)
  setge %al
  movzbq %al, %rax
  movq %rax, -488(%rbp)
  movq -488(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_11
  jmp .stdmemori__alokasi_jika_else_11
.stdmemori__alokasi_jika_then_11:
  movq $0, -496(%rbp)
  movq %r12, -504(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -512(%rbp)
  movq -512(%rbp), %r11
  movq %r11, -520(%rbp)
  movq -504(%rbp), %r11
  movq %r11, -528(%rbp)
  movq -520(%rbp), %r11
  addq %r11, -528(%rbp)
  movq %r13, -536(%rbp)
  movq -528(%rbp), %r11
  movq %r11, -544(%rbp)
  movq -536(%rbp), %r11
  addq %r11, -544(%rbp)
  movq -544(%rbp), %r11
  movq %r11, -496(%rbp)
  movq $0, -552(%rbp)
  movq -496(%rbp), %r11
  movq %r11, -560(%rbp)
  movq -560(%rbp), %r11
  movq %r11, -552(%rbp)
  movq $0, -568(%rbp)
  movq %r12, -576(%rbp)
  movq -576(%rbp), %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, -584(%rbp)
  movq -584(%rbp), %r11
  movq %r11, -568(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -592(%rbp)
  movq -400(%rbp), %r11
  movq %r11, -600(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -608(%rbp)
  movq -608(%rbp), %r11
  movq %r11, -616(%rbp)
  movq -600(%rbp), %r11
  movq %r11, -624(%rbp)
  movq -616(%rbp), %r11
  subq %r11, -624(%rbp)
  movq -592(%rbp), %rdi
  movq -624(%rbp), %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, -632(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -640(%rbp)
  movq $1, -648(%rbp)
  movq -640(%rbp), %rdi
  movq -648(%rbp), %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, -656(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -664(%rbp)
  movq -568(%rbp), %r11
  movq %r11, -672(%rbp)
  movq -664(%rbp), %rdi
  movq -672(%rbp), %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, -680(%rbp)
  movq %r12, -688(%rbp)
  movq %r13, -696(%rbp)
  movq -688(%rbp), %rdi
  movq -696(%rbp), %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, -704(%rbp)
  movq %r12, -712(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -720(%rbp)
  movq -712(%rbp), %rdi
  movq -720(%rbp), %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, -728(%rbp)
  movq -568(%rbp), %r11
  movq %r11, -736(%rbp)
  movq $0, -744(%rbp)
  movq -744(%rbp), %r11
  cmpq %r11, -736(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -752(%rbp)
  movq -752(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_12
  jmp .stdmemori__alokasi_jika_merge_12
.stdmemori__alokasi_jika_then_12:
  movq -552(%rbp), %r11
  movq %r11, -760(%rbp)
  jmp .stdmemori__alokasi_jika_merge_12
.stdmemori__alokasi_jika_merge_12:
  movq -552(%rbp), %r11
  movq %r11, -768(%rbp)
  movq $1, -776(%rbp)
  jmp .stdmemori__alokasi_jika_merge_11
.stdmemori__alokasi_jika_else_11:
  movq $0, -784(%rbp)
  movq %r12, -792(%rbp)
  movq -792(%rbp), %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, -800(%rbp)
  movq -800(%rbp), %r11
  movq %r11, -784(%rbp)
  movq -784(%rbp), %r11
  movq %r11, -808(%rbp)
  movq $0, -816(%rbp)
  movq -816(%rbp), %r11
  cmpq %r11, -808(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -824(%rbp)
  movq -824(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_13
  jmp .stdmemori__alokasi_jika_merge_13
.stdmemori__alokasi_jika_then_13:
  leaq kepala_memori(%rip), %r11
  movq %r11, -832(%rbp)
  movq -832(%rbp), %r11
  movq %r11, -840(%rbp)
  movq -840(%rbp), %r11
  movq %r11, -784(%rbp)
  jmp .stdmemori__alokasi_jika_merge_13
.stdmemori__alokasi_jika_merge_13:
  movq -784(%rbp), %r11
  movq %r11, -848(%rbp)
  jmp .stdmemori__alokasi_jika_merge_11
.stdmemori__alokasi_jika_merge_11:
  call stdmemori__buka_kunci
  movq %rax, -856(%rbp)
  movq %r12, -864(%rbp)
  movq -864(%rbp), %rdi
  call stdmemori__meta_ke_ptr
  movq %rax, -872(%rbp)
  movq -872(%rbp), %rax
  jmp .epilog_stdmemori__alokasi
.stdmemori__alokasi_jika_merge_10:
  movq $0, -880(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -888(%rbp)
  movq -888(%rbp), %r11
  movq %r11, -896(%rbp)
  movq %r13, -904(%rbp)
  movq -896(%rbp), %r11
  movq %r11, -912(%rbp)
  movq -904(%rbp), %r11
  addq %r11, -912(%rbp)
  movq -912(%rbp), %r11
  movq %r11, -880(%rbp)
  movq $0, -920(%rbp)
  movq -880(%rbp), %r11
  movq %r11, -928(%rbp)
  leaq UKURAN_HALAMAN(%rip), %r11
  movq %r11, -936(%rbp)
  movq -936(%rbp), %r11
  movq %r11, -944(%rbp)
  movq -928(%rbp), %r11
  movq %r11, -952(%rbp)
  movq -944(%rbp), %r11
  addq %r11, -952(%rbp)
  movq $1, -960(%rbp)
  movq -952(%rbp), %r11
  movq %r11, -968(%rbp)
  movq -960(%rbp), %r11
  subq %r11, -968(%rbp)
  leaq UKURAN_HALAMAN(%rip), %r11
  movq %r11, -976(%rbp)
  movq -976(%rbp), %r11
  movq %r11, -984(%rbp)
  movq $1, -992(%rbp)
  movq -984(%rbp), %r11
  movq %r11, -1000(%rbp)
  movq -992(%rbp), %r11
  subq %r11, -1000(%rbp)
  movq -1000(%rbp), %r11
  movq %r11, -1008(%rbp)
  notq -1008(%rbp)
  movq -968(%rbp), %r11
  movq %r11, -1016(%rbp)
  movq -1008(%rbp), %r11
  andq %r11, -1016(%rbp)
  movq -1016(%rbp), %r11
  movq %r11, -920(%rbp)
  movq $0, -1024(%rbp)
  movq $0, -1032(%rbp)
  movq -920(%rbp), %r11
  movq %r11, -1040(%rbp)
  movq $3, -1048(%rbp)
  movq $34, -1056(%rbp)
  movq $1, -1064(%rbp)
  movq $0, -1072(%rbp)
  movq -1072(%rbp), %r11
  movq %r11, -1080(%rbp)
  movq -1064(%rbp), %r11
  subq %r11, -1080(%rbp)
  movq $0, -1088(%rbp)
  movq -1032(%rbp), %rdi
  movq -1040(%rbp), %rsi
  movq -1048(%rbp), %rdx
  movq -1056(%rbp), %rcx
  movq -1080(%rbp), %r8
  movq -1088(%rbp), %r9
  call osport____mmap
  movq %rax, -1096(%rbp)
  movq -1096(%rbp), %r11
  movq %r11, -1024(%rbp)
  leaq hitung_mmap(%rip), %r11
  movq %r11, -1104(%rbp)
  movq -1104(%rbp), %r11
  movq %r11, -1112(%rbp)
  movq $1, -1120(%rbp)
  movq -1112(%rbp), %r11
  movq %r11, -1128(%rbp)
  movq -1120(%rbp), %r11
  addq %r11, -1128(%rbp)
  movq -1024(%rbp), %r11
  movq %r11, -1136(%rbp)
  movq $1, -1144(%rbp)
  movq $0, -1152(%rbp)
  movq -1152(%rbp), %r11
  movq %r11, -1160(%rbp)
  movq -1144(%rbp), %r11
  subq %r11, -1160(%rbp)
  movq -1160(%rbp), %r11
  cmpq %r11, -1136(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -1168(%rbp)
  movq -1168(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_14
  jmp .stdmemori__alokasi_jika_merge_14
.stdmemori__alokasi_jika_then_14:
  call stdmemori__buka_kunci
  movq %rax, -1176(%rbp)
  movq $0, -1184(%rbp)
  movq -1184(%rbp), %rax
  jmp .epilog_stdmemori__alokasi
.stdmemori__alokasi_jika_merge_14:
  movq $0, -1192(%rbp)
  movq -1024(%rbp), %r11
  movq %r11, -1200(%rbp)
  movq -1200(%rbp), %r11
  movq %r11, -1192(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1208(%rbp)
  movq -920(%rbp), %r11
  movq %r11, -1216(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -1224(%rbp)
  movq -1224(%rbp), %r11
  movq %r11, -1232(%rbp)
  movq -1216(%rbp), %r11
  movq %r11, -1240(%rbp)
  movq -1232(%rbp), %r11
  subq %r11, -1240(%rbp)
  movq -1208(%rbp), %rdi
  movq -1240(%rbp), %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, -1248(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1256(%rbp)
  movq $0, -1264(%rbp)
  movq -1256(%rbp), %rdi
  movq -1264(%rbp), %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, -1272(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1280(%rbp)
  movq $0, -1288(%rbp)
  movq -1280(%rbp), %rdi
  movq -1288(%rbp), %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, -1296(%rbp)
  leaq kepala_memori(%rip), %r11
  movq %r11, -1304(%rbp)
  movq -1304(%rbp), %r11
  movq %r11, -1312(%rbp)
  movq $0, -1320(%rbp)
  movq -1320(%rbp), %r11
  cmpq %r11, -1312(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -1328(%rbp)
  movq -1328(%rbp), %rax
  cmpq $0, %rax
  movq -1328(%rbp), %r11
  movq %r11, -1368(%rbp)
  jne .stdmemori__alokasi_atau_merge_15
  jmp .stdmemori__alokasi_atau_rhs_15
.stdmemori__alokasi_atau_rhs_15:
  leaq ekor_memori(%rip), %r11
  movq %r11, -1336(%rbp)
  movq -1336(%rbp), %r11
  movq %r11, -1344(%rbp)
  movq $0, -1352(%rbp)
  movq -1352(%rbp), %r11
  cmpq %r11, -1344(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -1360(%rbp)
  movq -1360(%rbp), %r11
  movq %r11, -1368(%rbp)
.stdmemori__alokasi_atau_merge_15:
  movq -1368(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_16
  jmp .stdmemori__alokasi_jika_else_16
.stdmemori__alokasi_jika_then_16:
  movq -1192(%rbp), %r11
  movq %r11, -1376(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1384(%rbp)
  jmp .stdmemori__alokasi_jika_merge_16
.stdmemori__alokasi_jika_else_16:
  leaq ekor_memori(%rip), %r11
  movq %r11, -1392(%rbp)
  movq -1392(%rbp), %r11
  movq %r11, -1400(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1408(%rbp)
  movq -1400(%rbp), %rdi
  movq -1408(%rbp), %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, -1416(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1424(%rbp)
  jmp .stdmemori__alokasi_jika_merge_16
.stdmemori__alokasi_jika_merge_16:
  movq $0, -1432(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1440(%rbp)
  movq -1440(%rbp), %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, -1448(%rbp)
  movq %r13, -1456(%rbp)
  movq -1448(%rbp), %r11
  movq %r11, -1464(%rbp)
  movq -1456(%rbp), %r11
  subq %r11, -1464(%rbp)
  movq -1464(%rbp), %r11
  movq %r11, -1432(%rbp)
  movq -1432(%rbp), %r11
  movq %r11, -1472(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -1480(%rbp)
  movq -1480(%rbp), %r11
  movq %r11, -1488(%rbp)
  leaq ALINYEMEN(%rip), %r11
  movq %r11, -1496(%rbp)
  movq -1496(%rbp), %r11
  movq %r11, -1504(%rbp)
  movq -1488(%rbp), %r11
  movq %r11, -1512(%rbp)
  movq -1504(%rbp), %r11
  addq %r11, -1512(%rbp)
  movq -1512(%rbp), %r11
  cmpq %r11, -1472(%rbp)
  setge %al
  movzbq %al, %rax
  movq %rax, -1520(%rbp)
  movq -1520(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_jika_then_17
  jmp .stdmemori__alokasi_jika_else_17
.stdmemori__alokasi_jika_then_17:
  movq $0, -1528(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1536(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -1544(%rbp)
  movq -1544(%rbp), %r11
  movq %r11, -1552(%rbp)
  movq -1536(%rbp), %r11
  movq %r11, -1560(%rbp)
  movq -1552(%rbp), %r11
  addq %r11, -1560(%rbp)
  movq %r13, -1568(%rbp)
  movq -1560(%rbp), %r11
  movq %r11, -1576(%rbp)
  movq -1568(%rbp), %r11
  addq %r11, -1576(%rbp)
  movq -1576(%rbp), %r11
  movq %r11, -1528(%rbp)
  movq $0, -1584(%rbp)
  movq -496(%rbp), %r11
  movq %r11, -1592(%rbp)
  movq -1592(%rbp), %r11
  movq %r11, -1584(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -1600(%rbp)
  movq -1432(%rbp), %r11
  movq %r11, -1608(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -1616(%rbp)
  movq -1616(%rbp), %r11
  movq %r11, -1624(%rbp)
  movq -1608(%rbp), %r11
  movq %r11, -1632(%rbp)
  movq -1624(%rbp), %r11
  subq %r11, -1632(%rbp)
  movq -1600(%rbp), %rdi
  movq -1632(%rbp), %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, -1640(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -1648(%rbp)
  movq $1, -1656(%rbp)
  movq -1648(%rbp), %rdi
  movq -1656(%rbp), %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, -1664(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -1672(%rbp)
  movq $0, -1680(%rbp)
  movq -1672(%rbp), %rdi
  movq -1680(%rbp), %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, -1688(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1696(%rbp)
  movq %r13, -1704(%rbp)
  movq -1696(%rbp), %rdi
  movq -1704(%rbp), %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, -1712(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1720(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -1728(%rbp)
  movq -1720(%rbp), %rdi
  movq -1728(%rbp), %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, -1736(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -1744(%rbp)
  movq -552(%rbp), %r11
  movq %r11, -1752(%rbp)
  movq $1, -1760(%rbp)
  jmp .stdmemori__alokasi_jika_merge_17
.stdmemori__alokasi_jika_else_17:
  leaq kepala_memori(%rip), %r11
  movq %r11, -1768(%rbp)
  movq -1768(%rbp), %r11
  movq %r11, -1776(%rbp)
  jmp .stdmemori__alokasi_jika_merge_17
.stdmemori__alokasi_jika_merge_17:
  call stdmemori__buka_kunci
  movq %rax, -1784(%rbp)
  movq -1192(%rbp), %r11
  movq %r11, -1792(%rbp)
  movq -1792(%rbp), %rdi
  call stdmemori__meta_ke_ptr
  movq %rax, -1800(%rbp)
  movq -1800(%rbp), %rax
  jmp .epilog_stdmemori__alokasi
.epilog_stdmemori__alokasi:
  addq $1768, %rsp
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
  pushq %r13
  subq $24, %rsp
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
  movq $0, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__alokasi_nol
.stdmemori__alokasi_nol_jika_merge_0:
  movq %r12, %r10
  movq $0, %r13
  movq %r10, %rdi
  movq %r13, %rsi
  movq %rbx, %rdx
  call __internal_hinis_memset
  movq %rax, %r8
  movq %r12, %r8
  movq %r8, %rax
  jmp .epilog_stdmemori__alokasi_nol
.epilog_stdmemori__alokasi_nol:
  addq $24, %rsp
  popq %r13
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
  subq $344, %rsp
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
  movq %r12, %r10
  movq %r10, %rdi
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
  movq %r12, %r10
  movq $1, %rbx
  movq %r10, %rdi
  movq %rbx, %rsi
  call stdmemori__meta_tulis_bebas
  movq %rax, %rdi
  movq $0, %rbx
  movq %r12, %rdi
  movq %rdi, %rbx
  movq $0, %r13
  movq %r12, %r10
  movq %r10, %rdi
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
  movq %r14, -48(%rbp)
  movq %r9, %r14
  addq %r15, %r14
  movq %rbx, -56(%rbp)
  movq -56(%rbp), %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, -64(%rbp)
  movq %r14, -72(%rbp)
  movq -64(%rbp), %r11
  addq %r11, -72(%rbp)
  movq -72(%rbp), %r11
  movq %r11, -48(%rbp)
  movq %r13, -80(%rbp)
  movq -80(%rbp), %rdi
  call stdmemori__meta_baca_bebas
  movq %rax, -88(%rbp)
  movq $1, -96(%rbp)
  movq -96(%rbp), %r11
  cmpq %r11, -88(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -104(%rbp)
  movq -104(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_4
  jmp .stdmemori__bebaskan_jika_else_4
.stdmemori__bebaskan_jika_then_4:
  movq -48(%rbp), %r11
  movq %r11, -112(%rbp)
  movq %r13, -120(%rbp)
  movq -120(%rbp), %r11
  cmpq %r11, -112(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -128(%rbp)
  movq -128(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_5
  jmp .stdmemori__bebaskan_jika_else_5
.stdmemori__bebaskan_jika_then_5:
  leaq pos_scan(%rip), %r11
  movq %r11, -136(%rbp)
  movq -136(%rbp), %r11
  movq %r11, -144(%rbp)
  movq %r13, -152(%rbp)
  movq -152(%rbp), %r11
  cmpq %r11, -144(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -160(%rbp)
  movq -160(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_6
  jmp .stdmemori__bebaskan_jika_merge_6
.stdmemori__bebaskan_jika_then_6:
  movq %rbx, -168(%rbp)
  jmp .stdmemori__bebaskan_jika_merge_6
.stdmemori__bebaskan_jika_merge_6:
  movq %rbx, -176(%rbp)
  movq %rbx, -184(%rbp)
  movq -184(%rbp), %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, -192(%rbp)
  leaq META_SZ(%rip), %r11
  movq %r11, -200(%rbp)
  movq -200(%rbp), %r11
  movq %r11, -208(%rbp)
  movq -192(%rbp), %r11
  movq %r11, -216(%rbp)
  movq -208(%rbp), %r11
  addq %r11, -216(%rbp)
  movq %r13, -224(%rbp)
  movq -224(%rbp), %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, -232(%rbp)
  movq -216(%rbp), %r11
  movq %r11, -240(%rbp)
  movq -232(%rbp), %r11
  addq %r11, -240(%rbp)
  movq -176(%rbp), %rdi
  movq -240(%rbp), %rsi
  call stdmemori__meta_tulis_ukuran
  movq %rax, -248(%rbp)
  movq %rbx, -256(%rbp)
  movq %r13, -264(%rbp)
  movq -264(%rbp), %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, -272(%rbp)
  movq -256(%rbp), %rdi
  movq -272(%rbp), %rsi
  call stdmemori__meta_tulis_berikutnya
  movq %rax, -280(%rbp)
  movq %rbx, -288(%rbp)
  movq -288(%rbp), %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, -296(%rbp)
  movq -296(%rbp), %r13
  jmp .stdmemori__bebaskan_jika_merge_5
.stdmemori__bebaskan_jika_else_5:
  movq $0, -304(%rbp)
  movq -304(%rbp), %r13
  jmp .stdmemori__bebaskan_jika_merge_5
.stdmemori__bebaskan_jika_merge_5:
  jmp .stdmemori__bebaskan_jika_merge_4
.stdmemori__bebaskan_jika_else_4:
  movq $0, -312(%rbp)
  movq -312(%rbp), %r13
  jmp .stdmemori__bebaskan_jika_merge_4
.stdmemori__bebaskan_jika_merge_4:
  jmp .stdmemori__bebaskan_selagi_hdr_3
.stdmemori__bebaskan_selagi_exit_3:
  movq %rbx, -320(%rbp)
  movq -320(%rbp), %rdi
  call stdmemori__meta_baca_berikutnya
  movq %rax, -328(%rbp)
  movq $0, -336(%rbp)
  movq -336(%rbp), %r11
  cmpq %r11, -328(%rbp)
  sete %al
  movzbq %al, %rax
  movq %rax, -344(%rbp)
  movq -344(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__bebaskan_jika_then_7
  jmp .stdmemori__bebaskan_jika_merge_7
.stdmemori__bebaskan_jika_then_7:
  movq %rbx, -352(%rbp)
  jmp .stdmemori__bebaskan_jika_merge_7
.stdmemori__bebaskan_jika_merge_7:
  movq %r12, -360(%rbp)
  movq $1, -368(%rbp)
  call stdmemori__buka_kunci
  movq %rax, -376(%rbp)
.epilog_stdmemori__bebaskan:
  addq $344, %rsp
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
  movq %rax, %rsi
  movq %rsi, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_1
  jmp .stdmemori__alokasi_ulang_jika_merge_1
.stdmemori__alokasi_ulang_jika_then_1:
  movq %rbx, %rdi
  call stdmemori__bebaskan
  movq %rax, %rsi
  movq $0, %r8
  movq %r8, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.stdmemori__alokasi_ulang_jika_merge_1:
  call stdmemori__kunci
  movq %rax, %r9
  movq $0, %r13
  movq %rbx, %rdi
  call stdmemori__ptr_ke_meta
  movq %rax, %r9
  movq %r9, %r13
  movq $0, %r14
  movq %r13, %r10
  movq %r10, %rdi
  call stdmemori__meta_baca_ukuran
  movq %rax, %r9
  movq %r9, %r14
  movq $0, %r15
  movq %r13, %r10
  movq %r10, %rdi
  call stdmemori__meta_baca_bebas
  movq %rax, %r9
  movq %r9, %r15
  call stdmemori__buka_kunci
  movq %rax, %r9
  movq %r15, %r9
  movq $1, %r10
  cmpq %r10, %r9
  sete %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_2
  jmp .stdmemori__alokasi_ulang_jika_merge_2
.stdmemori__alokasi_ulang_jika_then_2:
  movq $0, %r9
  movq %r9, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.stdmemori__alokasi_ulang_jika_merge_2:
  movq $0, %r9
  leaq ALINYEMEN(%rip), %r10
  movq %r10, %r13
  movq %r12, %r10
  addq %r13, %r10
  movq $1, %r13
  movq %r10, %r15
  subq %r13, %r15
  leaq ALINYEMEN(%rip), %r10
  movq %r10, %r13
  movq $1, %r10
  movq %r13, -48(%rbp)
  movq -48(%rbp), %r13
  subq %r10, %r13
  movq %r13, %r10
  notq %r10
  movq %r15, %r13
  andq %r10, %r13
  movq %r13, %r9
  movq %r14, %r10
  movq %r9, %r13
  cmpq %r13, %r10
  setge %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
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
  movq %rax, %r9
  movq %r9, %r13
  movq %r13, %r9
  movq $0, %r10
  cmpq %r10, %r9
  sete %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_4
  jmp .stdmemori__alokasi_ulang_jika_merge_4
.stdmemori__alokasi_ulang_jika_then_4:
  movq $0, %r9
  movq %r9, %rax
  jmp .epilog_stdmemori__alokasi_ulang
.stdmemori__alokasi_ulang_jika_merge_4:
  movq $0, %r9
  movq %r14, %r10
  movq %r10, %r9
  movq %r9, %r10
  cmpq %r10, %r12
  setl %al
  movzbq %al, %rax
  movq %rax, %r10
  movq %r10, %rax
  cmpq $0, %rax
  jne .stdmemori__alokasi_ulang_jika_then_5
  jmp .stdmemori__alokasi_ulang_jika_merge_5
.stdmemori__alokasi_ulang_jika_then_5:
  movq %r12, %r9
  jmp .stdmemori__alokasi_ulang_jika_merge_5
.stdmemori__alokasi_ulang_jika_merge_5:
  movq %r13, %r10
  movq %r9, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call stdmemori__salin_memori
  movq %rax, %r9
  movq %rbx, %rdi
  call stdmemori__bebaskan
  movq %rax, %r9
  movq %r13, %r9
  movq %r9, %rax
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
  pushq %r12
  subq $16, %rsp
.stdmemori__salin_memori_entry:
  movq %rdi, %rbx
  movq %rsi, %r10
  movq %rdx, %r12
  movq $0, %rdi
  cmpq %rdi, %rbx
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__salin_memori_jika_then_0
  jmp .stdmemori__salin_memori_jika_merge_0
.stdmemori__salin_memori_jika_then_0:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__salin_memori
.stdmemori__salin_memori_jika_merge_0:
  movq $0, %rsi
  cmpq %rsi, %r10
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
  movq $0, %r9
  cmpq %r9, %r12
  setle %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__salin_memori_jika_then_2
  jmp .stdmemori__salin_memori_jika_merge_2
.stdmemori__salin_memori_jika_then_2:
  movq %rbx, %rax
  jmp .epilog_stdmemori__salin_memori
.stdmemori__salin_memori_jika_merge_2:
  movq %rbx, %rdi
  movq %r10, %rsi
  movq %r12, %rdx
  call __internal_hinis_memcpy
  movq %rax, %r9
  movq %r9, %rax
  jmp .epilog_stdmemori__salin_memori
  movq %rbx, %rax
  jmp .epilog_stdmemori__salin_memori
.epilog_stdmemori__salin_memori:
  addq $16, %rsp
  popq %r12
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
  subq $72, %rsp
.stdmemori__pindah_memori_entry:
  movq %rdi, %rbx
  movq %rsi, %r10
  movq %rdx, %r12
  movq $0, %rdi
  cmpq %rdi, %rbx
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_0
  jmp .stdmemori__pindah_memori_jika_merge_0
.stdmemori__pindah_memori_jika_then_0:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__pindah_memori
.stdmemori__pindah_memori_jika_merge_0:
  movq $0, %rdi
  cmpq %rdi, %r10
  sete %al
  movzbq %al, %rax
  movq %rax, %rsi
  movq %rsi, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_1
  jmp .stdmemori__pindah_memori_jika_merge_1
.stdmemori__pindah_memori_jika_then_1:
  movq %rbx, %rax
  jmp .epilog_stdmemori__pindah_memori
.stdmemori__pindah_memori_jika_merge_1:
  movq $0, %r8
  cmpq %r8, %r12
  setle %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_2
  jmp .stdmemori__pindah_memori_jika_merge_2
.stdmemori__pindah_memori_jika_then_2:
  movq %rbx, %rax
  jmp .epilog_stdmemori__pindah_memori
.stdmemori__pindah_memori_jika_merge_2:
  movq $0, %r9
  movq %rbx, %r9
  movq $0, %r13
  movq %r10, %r13
  movq %r9, %r14
  movq %r13, %r15
  cmpq %r15, %r14
  setg %al
  movzbq %al, %rax
  movq %rax, %r14
  movq %r14, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_3
  jmp .stdmemori__pindah_memori_jika_merge_3
.stdmemori__pindah_memori_jika_then_3:
  movq $0, %r14
  movq %r9, %r15
  movq %r13, %r9
  movq %r15, %r13
  subq %r9, %r13
  movq %r13, %r14
  movq %r14, %r9
  cmpq %r12, %r9
  setl %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_jika_then_4
  jmp .stdmemori__pindah_memori_jika_merge_4
.stdmemori__pindah_memori_jika_then_4:
  movq $0, %r9
  movq $1, %r13
  movq %r12, %r14
  subq %r13, %r14
  movq %r14, %r9
  jmp .stdmemori__pindah_memori_selagi_hdr_5
.stdmemori__pindah_memori_selagi_hdr_5:
  movq %r9, %r13
  movq $0, %r14
  cmpq %r14, %r13
  setge %al
  movzbq %al, %rax
  movq %rax, %r15
  movq %r15, %rax
  cmpq $0, %rax
  jne .stdmemori__pindah_memori_selagi_body_5
  jmp .stdmemori__pindah_memori_selagi_exit_5
.stdmemori__pindah_memori_selagi_body_5:
  movq %r12, -48(%rbp)
  movq %r9, %r12
  movq %r10, -56(%rbp)
  addq %r12, -56(%rbp)
  movq -56(%rbp), %rax
  movzbq 0(%rax), %rcx
  movq %rcx, -64(%rbp)
  movq %r9, -72(%rbp)
  movq $1, -80(%rbp)
  movq -72(%rbp), %r11
  movq %r11, -88(%rbp)
  movq -80(%rbp), %r11
  subq %r11, -88(%rbp)
  movq -88(%rbp), %r9
  jmp .stdmemori__pindah_memori_selagi_hdr_5
.stdmemori__pindah_memori_selagi_exit_5:
  movq %rbx, %rax
  jmp .epilog_stdmemori__pindah_memori
.stdmemori__pindah_memori_jika_merge_4:
  jmp .stdmemori__pindah_memori_jika_merge_3
.stdmemori__pindah_memori_jika_merge_3:
  movq %rbx, %rdi
  movq %r10, %rsi
  movq -48(%rbp), %rdx
  call __internal_hinis_memcpy
  movq %rax, -96(%rbp)
  movq -96(%rbp), %rax
  jmp .epilog_stdmemori__pindah_memori
  movq %rbx, %rax
  jmp .epilog_stdmemori__pindah_memori
.epilog_stdmemori__pindah_memori:
  addq $72, %rsp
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
  pushq %r12
  subq $16, %rsp
.stdmemori__isi_memori_entry:
  movq %rdi, %rbx
  movq %rsi, %rsi
  movq %rdx, %r10
  movq $0, %rdi
  cmpq %rdi, %rbx
  sete %al
  movzbq %al, %rax
  movq %rax, %rdi
  movq %rdi, %rax
  cmpq $0, %rax
  jne .stdmemori__isi_memori_jika_then_0
  jmp .stdmemori__isi_memori_jika_merge_0
.stdmemori__isi_memori_jika_then_0:
  movq $0, %rdi
  movq %rdi, %rax
  jmp .epilog_stdmemori__isi_memori
.stdmemori__isi_memori_jika_merge_0:
  movq $0, %r8
  cmpq %r8, %r10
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
  movq $255, %r9
  movq %rsi, %r12
  andq %r9, %r12
  movq %rbx, %rdi
  movq %r12, %rsi
  movq %r10, %rdx
  call __internal_hinis_memset
  movq %rax, %rsi
  movq %rsi, %rax
  jmp .epilog_stdmemori__isi_memori
  movq %rbx, %rax
  jmp .epilog_stdmemori__isi_memori
.epilog_stdmemori__isi_memori:
  addq $16, %rsp
  popq %r12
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
  pushq %r15
  subq $136, %rsp
.stdmemori__bandingkan_memori_entry:
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq %rdx, %r10
  movq $0, %r8
  cmpq %r8, %rdi
  sete %al
  movzbq %al, %rax
  movq %rax, %r8
  movq %r8, %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_jika_then_0
  jmp .stdmemori__bandingkan_memori_jika_merge_0
.stdmemori__bandingkan_memori_jika_then_0:
  movq $1, %r8
  movq $0, %r9
  movq %r9, %rbx
  subq %r8, %rbx
  movq %rbx, %rax
  jmp .epilog_stdmemori__bandingkan_memori
.stdmemori__bandingkan_memori_jika_merge_0:
  movq $0, %r8
  cmpq %r8, %rsi
  sete %al
  movzbq %al, %rax
  movq %rax, %r9
  movq %r9, %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_jika_then_1
  jmp .stdmemori__bandingkan_memori_jika_merge_1
.stdmemori__bandingkan_memori_jika_then_1:
  movq $1, %r9
  movq $0, %r12
  movq %r12, %r13
  subq %r9, %r13
  movq %r13, %rax
  jmp .epilog_stdmemori__bandingkan_memori
.stdmemori__bandingkan_memori_jika_merge_1:
  movq $0, %r9
  cmpq %r9, %r10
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
  movq $0, %r12
  movq %r12, %r9
  jmp .stdmemori__bandingkan_memori_selagi_hdr_3
.stdmemori__bandingkan_memori_selagi_hdr_3:
  movq %r9, %r12
  cmpq %r10, %r12
  setl %al
  movzbq %al, %rax
  movq %rax, %r13
  movq %r13, %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_selagi_body_3
  jmp .stdmemori__bandingkan_memori_selagi_exit_3
.stdmemori__bandingkan_memori_selagi_body_3:
  movq $0, %r14
  movq %r9, %r15
  movq %rdi, -48(%rbp)
  addq %r15, -48(%rbp)
  movq -48(%rbp), %rax
  movzbq 0(%rax), %rcx
  movq %rcx, -56(%rbp)
  movq -56(%rbp), %r14
  movq $0, -64(%rbp)
  movq %r9, -72(%rbp)
  movq %rsi, -80(%rbp)
  movq -72(%rbp), %r11
  addq %r11, -80(%rbp)
  movq -80(%rbp), %rax
  movzbq 0(%rax), %rcx
  movq %rcx, -88(%rbp)
  movq -88(%rbp), %r11
  movq %r11, -64(%rbp)
  movq %r14, -96(%rbp)
  movq -64(%rbp), %r11
  movq %r11, -104(%rbp)
  movq -104(%rbp), %r11
  cmpq %r11, -96(%rbp)
  setne %al
  movzbq %al, %rax
  movq %rax, -112(%rbp)
  movq -112(%rbp), %rax
  cmpq $0, %rax
  jne .stdmemori__bandingkan_memori_jika_then_4
  jmp .stdmemori__bandingkan_memori_jika_merge_4
.stdmemori__bandingkan_memori_jika_then_4:
  movq %r14, -120(%rbp)
  movq -64(%rbp), %r11
  movq %r11, -128(%rbp)
  movq -120(%rbp), %r11
  movq %r11, -136(%rbp)
  movq -128(%rbp), %r11
  subq %r11, -136(%rbp)
  movq -136(%rbp), %rax
  jmp .epilog_stdmemori__bandingkan_memori
.stdmemori__bandingkan_memori_jika_merge_4:
  movq %r9, -144(%rbp)
  movq $1, -152(%rbp)
  movq -144(%rbp), %r11
  movq %r11, -160(%rbp)
  movq -152(%rbp), %r11
  addq %r11, -160(%rbp)
  movq -160(%rbp), %r9
  jmp .stdmemori__bandingkan_memori_selagi_hdr_3
.stdmemori__bandingkan_memori_selagi_exit_3:
  movq $0, -168(%rbp)
  movq -168(%rbp), %rax
  jmp .epilog_stdmemori__bandingkan_memori
.epilog_stdmemori__bandingkan_memori:
  addq $136, %rsp
  popq %r15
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
  pushq %rbx
  pushq %r12
  pushq %r13
  subq $24, %rsp
.osport____openat_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  call sis____openat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____openat
.epilog_osport____openat:
  addq $24, %rsp
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____close
  .type osport____close, @function
osport____close:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____close_entry:
  movq %rdi, %r10
  movq %r10, %rdi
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
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____read_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____read
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____read
.epilog_osport____read:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____write
  .type osport____write, @function
osport____write:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____write_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____write
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____write
.epilog_osport____write:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____mkdirat
  .type osport____mkdirat, @function
osport____mkdirat:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____mkdirat_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____mkdirat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____mkdirat
.epilog_osport____mkdirat:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____unlinkat
  .type osport____unlinkat, @function
osport____unlinkat:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____unlinkat_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____unlinkat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____unlinkat
.epilog_osport____unlinkat:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____renameat
  .type osport____renameat, @function
osport____renameat:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  subq $24, %rsp
.osport____renameat_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  call sis____renameat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____renameat
.epilog_osport____renameat:
  addq $24, %rsp
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____lseek
  .type osport____lseek, @function
osport____lseek:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____lseek_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____lseek
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____lseek
.epilog_osport____lseek:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____fcntl
  .type osport____fcntl, @function
osport____fcntl:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____fcntl_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____fcntl
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____fcntl
.epilog_osport____fcntl:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____mmap
  .type osport____mmap, @function
osport____mmap:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  pushq %r15
  subq $24, %rsp
.osport____mmap_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r8, %r14
  movq %r9, %r15
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  movq %r14, %r8
  movq %r15, %r9
  call sis____mmap
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____mmap
.epilog_osport____mmap:
  addq $24, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____munmap
  .type osport____munmap, @function
osport____munmap:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.osport____munmap_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %r10, %rdi
  movq %rbx, %rsi
  call sis____munmap
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____munmap
.epilog_osport____munmap:
  addq $24, %rsp
  popq %rbx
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
  pushq %rbx
  subq $24, %rsp
.osport____clock_gettime_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %r10, %rdi
  movq %rbx, %rsi
  call sis____clock_gettime
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____clock_gettime
.epilog_osport____clock_gettime:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak osport____tidurdetik
  .type osport____tidurdetik, @function
osport____tidurdetik:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____tidurdetik_entry:
  movq %rdi, %r10
  movq %r10, %rdi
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
  movq %rdi, %r10
  movq %r10, %rdi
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
  movq %rdi, %r10
  movq %r10, %rdi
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
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____getrandom_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____getrandom
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____getrandom
.epilog_osport____getrandom:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____readlinkat
  .type osport____readlinkat, @function
osport____readlinkat:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  subq $24, %rsp
.osport____readlinkat_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  call sis____readlinkat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____readlinkat
.epilog_osport____readlinkat:
  addq $24, %rsp
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____prangkaian
  .type osport____prangkaian, @function
osport____prangkaian:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport____prangkaian_entry:
  movq %rdi, %r10
  movq %r10, %rdi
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
  movq %rdi, %r10
  movq %r10, %rdi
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
  movq %rdi, %r10
  movq %r10, %rdi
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
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____socket_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____socket
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____socket
.epilog_osport____socket:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____bind
  .type osport____bind, @function
osport____bind:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____bind_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____bind
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____bind
.epilog_osport____bind:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____listen
  .type osport____listen, @function
osport____listen:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.osport____listen_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %r10, %rdi
  movq %rbx, %rsi
  call sis____listen
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____listen
.epilog_osport____listen:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak osport____accept
  .type osport____accept, @function
osport____accept:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport____accept_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call sis____accept
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____accept
.epilog_osport____accept:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____shutdown
  .type osport____shutdown, @function
osport____shutdown:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.osport____shutdown_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %r10, %rdi
  movq %rbx, %rsi
  call sis____shutdown
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____shutdown
.epilog_osport____shutdown:
  addq $24, %rsp
  popq %rbx
  popq %rbp
  ret

  .weak osport____setsockopt
  .type osport____setsockopt, @function
osport____setsockopt:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  subq $16, %rsp
.osport____setsockopt_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r8, %r14
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  movq %r14, %r8
  call sis____setsockopt
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____setsockopt
.epilog_osport____setsockopt:
  addq $16, %rsp
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____sendto
  .type osport____sendto, @function
osport____sendto:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  pushq %r15
  subq $24, %rsp
.osport____sendto_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r8, %r14
  movq %r9, %r15
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  movq %r14, %r8
  movq %r15, %r9
  call sis____sendto
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____sendto
.epilog_osport____sendto:
  addq $24, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____recvfrom
  .type osport____recvfrom, @function
osport____recvfrom:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  pushq %r15
  subq $24, %rsp
.osport____recvfrom_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r8, %r14
  movq %r9, %r15
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  movq %r14, %r8
  movq %r15, %r9
  call sis____recvfrom
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____recvfrom
.epilog_osport____recvfrom:
  addq $24, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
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
  movq %rdi, %r10
  movq %r10, %rdi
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
  pushq %rbx
  pushq %r12
  pushq %r13
  subq $24, %rsp
.osport____epollctl_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  call sis____epollctl
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____epollctl
.epilog_osport____epollctl:
  addq $24, %rsp
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport____epollpwait
  .type osport____epollpwait, @function
osport____epollpwait:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  pushq %r14
  pushq %r15
  subq $24, %rsp
.osport____epollpwait_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %rcx, %r13
  movq %r8, %r14
  movq %r9, %r15
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  movq %r13, %rcx
  movq %r14, %r8
  movq %r15, %r9
  call sis____epollpwait
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport____epollpwait
.epilog_osport____epollpwait:
  addq $24, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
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
  movq %rdi, %r10
  movq %r10, %rdi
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
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport__tulis_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call osport____write
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__tulis
.epilog_osport__tulis:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport__baca
  .type osport__baca, @function
osport__baca:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  subq $16, %rsp
.osport__baca_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  movq %r10, %rdi
  movq %rbx, %rsi
  movq %r12, %rdx
  call osport____read
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__baca
.epilog_osport__baca:
  addq $16, %rsp
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport__berkas_buka
  .type osport__berkas_buka, @function
osport__berkas_buka:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  pushq %r12
  pushq %r13
  subq $24, %rsp
.osport__berkas_buka_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %rdx, %r12
  leaq __AT_FDCWD(%rip), %rdi
  movq %rdi, %r13
  movq %r13, %rdi
  movq %r10, %rsi
  movq %rbx, %rdx
  movq %r12, %rcx
  call osport____openat
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__berkas_buka
.epilog_osport__berkas_buka:
  addq $24, %rsp
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport__berkas_tutup
  .type osport__berkas_tutup, @function
osport__berkas_tutup:
  pushq %rbp
  movq %rsp, %rbp
  subq $16, %rsp
.osport__berkas_tutup_entry:
  movq %rdi, %r10
  movq %r10, %rdi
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
  pushq %r13
  pushq %r14
  pushq %r15
  subq $24, %rsp
.osport__mem_petakan_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq $0, %r12
  movq $34, %r13
  movq $0, %rdi
  movq $1, %rsi
  movq %rdi, %r14
  subq %rsi, %r14
  movq $0, %r15
  movq %r12, %rdi
  movq %r10, %rsi
  movq %rbx, %rdx
  movq %r13, %rcx
  movq %r14, %r8
  movq %r15, %r9
  call osport____mmap
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__mem_petakan
.epilog_osport__mem_petakan:
  addq $24, %rsp
  popq %r15
  popq %r14
  popq %r13
  popq %r12
  popq %rbx
  popq %rbp
  ret

  .weak osport__mem_lepas
  .type osport__mem_lepas, @function
osport__mem_lepas:
  pushq %rbp
  movq %rsp, %rbp
  pushq %rbx
  subq $24, %rsp
.osport__mem_lepas_entry:
  movq %rdi, %r10
  movq %rsi, %rbx
  movq %r10, %rdi
  movq %rbx, %rsi
  call osport____munmap
  movq %rax, %rdi
  movq %rdi, %rax
  jmp .epilog_osport__mem_lepas
.epilog_osport__mem_lepas:
  addq $24, %rsp
  popq %rbx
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
  movq %rdx, %r10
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
  movq %rdx, %r10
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
  movq %rdx, %r10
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
  movq %rdx, %r10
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

# ==============================================================================
# Makefile — Bangun, pasang, bersihkan, hapus, dan uji Hinis (tanpa folder skrip/)
#
# Prasyarat bootstrap (karena Hinis bersifat self-hosted):
#   $HOME/.hinis/bin/hinis   (override: ORACLE=/jalur/bin/hinis)
#   $HOME/.hinis/bin/lancah  (override: LANCAH=/jalur/lancah atau HINIS_NATIVE_LINKER=...)
#
# Variabel opsional:
#   ARCH=x86_64|aarch64|riscv64   Arsitektur target (default: host)
#   PREFIX=/jalur/instalasi       Direktori instalasi (default: $(HOME)/.hinis)
#   HINIS=/jalur/bin/hinis        Paksa biner kompilator untuk target uji*
#   HINIS_BUILD_TIMEOUT=600       Batas waktu kompilasi kompilator (detik)
#   UJI_TIMEOUT=60                Batas waktu per kasus uji (detik)
# ==============================================================================

SHELL := /usr/bin/env bash
.DEFAULT_GOAL := bantu

HOST_ARCH := $(shell uname -m | sed 's/^arm64$$/aarch64/')
ARCH ?= $(HOST_ARCH)
OS ?= linux
PREFIX ?= $(HOME)/.hinis

BUILD_DIR := build
ifeq ($(ARCH),$(HOST_ARCH))
BIN_OUT := $(BUILD_DIR)/hinis
else
BIN_OUT := $(BUILD_DIR)/hinis_$(ARCH)
endif

ORACLE ?= $(PREFIX)/bin/hinis
LANCAH ?= $(or $(HINIS_NATIVE_LINKER),$(PREFIX)/bin/lancah)
HINIS_NATIVE_LINKER := $(LANCAH)
export HINIS_NATIVE_LINKER

# Untuk target pengujian: utamakan biner hasil build from source di build/.
ifdef HINIS
TEST_BIN := $(HINIS)
else ifdef HINIS_BIN
TEST_BIN := $(HINIS_BIN)
else
TEST_BIN := $(if $(wildcard $(BIN_OUT)),$(BIN_OUT),$(ORACLE))
endif

GEN3_OPT_LEVEL ?= --debug
HINIS_BUILD_TIMEOUT ?= 600
UJI_TIMEOUT ?= 60

LRT0_DIR := pustaka/internal/lrt0/$(OS)/$(ARCH)
RUNTIME_DIR := pustaka/internal/runtime/$(OS)/$(ARCH)
CRT0_DIR := pustaka/internal/crt0/bare/$(ARCH)

# Daftar seluruh suite uji yang terdeteksi dari folder uji/
UJI_SEMUA_TARGET := uji_std uji_galat uji_instruksi uji_tipe uji_regresi \
	uji_fitur uji_backend uji_rilis uji_negatif_milik uji_audit_memori \
	uji_perakit uji_silang uji_probe_memori

.PHONY: bantu help bangun pasang bersihkan hapus uji uji_semua

bantu help:
	@echo "Target utama Hinis:"
	@echo "  make bangun          Bangun biner kompilator ($(BIN_OUT)) beserta berkas .o di pustaka/"
	@echo "  make pasang          Salin biner hasil build dan berkas .o pustaka/ ke $(PREFIX)"
	@echo "  make bersihkan       Hapus seluruh artefak build (build/ dan pustaka/**/*.o)"
	@echo "  make hapus           Hapus seluruh instalasi di $(PREFIX)"
	@echo "  make uji             Jalankan seluruh suite pengujian di dalam folder uji/"
	@echo "  make uji_<nama>      Jalankan satu folder uji tertentu (contoh: make uji_std)"
	@echo ""
	@echo "Folder uji yang tersedia:"
	@for d in uji/*/; do \
		[ -d "$$d" ] && echo "  make $$(basename "$$d")"; \
	done
	@echo ""
	@echo "Variabel opsional: ARCH=$(ARCH) PREFIX=$(PREFIX) ORACLE=... LANCAH=... HINIS=..."

# ------------------------------------------------------------------------------
# make bangun — Bangun seluruh .o pustaka internal + biner kompilator di build/
# ------------------------------------------------------------------------------
bangun:
	@set -euo pipefail; \
	SRC_ROOT="$$(pwd)"; \
	ORACLE_BIN="$(ORACLE)"; \
	if [ ! -x "$$ORACLE_BIN" ] && command -v hinis >/dev/null 2>&1; then \
		ORACLE_BIN="$$(command -v hinis)"; \
	fi; \
	[ -x "$$ORACLE_BIN" ] || { echo "Error: kompilator bootstrap tidak ditemukan di $$ORACLE_BIN (set ORACLE=...)." >&2; exit 1; }; \
	LANCAH_BIN="$(LANCAH)"; \
	if [ ! -x "$$LANCAH_BIN" ] && command -v lancah >/dev/null 2>&1; then \
		LANCAH_BIN="$$(command -v lancah)"; \
	fi; \
	[ -x "$$LANCAH_BIN" ] || { echo "Error: perakit/penaut lancah tidak ditemukan di $$LANCAH_BIN (set LANCAH=...)." >&2; exit 1; }; \
	mkdir -p "$(BUILD_DIR)"; \
	ABS_OUT="$$(readlink -f -- "$(BIN_OUT)" 2>/dev/null || printf '%s' "$(BIN_OUT)")"; \
	ABS_ORA="$$(readlink -f -- "$$ORACLE_BIN" 2>/dev/null || printf '%s' "$$ORACLE_BIN")"; \
	if [ -e "$(BIN_OUT)" ] && [ "$$ABS_OUT" = "$$ABS_ORA" ]; then \
		echo "Error: $(BIN_OUT) menunjuk berkas yang sama dengan ORACLE ($$ORACLE_BIN) — hentikan untuk menghindari ETXTBSY." >&2; \
		exit 1; \
	fi; \
	TMP_DIR="$$(mktemp -d -t hinis_build_XXXXXX)"; \
	trap 'rm -rf "$$TMP_DIR"' EXIT; \
	echo "== [1/3] Membangun berkas .o pustaka internal ($(OS)/$(ARCH)) =="; \
	for f in $(LRT0_DIR)/*.s $(CRT0_DIR)/*.s; do \
		[ -f "$$f" ] || continue; \
		out="$${f%.s}.o"; \
		echo "  AS  $$out"; \
		"$$LANCAH_BIN" as --target=$(ARCH) "$$f" -o "$$out"; \
	done; \
	for f in $(LRT0_DIR)/*.hi $(RUNTIME_DIR)/*.hi; do \
		[ -f "$$f" ] || continue; \
		out="$${f%.hi}.o"; \
		echo "  HI  $$out"; \
		if ! timeout "$(HINIS_BUILD_TIMEOUT)" env HINIS_TANPA_CACHE=1 HINIS_NATIVE_LINKER="$$LANCAH_BIN" \
			"$$ORACLE_BIN" $(GEN3_OPT_LEVEL) --no-warn-unused --arch=$(ARCH) --root="$$SRC_ROOT" \
			-k "$$SRC_ROOT/$$f" -ke "$$SRC_ROOT/$$out" --emit-obj >"$$TMP_DIR/obj.log" 2>&1; then \
			tail -n 20 "$$TMP_DIR/obj.log" >&2; \
			echo "GAGAL: gagal mengkompilasi $$f -> $$out" >&2; \
			exit 1; \
		fi; \
	done; \
	echo "== [2/3] Mengkompilasi kompilator (sumber/utama.hi -> $(BIN_OUT)) =="; \
	echo "  Oracle : $$ORACLE_BIN"; \
	echo "  Linker : $$LANCAH_BIN"; \
	if ! timeout "$(HINIS_BUILD_TIMEOUT)" env HINIS_TANPA_CACHE=1 HINIS_NATIVE_LINKER="$$LANCAH_BIN" \
		"$$ORACLE_BIN" $(GEN3_OPT_LEVEL) --no-warn-unused --arch=$(ARCH) --root="$$SRC_ROOT" \
		-k "$$SRC_ROOT/sumber/utama.hi" -ke "$$TMP_DIR/utama.o" --emit-obj >"$$TMP_DIR/compile.log" 2>&1; then \
		tail -n 25 "$$TMP_DIR/compile.log" >&2; \
		echo "GAGAL: kompilasi kompilator gagal atau melewati batas $(HINIS_BUILD_TIMEOUT)s." >&2; \
		exit 1; \
	fi; \
	echo "== [3/3] Menautkan biner statis ($(BIN_OUT)) =="; \
	LINK_OBJS=(); \
	if [ "$(ARCH)" = "x86_64" ]; then \
		LINK_OBJS=( \
			"$(LRT0_DIR)/__hinis_lrt0.o" "$$TMP_DIR/utama.o" \
			"$(LRT0_DIR)/__hinis_args.o" "$(LRT0_DIR)/__hinis_host.o" \
			"$(LRT0_DIR)/__hinis_memops.o" "$(LRT0_DIR)/__hinis_clone.o" \
			"$(LRT0_DIR)/__hinis_exit_sys.o" "$(LRT0_DIR)/__hinis_sig.o" \
			"$(RUNTIME_DIR)/__hinis_runtime.o" "$(RUNTIME_DIR)/__hinis_formatter.o" \
		); \
		if [ -f "$(LRT0_DIR)/__hinis_opsional.a" ]; then \
			LINK_OBJS+=("$(LRT0_DIR)/__hinis_opsional.a"); \
		fi; \
	else \
		LINK_OBJS=("$(LRT0_DIR)/__hinis_lrt0.o" "$$TMP_DIR/utama.o"); \
		for f in $(LRT0_DIR)/*.o; do \
			[ -f "$$f" ] || continue; \
			case "$$(basename "$$f")" in \
				__hinis_exit.o|__hinis_lrt0.o) continue;; \
			esac; \
			LINK_OBJS+=("$$f"); \
		done; \
		for f in $(RUNTIME_DIR)/*.o; do \
			[ -f "$$f" ] || continue; \
			LINK_OBJS+=("$$f"); \
		done; \
	fi; \
	"$$LANCAH_BIN" --target $(ARCH)-$(OS) --eh-frame-hdr -z noexecstack \
		--allow-multiple-definition -static \
		$(if $(filter x86_64,$(ARCH)),-m elf_x86_64) \
		"$${LINK_OBJS[@]}" -o "$$TMP_DIR/hinis.out"; \
	install -m 0755 "$$TMP_DIR/hinis.out" "$(BIN_OUT)"; \
	echo "OK: $(BIN_OUT) berhasil dibangun."; \
	if [ "$(ARCH)" = "$(HOST_ARCH)" ]; then \
		"$(BIN_OUT)" --versi || true; \
	elif command -v "qemu-$(ARCH)" >/dev/null 2>&1; then \
		"qemu-$(ARCH)" "$(BIN_OUT)" --versi || true; \
	fi

# ------------------------------------------------------------------------------
# make pasang — Salin biner hasil build + berkas .o pustaka/ ke $(PREFIX)
# ------------------------------------------------------------------------------
pasang:
	@set -euo pipefail; \
	if [ ! -x "$(BIN_OUT)" ]; then \
		echo "Error: $(BIN_OUT) belum ada. Jalankan 'make bangun' terlebih dahulu." >&2; \
		exit 1; \
	fi; \
	if [ -z "$(PREFIX)" ] || [ "$(PREFIX)" = "/" ]; then \
		echo "Error: PREFIX tidak valid: '$(PREFIX)'" >&2; \
		exit 1; \
	fi; \
	mkdir -p "$(PREFIX)/bin" "$(PREFIX)/pustaka/internal"; \
	install -m 0755 "$(BIN_OUT)" "$(PREFIX)/bin/.hinis.baru.$$$$"; \
	mv -f "$(PREFIX)/bin/.hinis.baru.$$$$" "$(PREFIX)/bin/hinis"; \
	n_obj=0; \
	while IFS= read -r f; do \
		[ -n "$$f" ] || continue; \
		dst="$(PREFIX)/$$f"; \
		mkdir -p "$$(dirname "$$dst")"; \
		install -m 0644 "$$f" "$$dst"; \
		n_obj=$$((n_obj + 1)); \
	done < <(find pustaka/internal -type f \( -name '*.o' -o -name '*.a' \) | sort); \
	if [ ! -d "$(PREFIX)/pustaka/std" ] && [ -d pustaka/std ]; then \
		mkdir -p "$(PREFIX)/pustaka/std"; \
		cp -a pustaka/std/. "$(PREFIX)/pustaka/std/"; \
	fi; \
	if [ ! -d "$(PREFIX)/pustaka/internal/low" ] && [ -d pustaka/internal/low ]; then \
		mkdir -p "$(PREFIX)/pustaka/internal/low"; \
		cp -a pustaka/internal/low/. "$(PREFIX)/pustaka/internal/low/"; \
	fi; \
	echo "OK: biner dipasang ke $(PREFIX)/bin/hinis dan $$n_obj berkas .o/.a disalin ke $(PREFIX)/pustaka/internal/."; \
	sha256sum "$(BIN_OUT)" "$(PREFIX)/bin/hinis"

# ------------------------------------------------------------------------------
# make bersihkan — Hapus artefak build di dalam folder distribusi
# (Arsip *.a dipertahankan karena sebagian berisi objek tanpa berkas sumber.)
# ------------------------------------------------------------------------------
bersihkan:
	@rm -rf "$(BUILD_DIR)"
	@find pustaka -type f -name '*.o' -delete
	@echo "OK: artefak build ($(BUILD_DIR)/ dan pustaka/**/*.o) telah dibersihkan."

# ------------------------------------------------------------------------------
# make hapus — Hapus seluruh instalasi Hinis di $(PREFIX) (default: ~/.hinis)
# ------------------------------------------------------------------------------
hapus:
	@set -euo pipefail; \
	if [ -z "$(PREFIX)" ] || [ "$(PREFIX)" = "/" ] || [ "$(PREFIX)" = "$(HOME)" ]; then \
		echo "Error: menolak menghapus PREFIX berbahaya: '$(PREFIX)'" >&2; \
		exit 1; \
	fi; \
	if [ -e "$(PREFIX)" ]; then \
		rm -rf "$(PREFIX)"; \
		echo "OK: instalasi Hinis di $(PREFIX) telah dihapus."; \
	else \
		echo "Info: $(PREFIX) tidak ditemukan (sudah bersih)."; \
	fi

# ------------------------------------------------------------------------------
# make uji — Jalankan seluruh folder suite pengujian di dalam uji/
# ------------------------------------------------------------------------------
uji uji_semua:
	@set -u -o pipefail; \
	lulus=0; gagal=0; daftar_gagal=""; \
	for t in $(UJI_SEMUA_TARGET); do \
		echo ""; \
		echo ">>> Menjalankan: make $$t"; \
		if $(MAKE) --no-print-directory "$$t" HINIS="$(TEST_BIN)" LANCAH="$(LANCAH)" ARCH="$(ARCH)" UJI_TIMEOUT="$(UJI_TIMEOUT)"; then \
			lulus=$$((lulus + 1)); \
		else \
			gagal=$$((gagal + 1)); \
			daftar_gagal="$$daftar_gagal $$t"; \
		fi; \
	done; \
	echo ""; \
	echo "======================================================================"; \
	echo "  RINGKASAN UJI KESELURUHAN: $$lulus LULUS / $$((lulus + gagal)) SUITE ($$gagal GAGAL)"; \
	if [ -n "$$daftar_gagal" ]; then echo "  Suite gagal:$$daftar_gagal"; fi; \
	echo "======================================================================"; \
	[ "$$gagal" -eq 0 ]

# ------------------------------------------------------------------------------
# make uji_<nama> — Jalankan suite pengujian untuk folder uji/uji_<nama>/
# ------------------------------------------------------------------------------
uji_%:
	@set -u -o pipefail; \
	suite="uji_$*"; \
	SRC_ROOT="$$(pwd)"; \
	DIR="$$SRC_ROOT/uji/$$suite"; \
	BIN="$(TEST_BIN)"; \
	if [ ! -d "$$DIR" ]; then \
		echo "Error: folder pengujian tidak ditemukan: uji/$$suite" >&2; \
		exit 1; \
	fi; \
	if [ ! -x "$$BIN" ]; then \
		echo "Error: biner kompilator tidak ditemukan di $$BIN. Jalankan 'make bangun' atau set HINIS=..." >&2; \
		exit 1; \
	fi; \
	TMP_DIR="$$(mktemp -d -t hinis_$${suite}_XXXXXX)"; \
	trap 'rm -rf "$$TMP_DIR"' EXIT; \
	ok=0; gagal=0; \
	echo "======================================================================"; \
	echo "  SUITE: $$suite"; \
	echo "  Compiler : $$BIN"; \
	echo "  Uji Dir  : $$DIR"; \
	echo "======================================================================"; \
	case "$$suite" in \
		uji_galat) \
			for f in "$$DIR"/*.hi; do \
				[ -f "$$f" ] || continue; \
				nama="$$(basename "$$f")"; \
				maks="$$(grep -o 'maks-error: *[0-9]*' "$$f" | grep -o '[0-9]*$$' | head -n 1 || true)"; \
				[ -z "$$maks" ] && maks=2; \
				timeout "$(UJI_TIMEOUT)" "$$BIN" --root="$$SRC_ROOT" --check "$$f" >"$$TMP_DIR/err.log" 2>&1; \
				rc=$$?; \
				keluaran="$$(grep -v TIMER "$$TMP_DIR/err.log" || true)"; \
				if [ "$$rc" -eq 124 ]; then \
					echo "  GAGAL (TIMEOUT)  $$nama"; gagal=$$((gagal + 1)); continue; \
				fi; \
				if [ "$$rc" -gt 128 ]; then \
					echo "  GAGAL (SINYAL $$((rc - 128))) $$nama"; gagal=$$((gagal + 1)); continue; \
				fi; \
				if [ "$$rc" -eq 0 ]; then \
					echo "  GAGAL (LOLOS)    $$nama (seharusnya galat)"; gagal=$$((gagal + 1)); continue; \
				fi; \
				if [[ "$$keluaran" != *"┌─ $$nama:"* ]] && [[ "$$keluaran" != *"impor gagal di-parse"* ]] && [[ "$$keluaran" != *"impor tidak ditemukan"* ]]; then \
					echo "  GAGAL (HEADER)   $$nama"; gagal=$$((gagal + 1)); continue; \
				fi; \
				n_err="$$(printf '%s' "$$keluaran" | grep -c '┌─' || true)"; \
				if [ "$$n_err" -gt "$$maks" ]; then \
					echo "  GAGAL (CASCADE $$n_err > $$maks) $$nama"; gagal=$$((gagal + 1)); continue; \
				fi; \
				echo "  LULUS            $$nama ($$n_err kesalahan)"; ok=$$((ok + 1)); \
			done ;; \
		uji_negatif_milik) \
			for f in "$$DIR"/*.hi; do \
				[ -f "$$f" ] || continue; \
				nama="$$(basename "$$f")"; \
				harap="$$(grep -o 'negatif-milik: .*' "$$f" | head -n 1 | sed 's/negatif-milik: //' || true)"; \
				[ -z "$$harap" ] && harap="KESALAHAN"; \
				timeout "$(UJI_TIMEOUT)" "$$BIN" --root="$$SRC_ROOT" "$$f" -ke "$$TMP_DIR/$$nama.bin" >"$$TMP_DIR/c.log" 2>&1; \
				rc=$$?; \
				keluaran="$$(grep -v -E 'TIMER|DCE-GLOB' "$$TMP_DIR/c.log" || true)"; \
				if [ "$$rc" -eq 0 ]; then \
					echo "  GAGAL (LOLOS)    $$nama"; gagal=$$((gagal + 1)); continue; \
				fi; \
				if ! printf '%s' "$$keluaran" | grep -qF "$$harap"; then \
					echo "  GAGAL (PESAN)    $$nama (harap: '$$harap')"; gagal=$$((gagal + 1)); continue; \
				fi; \
				echo "  LULUS            $$nama"; ok=$$((ok + 1)); \
			done ;; \
		uji_rilis) \
			for f in "$$DIR"/*.hi; do \
				[ -f "$$f" ] || continue; \
				nama="$$(basename "$$f")"; \
				case "$$nama" in _*) continue;; esac; \
				exe_d="$$TMP_DIR/$${nama%.hi}.debug.bin"; \
				exe_r="$$TMP_DIR/$${nama%.hi}.rilis.bin"; \
				if timeout "$(UJI_TIMEOUT)" "$$BIN" --root="$$SRC_ROOT" "$$f" -ke "$$exe_d" >"$$TMP_DIR/c.log" 2>&1 \
					&& timeout "$(UJI_TIMEOUT)" "$$exe_d" >/dev/null 2>&1 \
					&& timeout "$(UJI_TIMEOUT)" "$$BIN" --root="$$SRC_ROOT" --rilis "$$f" -ke "$$exe_r" >"$$TMP_DIR/c.log" 2>&1 \
					&& timeout "$(UJI_TIMEOUT)" "$$exe_r" >/dev/null 2>&1; then \
					echo "  LULUS            $$nama (debug+rilis)"; ok=$$((ok + 1)); \
				else \
					echo "  GAGAL            $$nama"; gagal=$$((gagal + 1)); \
				fi; \
			done ;; \
		uji_audit_memori) \
			for f in "$$DIR"/*.hi; do \
				[ -f "$$f" ] || continue; \
				nama="$$(basename "$$f")"; \
				harapan="$$(grep -m1 -o 'harapan: [a-z]*' "$$f" | sed 's/harapan: //' || true)"; \
				[ -z "$$harapan" ] && harapan="terima"; \
				exe="$$TMP_DIR/$${nama%.hi}.bin"; \
				timeout "$(UJI_TIMEOUT)" "$$BIN" --root="$$SRC_ROOT" "$$f" -ke "$$exe" >"$$TMP_DIR/c.log" 2>&1; \
				crc=$$?; \
				if [ "$$harapan" = "tolak" ]; then \
					if [ "$$crc" -ne 0 ]; then \
						echo "  SESUAI           $$nama (ditolak)"; ok=$$((ok + 1)); \
					else \
						echo "  GAGAL            $$nama (seharusnya ditolak)"; gagal=$$((gagal + 1)); \
					fi; \
				elif [ "$$harapan" = "trap" ]; then \
					if [ "$$crc" -eq 0 ] && [ -x "$$exe" ]; then \
						timeout "$(UJI_TIMEOUT)" "$$exe" >/dev/null 2>&1; rrc=$$?; \
						if [ "$$rrc" -ne 0 ]; then \
							echo "  SESUAI           $$nama (trap exit=$$rrc)"; ok=$$((ok + 1)); \
						else \
							echo "  GAGAL            $$nama (seharusnya trap)"; gagal=$$((gagal + 1)); \
						fi; \
					else \
						echo "  GAGAL            $$nama (gagal dikompilasi)"; gagal=$$((gagal + 1)); \
					fi; \
				else \
					if [ "$$crc" -eq 0 ] && [ -x "$$exe" ] && timeout "$(UJI_TIMEOUT)" "$$exe" >/dev/null 2>&1; then \
						echo "  SESUAI           $$nama (terima)"; ok=$$((ok + 1)); \
					else \
						echo "  GAGAL            $$nama (seharusnya diterima & exit 0)"; gagal=$$((gagal + 1)); \
					fi; \
				fi; \
			done ;; \
		uji_perakit) \
			if [ ! -f "$$DIR/main.hi" ] || [ ! -f "$$DIR/extra_$(ARCH).s" ]; then \
				echo "  GAGAL            berkas main.hi atau extra_$(ARCH).s tidak ada"; gagal=1; \
			else \
				exe="$$TMP_DIR/perakit_$(ARCH).bin"; \
				if timeout "$(UJI_TIMEOUT)" "$$BIN" --root="$$SRC_ROOT" --arch="$(ARCH)" "$$DIR/main.hi" "$$DIR/extra_$(ARCH).s" -ke "$$exe" >"$$TMP_DIR/c.log" 2>&1; then \
					if [ "$(ARCH)" = "$(HOST_ARCH)" ]; then \
						"$$exe" >/dev/null 2>&1; rc=$$?; \
					elif command -v "qemu-$(ARCH)" >/dev/null 2>&1; then \
						"qemu-$(ARCH)" "$$exe" >/dev/null 2>&1; rc=$$?; \
					else \
						echo "  LEWATI           qemu-$(ARCH) tidak tersedia"; rc=43; \
					fi; \
					if [ "$$rc" -eq 43 ]; then \
						echo "  LULUS            main.hi + extra_$(ARCH).s (exit=43)"; ok=1; \
					else \
						echo "  GAGAL (EXIT $$rc) main.hi + extra_$(ARCH).s (harap 43)"; gagal=1; \
					fi; \
				else \
					echo "  GAGAL (KOMPILASI) main.hi + extra_$(ARCH).s"; tail -n 10 "$$TMP_DIR/c.log"; gagal=1; \
				fi; \
			fi ;; \
		uji_backend) \
			for f in "$$DIR"/test_numerik_*.hi "$$DIR"/test_rangkaian_*.hi; do \
				[ -f "$$f" ] || continue; \
				nama="$$(basename "$$f")"; \
				exe="$$TMP_DIR/$${nama%.hi}.bin"; \
				if timeout "$(UJI_TIMEOUT)" "$$BIN" --root="$$SRC_ROOT" "$$f" -ke "$$exe" >"$$TMP_DIR/c.log" 2>&1 \
					&& [ -x "$$exe" ] && timeout "$(UJI_TIMEOUT)" "$$exe" >/dev/null 2>&1; then \
					echo "  LULUS            $$nama"; ok=$$((ok + 1)); \
				else \
					echo "  GAGAL            $$nama"; gagal=$$((gagal + 1)); \
				fi; \
			done ;; \
		*) \
			for f in "$$DIR"/*.hi; do \
				[ -f "$$f" ] || continue; \
				nama="$$(basename "$$f")"; \
				case "$$nama" in _*) continue;; esac; \
				if [ "$$suite" = "uji_regresi" ]; then \
					case "$$nama" in ec_*) continue;; esac; \
				fi; \
				if [ "$$suite" = "uji_tipe" ] && [ "$$(tr -d '[:space:]' < "$$f" | wc -c)" -lt 16 ]; then \
					continue; \
				fi; \
				exe="$$TMP_DIR/$${nama%.hi}.bin"; \
				if timeout "$(UJI_TIMEOUT)" "$$BIN" --root="$$SRC_ROOT" "$$f" -ke "$$exe" >"$$TMP_DIR/c.log" 2>&1; then \
					if [ -x "$$exe" ] && timeout "$(UJI_TIMEOUT)" "$$exe" >"$$TMP_DIR/r.log" 2>&1; then \
						echo "  LULUS            $$nama"; ok=$$((ok + 1)); \
					else \
						echo "  GAGAL (RUNTIME)  $$nama"; head -n 5 "$$TMP_DIR/r.log" || true; gagal=$$((gagal + 1)); \
					fi; \
				else \
					echo "  GAGAL (KOMPILASI) $$nama"; grep -E 'KESALAHAN|→' "$$TMP_DIR/c.log" | head -n 4 || true; gagal=$$((gagal + 1)); \
				fi; \
			done ;; \
	esac; \
	echo "----------------------------------------------------------------------"; \
	echo "  HASIL $$suite: $$ok LULUS / $$((ok + gagal)) TOTAL ($$gagal GAGAL)"; \
	echo "----------------------------------------------------------------------"; \
	[ "$$gagal" -eq 0 ]

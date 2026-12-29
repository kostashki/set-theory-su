LATEXMK ?= latexmk
DOCUMENTS := book.tex exercises.tex

.PHONY: all check pdf clean

all: check pdf

check:
	sha256sum --check SHA256SUMS
	test "$$(grep -c '^\\input{chapters/' latex/book.tex)" -eq 14
	test "$$(grep -h '^\\chapter{' latex/chapters/*.tex | wc -l)" -eq 14
	test "$$(grep -c '^\\begin{exercise}' latex/exercises.tex)" -eq 12

pdf:
	mkdir -p build
	cd latex && $(LATEXMK) -lualatex -interaction=nonstopmode -halt-on-error \
		-file-line-error -outdir=../build $(DOCUMENTS)

clean:
	cd latex && $(LATEXMK) -C -lualatex -outdir=../build $(DOCUMENTS)

TEX_MAIN := main.tex
LATEXMK := latexmk
LATEXMK_FLAGS := -norc -r .latexmkrc
PDF_PATH := build/main.pdf

.PHONY: pdf watch clean distclean doctor

pdf: $(PDF_PATH)

$(PDF_PATH): $(TEX_MAIN) .latexmkrc
	$(LATEXMK) $(LATEXMK_FLAGS) $(TEX_MAIN)

watch:
	$(LATEXMK) -pvc $(LATEXMK_FLAGS) $(TEX_MAIN)

clean:
	$(LATEXMK) -c $(LATEXMK_FLAGS) $(TEX_MAIN)

distclean: clean
	rm -rf build

doctor:
	@command -v uplatex >/dev/null || (echo "uplatex が見つかりません"; exit 1)
	@command -v dvipdfmx >/dev/null || (echo "dvipdfmx が見つかりません"; exit 1)
	@command -v latexmk >/dev/null || (echo "latexmk が見つかりません"; exit 1)
	@echo "OK: LaTeX環境の基本コマンドを確認しました。"

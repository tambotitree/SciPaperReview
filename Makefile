PDF = paper
LATEXMK = latexmk

all: $(PDF).pdf

$(PDF).pdf: clean-ascii main.tex references.bib
	$(LATEXMK) -pdf -interaction=nonstopmode -halt-on-error main.tex
	mv -f main.pdf $(PDF).pdf

clean-ascii:
	@./clean_ascii.sh

clean:
	$(LATEXMK) -C
	rm -f $(PDF).pdf

.PHONY: all clean clean-ascii

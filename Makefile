PDF=paper
LATEX=pdflatex
BIB=bibtex

all: $(PDF).pdf

$(PDF).pdf: main.tex references.bib
	latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
	mv main.pdf $(PDF).pdf

clean:
	latexmk -C
	rm -f $(PDF).pdf

.PHONY: all clean

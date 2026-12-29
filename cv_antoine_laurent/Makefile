# Compile the CVs with XeLaTeX (required by muratcan_cv.cls: fontspec + noto).
#
# Two variants per language:
#   main_XX.pdf         full version (with phone number), to send directly
#   main_XX_public.pdf  web version (no phone number), built with \publicversion defined
#
# Usage: make        -> builds everything and copies the public EN/FR CVs to ../static/
#        make clean  -> removes LaTeX build artifacts

LATEXMK := latexmk -xelatex
PUBLIC  := -usepretex='\def\publicversion{}'

all: main_en.pdf main_fr.pdf main_en_public.pdf main_fr_public.pdf ../static/cv.pdf ../static/cv_fr.pdf

main_%.pdf: main_%.tex muratcan_cv.cls
	$(LATEXMK) $<

main_%_public.pdf: main_%.tex muratcan_cv.cls
	$(LATEXMK) -jobname=main_$*_public $(PUBLIC) $<

../static/cv.pdf: main_en_public.pdf
	mkdir -p $(dir $@)
	cp $< $@

../static/cv_fr.pdf: main_fr_public.pdf
	mkdir -p $(dir $@)
	cp $< $@

clean:
	$(LATEXMK) -C main_en.tex
	$(LATEXMK) -C main_fr.tex
	$(LATEXMK) -C -jobname=main_en_public main_en.tex
	$(LATEXMK) -C -jobname=main_fr_public main_fr.tex

.PHONY: all clean

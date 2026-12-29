# Compile the CVs with XeLaTeX (required by muratcan_cv.cls: fontspec + noto).
#
# Two variants per language:
#   main_XX.pdf         full version (with phone number), to send directly
#   main_XX_public.pdf  web version (no phone number), built with \publicversion defined
#
# Usage: make        -> builds everything and copies the public English CV to the site
#        make clean  -> removes LaTeX build artifacts
#
# The public CV is copied to ../static/cv.pdf (Hugo) and ../cv.pdf (legacy site).
# Drop the ../cv.pdf copy once the site is served by Hugo.

LATEXMK := latexmk -xelatex
PUBLIC  := -usepretex='\def\publicversion{}'

all: main_en.pdf main_fr.pdf main_en_public.pdf main_fr_public.pdf ../static/cv.pdf ../cv.pdf

main_%.pdf: main_%.tex muratcan_cv.cls
	$(LATEXMK) $<

main_%_public.pdf: main_%.tex muratcan_cv.cls
	$(LATEXMK) -jobname=main_$*_public $(PUBLIC) $<

../static/cv.pdf ../cv.pdf: main_en_public.pdf
	mkdir -p $(dir $@)
	cp $< $@

clean:
	$(LATEXMK) -C main_en.tex
	$(LATEXMK) -C main_fr.tex
	$(LATEXMK) -C -jobname=main_en_public main_en.tex
	$(LATEXMK) -C -jobname=main_fr_public main_fr.tex

.PHONY: all clean

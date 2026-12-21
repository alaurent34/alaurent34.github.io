# Compile both CV versions with XeLaTeX (required by muratcan_cv.cls: fontspec + noto).
# Usage: make        -> builds both PDFs and copies the English CV to ../cv.pdf
#        make clean  -> removes LaTeX build artifacts for both versions

LATEXMK := latexmk -xelatex

all: main_en.pdf main_fr.pdf ../cv.pdf

main_en.pdf: main_en.tex muratcan_cv.cls
	$(LATEXMK) main_en.tex

main_fr.pdf: main_fr.tex muratcan_cv.cls
	$(LATEXMK) main_fr.tex

../cv.pdf: main_en.pdf
	cp main_en.pdf ../cv.pdf

clean:
	$(LATEXMK) -C main_en.tex
	$(LATEXMK) -C main_fr.tex

.PHONY: all clean

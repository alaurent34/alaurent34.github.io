# Compile the CV with XeLaTeX (required by muratcan_cv.cls: fontspec + noto).
# Usage: make        -> builds main.pdf and copies it to ../cv.pdf
#        make clean  -> removes LaTeX build artifacts

LATEXMK := latexmk -xelatex

all: ../cv.pdf

main.pdf: main.tex muratcan_cv.cls
	$(LATEXMK) main.tex

../cv.pdf: main.pdf
	cp main.pdf ../cv.pdf

clean:
	$(LATEXMK) -C

.PHONY: all clean

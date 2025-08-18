TeXInputs = TEXINPUTS=$(CURDIR)/common/:

all: build/outline.pdf

build/outline.pdf: FORCE | build
	$(TeXInputs) latexmk -r common/latexmkrc outline.tex

preview: FORCE | build
	$(TeXInputs) latexmk -r common/latexmkrc -pvc outline.tex

build:
	mkdir -p build/

clean:
	rm -rf build/

FORCE:

.DELETE_ON_ERROR:

.PHONY: all clean FORCE

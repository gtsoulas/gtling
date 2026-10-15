# gtling -- make test | make doc | make clean
export TEXINPUTS := $(CURDIR):

.PHONY: test doc clean
test:
	tests/run.sh

doc:
	cd doc && latexmk -lualatex -interaction=nonstopmode gtling-manual.tex
	cd doc && latexmk -c gtling-manual.tex

clean:
	rm -rf tests/build tests/etest
	cd doc && latexmk -c gtling-manual.tex

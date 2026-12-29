# Builds the thesis inside Docker.  See README.md.
#
#   make         build build/thesis.pdf
#   make clean   remove build/

DOCKER  ?= docker
LGRIND  ?= lgrind
BUILD   := build
SRC     := src
LISTING := chap2 appA appB appC
GRINDED := $(LISTING:%=$(BUILD)/%.lgrind.tex)

.PHONY: all clean typeset

all:
	DOCKER_BUILDKIT=1 $(DOCKER) build --platform linux/amd64 \
	  --output type=local,dest=$(BUILD) .

clean:
	rm -rf $(BUILD)

# Everything below runs inside the container.

# The trailing colon keeps TeX's standard search path.
export TEXINPUTS := $(BUILD):./$(SRC):.:./macros:./figs/chap2:./figs/chap3:./figs/chap4:./figs/chap5:
export LGRINDEF := ./lgrindef
export TFMFONTS  := ./macros/fonts/tfm:
# The Worcester crest exists only as a 600 dpi bitmap font.
export PKFONTS  := ./macros/fonts/pk:
export MFINPUTS  := ./macros/fonts/mf:

PDFLATEX := pdflatex -interaction=nonstopmode -halt-on-error -file-line-error \
            -output-directory=$(BUILD)

# Replaces the old bin/grind csh script.  lgrind exits successfully when a
# program file it should include is missing, so check its messages.
$(BUILD)/%.lgrind.tex: $(SRC)/%.tex lgrindef
	mkdir -p $(BUILD)
	$(LGRIND) -a -e -lcaml -o $@.tmp $< 2> $@.err
	@cat $@.err; ! grep -q failed $@.err
	sed -e 's/\\-\\!\\>/\\(\\rightarrow\\)/g' \
	    -e 's/\\<\\!\\-/\\(\\leftarrow\\)/g' $@.tmp > $@
	rm $@.tmp $@.err

# There is no home.bib, so the saved bibliography is used and BibTeX is not run.
# Four passes settle the contents page and cross-references.
typeset: $(GRINDED)
	cp thesis.bbl $(BUILD)/
	$(PDFLATEX) $(SRC)/thesis.tex
	$(PDFLATEX) $(SRC)/thesis.tex
	$(PDFLATEX) $(SRC)/thesis.tex
	$(PDFLATEX) $(SRC)/thesis.tex

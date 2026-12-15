# Build the thesis with latexmk (settings in .latexmkrc).
#
#   make               build UCDThesis.pdf with the default engine (pdflatex)
#   make pdflatex      build with pdfLaTeX
#   make lualatex      build with LuaLaTeX
#   make xelatex       build with XeLaTeX
#   make ENGINE=xelatex      same as `make xelatex`
#   make all-engines   build with all three engines, one after another
#   make watch         rebuild automatically whenever a source file changes
#   make clean         remove auxiliary files (keeps the PDF)
#   make distclean     remove auxiliary files and the PDF
#
# Each engine builds in its own build/<engine> directory, so switching engines
# never mixes incompatible auxiliary files and always produces a fresh PDF.
# The finished PDF is then copied to UCDThesis.pdf next to the sources.

PROJ    := UCDThesis
ENGINE  ?= pdflatex
LATEXMK ?= latexmk

ENGINES := pdflatex lualatex xelatex
flag_pdflatex := -pdf
flag_lualatex := -pdflua
flag_xelatex  := -pdfxe

ifeq ($(filter $(ENGINE),$(ENGINES)),)
$(error ENGINE must be one of: $(ENGINES))
endif

BUILD_DIR     = build/$(ENGINE)
LATEXMK_OPTS  = $(flag_$(ENGINE)) -file-line-error -auxdir=$(BUILD_DIR) -outdir=$(BUILD_DIR)

.PHONY: pdf all $(ENGINES) all-engines watch clean distclean

all: pdf

# latexmk works out itself whether anything needs rebuilding,
# so this target always hands over to it.
pdf:
	$(LATEXMK) $(LATEXMK_OPTS) $(PROJ).tex
	cp $(BUILD_DIR)/$(PROJ).pdf $(PROJ).pdf

$(ENGINES):
	$(MAKE) pdf ENGINE=$@

all-engines:
	@for e in $(ENGINES); do $(MAKE) pdf ENGINE=$$e || exit 1; done

watch:
	$(LATEXMK) $(LATEXMK_OPTS) -pvc -view=none \
		-e '$$success_cmd = "cp $(BUILD_DIR)/$(PROJ).pdf $(PROJ).pdf"' $(PROJ).tex

clean:
	-$(LATEXMK) -c $(PROJ).tex >/dev/null 2>&1
	rm -rf build out

distclean: clean
	rm -f $(PROJ).pdf

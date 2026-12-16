# Build the thesis with latexmk (settings in .latexmkrc).
# Run `make help` for the list of targets and options.
#
# Each engine builds in its own build/<engine> directory, so switching engines
# never mixes incompatible auxiliary files and always produces a fresh PDF.
# The finished PDF is then copied to UCDThesis.pdf next to the sources.
#
# Build log: the full output of latexmk (and Ghostscript) goes to
# build/<engine>/build.log, and the terminal shows a short summary: page count,
# number of warnings, and the first errors if the build fails. The TeX log is
# build/<engine>/UCDThesis.log. Use `make VERBOSE=1` to also see the full output.
#
# Compression: if Ghostscript (gs) is installed, `make compress` (or
# `make COMPRESS=1`) also writes a smaller copy, UCDThesis-compressed.pdf,
# with images downsampled to COMPRESS_DPI (120 dpi). Fonts stay embedded, and text, links and bookmarks
# are kept. UCDThesis.pdf itself is never changed. Without gs this step is
# skipped with a note.
#
# Targets are documented with a "## " comment on the same line; `make help`
# prints them.

PROJ    := UCDThesis
ENGINE  ?= pdflatex
LATEXMK ?= latexmk
GS      ?= gs
VERBOSE ?= 0
COMPRESS     ?= 0
COMPRESS_DPI ?= 120
COMPRESSED   := $(PROJ)-compressed.pdf
HAVE_GS      := $(shell command -v $(GS) 2>/dev/null)

ENGINES := pdflatex lualatex xelatex
flag_pdflatex := -pdf
flag_lualatex := -pdflua
flag_xelatex  := -pdfxe

ifeq ($(filter $(ENGINE),$(ENGINES)),)
$(error ENGINE must be one of: $(ENGINES))
endif

BUILD_DIR     = build/$(ENGINE)
BUILD_LOG     = $(BUILD_DIR)/build.log
TEXLOG        = $(BUILD_DIR)/$(PROJ).log
LATEXMK_OPTS  = $(flag_$(ENGINE)) -file-line-error -auxdir=$(BUILD_DIR) -outdir=$(BUILD_DIR)

# Run latexmk with its output in the build log. Normally the terminal shows a
# spinner with the current step (scripts/progress.sh; one plain line per step
# when the output is not a terminal). With VERBOSE=1 the full latexmk output
# is shown as well as logged instead.
RUN_LATEXMK = { $(LATEXMK) $(LATEXMK_OPTS) $(PROJ).tex; echo $$? > $(BUILD_DIR)/.status; }
ifeq ($(VERBOSE),1)
BUILD_CMD = $(RUN_LATEXMK) 2>&1 | tee $(BUILD_LOG)
else
BUILD_CMD = echo running > $(BUILD_DIR)/.status; \
	$(RUN_LATEXMK) > $(BUILD_LOG) 2>&1 & \
	sh scripts/progress.sh $(BUILD_LOG) $(BUILD_DIR)/.status; wait
endif

# Ghostscript settings: downsample colour and greyscale images above
# COMPRESS_DPI to COMPRESS_DPI; 1-bit images (scans of line art) are kept at
# 300 dpi so they stay sharp. Embed and subset all fonts, merge duplicate
# images, and keep links and bookmarks (-dPrinted=false).
GS_OPTS = -sDEVICE=pdfwrite -dCompatibilityLevel=1.7 \
	-dNOPAUSE -dBATCH -dSAFER -dQUIET \
	-dPrinted=false -dAutoRotatePages=/None -dDetectDuplicateImages=true \
	-dEmbedAllFonts=true -dSubsetFonts=true -dCompressFonts=true \
	-dDownsampleColorImages=true -dColorImageDownsampleType=/Bicubic \
	-dColorImageResolution=$(COMPRESS_DPI) -dColorImageDownsampleThreshold=1.0 \
	-dDownsampleGrayImages=true -dGrayImageDownsampleType=/Bicubic \
	-dGrayImageResolution=$(COMPRESS_DPI) -dGrayImageDownsampleThreshold=1.0 \
	-dDownsampleMonoImages=true -dMonoImageResolution=300

.PHONY: help pdf all $(ENGINES) all-engines watch compress compress-only readme-images font-samples clean distclean

all: pdf ## Build UCDThesis.pdf with the default engine (same as `make pdf`)

# latexmk works out itself whether anything needs rebuilding,
# so this target always hands over to it.
pdf: ## Build UCDThesis.pdf with ENGINE (default pdflatex)
	@mkdir -p $(BUILD_DIR)
	@echo "Building $(PROJ).pdf with $(ENGINE) (full output: $(BUILD_LOG))"
	@$(BUILD_CMD)
	@if [ "$$(cat $(BUILD_DIR)/.status)" = 0 ]; then \
		cp $(BUILD_DIR)/$(PROJ).pdf $(PROJ).pdf; \
		pages=$$(sed -n 's/^Output written on .*(\([0-9]*\) page.*/\1/p' $(TEXLOG) | tail -1); \
		warnings=$$(grep -cE 'Warning: |^(Over|Under)full' $(TEXLOG)); \
		echo "Done: $(PROJ).pdf, $$pages pages, $$warnings warnings (see $(TEXLOG))"; \
	else \
		echo "Build FAILED with $(ENGINE). First errors:"; \
		grep -E -A2 '^[^ ]+:[0-9]+: |^! ' $(TEXLOG) 2>/dev/null | head -30; \
		echo "Full output: $(BUILD_LOG)   TeX log: $(TEXLOG)"; \
		exit 1; \
	fi
ifeq ($(COMPRESS),1)
	@$(MAKE) --no-print-directory compress-only
endif

pdflatex: ## Build with pdfLaTeX (the default, and the fastest)
	@$(MAKE) --no-print-directory pdf ENGINE=$@

lualatex: ## Build with LuaLaTeX
	@$(MAKE) --no-print-directory pdf ENGINE=$@

xelatex: ## Build with XeLaTeX
	@$(MAKE) --no-print-directory pdf ENGINE=$@

all-engines: ## Build with all three engines, one after another
	@for e in $(ENGINES); do $(MAKE) --no-print-directory pdf ENGINE=$$e || exit 1; done

watch: ## Rebuild automatically whenever a source file changes (output shown, not logged)
	$(LATEXMK) $(LATEXMK_OPTS) -pvc -view=none \
		-e '$$success_cmd = "cp $(BUILD_DIR)/$(PROJ).pdf $(PROJ).pdf"' $(PROJ).tex

compress: ## Build, then write the smaller UCDThesis-compressed.pdf (needs Ghostscript)
	@$(MAKE) --no-print-directory pdf COMPRESS=1

# Compress the existing UCDThesis.pdf without rebuilding it.
# If Ghostscript cannot make it smaller, the compressed file is a plain copy.
compress-only: ## Compress the existing UCDThesis.pdf without rebuilding
ifeq ($(HAVE_GS),)
	@echo "Ghostscript ($(GS)) not found: skipping $(COMPRESSED). Install it to get a compressed PDF."
else
	@mkdir -p $(BUILD_DIR)
	@echo "Running: $(GS) $(GS_OPTS) -sOutputFile=$(COMPRESSED) $(PROJ).pdf" >> $(BUILD_LOG)
	@$(GS) $(GS_OPTS) -sOutputFile=$(COMPRESSED) $(PROJ).pdf >> $(BUILD_LOG) 2>&1 \
		|| { echo "Compression FAILED: see $(BUILD_LOG)"; exit 1; }
	@before=$$(wc -c < $(PROJ).pdf); after=$$(wc -c < $(COMPRESSED)); \
	if [ $$after -ge $$before ]; then \
		cp $(PROJ).pdf $(COMPRESSED); \
		echo "$(COMPRESSED): no smaller than $(PROJ).pdf, so it is a copy of it"; \
	else \
		echo "Compressed: $(COMPRESSED), $$((after / 1024)) KB, down from $$((before / 1024)) KB (images at $(COMPRESS_DPI) dpi)"; \
	fi | tee -a $(BUILD_LOG)
endif

readme-images: ## Render the sample pages shown in README.md into docs/images (needs poppler and ImageMagick)
	@bash ./tools/readme-images.sh

font-samples: ## Build the sample thesis with every font option into samples/UCDThesis-<font>.pdf
	@bash ./tools/font-samples.sh

clean: ## Remove auxiliary files and logs (keeps the PDFs)
	-$(LATEXMK) -c $(PROJ).tex >/dev/null 2>&1
	rm -rf build out

distclean: clean ## Remove auxiliary files, logs and the PDFs
	rm -f $(PROJ).pdf $(COMPRESSED)

# Read a \newcommand{\name}{value} setting from the main file
setting = $(shell sed -n 's/^\\newcommand{\\$(1)}{\([^}]*\)}.*/\1/p' $(PROJ).tex | head -1)
draft   = $(if $(shell grep -E '^[[:space:]]*\\thesisdrafttrue' $(PROJ).tex),on (line numbers),off)

help: ## Show this help
	@echo "Usage: make [target] [OPTION=value ...]"
	@echo
	@echo "Targets:"
	@grep -E '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) \
		| sed -E 's/^([a-zA-Z_-]+):.*## (.*)/\1|\2/' \
		| awk -F'|' '{ printf "  %-14s %s\n", $$1, $$2 }'
	@echo
	@echo "Options (current value in brackets):"
	@echo "  ENGINE=...     pdflatex, lualatex or xelatex [$(ENGINE)]"
	@echo "  COMPRESS=0|1   also write $(COMPRESSED) after each build [$(COMPRESS)]"
	@echo "  COMPRESS_DPI=  image resolution for the compressed PDF [$(COMPRESS_DPI)]"
	@echo "  VERBOSE=1      show the full latexmk output as well as logging it [$(VERBOSE)]"
	@echo
	@echo "Ghostscript: $(if $(HAVE_GS),found at $(HAVE_GS),not found (compression is skipped))"
	@echo
	@echo "Thesis settings in $(PROJ).tex:"
	@echo "  Title page style   $(call setting,myTitlepageStyle)"
	@echo "  Chapter style      $(call setting,myChapterStyle)"
	@echo "  Output             $(call setting,myOutput)"
	@echo "  Sides              $(call setting,mySides)"
	@echo "  Draft mode         $(draft)"

#!/usr/bin/env bash
# Build the sample thesis once with each \myFont option listed in UCDThesis.tex, and save the
# results as samples/UCDThesis-<font>.pdf. Run it with `make font-samples` from the top folder.
#
# Each build uses a temporary copy of UCDThesis.tex with only \myFont changed (UCDThesis.tex
# itself is never touched), with pdfLaTeX, in its own folder under build/samples. If Ghostscript
# is installed, the PDFs are compressed as `make` does (images at 120 dpi), to keep them small.
#
# Needs: latexmk and pdfLaTeX; Ghostscript (gs) is optional.
set -euo pipefail

OUT=samples
WORK=build/samples
mkdir -p "$OUT" "$WORK"

# every option listed in UCDThesis.tex, commented or not
fonts=$(sed -n 's/^%*\\newcommand{\\myFont}{\([a-z]*\)}.*/\1/p' UCDThesis.tex)
[ -n "$fonts" ] || { echo "font-samples: no \\myFont options found in UCDThesis.tex" >&2; exit 1; }

tmpfiles=""
cleanup() { [ -z "$tmpfiles" ] || rm -f $tmpfiles; }
trap cleanup EXIT

pids=""
for f in $fonts; do
	src=".font-$f.tex"
	# make this font's line the only uncommented one
	sed -e 's/^\\newcommand{\\myFont}/%&/' \
	    -e "s/^%*\\\\newcommand{\\\\myFont}{$f}/\\\\newcommand{\\\\myFont}{$f}/" UCDThesis.tex > "$src"
	tmpfiles="$tmpfiles $src"
	echo "Building $f"
	latexmk -pdf -interaction=nonstopmode -auxdir="$WORK/$f" -outdir="$WORK/$f" \
		-jobname="UCDThesis-$f" "$src" > "$WORK/$f.log" 2>&1 &
	pids="$pids $!:$f"
done

failed=0
for pf in $pids; do
	if ! wait "${pf%%:*}"; then
		echo "font-samples: build with ${pf#*:} failed, see $WORK/${pf#*:}.log" >&2
		failed=1
	fi
done
[ $failed -eq 0 ] || exit 1

for f in $fonts; do
	pdf="$WORK/$f/UCDThesis-$f.pdf"
	if command -v gs >/dev/null; then
		gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.7 -dNOPAUSE -dBATCH -dSAFER -dQUIET \
			-dPrinted=false -dAutoRotatePages=/None -dDetectDuplicateImages=true \
			-dEmbedAllFonts=true -dSubsetFonts=true -dCompressFonts=true \
			-dDownsampleColorImages=true -dColorImageDownsampleType=/Bicubic \
			-dColorImageResolution=120 -dColorImageDownsampleThreshold=1.0 \
			-dDownsampleGrayImages=true -dGrayImageDownsampleType=/Bicubic \
			-dGrayImageResolution=120 -dGrayImageDownsampleThreshold=1.0 \
			-dDownsampleMonoImages=true -dMonoImageResolution=300 \
			-sOutputFile="$OUT/UCDThesis-$f.pdf" "$pdf"
	else
		cp "$pdf" "$OUT/UCDThesis-$f.pdf"
	fi
	echo "  $OUT/UCDThesis-$f.pdf"
done

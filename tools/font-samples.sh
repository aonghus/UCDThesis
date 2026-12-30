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

# A comparison sheet, samples/fonts.pdf: the start of section 3.4 ("Neural networks") from
# each sample, cut from the PDFs above so the text stays sharp at any zoom, with a PNG preview
# for the README in docs/images/fonts.png (needs poppler; the preview also needs ImageMagick).
command -v pdftotext >/dev/null || { echo "font-samples: no pdftotext, so no comparison sheet"; exit 0; }
order="libertinus euler noto gillsans helvet tgheros biolinum iwona paratype lato sourcesans plex frutiger crimson bembo times cm libertinusserif pagella erewhon ebgaramond sourceserif"
sheet="$WORK/fonts.tex"
{
	echo '\documentclass{article}'
	echo '\usepackage[paperwidth=1330pt,paperheight=2985pt,margin=10pt]{geometry}'
	echo '\usepackage{graphicx,xcolor}\usepackage[scaled]{FiraSans}\pagestyle{empty}'
	echo '\setlength{\parindent}{0pt}\setlength{\fboxsep}{0pt}\setlength{\fboxrule}{0.6pt}'
	echo '\begin{document}\centering'
	i=0
	for f in $order; do
		[ -f "$OUT/UCDThesis-$f.pdf" ] || continue
		pdf="$OUT/UCDThesis-$f.pdf"
		pg=""
		for p in $(seq 30 80); do
			# (no grep -q in a pipe: with pipefail, its early exit makes the pipe fail)
			if pdftotext -f "$p" -l "$p" -bbox "$pdf" - 2>/dev/null | grep -c '>feedforward<' >/dev/null; then pg=$p; break; fi
		done
		[ -n "$pg" ] || continue
		y=$(pdftotext -f "$pg" -l "$pg" -bbox "$pdf" - | grep '>feedforward<' | head -1 | sed 's/.*yMin="\([0-9.]*\)".*/\1/')
		h=$(pdfinfo -f "$pg" -l "$pg" "$pdf" | awk '/Page.*size/{print $6}' | head -1)
		vp=$(awk -v y="$y" -v h="$h" 'BEGIN{t=y-62; printf "83 %.1f 504 %.1f", h-t-332, h-t}')
		echo "\\begin{minipage}[t]{421pt}\\centering{\\Large\\texttt{\\textbackslash myFont} = \\texttt{$f}}\\par\\smallskip"
		echo "\\fcolorbox{lightgray}{white}{\\includegraphics[page=$pg,viewport=$vp,clip]{../../$pdf}}\\end{minipage}"
		i=$((i + 1))
		if [ $((i % 3)) -eq 0 ]; then echo '\par\vspace{18pt}'; else echo '\hspace{12pt}'; fi
	done
	echo '\end{document}'
} > "$sheet"
(cd "$WORK" && pdflatex -interaction=nonstopmode fonts.tex > fonts-sheet.log 2>&1) \
	|| { echo "font-samples: the comparison sheet failed, see $WORK/fonts-sheet.log" >&2; exit 1; }
cp "$WORK/fonts.pdf" "$OUT/fonts.pdf"
echo "  $OUT/fonts.pdf"
if command -v pdftoppm >/dev/null && command -v magick >/dev/null; then
	pdftoppm -r 150 -png -singlefile "$OUT/fonts.pdf" "$WORK/fonts"
	magick "$WORK/fonts.png" -strip -colors 256 PNG8:docs/images/fonts.png
	echo "  docs/images/fonts.png"
fi

#!/usr/bin/env bash
# Render the sample pages shown in README.md into docs/images/.
# Run it with `make readme-images` from the top folder.
#
# It builds the sample thesis with pdfLaTeX in a few variants (the settings in
# UCDThesis.tex are changed in temporary copies, never in UCDThesis.tex itself),
# then turns chosen pages into small PNG files. Pages are found by text on them,
# such as "Figure 1.1:", so the images follow the sample thesis when it changes.
#
# Needs: latexmk and pdfLaTeX, pdftoppm and pdftotext (poppler), and ImageMagick.
set -euo pipefail

OUT=docs/images
WORK=build/readme
THUMB_DPI=60     # gallery pages, about 500 x 700 pixels
TITLE_DPI=90     # the title page at the top of the README

for tool in latexmk pdftoppm pdftotext magick; do
	command -v "$tool" >/dev/null || { echo "readme-images: $tool not found" >&2; exit 1; }
done

mkdir -p "$OUT" "$WORK"
tmpfiles=()
cleanup() { [ ${#tmpfiles[@]} -eq 0 ] || rm -f "${tmpfiles[@]}"; }
trap cleanup EXIT

# build NAME SETTING=VALUE ...: build a copy of UCDThesis.tex with the given
# \newcommand settings changed, and leave the PDF in $WORK/NAME/NAME.pdf
build() {
	local name=$1; shift
	local src=".readme-$name.tex"
	cp UCDThesis.tex "$src"
	tmpfiles+=("$PWD/$src")
	local kv key value
	for kv in "$@"; do
		key=${kv%%=*}; value=${kv#*=}
		sed -i.bak "s/^\\\\newcommand{\\\\$key}{[^}]*}/\\\\newcommand{\\\\$key}{$value}/" "$src"
		rm -f "$src.bak"
		grep -q "^\\\\newcommand{\\\\$key}{$value}" "$src" \
			|| { echo "readme-images: could not set $key in UCDThesis.tex" >&2; exit 1; }
	done
	echo "Building $name"
	latexmk -pdf -interaction=nonstopmode -auxdir="$WORK/$name" -outdir="$WORK/$name" \
		-jobname="$name" "$src" > "$WORK/$name.log" 2>&1 \
		|| { echo "readme-images: build of $name failed, see $WORK/$name.log" >&2; exit 1; }
}

# find_page PDF PATTERN: the first page whose text matches PATTERN
find_page() {
	local pdf=$1 pattern=$2 n p
	n=$(pdfinfo "$pdf" | awk '/^Pages:/{print $2}')
	for p in $(seq 1 "$n"); do
		if pdftotext -f "$p" -l "$p" "$pdf" - 2>/dev/null | grep -qE "$pattern"; then
			echo "$p"; return
		fi
	done
	echo "readme-images: no page matching '$pattern' in $pdf" >&2
	exit 1
}

# render PDF PAGE DPI OUTPUT: one page as a compact PNG with a thin grey border
render() {
	local pdf=$1 page=$2 dpi=$3 out=$4
	pdftoppm -png -r "$dpi" -f "$page" -l "$page" -singlefile "$pdf" "$WORK/page"
	magick "$WORK/page.png" -strip -bordercolor '#d0d0d0' -border 1 \
		-colors 256 -define png:compression-level=9 "PNG8:$out"
	echo "  $out (page $page)"
}

build screen
build print myOutput=print
build classic myTitlepageStyle=classic
build contemporary myTitlepageStyle=contemporary
build original myTitlepageStyle=original

S=$WORK/screen/screen.pdf
P=$WORK/print/print.pdf

echo "Rendering"
render "$S" 1 "$TITLE_DPI" "$OUT/title.png"
render "$S" "$(find_page "$S" '^Contents')"           "$THUMB_DPI" "$OUT/contents.png"
render "$S" "$(find_page "$S" '^CHAPTER 1')"          "$THUMB_DPI" "$OUT/chapter.png"
render "$S" "$(find_page "$S" '^Figure 3\.1:')"       "$THUMB_DPI" "$OUT/figure.png"
render "$S" "$(find_page "$S" '^Algorithm 2 Gradient')" "$THUMB_DPI" "$OUT/algorithm.png"
render "$S" "$(find_page "$S" '^Table 3\.1:')"        "$THUMB_DPI" "$OUT/table.png"
render "$S" "$(find_page "$S" 'code/double_descent')" "$THUMB_DPI" "$OUT/listing.png"
render "$S" "$(find_page "$S" 'grid of four photographs')" "$THUMB_DPI" "$OUT/photos.png"
render "$P" "$(find_page "$P" '^Figure 3\.1:')"       "$THUMB_DPI" "$OUT/print.png"

# The four title page designs side by side
for name in screen classic contemporary original; do
	pdftoppm -png -r 45 -f 1 -l 1 -singlefile "$WORK/$name/$name.pdf" "$WORK/cover-$name"
done
magick montage "$WORK"/cover-{screen,classic,contemporary,original}.png \
	-tile 4x -geometry +10+10 -bordercolor '#d0d0d0' -border 1 -background white \
	"$WORK/designs.png"
magick "$WORK/designs.png" -strip -colors 256 -define png:compression-level=9 \
	"PNG8:$OUT/title-designs.png"
echo "  $OUT/title-designs.png"

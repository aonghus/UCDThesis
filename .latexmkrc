# latexmk configuration for the UCD thesis template.
#
# Build with the default engine (LuaLaTeX):   latexmk
# Choose another engine on the command line:  latexmk -pdf      (pdfLaTeX)
#                                             latexmk -pdflua   (LuaLaTeX)
#                                             latexmk -pdfxe    (XeLaTeX)
# Command-line options take precedence over the settings below, so these
# defaults also work with editors and Overleaf, which pass their own options.
# The Makefile wraps all of this: `make`, `make pdflatex`, `make xelatex`, ...

# Main file, so a plain `latexmk` builds the thesis
@default_files = ('UCDThesis.tex');

# Default engine: 1 = pdflatex, 4 = lualatex, 5 = xelatex
$pdf_mode = 4;
$dvi_mode = 0;
$postscript_mode = 0;

# Options for every engine. %O carries latexmk's own options (e.g. -recorder).
# Shell escape is not needed by the template; add -shell-escape here if you
# use packages that need it, such as minted or tikz externalisation.
set_tex_cmds('-interaction=nonstopmode -file-line-error -synctex=1 %O %S');

# Auxiliary files go into build/, the PDF is written next to UCDThesis.tex.
# latexmk creates the subdirectories that \include{FrontBackmatter/...}
# and \include{Chapters/...} need inside build/.
$aux_dir = 'build';
$out_dir = '.';

# biblatex uses biber; latexmk detects this and runs biber when needed.
# 2 = also remove the regenerable .bbl file on clean-up.
$bibtex_use = 2;

# A full build from scratch needs about six passes (biber, backrefs and the
# table of contents settle in turn), more than latexmk's default limit of 5.
$max_repeat = 10;

# Extra generated files to remove on `latexmk -c`
push @generated_exts, qw(synctex.gz run.xml bcf dep lol nav snm vrb xdv);
$clean_ext = '_minted-%R/* _minted-%R';

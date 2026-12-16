# latexmk configuration for the UCD thesis template.
#
# Build with the default engine (pdfLaTeX):   latexmk
# Choose another engine on the command line:  latexmk -pdf      (pdfLaTeX)
#                                             latexmk -pdflua   (LuaLaTeX)
#                                             latexmk -pdfxe    (XeLaTeX)
# Command-line options take precedence over the settings below, so these
# defaults also work with editors and Overleaf, which pass their own options
# (on Overleaf the engine is chosen in Menu > Compiler).
# The Makefile wraps all of this: `make`, `make lualatex`, `make xelatex`, ...

# Main file, so a plain `latexmk` builds the thesis
@default_files = ('UCDThesis.tex');

# Default engine: 1 = pdflatex, 4 = lualatex, 5 = xelatex.
# pdfLaTeX is the fastest of the three (about twice as fast as LuaLaTeX) and
# produces the same fonts and layout with this template.
$pdf_mode = 1;
$dvi_mode = 0;
$postscript_mode = 0;

# Options for every engine. %O carries latexmk's own options (e.g. -recorder),
# and comes last so options from editors or Overleaf win.
# Shell escape is not needed by the template; add -shell-escape here if you
# use packages that need it, such as minted or tikz externalisation.
foreach my $engine ('pdflatex', 'lualatex', 'xelatex') {
    ${$engine} = "internal tex_with_aux_subdirs $engine -interaction=nonstopmode -synctex=1 %O %S";
}

# Auxiliary files go into build/, the PDF is written next to UCDThesis.tex.
$aux_dir = 'build';

# \include{Chapters/...} writes Chapters/....aux inside the aux directory, and TeX
# cannot create that folder itself. Without it the run aborts, latexmk creates
# the folder and runs again, wasting a pass per folder. So before each run, mirror
# every source folder that holds .tex files inside the aux directory.
use File::Find;
use File::Path qw(make_path);
sub tex_with_aux_subdirs {
    my $dir = $aux_dir;
    if ($dir ne '' && $dir ne '.') {
        my %seen;
        find({ no_chdir => 1, wanted => sub {
            if (-d $_ && $_ =~ m{^\./(\.|build$|out$)}) { $File::Find::prune = 1; return; }
            $seen{$File::Find::dir} = 1 if /\.tex$/;
        }}, '.');
        foreach my $sub (keys %seen) {
            next if $sub eq '.';
            $sub =~ s{^\./}{};
            make_path("$dir/$sub") unless -d "$dir/$sub";
        }
    }
    return system(@_);
}

# biblatex uses biber; latexmk detects this and runs biber when needed.
# 2 = also remove the regenerable .bbl file on clean-up.
$bibtex_use = 2;

# biblatex writes UCDThesis.run.xml (instructions for biber) and only checks
# that it exists, but latexmk then counts it as an input of the LaTeX run and
# reruns LaTeX whenever it changes: one extra pass on every clean build.
# Ignoring the contents of .xml files when checking for changes stops this.
# (The template has no other .xml inputs; remove this line if you add some.)
$hash_calc_ignore_pattern{'xml'} = '.*';

# Allow for a few passes while biber, back-references and the table of
# contents settle (latexmk's default limit is 5).
$max_repeat = 8;

# The lists of acronyms, symbols and glossary terms are made by bib2gls (the same rule is in
# latexmkrc, without the dot, for Overleaf), which reads the
# entries you use (from the .aux file) and writes them to a .glstex file for the next run.
# This rule tells latexmk to run it, and to rerun it when FrontBackmatter/*.bib changes.
use File::Basename;
add_cus_dep('aux', 'glstex', 0, 'run_bib2gls');
sub run_bib2gls {
    my ($base, $dir) = fileparse($_[0]);
    my $ret = system('bib2gls', '--silent', '--group', '--dir', $dir || '.', $base);
    return $ret if $ret;
    # tell latexmk which .bib files bib2gls read, so a change to one of them triggers a rerun
    if (open(my $log, '<', "$_[0].glg")) {
        while (<$log>) {
            rdb_ensure_file($rule, $1) if /^Reading\s+(.+\.bib)\s*$/;
        }
        close $log;
    }
    return 0;
}

# Extra generated files to remove on `latexmk -c`
push @generated_exts, qw(synctex.gz run.xml bcf dep lol nav snm vrb xdv glstex glg);
$clean_ext = '_minted-%R/* _minted-%R';

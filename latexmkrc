# Settings for Overleaf, which reads a file named latexmkrc in the top folder of a project.
# On your own computer latexmk reads .latexmkrc instead (it prefers that name), which has the
# same rule below and the rest of the build settings.
#
# The lists of acronyms, symbols and glossary terms are made by bib2gls, which reads the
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
push @generated_exts, qw(glstex glg);

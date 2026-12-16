# Template for the PhD thesis at University College Dublin (UCD)

**For research students in any discipline.** The sample thesis happens to be about learning from data, but the template suits the humanities, social sciences, sciences and engineering just as well: replace the sample text with your own.

<p align="center">
  <img src="docs/images/title.png" width="420" alt="Title page of the sample thesis: the title in white on a UCD navy band, with the UCD crest, the author, the degree statement, the School and the supervisors below">
</p>

**This template has not been reviewed or approved in any way by either UCD or the School of Computer Science**

A LaTeX template for a UCD research thesis (PhD, MD or research Masters), with the title page, front matter and layout that the UCD guidelines ask for. You don't need to be a LaTeX expert to use it: the structure is laid out in a clear way and you mostly just need to add your text to the relevant files.

## Sample pages

These come from the sample thesis that the template builds. Click a page to see it larger.

| | | | |
|:-:|:-:|:-:|:-:|
| [<img src="docs/images/contents.png" width="180" alt="Table of contents">](docs/images/contents.png) | [<img src="docs/images/chapter.png" width="180" alt="Opening page of Chapter 1">](docs/images/chapter.png) | [<img src="docs/images/figure.png" width="180" alt="A page with a plot">](docs/images/figure.png) | [<img src="docs/images/algorithm.png" width="180" alt="A page with equations and an algorithm">](docs/images/algorithm.png) |
| Contents | Chapter opening | Figure | Equations and algorithm |
| [<img src="docs/images/table.png" width="180" alt="A page with a table">](docs/images/table.png) | [<img src="docs/images/listing.png" width="180" alt="A page with a Python code listing">](docs/images/listing.png) | [<img src="docs/images/photos.png" width="180" alt="A page with four photographs as sub-figures">](docs/images/photos.png) | [<img src="docs/images/print.png" width="180" alt="The figure page in the black-and-white print version">](docs/images/print.png) |
| Table | Code listing | Sub-figures | Print version (black and white) |

To refresh these images after changing the template, run `make readme-images` (it needs poppler and ImageMagick).

## Quick start

**On Overleaf** (nothing to install)

1. On this GitHub page, click **Code → Download ZIP**.
2. In Overleaf, click **New Project → Upload Project** and choose the ZIP file.
3. Open `thesis-details.tex` and fill in your name, title, degree, School, supervisors and date. Click **Recompile**: the title page now shows your details.
4. Read Chapter 1, the *Introduction*, in the PDF, with `Chapters/UsingTheTemplate.tex` open beside it. It explains how the template works. Chapter 2, *A Short LaTeX Tutorial* (`Chapters/LaTeXTutorial.tex`), shows the LaTeX you will use most, each example as code and then as it appears in the PDF. Chapter 3, *Background* (`Chapters/Background.tex`), is an example chapter: it shows figures, tables, equations, citations, acronyms and algorithms in use, with a comment on each.
5. Write your chapters in the `Chapters` folder, and put your references in `FrontBackmatter/Bibliography.bib`.

**On your own computer**

You need a recent TeX Live (or MacTeX) installation. Download or clone this repository, follow steps 3 to 5 above, and run `make` in the top folder to build `UCDThesis.pdf`. See [Building the thesis](#building-the-thesis) for more.

## Where to change what

| I want to… | Edit |
|---|---|
| set my name, title, degree, School, supervisors, submission date | [`thesis-details.tex`](thesis-details.tex) |
| write a chapter | the files in [`Chapters/`](Chapters) |
| add, remove or reorder chapters | the `\include` lines in [`UCDThesis.tex`](UCDThesis.tex) (steps are in the comments there) |
| see how to add figures, tables, equations, citations, code | [`Chapters/UsingTheTemplate.tex`](Chapters/UsingTheTemplate.tex) (the guide), [`Chapters/LaTeXTutorial.tex`](Chapters/LaTeXTutorial.tex) (the tutorial) and [`Chapters/Background.tex`](Chapters/Background.tex) (an example chapter) |
| add images | put them in [`gfx/`](gfx) and use `\includegraphics` |
| add references | [`FrontBackmatter/Bibliography.bib`](FrontBackmatter/Bibliography.bib) (Zotero, Mendeley and JabRef can export this) |
| list my own publications | [`FrontBackmatter/MyPublications.bib`](FrontBackmatter/MyPublications.bib) |
| write the abstract, acknowledgements, collaborations, dedication | the matching file in [`FrontBackmatter/`](FrontBackmatter) |
| add acronyms, symbols or glossary terms | [`FrontBackmatter/Glossary.tex`](FrontBackmatter/Glossary.tex); use them in the text with `\gls{key}` |
| declare how I used generative AI (optional) | [`FrontBackmatter/AIDisclosure.tex`](FrontBackmatter/AIDisclosure.tex); see [below](#statement-on-the-use-of-generative-ai-optional) |
| leave out an optional page (collaborations, publications, dedication…) | put a `%` at the start of its `\include` line in [`UCDThesis.tex`](UCDThesis.tex) |
| show line numbers in drafts | change `\thesisdraftfalse` to `\thesisdrafttrue` near the top of [`UCDThesis.tex`](UCDThesis.tex) |
| choose the title page design, heading style, fonts, or a black-and-white print version | `\myTitlepageStyle`, `\myChapterStyle`, `\myFont` and `\myOutput` near the top of [`UCDThesis.tex`](UCDThesis.tex) |
| change the citation style, fonts, colours or other settings | [`tex/classicthesis-config.tex`](tex/classicthesis-config.tex) (for those comfortable with LaTeX) |

## Before you submit

- [ ] Check `UCDThesis.tex` has `\thesisdraftfalse` (no line numbers) and `\myOutput` set to `screen`, and that there is no `\includeonly` line left in use.
- [ ] Check every field in `thesis-details.tex`: the degree, the School(s), the Head of School, all supervisors, and the month and year of submission (also used on the declaration). Add the resubmission date if you are resubmitting.
- [ ] Replace the `\include{Chapters/UsingTheTemplate}` line (the sample introduction) with your own introduction, remove the `\include{Chapters/LaTeXTutorial}` line, and replace the example background chapter, abstract, acknowledgements and dedication, and any placeholder text left in the chapters.
- [ ] Leave out the collaborations and publications pages if they don't apply to you.
- [ ] Check the abstract is about 300 words.
- [ ] Check the log has no undefined references or citations: they show as **??** or a citation key in bold in the PDF.
- [ ] Read the UCD guidelines below once more, and ask your supervisor about any School-specific rules.

## The UCD guidelines

Before you start with this template, please have a look at this page: [Guidelines for Preparation, Submission, Examination and Dissemination of Research Degree Theses](https://www.ucd.ie/graduatestudies/t4media/Guidelines_Preparation_Submission_Examination_Dissemination_Research_Degree_Theses_March2025.pdf). It will give you some important background information concerning the presentation of your thesis. 


As far as I can tell, UCD do not provide a latex template and it is up to you to ensure that your thesis conforms to the guidelines before submitting it. This template is based on the well-known [ClassicThesis](https://ctan.org/pkg/classicthesis?lang=en) template, with some additions to conform to the UCD requirements. You are welcome to use it, and to customise it for your own needs. 


The UCD guidelines for how the PhD thesis should be prepared are concise and not overly restrictive. This template should be suitable for use by any School in UCD.

>
>- Layout: Margins at the binding edge shall be not less than 30mm and other margins not less than 20mm. One-and-a-half spacing shall be used, except for indented quotations and footnotes, where single spacing may be used.
>- Font: The recommended font shall be a sans serif font (including Arial, Helvetica, Tahoma or Trebuchet) and shall not be less than 11pt. Footnotes shall not be less than 9pt.
>- Page Numbering: Pages shall be numbered consecutively throughout the substantive text of the thesis, including appendices. Prefacing pages shall also be numbered consecutively, but utilising the Roman numeral format (i., ii., iii., iv., v., etc.). Page numbers shall be right justified at the bottom of the page. If there is more than one volume, each volume shall carry its own pagination.
>- Title Page: The title page of every volume shall give the following information in the order listed:
>   - The full title of the thesis and subtitle, if any.
>   - The full name of the author (followed, if desired, by any qualifications).
>   - The candidate’s UCD student number.
>   - That "This thesis is submitted to University College Dublin in fulfilment of the requirements for the degree of [Research Masters or Doctor of...(insert as applicable)].
>   - The School(s) in which the research was conducted.
>   - Name(s) of the Head(s) of School(s) in which the research was undertaken.
>   - Name(s) of the Principal Supervisor, and Co-supervisor(s) if relevant, of the research.
>   - The month and year of submission of the thesis to the University for examination.
>   - If a thesis is submitted for re-examination, the resubmission month and year should be listed on the title page.
>- Table of Contents: The table of contents shall immediately follow the title page. It should list the title of each chapter and the main sections in each chapter together with the relevant starting page numbers.
>- Other Lists: Lists of tables, figures, diagrams, photographs, abbreviations etc . If a thesis contains such lists it is required that a separate list of each item, as appropriate, is provided immediately after the Table of Contents page(s). Such lists must give the page number of each item on the list.
>- Abstract: There shall be a summary abstract of the thesis (of approximately 300 words) immediately following the Table of Contents page(s)
>- Statement of Original Authorship: The following statement of original authorship shall immediately follow the abstract page, “I hereby certify that the submitted work is my own
work, was completed while registered as a candidate for the degree stated on the Title Page, and I have not obtained a degree elsewhere on the basis of the research presented in this submitted work”.
>- Collaborations: Where the research activity for the thesis was undertaken jointly with
others, the name of such collaborators or co-authors must be listed immediately following the statement of original authorship page, including a short description of the nature of the contribution made by each author, including the candidate. Appendix 2 ‘‘Principles for the Production of Alternative Thesis Format’ provide additional guidance on acknowledging such collaborations.
>- Publications from the work (if relevant): List any publications or articles submitted for publication from the research described in the thesis
>- Acknowledgements (if required): Dedication, acknowledgment and similar can be included as the final page
>- Bibliography: The style of bibliographic citations and references may be chosen by the candidate but must be consistent throughout the thesis.


And finally, each School will have their own guidelines and customs and you should consult your supervisor to ensure you follow the appropriate norms:


> - It is recommended that candidates discuss word or page limits for the chapters with their supervisor(s) and Research Studies Panel, as norms will vary across disciplines.


I can't support [ClassicThesis](https://ctan.org/pkg/classicthesis?lang=en), but there is plenty of information about how to customise it online. 


Your details go in [`thesis-details.tex`](thesis-details.tex). If you want to customise other settings, such as fonts, colours or the citation style, the place to start is [`tex/classicthesis-config.tex`](tex/classicthesis-config.tex). The main file is `UCDThesis.tex`, which `\include`s the files for each part of the thesis.


[Overleaf](https://www.overleaf.com/learn) has some excellent documentation to get you started with latex.


I tried to follow the UCD guidelines as closely as possible. If you have any improvements or suggestions for this template, feel free to contact me: [aonghus.lawlor@ucd.ie](mailto:aonghus.lawlor@ucd.ie). 

## Statement on the use of generative AI (optional)

The sample thesis includes a page that declares how generative AI tools were used in the work: [`FrontBackmatter/AIDisclosure.tex`](FrontBackmatter/AIDisclosure.tex), placed after the Declaration. **It is not a required part of a UCD thesis**: the UCD guidelines don't ask for it. Keep it if your School or supervisor asks for one, or if you want to be open about how you used these tools; otherwise put a `%` in front of its `\include` line in `UCDThesis.tex`.

The page is set by the [`aidisclose`](https://ctan.org/pkg/aidisclose) package, which comes with TeX Live. It follows the GAIDeT taxonomy of research tasks that can be delegated to AI: you tick the tasks you used AI for with `\AIDactivate{...}`, list the tools with `\AIDtoolsUsed{...}` (or leave it empty to state that you used none), and add comments if you wish. The website [aidisclose.org](https://aidisclose.org) builds these lines for you: fill in the form, choose *Generate Only Snippet*, and paste the result into `AIDisclosure.tex`.

## Building the thesis

You need a recent TeX Live (or MacTeX) installation, which includes `latexmk` and `biber`. From the top-level folder:

| Command | What it does |
|---|---|
| `make` | builds `UCDThesis.pdf` with the default engine, pdfLaTeX |
| `make pdflatex`, `make lualatex`, `make xelatex` | builds with that engine |
| `make all-engines` | builds with all three engines, one after another |
| `make watch` | rebuilds automatically whenever you save a file |
| `make compress` | builds, then writes a smaller `UCDThesis-compressed.pdf` (needs Ghostscript) |
| `make clean` | removes the auxiliary files and keeps the PDFs |
| `make distclean` | removes the auxiliary files and the PDFs |
| `make help` | lists all targets and options, your current thesis settings, and whether Ghostscript was found |

While it builds, a spinner shows the current step (for example `lualatex pass 3` or `biber`) and the time so far. Afterwards the terminal only shows a short summary (page count, number of warnings, and the first errors if the build fails). The full output goes to `build/<engine>/build.log`, and the TeX log is `build/<engine>/UCDThesis.log`. Run `make VERBOSE=1` to see the full output as well.

Each engine builds in its own `build/<engine>/` folder, and the finished PDF is copied to `UCDThesis.pdf`. You can also run `latexmk` directly: the settings are in [`.latexmkrc`](.latexmkrc), and `latexmk -pdf`, `latexmk -pdflua` or `latexmk -pdfxe` selects the engine. Editors such as VS Code (LaTeX Workshop) and TeXShop can use latexmk in the same way.

**Smaller PDF.** If [Ghostscript](https://www.ghostscript.com/) (`gs`) is installed, `make compress` (or `make COMPRESS=1`) also writes `UCDThesis-compressed.pdf`, a copy with images downsampled to 120 dpi. Fonts stay embedded, and the text, links and bookmarks are kept. `UCDThesis.pdf` itself is never changed. For the template this takes the PDF from about 1 MB to about 400 KB in under a second; theses with many photos or high-resolution figures save much more. A plain `make` skips it. Use `make compress COMPRESS_DPI=150` for a different resolution. 120 dpi is fine on screen but can look soft in print, so submit the full-quality `UCDThesis.pdf` if images matter. Without Ghostscript the step is skipped with a note (install it with `brew install ghostscript` on macOS or `sudo apt install ghostscript` on Debian/Ubuntu).

The template detects the engine with `iftex`: pdfLaTeX uses Type 1 fonts with `fontenc`, while LuaLaTeX and XeLaTeX use OpenType fonts with `fontspec`. The fonts are the same with every engine (see [Fonts](#fonts)).

## Choosing an engine: pdfLaTeX, LuaLaTeX or XeLaTeX

All three engines build this template without errors and give the same fonts, layout and page count, so the choice is mostly about speed and what you need for your own content. Timings below are for the template on a recent Mac laptop. Overleaf's servers may be slower.

| | pdfLaTeX (default) | LuaLaTeX | XeLaTeX |
|---|---|---|---|
| One pass | ~2.9 s | ~6.1 s | ~5.4 s |
| Typical edit (2 passes) | ~6 s | ~13 s | ~11 s |
| Full build from scratch | ~13 s | ~27 s | ~24 s |
| Fits Overleaf's free 10 s limit for normal edits | Yes | No | No |
| Fonts | Type 1 fonts packaged for LaTeX | Any OpenType/TrueType font via `fontspec` | Any OpenType/TrueType font via `fontspec` |
| Unicode input | UTF-8, but only for scripts with LaTeX font support | Full Unicode | Full Unicode |
| Make | `make` or `make pdflatex` | `make lualatex` | `make xelatex` |

**pdfLaTeX** is the fastest and the most widely used engine, and it's Overleaf's default. Every package works with it. Its limits are fonts and scripts: you can only use fonts that have LaTeX support files, and non-Latin scripts (Chinese, Arabic, ...) need extra work.

**LuaLaTeX** is the modern choice for OpenType fonts, including your system fonts, and it handles full Unicode and complex scripts. It also has Lua scripting and is the engine LaTeX development is focusing on. The cost is speed: font loading makes it about twice as slow as pdfLaTeX, and the very first run on a new machine builds a font cache, which takes longer still.

**XeLaTeX** also uses OpenType/system fonts and full Unicode, and it is a little faster than LuaLaTeX. It sees less active development, and a few packages (for example microtype's font expansion) only partly support it.

**In short:** use pdfLaTeX unless you need a font or script that it cannot handle. Then pick LuaLaTeX, and on Overleaf consider a premium plan or `\includeonly` to stay within the compile time limit.

## Compiling quickly (and on Overleaf)

Overleaf's free plan stops any compile that takes longer than 10 seconds, so speed matters there (see the timings above). An edit usually needs two passes, and a first build from scratch needs four passes plus biber.

- **Use pdfLaTeX on Overleaf** (*Menu → Compiler → pdfLaTeX*, which is Overleaf's default). With LuaLaTeX a normal edit can already take over 10 seconds.
- **Compile only what you are working on** with `\includeonly{Chapters/MainTopicA}` in `UCDThesis.tex`. The other chapters keep their page numbers and references from the last full build. Remove it for the final PDF.
- On Overleaf, *Stop on first error* and *Skip images (draft mode)* in the menu next to *Recompile* also help when a compile is slow.
- Don't clear Overleaf's cache unless you need to: the cached auxiliary files are what make later compiles fast.
- Large images slow every pass. Prefer PDF for plots and diagrams, and resize photos before adding them.

## Title page

The template comes with four title page designs. Choose one with `\myTitlepageStyle` near the top of [`UCDThesis.tex`](UCDThesis.tex):

| Style | Look |
|---|---|
| `navyband` (default) | the title in white on a UCD navy band, with the crest below |
| `classic` | centred, EB Garamond, letterspaced capitals and hairline rules |
| `contemporary` | flush left in the body font, with a UCD blue accent |
| `original` | the earlier design of this template |

Every design lists the items in the order the UCD guidelines require. The navy band runs to the edge of the paper, so print the title page edge to edge (or have it trimmed); a home printer will leave a thin white border.

![Title page designs: navyband, classic, contemporary, original](docs/images/title-designs.png)

## Page layout

The body is set at 12pt in Cochineal (or another font, see [Fonts](#fonts)) with one-and-a-half line spacing, on a 130mm text block (35mm inner margin, 45mm outer), which keeps lines to about 80 characters. Page numbers sit at the bottom right of every page, as the UCD guidelines require. Line numbers are off; turn them on for drafts with `\thesisdrafttrue` in `UCDThesis.tex`.

### One-sided or two-sided printing

`\mySides` at the top of `UCDThesis.tex` sets how the thesis is laid out for printing:

| Setting | Chapters start | Margins |
|---|---|---|
| `twoside` (default) | on a right-hand page, with a blank page before them if needed | alternate: 35mm at the spine, 45mm outside |
| `oneside` | on the next page, with no blank pages | the same on every page: 35mm left, 40mm right |

Use `oneside` if the thesis will be printed on one side of each sheet, and for a PDF that will only be read on screen.

## Fonts

`\myFont`, near the top of [`UCDThesis.tex`](UCDThesis.tex), chooses the font for the text and the maths. The file lists every option as a commented line; uncomment the one you want, and comment out the rest. Each option has maths that matches the text, so a symbol such as *x* looks the same in a sentence and in an equation.

The default is `crimson`, which is a serif font. UCD *recommends* a sans serif font, so check what your School expects; the first eleven options below are sans serif. If you want a sans serif font, my recommendation is `libertinus` (Libertinus Sans).

| Option | Text | Maths |
|---|---|---|
| `euler` | Libertinus Sans | Hermann Zapf's upright Euler maths, which is not quite sans serif but sits well beside it |
| `libertinus` | Libertinus Sans | letters in Libertinus Sans, symbols from Libertinus Math |
| `fira` | Fira Sans | Fira Math (with pdfLaTeX, which has no Fira Math: the sans serif maths of `newtxsf`, with letters and digits in Fira Sans) |
| `noto` | Noto Sans | letters in Noto Sans (`notomath` with pdfLaTeX; with LuaLaTeX and XeLaTeX the other symbols come from TeX Gyre DejaVu Math) |
| `gillsans` | Gillius ADF No2, a free font in the style of Gill Sans | letters in Gillius, symbols from `newtxsf` (pdfLaTeX) or Fira Math (LuaLaTeX, XeLaTeX) |
| `helvet` | Helvetica: URW Nimbus Sans (pdfLaTeX) or TeX Gyre Heros (LuaLaTeX, XeLaTeX), both free clones | letters in Helvetica, symbols from `newtxsf` (pdfLaTeX) or Fira Math (LuaLaTeX, XeLaTeX) |
| `tgheros` | TeX Gyre Heros, another Helvetica clone | as for `helvet` |
| `biolinum` | Linux Biolinum | letters in Libertinus Sans (pdfLaTeX) or Biolinum (LuaLaTeX, XeLaTeX), symbols from Libertinus Math |
| `iwona` | Iwona | Iwona's own maths (pdfLaTeX); Iwona letters with Fira Math symbols (LuaLaTeX, XeLaTeX) |
| `paratype` | PT Sans | letters in PT Sans, symbols as for `helvet` |
| `lato` | Lato | letters in Lato, symbols as for `helvet` |
| `bembo` (serif) | fbb, a free font in the style of Bembo | the Libertine maths of `newtxmath`, which fbb's author recommends (Libertinus Math with fbb letters with LuaLaTeX and XeLaTeX) |
| `crimson` (serif, default) | Cochineal, a refinement of Crimson | the Cochineal maths of `newtxmath` (STIX Two Math with Cochineal letters with LuaLaTeX and XeLaTeX) |
| `times` (serif) | STIX Two, in the style of Times | STIX Two Math |
| `cm` (serif) | Latin Modern, the standard LaTeX font (Computer Modern) | Computer Modern / Latin Modern Math |

The [`samples`](samples) folder has the sample thesis built with each option, as `UCDThesis-<font>.pdf`; `make font-samples` rebuilds them.

Bembo, Gill Sans, Helvetica and Times New Roman are commercial fonts that don't come with LaTeX, so `bembo`, `gillsans`, `helvet` and `times` use free fonts in the same style. `helvet` and `tgheros` are two clones of the same design, so they look almost identical. All of the fonts come with TeX Live and Overleaf, and each option works with all three engines. Code is in Fira Mono with every option. A few notes on particular fonts:
- Fira Sans is a little wider than the others, so the same text takes a few more lines.
- Gillius has no small capitals, so running heads are in lower case.
- Gillius also lacks a few accented letters, such as ć.

![The same page of maths in each of the four font options](docs/images/fonts.png)

## Chapter headings

`\myChapterStyle`, near the top of [`UCDThesis.tex`](UCDThesis.tex), sets the look of chapter and section headings:

| Style | Look |
|---|---|
| `modern` (default) | "Chapter 2" in small letterspaced capitals above a large title, sections in bold UCD navy |
| `block` | the chapter number in white on a UCD navy square beside the title, sections as in `modern` |
| `classic` | the original classicthesis look, with a large grey numeral in the margin |

## Printing in black and white

Set `\myOutput` to `print`, near the top of [`UCDThesis.tex`](UCDThesis.tex), to make a version for a black-and-white printer: every colour becomes grey, and links, citations and URLs are black. On the `navyband` title page the band is left white, with black type and a rule beneath it. Photographs and the UCD crest keep their colours. Leave it at `screen` for the PDF you submit online.

## FAQ 

**Which LaTeX engine should I use?**
> The template builds without errors with pdfLaTeX, LuaLaTeX and XeLaTeX, and all three produce the same fonts and layout. pdfLaTeX is the default because it is about twice as fast. Use LuaLaTeX or XeLaTeX if you need OpenType/system fonts or a lot of non-Latin script.

**Compilation fails with: `Latexmk: Couldn't find aux file 'out/FrontBackmatter/Titlepage.aux'`**
> This came from older versions of the build files. Run `make distclean` and then `make`.

**I have a problem with special characters, the compilation fails as soon as there is a special character in my file**
> For best cross-platform compatibility, the template is configured for "UTF-8" input encoding instead of platform specific encodings (such as "Western-Latin for Mac").


## Contributors

* Aonghus Lawlor

## Credits

The statement on the use of generative AI, the approach to acronyms, symbols and the glossary (`glossaries-extra`, here sorted by LaTeX itself with `\makenoidxglossaries`, so nothing else needs installing), and the topics of the LaTeX tutorial chapter follow the [NOVAthesis](https://github.com/joaomlourenco/novathesis) template by João M. Lourenço. They were rewritten for this template rather than copied, since NOVAthesis is under the LaTeX Project Public License and this template under the GPL.

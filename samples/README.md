# Font options

`\myFont`, near the top of [`UCDThesis.tex`](../UCDThesis.tex), chooses the font for the text and the maths. The file lists every option as a commented line; uncomment the one you want, and comment out the rest. Each option has maths that matches the text, so a symbol such as *x* looks the same in a sentence and in an equation.

The default is `libertinus` (Libertinus Sans). UCD *recommends* a sans serif font, so check what your School expects; the first thirteen options below are sans serif.

| Option | Text | Maths |
|---|---|---|
| `euler` | Libertinus Sans | Hermann Zapf's upright Euler maths, which is not quite sans serif but sits well beside it |
| `libertinus` (default) | Libertinus Sans | letters in Libertinus Sans, symbols from Libertinus Math |
| `noto` | Noto Sans | letters in Noto Sans (`notomath` with pdfLaTeX; with LuaLaTeX and XeLaTeX the other symbols come from TeX Gyre DejaVu Math) |
| `gillsans` | Gillius ADF No2, a free font in the style of Gill Sans | letters in Gillius, symbols from `newtxsf` (pdfLaTeX) or Fira Math (LuaLaTeX, XeLaTeX) |
| `helvet` | Helvetica: URW Nimbus Sans (pdfLaTeX) or TeX Gyre Heros (LuaLaTeX, XeLaTeX), both free clones | letters in Helvetica, symbols from `newtxsf` (pdfLaTeX) or Fira Math (LuaLaTeX, XeLaTeX) |
| `tgheros` | TeX Gyre Heros, another Helvetica clone | as for `helvet` |
| `biolinum` | Linux Biolinum | letters in Libertinus Sans (pdfLaTeX) or Biolinum (LuaLaTeX, XeLaTeX), symbols from Libertinus Math |
| `iwona` | Iwona | Iwona's own maths (pdfLaTeX); Iwona letters with Fira Math symbols (LuaLaTeX, XeLaTeX) |
| `paratype` | PT Sans | letters in PT Sans, symbols as for `helvet` |
| `lato` | Lato | letters in Lato, symbols as for `helvet` |
| `sourcesans` | Source Sans 3 | letters in Source Sans, symbols as for `helvet` |
| `plex` | IBM Plex Sans | letters in Plex Sans, symbols and Greek from STIX Two Math |
| `frutiger` | Open Sans, a free font in the style of Frutiger | letters in Open Sans, symbols as for `helvet` |
| `bembo` (serif) | fbb, a free font in the style of Bembo | the Libertine maths of `newtxmath`, which fbb's author recommends (Libertinus Math with fbb letters with LuaLaTeX and XeLaTeX) |
| `crimson` (serif) | Cochineal, a refinement of Crimson | the Cochineal maths of `newtxmath` (STIX Two Math with Cochineal letters with LuaLaTeX and XeLaTeX) |
| `times` (serif) | STIX Two Text, in the style of Times | STIX Two Math |
| `cm` (serif) | Latin Modern, the standard LaTeX font (Computer Modern) | Computer Modern / Latin Modern Math |
| `libertinusserif` (serif) | Libertinus Serif | Libertinus Math |
| `pagella` (serif) | TeX Gyre Pagella, a free clone of Palatino | `newpxmath` (TeX Gyre Pagella Math with LuaLaTeX and XeLaTeX) |
| `erewhon` (serif) | Erewhon, in the style of Utopia | the Erewhon maths of `newtxmath` (Erewhon Math with LuaLaTeX and XeLaTeX) |
| `ebgaramond` (serif) | EB Garamond | the EB Garamond maths of `newtxmath` (Garamond Math with LuaLaTeX and XeLaTeX) |
| `sourceserif` (serif) | Source Serif 4 | letters in Source Serif, symbols and Greek from STIX Two Math |

This folder has the sample thesis built with each option, as `UCDThesis-<font>.pdf`, for example [`UCDThesis-libertinus.pdf`](UCDThesis-libertinus.pdf). `make font-samples`, run in the top folder, rebuilds them.

Bembo, Frutiger, Gill Sans, Helvetica and Times New Roman are commercial fonts that don't come with LaTeX, so `bembo`, `frutiger`, `gillsans`, `helvet` and `times` use free fonts in the same style. `helvet` and `tgheros` are two clones of the same design, so they look almost identical. All of the fonts come with TeX Live and Overleaf, and each option works with all three engines. Code is in Fira Mono with every option. A few notes on particular fonts:
- Gillius, IBM Plex Sans and Open Sans have no small capitals, so running heads are in lower case.
- Gillius also lacks a few accented letters, such as ć.

[![The same page of maths in each font option](../docs/images/fonts.png)](fonts.pdf)

[`fonts.pdf`](fonts.pdf) is the same comparison as a PDF, cut from the sample PDFs, so it stays sharp at any zoom. `make font-samples` rebuilds it with the samples.

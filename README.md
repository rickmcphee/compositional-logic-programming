# Compositional Logic Programming: thesis source

## Setup (once)

Install Docker Desktop, then open it so that it is running:

    brew install --cask docker-desktop

## Build

    make

The PDF is written to `build/thesis.pdf`, with the LaTeX log beside it.
The first build downloads a TeX Live image of about 2.5 GB and needs a
network connection. `make clean` removes `build/`.

## Layout

The chapters, appendices and the main file, `thesis.tex`, are in `src/`.
The style file and saved bibliography are at the top level, with the figures,
plots and program listings in their own folders.

## Notes

- TeX Live is pinned to the 2025 release in the `Dockerfile`.
- `lgrind` is compiled from the CTAN source, checked against a SHA-256.
- `lgrindef` defines how Caml listings are highlighted. It was written to
  replace a lost original.
- References come from the saved `thesis.bbl`. The database `home.bib`
  is missing, so references cannot be regenerated.
- The build gives 196 pages, the same as the final deposited copy.
- `lgrind.sty` is generated from the same CTAN download, and `harvard.sty` is
  the copy that comes with TeX Live. Neither is bundled.
- The page dimensions are set in `thesis.sty`. The original used
  `papersize.sty`, which may not be redistributed.
- LaTeX reports "Label(s) may have changed" even though the cross-references
  no longer change between passes.

## Changes made for current TeX

- `thesis.sty`: the maths shorthands (`=`, `<`, `->` and so on) are switched on
  after `amsmath` has started up, and `gathered` is updated to match it.
- `src/chap5.tex`: one `\label` moved out of an unnumbered equation.
- `Makefile`: replaces the old one and the `bin/grind` script.

## Licence

Copyright © 2000 Richard McPhee.

| What | Licence |
|---|---|
| The thesis text and figures, including the graph data and plots | [CC BY 4.0](LICENSE-CC-BY-4.0) |
| The code: the program listings (`programs/` and the code in the chapters and appendices), LaTeX macros in `thesis.sty`, `Makefile`, `Dockerfile` and `lgrindef` | [MIT](LICENSE) |

**Not covered by either licence:** the Oxford and Worcester College arms
(`macros/crest.sty`, `macros/worcrest.sty` and `macros/fonts/`), the
third-party style files `macros/itmath.sty` and `macros/my-book.sty`, and
quotations from other authors. Rights in these remain with their owners.

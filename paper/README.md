# paper/

`physics-from-within.pdf` is the paper as circulated, 33 pages. `physics-from-within.tex` is the
LaTeX source, and the source of that exact PDF.

The source is self-contained: no external figure files, no `\include`, and the bibliography inline
as a `thebibliography` environment, so it needs no `.aux`, `.bbl` or `.bib` to build.

```bash
pdflatex physics-from-within.tex
pdflatex physics-from-within.tex
```

Two passes for the table of contents. It builds clean, with no errors and no missing references or
citations, to the same 33 pages. Every package it loads is in a standard TeX Live installation:
`mathpazo`, `amsmath`, `amssymb`, `amsthm`, `geometry`, `array`, `tabularx`, `longtable`,
`fancyhdr`, `fontenc`, `inputenc`.

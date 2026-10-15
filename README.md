# gtling

These are my LaTeX classes and templates for linguistics papers, books and
talks. All three formats share one command set. They compile with **LuaLaTeX**.

| File | Purpose |
|---|---|
| `gtarticle.cls` | Papers, drafts and handouts (KOMA `scrartcl`) |
| `gtbook.cls` | Books and lecture notes (KOMA `scrbook`), with an optional `layout=tufte` |
| `gtling.sty` | Shared core: linguex/forest/bibliography plus my commands (`\sem`, `\tuple`, glosses, revision markup, …) |
| `gtclass.code.tex` | Option handling shared by the two classes |
| `templates/` | `article`, `book`, `chapter`, `talk`. Every option is listed and commented |
| `doc/gtling-manual.pdf` | The manual (`texdoc gtling-manual`) |
| `tests/run.sh` | Compiles every template across 16 option combinations |

Talks use the [colblanc](https://github.com/gtsoulas/beamerthemecolblanc) beamer theme:

```latex
\documentclass[aspectratio=169]{beamer}
\usetheme{colblanc}              % or \usetheme[dark]{colblanc}
\usepackage[bib=biblatex, bibstyle=unified]{gtling}
```

Papers and books:

```latex
\documentclass[margins=narrow, mode=dark, spacing=onehalf]{gtarticle}
\documentclass[layout=tufte, mode=cream]{gtbook}
```

## Installation

This repo is a git submodule of my `texmf` tree, at
`tex/latex/misc/gtling`. The Emacs integration (`gtling.el`, which offers a
template whenever a new `.tex` file is created) lives in my dotfiles.

```sh
make test   # compile all template variants
make doc    # rebuild the manual
```

License: LPPL 1.3c or later.

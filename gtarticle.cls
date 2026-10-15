%% gtarticle.cls -- article class for papers, drafts, abstracts and handouts
%%
%% KOMA scrartcl + gtling.  Engine: LuaLaTeX.
%%
%%   \documentclass[margins=narrow, mode=dark, spacing=onehalf]{gtarticle}
%%
%% Class options (defaults first; see the manual for the full list):
%%   paper=a4 | letter | a5 | <w>:<h>     fontsize=11pt (KOMA)
%%   margins=normal | tight | narrow | wide | <length>
%%   layout=standard | tufte              sidenotes=true | false
%%   mode=light | cream | dark            (shortcuts: cream, dark)
%%   spacing=single | onehalf | double
%%   font=libertinus | pagella | termes | garamond | didot | lm | <family>
%%   sansfont=, monofont=, mathfont=      headfont=serif | sans
%%   handout   anonymous   linenumbers   stamp   final
%%   hyperref=true   colorlinks=true
%%   gtling options: examples, trees, minsyn, bib, bibstyle, bibfile,
%%                   notes, semindex, tipa, glosses, lang, greek
%%   any other key=value goes to scrartcl (DIV, BCOR, parskip, twoside, ...)
%%
%% Copyright (C) 2026 George Tsoulas. LPPL 1.3c or later.

\NeedsTeXFormat{LaTeX2e}[2023/06/01]
\ProvidesClass{gtarticle}[2026/10/15 v1.0 GT article class]

\def\gt@baseclass{scrartcl}
\def\gt@classdefaults{fontsize=11pt,parskip=false}
\input{gtclass.code.tex}
\ProcessKeyOptions[gtclass]
\gt@loadbase
\gt@setup

% Article defaults
\pagestyle{plain.scrheadings}
\setkomafont{title}{\rmfamily\bfseries}
\setkomafont{author}{\large}
\setkomafont{date}{\normalsize}

\endinput

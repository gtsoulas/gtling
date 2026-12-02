#!/usr/bin/env bash
# Compile every template under a matrix of options.
# Usage: tests/run.sh [filter]     (from the repo root or tests/)
set -u
cd "$(dirname "$0")"
root=$(cd .. && pwd)
out=build; [[ -z "${1:-}" ]] && rm -rf "$out"; mkdir -p "$out"
cp body*.tex "$out/"
pass=0; fail=0; failed=()

# name | template | sed expression applied to the template [| body file]
cases=(
  "article-default|article|"
  "article-dark-tufte|article|s/mode=light,/mode=dark,layout=tufte,/"
  "article-cream-handout|article|s/mode=light,/mode=cream,handout,stamp,linenumbers,anonymous,spacing=onehalf,/"
  "article-narrow-final-biblatex|article|s/margins=normal,/margins=narrow,final,bib=biblatex,/"
  "article-biblatex-unified|article|s/margins=normal,/bib=biblatex,bibstyle=unified,/"
  "article-3cm-garamond|article|s/margins=normal,/margins=3cm,font=garamond,headfont=sans,/"
  "article-pagella-expex|article|s/margins=normal,/font=pagella,examples=expex,/"
  "article-didot-gb4e|article|s/margins=normal,/font=didot,examples=gb4e,/|body-gb4e"
  "article-lm-minsyn-letter|article|s/margins=normal,/font=lm,minsyn,paper=letter,fontsize=12pt,/|body-minsyn"
  "article-wide-double|article|s/margins=normal,/margins=wide,spacing=double,semindex={M,g},/"
  "article-tight-nolinks|article|s/margins=normal,/margins=tight,colorlinks=false,glosses=false,greek=false,/|body-plain"
  "book-default|book|"
  "book-tufte-dark|book|s/mode=light,/mode=dark,layout=tufte,/"
  "book-cream-oneside|book|s/mode=light,/mode=cream,twoside=false,open=any,chapterprefix=true,/"
  "talk-light|talk|"
  "talk-dark-minsyn|talk|s/^\\\\usetheme{colblanc}/\\\\usetheme[dark]{colblanc}/;s/  % minsyn,/  minsyn,/"
  "talk-natbib|talk|s/bib=biblatex,/bib=natbib,/;s/bibstyle=unified,//"
)

for c in "${cases[@]}"; do
  IFS='|' read -r name tpl expr bodyf <<<"$c"
  bodyf=${bodyf:-body}
  [[ -n "${1:-}" && "$name" != *"$1"* ]] && continue
  f="$out/$name.tex"
  sed -e "$expr" "$root/templates/$tpl.tex" \
    | sed -e 's/<<TITLE>>/Test document/; s/<<AUTHOR>>/George Tsoulas/;
             s/<<DATE>>/\\today/' \
    | sed -e "s/<<POINT>>/\\\\input{$bodyf}/" > "$f"
  if (cd "$out" && TEXINPUTS="$root:" latexmk -lualatex -interaction=nonstopmode -halt-on-error "$name.tex" >/dev/null 2>&1); then
    pass=$((pass+1)); printf '  ok    %s\n' "$name"
  else
    fail=$((fail+1)); failed+=("$name"); printf '  FAIL  %s\n' "$name"
    grep -m3 -A2 '^!' "$out/$name.log" | sed 's/^/        /'
  fi
done
echo "passed $pass, failed $fail"
[[ $fail -eq 0 ]]

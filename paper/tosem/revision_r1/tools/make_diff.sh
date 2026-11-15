#!/usr/bin/env bash
# make_diff.sh: marked-up changes PDF for the manuscript revision (the July 2026
# tosem_main_hai.tex against tosem_main_r1.tex), for upload with the revision.
# Tables and TikZ pictures are compared as whole units (marking inside them breaks
# \cmidrule and loops pdflatex; the acks environment too, since the comment package needs its
# \end on a line of its own, FileMark round 5). Captions are not marked up word by word
# (--exclude-textcmd=caption): markup inside a caption that lost a sentence broke the
# build (FileMark round 2). Needs latexdiff (apt) and a current tosem_main_r1.bbl.
#
#   bash tools/make_diff.sh        # writes tosem_main_r1_diff.pdf
set -euo pipefail
cd "$(dirname "$0")/.."
latexdiff --math-markup=whole --exclude-textcmd="caption" \
  --config="PICTUREENV=(?:picture|DIFnomarkup|tabular|tikzpicture|acks)[\w\d*@]*" \
  tosem_main_hai.tex tosem_main_r1.tex > tosem_main_r1_diff.tex
cp tosem_main_r1.bbl tosem_main_r1_diff.bbl
for pass in 1 2; do
  timeout 300 pdflatex -interaction=nonstopmode tosem_main_r1_diff.tex > /dev/null || true
done
if grep -q "^!" tosem_main_r1_diff.log; then echo "errors in tosem_main_r1_diff.log" >&2; exit 1; fi
grep -o "Output written on .*" tosem_main_r1_diff.log

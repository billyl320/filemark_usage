# The manuscript in ACM format: the July 2026 version and revision R1

These folders hold the paper in the ACM journal format, as written in July 2026 and as revised in
November 2026 after the reviewers' reports. Neither folder is a version of record.

- `submitted/`: `tosem_main_hai.tex` and its PDF, the version the reviewers read (July 2026), with
  its bibliography, TikZ sources, and figures.
- `revision_r1/`: `tosem_main_r1.tex` and its PDF, the revision (November 2026), built in the review
  layout with line numbers so that page and line references match. Beside it: the bibliography, TikZ sources, figures, the prompt examples the paper prints,
  `tosem_main_r1_diff.pdf` with every change against the submitted version marked, and `tools/`,
  the manuscript checkers the revision describes (`check_paper.py` for the writing and reporting
  rules, `check_ledger.py` for every number against the analysis output, `check_figures.py` for the
  figures), the diff script, and `make_arxiv.py`, which generates the arXiv version (`../main.tex`)
  from this source.

The same text in the IEEE format of the arXiv preprint is `../main.tex`. The author's review rounds
on both versions are in `../../old_feedback/` (see its README).

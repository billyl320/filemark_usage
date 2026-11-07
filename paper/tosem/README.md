# The TOSEM manuscript: submitted version and revision R1

These folders hold the paper as submitted to ACM Transactions on Software Engineering and
Methodology (manuscript TOSEM-2026-0909, continuous special section on Human-AI Collaboration in
Software Engineering) and as revised after the referees' reports. The manuscript is under review.
Neither folder is a version of record; if the paper is accepted, the ACM DOI will be added here.

- `submitted/`: `tosem_main_hai.tex` and its PDF, the version the referees read (July 2026), with
  its bibliography, TikZ sources, and figures.
- `revision_r1/`: `tosem_main_r1.tex` and its PDF, the revision (November 2026), built in the review
  layout with line numbers so that the page and line references of the point-by-point response
  match. Beside it: the bibliography, TikZ sources, figures, the prompt examples the paper prints,
  `tosem_main_r1_diff.pdf` with every change against the submitted version marked, and `tools/`,
  the manuscript checkers the revision describes (`check_paper.py` for the writing and reporting
  rules, `check_ledger.py` for every number against the analysis output, `check_figures.py` for the
  figures), the diff script, and `make_arxiv.py`, which generates the arXiv version (`../main.tex`)
  from this source.

The same text in the IEEE format of the arXiv preprint is `../main.tex`. The author's review rounds
on both versions are in `../../old_feedback/` (see its README).
